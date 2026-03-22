namespace WebApp
{
    using System.ComponentModel.DataAnnotations.Schema;
    public partial class Donacione
    {
        [NotMapped]
        public DonationStatus StatusEnum
        {
            get { return (DonationStatus)this.Status; }
            set { this.Status = (int)value; }
        }
    }
}