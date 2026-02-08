using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Globalization;

public partial class stocktake : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {


        }
    }

    //method to calculate reorder quantities and price based on set reorder level
    protected void btnCalculate_Click(object sender, EventArgs e)
    {
        calculate();
    }

    //method to decrement reorder level
    protected void btnPrevReorderNo_Click(object sender, EventArgs e)
    {
        if (txtReorderLevel.Text != "0")
        {
            int counter;
            if (ViewState["ReorderLevel"] != null)
            {
                counter = Convert.ToInt32(ViewState["ReorderLevel"]);
            }
            else
            {
                counter = 10;
            }
            counter--;
            ViewState["ReorderLevel"] = counter;
            txtReorderLevel.Text = counter.ToString();

            if (stockTotal.Text != "")
            {
                calculate();
            }
        }


    }

    //method to increment reorder level
    protected void btnNextReorderNo_Click(object sender, EventArgs e)
    {
        if (txtReorderLevel.Text != "100")
        {
            int counter;
            if (ViewState["ReorderLevel"] != null)
            {
                counter = Convert.ToInt32(ViewState["ReorderLevel"]);
            }
            else
            {
                counter = 10;
            }
            counter++;
            ViewState["ReorderLevel"] = counter;
            txtReorderLevel.Text = counter.ToString();

            if (stockTotal.Text != "")
            {
                calculate();
            }
        }

    }

    protected void calculate()
    {
        //assign unit prices to doubles

        double unitPrice1;
        double unitPrice2;
        double unitPrice3;

        if (txtStockUnitPrice.Text == "")
        {
            unitPrice1 = 0.0;
        }
        else
        {
            unitPrice1 = double.Parse(txtStockUnitPrice.Text);
        }
        if (txtStockUnitPrice2.Text == "")
        {
            unitPrice2 = 0.0;
        }
        else
        {
            unitPrice2 = double.Parse(txtStockUnitPrice2.Text);
        }
        if (txtStockUnitPrice3.Text == "")
        {
            unitPrice3 = 0.0;
        }
        else
        {
            unitPrice3 = double.Parse(txtStockUnitPrice3.Text);
        }

        //assign stock quantities to integers
        int qty1=0, qty2=0, qty3=0;


        if (txtStockQty.Text != "")
        {
            qty1 = Int32.Parse(txtStockQty.Text);
        }

        if (txtStockQty2.Text != "")
        {
            qty2 = Int32.Parse(txtStockQty2.Text);
        }

        if(txtStockQty3.Text != "")
        {
            qty3 = Int32.Parse(txtStockQty3.Text);

        }

        //assign set reorder level to an integer
        int reorderLvl = Int32.Parse(txtReorderLevel.Text);

            //calculate reorder quantities by subtracting stock quantities from reorder level
            int reorder1 = reorderLvl - qty1;
            int reorder2 = reorderLvl - qty2;
            int reorder3 = reorderLvl - qty3;
            
            //if difference between reorder level and quantities is 0 or less, set reorder levels to 0 as 
            //we don't need to reorder and don't want to see negative amounts
            if(reorderLvl - qty1 <= 0)
            {
                reorder1 = 0;
            }
            if(reorderLvl - qty2 <= 0)
            {
                reorder2 = 0;
            }
            if (reorderLvl - qty3 <= 0)
            {
                reorder3 = 0;
                
            }

            if(txtStockQty.Text == "")
            {
                reorder1 = 0;

            }
            if (txtStockQty2.Text == "")
            {
                reorder2 = 0;
            }
            if(txtStockQty3.Text == "")
            {
                reorder3 = 0;
            }


            //assign reorder quantities to reorder labels
            txtReorder.Text = reorder1.ToString();
            txtReorder2.Text = reorder2.ToString();
            txtReorder3.Text = reorder3.ToString();

            //calculate subtotals
            double subTotal = unitPrice1 * reorder1;
            double subTotal2 = unitPrice2 * reorder2;
            double subTotal3 = unitPrice3 * reorder3;

            //assign subtotal labels with subtotal calculations, convert them to currency
            txtSubtotal.Text = subTotal.ToString("C2", CultureInfo.CurrentCulture);
            txtSubtotal2.Text = subTotal2.ToString("C2", CultureInfo.CurrentCulture);
            txtSubtotal3.Text = subTotal3.ToString("C2", CultureInfo.CurrentCulture);

            double exTotal = subTotal + subTotal2 + subTotal3;
            stockExTotal.Text = exTotal.ToString("C2", CultureInfo.CurrentCulture);

            //new instance of method object to access calculateGST method
            Methods method = new Methods();
            //call calculateGST method for subtotal to calculate inclusive total, convert result to currency
            stockTotal.Text = method.calculateGST(exTotal).ToString("C2", CultureInfo.CurrentCulture);

        
    }
}