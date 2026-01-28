
$(window).on("load", function(){

    //Get the context of the Chart canvas element we want to select
    var ctx = $("#line-multi-axis");

    var chartOptions = {
        responsive: true,
        maintainAspectRatio: false,
        hoverMode: 'label',
        stacked: false,
        title:{
            display:true,
            text:'Member Income'
        },
        scales: {
            xAxes: [{
                display: true,
                gridLines: {
                    offsetGridLines: false,
                    color: "#f3f3f3",
                    drawTicks: false,
                },
                scaleLabel: {
                    display: true,
                    // labelString: 'x axis'
                }
            }],
            yAxes: [{
                type: "linear", // only linear but allow scale type registration. This allows extensions to exist solely for log scale for instance
                display: true,
                gridLines: {
                    color: "#f3f3f3",
                    drawTicks: false,
                },
                position: "left",
                id: "y-axis-1",
            }, {
                type: "linear", // only linear but allow scale type registration. This allows extensions to exist solely for log scale for instance
                display: true,
                position: "right",
                id: "y-axis-2",

                // grid line settings
                gridLines: {
                    drawOnChartArea: false, // only want the grid lines for one axis to show up
                    color: "#f3f3f3",
                    drawTicks: false,
                },
            }],
        }
    };

   

    var config = {
        type: 'line',

        // Chart Options
        options: chartOptions,

        // Chart Data
        data : Data
    };

    // Create the chart
    var multiAxisChart = new Chart(ctx, config);
});