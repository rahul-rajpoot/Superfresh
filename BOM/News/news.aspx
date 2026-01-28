<%@ Page Language="C#" AutoEventWireup="true" CodeFile="news.aspx.cs" Inherits="Visitor_News_news" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>:: IdeaRewardsCard ::</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">

    <link rel="stylesheet" href="http://netdna.bootstrapcdn.com/bootstrap/3.1.0/css/bootstrap.min.css">
    <link rel="stylesheet" href="http://netdna.bootstrapcdn.com/bootstrap/3.1.0/css/bootstrap-theme.min.css">
    <link href="css/site.css" rel="stylesheet" type="text/css" />
    <link href="http://www.jqueryscript.net/css/jquerysctipttop.css" rel="stylesheet" type="text/css">
    <script src="http://ajax.googleapis.com/ajax/libs/jquery/1.11.0/jquery.min.js"></script>
    <script src="scripts/jquery.bootstrap.newsbox.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.css">
    <link href="../d_newcss/css/style.css" rel="stylesheet" />

    <link rel="stylesheet" href="css/css.css" />

</head>
<body>
    <form id="form1" runat="server">


   
        <div class="panel">


            <div class="card-header">

                <h4 class="card-title"><i class="fa fa-microphone"></i> Announcement</h4>


            </div>



            <div class="panel-body">

                <ul class="demo1">
                    <asp:PlaceHolder ID="PlaceHolder_newsli" runat="server"></asp:PlaceHolder>
                </ul>
            </div>
        </div>

        <%--<div class="panel-footer"> </div>--%>



        <script type="text/javascript">
            $(function () {
                $(".demo1").bootstrapNews({
                    newsPerPage: 5,
                    autoplay: false,
                    pauseOnHover: true,
                    direction: 'up',
                    newsTickerInterval: 4000,
                    onToDo: function () {
                        //console.log(this);
                    }
                });

                $(".demo2").bootstrapNews({
                    newsPerPage: 4,
                    autoplay: true,
                    pauseOnHover: true,
                    navigation: false,
                    direction: 'down',
                    newsTickerInterval: 2500,
                    onToDo: function () {
                        //console.log(this);
                    }
                });

                $("#demo3").bootstrapNews({
                    newsPerPage: 3,
                    autoplay: false,

                    onToDo: function () {
                        //console.log(this);
                    }
                });
            });
        </script>

    </form>
</body>
</html>
