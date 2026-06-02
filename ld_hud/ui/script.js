$(document).ready(function(){
    window.addEventListener('message', function(event) {
        if(event.data.action == 'healthUpdate') {
            $('#healthBar').css('width', event.data.zivoty+'%');
            $('#armorBar').css('width', event.data.armor+'%');
        }

        if (event.data.action == 'carUpdate') {
            $('.cstats').fadeIn();
            $('#fuelBar').css('width', event.data.fuel+'%');
            $('#speed').text(event.data.speed);
        }
        else if (event.data.action == 'hideCar') {
            $('.cstats').fadeOut();
        }

        if (event.data.action == 'pauseMenuActive') {
            $('.cstats').fadeOut();
            $('.pstats').fadeOut();
        }
        else if (event.data.action == 'pauseMenuClose') {
            $('.cstats').fadeIn();
            $('.pstats').fadeIn();
        }
    });
});
