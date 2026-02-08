using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Globalization;

public partial class print : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        //QueryString to pass values from URL in invoice.aspx

        invCusName.Text += Request.QueryString["name"]; 
        invItem1.Text = Request.QueryString["itemname"];
        invItem2.Text = Request.QueryString["itemname2"];
        invItem3.Text = Request.QueryString["itemname3"];
        invQuantity1.Text = Request.QueryString["quantity"];
        invQuantity2.Text = Request.QueryString["quantity2"];
        invQuantity3.Text = Request.QueryString["quantity3"];
        invUnitPrice1.Text = Request.QueryString["unitprice"];
        invUnitPrice2.Text = Request.QueryString["unitprice2"];
        invUnitPrice3.Text = Request.QueryString["unitprice3"];

        //assign current date to DateTime variable
        DateTime dateTime = System.DateTime.Now;

        //get current date and assign to invoice date
        invDate.Text += dateTime.ToString("dd/M/yyyy");
        //get date 2 weeks from current date and assign to due date
        invDueDate.Text += dateTime.AddDays(14).ToString("dd/M/yyyy");


        //call calculateInvoice method which also calls calculateGST method to calculate invoice
        calculateInvoice();
    }


    //method to calculate the invoice subtotal from values entered
    protected void calculateInvoice()
    {
        int quantity1;
        int quantity2;
        int quantity3;
        
        //assign variables with text values in print.aspx
        if (invQuantity1.Text == "")
        {
            quantity1 = 0;
            invQuantity1.Text = "0";
        }
        else
        {
            quantity1 = Int32.Parse(invQuantity1.Text);
        }
        if (invQuantity2.Text == "")
        {
            quantity2 = 0;
            invQuantity2.Text = "0";
        }
        else
        {
            quantity2 = Int32.Parse(invQuantity2.Text);
        }
        if (invQuantity3.Text == "")
        {
            quantity3 = 0;
            invQuantity3.Text = "0";
        }
        else
        {
            quantity3 = Int32.Parse(invQuantity3.Text);
        }

        //assign unit price variables with text values in print.aspx
        double unitPrice1;
        double unitPrice2;
        double unitPrice3;

        if (invUnitPrice1.Text == "")
        {
            unitPrice1 = 0;
        }
        else
        {
            unitPrice1 = Double.Parse(invUnitPrice1.Text);
        }
        if (invUnitPrice2.Text == "")
        {
            unitPrice2 = 0;
        }
        else
        {
           unitPrice2 = Double.Parse(invUnitPrice2.Text);
        }
        if(invUnitPrice3.Text=="")
        {
            unitPrice3 = 0;
        }
        else
        {
           unitPrice3 = Double.Parse(invUnitPrice3.Text);
        }


        //calculate subtotals
        double subTotal1 = quantity1 * unitPrice1;
        double subTotal2 = quantity2 * unitPrice2;
        double subTotal3 = quantity3 * unitPrice3;

        //convert unit price labels to currency
        invUnitPrice1.Text = unitPrice1.ToString("C2", CultureInfo.CurrentCulture);
        invUnitPrice2.Text = unitPrice2.ToString("C2", CultureInfo.CurrentCulture);
        invUnitPrice3.Text = unitPrice3.ToString("C2", CultureInfo.CurrentCulture);

        //assign subtotal labels from calculatd subtotals
        //convert to currency format
        invSubtotal1.Text = subTotal1.ToString("C2", CultureInfo.CurrentCulture);
        invSubtotal2.Text = subTotal2.ToString("C2", CultureInfo.CurrentCulture);
        invSubtotal3.Text = subTotal3.ToString("C2", CultureInfo.CurrentCulture);

        //calculate subtotal
        double exTotal = subTotal1 + subTotal2 + subTotal3;
        invExTotal.Text = exTotal.ToString("C2", CultureInfo.CurrentCulture);

        //new instance of method object to access calculateGST method
        Methods method = new Methods();
        //call calculateGST method for subtotal to calculate inclusive total, convert result to currency
        invTotal.Text += method.calculateGST(exTotal).ToString("C2", CultureInfo.CurrentCulture);
    }

}