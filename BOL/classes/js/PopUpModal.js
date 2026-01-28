//Popup dialog
function popup(message) {

    // get the screen height and width  
    var maskHeight = $(document).height();
    var maskWidth = $(window).width();
    var h = $('#dialog-box').height();
    var w = $('#dialog-box').width();
    // calculate the values for center alignment
    var dialogTop = (maskHeight / 3) ;
    var dialogLeft = (maskWidth / 2) ;

    // assign values to the overlay and dialog box
    $('#dialog-overlay').css({ height: maskHeight, width: maskWidth }).show();
    $('#dialog-box').css({ top: dialogTop, left: dialogLeft }).show();

    // display the message
    $('#dialog-message').html(message);

}