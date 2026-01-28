/* twisted by MkZ...26th March 2014 */
var UINestable = function () {

   return {
        //main function to initiate the module
        init: function () {
			var updateOutput = function (e) {
				var list = e.length ? e : $(e.target),
					output = list.data('output');
				if (window.JSON) {
					output.val(window.JSON.stringify(list.nestable('serialize'), null, 4)); //));,
				} else {
					output.val('JSON browser support required for this demo.');
				}
			};

            // activate Nestable
			$('#nestable_list').nestable({
                group: 1
            })
                .on('change', updateOutput);

			// output initial serialised data
            updateOutput($('#nestable_list').data('output', $('#nestable_list_output')));
			
            $('#nestable_list_menu').on('click', function (e) {
                var target = $(e.target),
                    action = target.data('action');
                if (action === 'expand-all') {
                    $('.dd').nestable('expandAll');
                }
                if (action === 'collapse-all') {
                    $('.dd').nestable('collapseAll');
                }
            });

        }

    };

}();