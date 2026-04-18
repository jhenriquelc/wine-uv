function initialize-prefix() {
    if [ -z "$1" ]; then
        echo "Usage: initialize_prefix [WINEPREFIX_PATH]"
        exit 1
    fi

    local WINEPREFIX=$1
    local PYTHON_VERSION="3.14.3"

    # assemble constants
    local WINECMD="env UV_PROJECT_ENVIRONMENT=.wvenv WINEPREFIX=${WINEPREFIX} WINEARCH=win64 WINEDEBUG=-all wine"
    local PYTHON_INSTALLER_PATH="python-${PYTHON_VERSION}-amd64.exe"
    local PYTHON_INSTALLER_URL="https://www.python.org/ftp/python/${PYTHON_VERSION}/${PYTHON_INSTALLER_PATH}"

    # download python
    wget "${PYTHON_INSTALLER_URL}"

    # install python
    ${WINECMD} "${PYTHON_INSTALLER_PATH}" /passive Include_doc=0 PrependPath=1 Include_launcher=0
    rm -f "${PYTHON_INSTALLER_PATH}"

    # install uv
    ${WINECMD} pip install uv
}
