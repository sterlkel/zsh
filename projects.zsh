# Financial Portfolio
FP_PATH="$PROJECTS_PATH/FinancialPortfolio"
FP_BE_PATH="$FP_PATH/fp_django/fp_backend"
FP_FE_PATH="$FP_PATH/fp-react"
FP_LOCAL_SETTINGS='--settings=fp_backend.settings.local_prod'
FP_DEV_SETTINGS='--settings=fp_backend.settings.development'
alias fpdir="cd $FP_PATH"
alias fpfedir="cd $FP_FE_PATH"
alias fpbedir="cd $FP_PATH/fp_django && activate && cd ./fp_backend"
alias fpcode="code $FP_PATH"
alias fp-pycharm="open -a 'PyCharm' $FP_PATH/fp_django/fp_backend"
alias fpdevsuper='python manage.py createsuperuser --settings=fp_backend.settings.development'
alias fpspec='python manage.py runSpectacular --settings=fp_backend.settings.development'
alias fpmm='python manage.py makemigrations $FP_DEV_SETTINGS'
alias fpfedev='fpfedir && npm run dev'
# Runs the django server for FinancialPortfolio
fp_server() {
    fpbedir

    local settings
    local port

    # Check if parameter was passed
    if [[ -n "$1" ]]; then
        case "$1" in
            1)
                settings=$FP_DEV_SETTINGS
                port=""
                ;;
            2)
                settings=$FP_LOCAL_SETTINGS
                port="8001"
                ;;
            *)
                echo "Invalid choice '$1'. Please use 1 or 2."
                echo "Falling back to interactive mode..."
                ;;
        esac
    fi

    # Interactive mode (either no parameter or invalid parameter)
    if [[ -z "$settings" ]]; then
        select choice in "Development Server" "Production Server"; do
            case $REPLY in
                1)
                    settings=$FP_DEV_SETTINGS
                    port=""
                    break
                    ;;
                2)
                    settings=$FP_LOCAL_SETTINGS
                    port="8001"
                    break
                    ;;
                *)
                    echo "Invalid choice. Please enter 1 or 2."
                    ;;
            esac
        done
    fi

    # Run the server with selected settings
    m runserver $settings $port
}
# Runs the migrations for FinancialPortfolio
fp_migrate() {
    fpbedir

    local settings

    # Check if parameter was passed
    if [[ -n "$1" ]]; then
        case "$1" in
            1)
                settings=$FP_DEV_SETTINGS
                ;;
            2)
                settings=$FP_LOCAL_SETTINGS
                ;;
            *)
                echo "Invalid choice '$1'. Please use 1 or 2."
                echo "Falling back to interactive mode..."
                ;;
        esac
    fi

    # Interactive mode (either no parameter or invalid parameter)
    if [[ -z "$settings" ]]; then
        select choice in "Development Migration" "Production Migration"; do
            case $REPLY in
                1)
                    settings=$FP_DEV_SETTINGS
                    break
                    ;;
                2)
                    settings=$FP_LOCAL_SETTINGS
                    break
                    ;;
                *)
                    echo "Invalid choice. Please enter 1 or 2."
                    ;;
            esac
        done
    fi

    # Run the migration with selected settings
    m migrate $settings
}
# runs a shell for FinancialPortfolio
fp_shell() {
    fpbedir

    local settings

    # Check if parameter was passed
    if [[ -n "$1" ]]; then
        case "$1" in
            1)
                settings=$FP_DEV_SETTINGS
                ;;
            2)
                settings=$FP_LOCAL_SETTINGS
                ;;
            *)
                echo "Invalid choice '$1'. Please use 1 or 2."
                echo "Falling back to interactive mode..."
                ;;
        esac
    fi

    # Interactive mode (either no parameter or invalid parameter)
    if [[ -z "$settings" ]]; then
        select choice in "Development Shell" "Production Shell"; do
            case $REPLY in
                1)
                    settings=$FP_DEV_SETTINGS
                    break
                    ;;
                2)
                    settings=$FP_LOCAL_SETTINGS
                    break
                    ;;
                *)
                    echo "Invalid choice. Please enter 1 or 2."
                    ;;
            esac
        done
    fi

    # Run the shell with selected settings
    m shell_plus $settings
}

fpstart() {
    fpdir
    echo "Starting Financial Portfolio..."

    # Check if production build exists
    if [[ ! -f ".next/BUILD_ID" ]]; then
        echo "⚠️  No production build found"
        echo -n "Run 'npm run build' now? (y/n): "
        read build_response

        if [[ "$build_response" =~ ^[Yy]$ ]]; then
            echo "Building production version..."
            npm run build

            if [[ $? -ne 0 ]]; then
                echo "❌ Build failed. Please fix errors and try again."
                return 1
            fi
            echo "✅ Build completed successfully"
        else
            echo "Proceeding without build (may fail)..."
        fi
    fi

    # Create temp files for output
    local stdout_log="/tmp/fp_start_stdout.log"
    local stderr_log="/tmp/fp_start_stderr.log"

    # Clean up old logs
    rm -f "$stdout_log" "$stderr_log"

    # Start npm and capture output
    npm start > "$stdout_log" 2> "$stderr_log" &
    NPM_PID=$!
    
    # Monitor for startup (check every second for 10 seconds)
    local startup_timeout=10
    local count=0
    
    while [ $count -lt $startup_timeout ]; do
        sleep 1
        count=$((count + 1))
        
        # Check if process exited
        if ! kill -0 $NPM_PID 2>/dev/null; then
            echo "❌ npm start failed - process exited"
            
            # Show stderr first (usually has the main error)
            if [ -s "$stderr_log" ]; then
                echo "\n🔍 Error details:"
                tail -10 "$stderr_log"
            fi
            
            # Show relevant stdout if stderr is empty
            if [ ! -s "$stderr_log" ] && [ -s "$stdout_log" ]; then
                echo "\n🔍 Output details:"
                tail -10 "$stdout_log"
            fi
            
            # Check for specific error patterns and provide suggestions
            if grep -q "Could not find a production build" "$stdout_log" "$stderr_log" 2>/dev/null; then
                echo "\n💡 Suggestion: Run 'npm run build' to create production build files"
            elif grep -q "EADDRINUSE" "$stdout_log" "$stderr_log" 2>/dev/null; then
                echo "\n💡 Suggestion: Port is already in use. Kill existing processes or use a different port"
            elif grep -q "Module not found\|Cannot resolve module" "$stdout_log" "$stderr_log" 2>/dev/null; then
                echo "\n💡 Suggestion: Run 'npm install' to install missing dependencies"
            fi
            
            # Clean up
            rm -f "$stdout_log" "$stderr_log"
            return 1
        fi
        
        # Check if frontend is responding
        if curl -s http://localhost:3000 > /dev/null 2>&1; then
            echo "✅ Frontend and backend started successfully"
            open "http://localhost:3000"
            break
        fi
    done
    
    # If we timed out without success
    if [ $count -eq $startup_timeout ]; then
        echo "❌ Frontend not responding on port 3000 after ${startup_timeout}s"
        echo "Stopping npm process..."
        kill $NPM_PID 2>/dev/null
        
        # Show recent output for debugging
        if [ -s "$stderr_log" ]; then
            echo "\n🔍 Recent stderr output:"
            tail -5 "$stderr_log"
        fi
        if [ -s "$stdout_log" ]; then
            echo "\n🔍 Recent stdout output:"
            tail -5 "$stdout_log"
        fi
        
        rm -f "$stdout_log" "$stderr_log"
        return 1
    fi
    
    # Clean up temp files and wait for npm process to finish
    rm -f "$stdout_log" "$stderr_log"
    wait $NPM_PID
}

fpdev() {
    fpdir
    echo "Starting Financial Portfolio in dev mode..."
    
    # Start npm dev in background
    code . &&
    npm run dev &
    
    # Wait a moment for dev server to start
    sleep 3
    
    # Open browser to dev server
    echo "Opening http://localhost:3000 in browser..."
    open "http://localhost:3000"
}

# Main fp command - interactive menu for start/dev
fp() {
    # Check if parameter was passed
    if [[ -n "$1" ]]; then
        case "$1" in
            1)
                fpstart
                return
                ;;
            2)
                fpdev
                return
                ;;
            *)
                echo "Invalid choice '$1'. Please use 1 or 2."
                echo "Falling back to interactive mode..."
                ;;
        esac
    fi

    # Interactive mode (either no parameter or invalid parameter)
    select choice in "Start (Production)" "Dev (Development)"; do
        case $REPLY in
            1)
                fpstart
                break
                ;;
            2)
                fpdev
                break
                ;;
            *)
                echo "Invalid choice. Please enter 1 or 2."
                ;;
        esac
    done
}