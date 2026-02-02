var pretiusJsObjectToCollection = (function () {

    function render(pThis) {
        var da = pThis;
        var objVar = da.action.attribute01;
        var isObj;
        var lshowSpinner = da.action.attribute04;

        // https://stackoverflow.com/a/18082175
        function evil(fn) {
            return new Function('return ' + fn)();
        }

        // spinner
        var spinner;
        if (lshowSpinner == 'Y') {
            try {
                spinner = apex.util.showSpinner(da.triggeringElement);
            } catch (error) {
                spinner = apex.util.showSpinner();
            }
        }

        function finalize(shouldStop) {
            if (spinner) spinner.remove();
            if (da.action.waitForResult) {
                apex.da.resume(da.resumeCallback, shouldStop === true);
            }
        }

        var objValue;
        var isObj = false;

        // Try to access the variable - this will fail if it's never declared
        try {
            objValue = evil(objVar);
            isObj = true;
        } catch (error) {
            console.log('Pretius Plugin: Object does not exist');
            finalize(false);
            return;
        }

        if (isObj) {
            var obJText;
            
            // If value is null or undefined, pass empty string
            if (objValue === null || objValue === undefined) {
                obJText = '';
            } else {
                try {
                    obJText = evil('JSON.stringify(' + objVar + ')');
                } catch (error) {
                    console.error("Pretius Plugin: JSON stringify error for variable: " + objVar, error);
                    finalize(false);
                    return;
                }
            }

            apex.server.plugin(
                da.action.ajaxIdentifier,
                {
                    p_clob_01: obJText
                },
                {
                    dataType: "json", // Expecting JSON
                    success: function (pData) {
                        finalize(false);
                    },
                    error: function (jqXHR, textStatus, errorThrown) {
                        console.error("Pretius Plugin: Load Error for variable: " + objVar, textStatus, errorThrown);
                        // pass true to Stop Execution on Error
                        finalize(true);
                    }
                }
            );
        }
    }

    // Public API
    return {
        render: render
    };

})();