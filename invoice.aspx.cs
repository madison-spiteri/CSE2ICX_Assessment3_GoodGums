using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class invoice : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if(!Page.IsPostBack)
        {
            Session["purchaseCollection"] = new PurchaseCollection();
        }

    }

    protected void btnInvSubmit_Click(object sender, EventArgs e)
    {

        string url;
        url = "print.aspx?name=" + txtFullName.Text
            + "&itemname=" + txtItem1.Text
            + "&itemname2=" + txtItem2.Text
            + "&itemname3=" + txtItem3.Text
            + "&quantity=" + txtQuantity1.Text
            + "&quantity2=" + txtQuantity2.Text
            + "&quantity3=" + txtQuantity3.Text
            + "&unitprice=" + txtUnitPrice1.Text
            + "&unitprice2=" + txtUnitPrice2.Text
            + "&unitprice3=" + txtUnitPrice3.Text;

        Response.Redirect(url);
    }
}