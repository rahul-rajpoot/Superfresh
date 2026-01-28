<%@ Control Language="C#" AutoEventWireup="true" CodeFile="JqueryReferences.ascx.cs"
    Inherits="UserControls_JqueryReferences" %>
    <link href="<%=ResolveUrl("../SP/css/dynamic.css") %>" rel="stylesheet" type="text/css" />
<link href="<%=ResolveUrl("../SP/style/main.css") %>" rel="stylesheet" type="text/css" />
<link href="<%=ResolveUrl("../SP/style/form.css") %>" rel="stylesheet" type="text/css" />
<link href="<%=ResolveUrl("../SP/css/form.css") %>" rel="stylesheet" type="text/css" />
<link href="<%=ResolveUrl("../SP/greybox/gb_styles.css") %>" rel="stylesheet" type="text/css" />
<link href="<%=ResolveUrl("../SP/media/css/demo_page.css") %>" rel="stylesheet" type="text/css" />
<link href="<%=ResolveUrl("../SP/media/css/demo_table_jui.css") %>" rel="stylesheet"
    type="text/css" />
<link href="<%=ResolveUrl("../SP/sdmenu/sdmenu.css") %>" rel="stylesheet" type="text/css" />
<link href="<%=ResolveUrl("../SP/media/themes/base/jquery-ui.css") %>" rel="stylesheet" type="text/css" />
<link href="<%=ResolveUrl("../SP/Style/loadingbox.css") %>" rel="stylesheet" type="text/css" />
<link href="<%=ResolveUrl("../SP/style/PopupModal.css") %>" rel="stylesheet" type="text/css" />

<script type="text/javascript">
    var GB_ROOT_DIR = '<%= ResolveUrl("~/greybox/") %>';
</script>

<script src="<%=ResolveUrl("../SP/Greybox/AJS.js") %>" type="text/javascript"></script>

<script src="<%=ResolveUrl("../SP/greybox/AJS_fx.js") %>" type="text/javascript"></script>

<script src="<%=ResolveUrl("../SP/greybox/gb_scripts.js") %>" type="text/javascript"></script>

<script src="<%=ResolveUrl("../SP/Js/jquery-1.5.1.min.js") %>" type="text/javascript"></script>

<script src="<%=ResolveUrl("../SP/JS/layout.js") %>" type="text/javascript"></script>

<script src="<%=ResolveUrl("../SP/Js/PopUpModal.js") %>" type="text/javascript"></script>

<script src="<%=ResolveUrl("../SP/media/js/jquery.dataTables.js") %>" type="text/javascript"></script>

<script src="<%=ResolveUrl("../SP/JS/progress.js") %>" type="text/javascript"></script>

<script src="<%=ResolveUrl("../SP/sdmenu/sdmenu.js") %>" type="text/javascript"></script>



<script src="<%=ResolveUrl("../SP/JS/jquery.ui.datepicker.js") %>" type="text/javascript"></script>

 <link rel="shortcut icon" type="image/ico" href="<%=ResolveUrl("~/images/favicon.ico") %> " />

<script type="text/javascript">
    //---------- Added By Deepak Shukla for Instructions.---------------
    $(document).ready(function() {
        $(".topMenuAction").click(function() {
            if ($("#openCloseIdentifier").is(":hidden")) {
                $("#slider").animate({
                    marginTop: "-100px"
                }, 500);
                $("#topMenuImage").html('<img src="../images/open.png" alt="open" />');
                $("#openCloseIdentifier").show();
            } else {
                $("#slider").animate({
                    marginTop: "0px"
                }, 500);
                $("#topMenuImage").html('<img src="../images/close.png" alt="close" />');
                $("#openCloseIdentifier").hide();
            }
        });

        // if user clicked on button, the overlay layer or the dialogbox, close the dialog	
        $('a.btn-ok, #dialog-overlay, #dialog-box').click(function() {
            $('#dialog-overlay, #dialog-box').hide();
            return false;
        });
    });
    //-----------------------END BLOCK--------------------------------------

    //---------For Gray Box refress set true(Rupesh 28-07-11)---
    GB_myShow = function(caption, url, height, width, is_reload_on_close) {
        var options = {
            caption: caption,
            height: height || 500,
            width: width || 500,
            center_win: true,
            fullscreen: false,
            overlay_click_close: true,
            show_loading: true,
            reload_on_close: is_reload_on_close || false
        }
        var win = new GB_Window(options);
        return win.show(url);
    } 
        
</script>

