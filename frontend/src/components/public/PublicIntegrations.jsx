import { useEffect } from "react";
import { useLocation } from "react-router-dom";

function loadScript({ id, src, text }) {
  if (id && document.getElementById(id)) return;
  const script = document.createElement("script");
  if (id) script.id = id;
  script.async = true;
  if (src) script.src = src;
  if (text) script.textContent = text;
  (document.head || document.body).appendChild(script);
}

export default function PublicIntegrations() {
  const { pathname, search } = useLocation();
  useEffect(() => {
    window.dataLayer = window.dataLayer || [];
    window.gtag =
      window.gtag ||
      function gtag() {
        window.dataLayer.push(arguments);
      };

    loadScript({
      id: "google-analytics",
      src: "https://www.googletagmanager.com/gtag/js?id=G-Y01GL54JL1",
    });
    window.gtag("js", new Date());
    window.gtag("config", "G-Y01GL54JL1");

    loadScript({
      id: "google-tag-manager",
      text: `(function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({"gtm.start":new Date().getTime(),event:"gtm.js"});var f=d.getElementsByTagName(s)[0],j=d.createElement(s),dl=l!="dataLayer"?"&l="+l:"";j.async=true;j.src="https://www.googletagmanager.com/gtm.js?id="+i+dl;f.parentNode.insertBefore(j,f);})(window,document,"script","dataLayer","GTM-NGN44JX");`,
    });

    loadScript({
      id: "addthis",
      src: "https://s7.addthis.com/js/300/addthis_widget.js#pubid=ra-548687bf733201f0",
    });

    loadScript({
      id: "facebook-sdk",
      src: "https://connect.facebook.net/en_GB/sdk.js#xfbml=1&version=v2.12",
    });

    loadScript({
      id: "getemails",
      text: `!function(){var geq=window.geq=window.geq||[];if(geq.initialize)return;if(geq.invoked)return;geq.invoked=true;geq.methods=["page","suppress","trackOrder"];geq.factory=function(method){return function(){var args=Array.prototype.slice.call(arguments);args.unshift(method);geq.push(args);return geq}};for(var i=0;i<geq.methods.length;i++){var key=geq.methods[i];geq[key]=geq.factory(key)}geq.load=function(key){var script=document.createElement("script");script.type="text/javascript";script.async=true;script.src="https://s3-us-west-2.amazonaws.com/storejs/a/"+key+"/ge.js";var first=document.getElementsByTagName("script")[0];first.parentNode.insertBefore(script,first)};geq.SNIPPET_VERSION="1.3.9";geq.load("WN2HKVQ")}();`,
    });
    if (window.geq?.page) window.geq.page();

    window.adroll_adv_id = "RPQEDNQAY5CT3EDBLNO2YD";
    window.adroll_pix_id = "7O4456HECFE57G444DCVE4";
    loadScript({
      id: "adroll",
      text: `(function(){var _onload=function(){if(document.readyState&&!/loaded|complete/.test(document.readyState)){setTimeout(_onload,10);return}if(!window.__adroll_loaded){window.__adroll_loaded=true;setTimeout(_onload,50);return}var scr=document.createElement("script");var host=(("https:"==document.location.protocol)?"https://s.adroll.com":"http://a.adroll.com");scr.async=true;scr.type="text/javascript";scr.src=host+"/j/roundtrip.js";((document.getElementsByTagName("head")||[null])[0]||document.getElementsByTagName("script")[0].parentNode).appendChild(scr)};if(window.addEventListener)window.addEventListener("load",_onload,false);else window.attachEvent("onload",_onload)}());`,
    });

    loadScript({
      id: "call-tracking",
      src: "/js/swap.js",
    });
  }, []);

  useEffect(() => {
    const canonical =
      document.querySelector('link[rel="canonical"]') ||
      document.createElement("link");
    canonical.setAttribute("rel", "canonical");
    if (!canonical.parentNode) document.head.appendChild(canonical);

    canonical.setAttribute(
      "href",
      `${window.location.origin}${pathname}${search}`,
    );
  }, [pathname, search]);

  return null;
}
