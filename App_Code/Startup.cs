using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(ProiectSalarizare.Startup))]
namespace ProiectSalarizare
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}
