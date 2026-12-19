package Hotel
{
   import FGKit.Preloader;
   import Hotel.Objects.Preloader;
   import HotelCommon.SponsorLink;
   import flash.display.DisplayObject;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.system.Security;
   import flash.utils.getDefinitionByName;
   
   public class Preloader extends FGKit.Preloader
   {
      
      public static const Cursor_png:Class;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!(_loc2_ && Boolean(Hotel.Preloader)))
      {
         Cursor_png = Preloader_Cursor_png;
      }
      
      private var m_gui:Hotel.Objects.Preloader;
      
      public function Preloader()
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc1_:URLVariables = null;
         var _loc2_:URLRequest = null;
         var _loc3_:URLLoader = null;
         super();
         if(_loc5_)
         {
            if(loaderInfo.url.substring(0,4) != "file")
            {
               Security.allowDomain("*");
               Security.loadPolicyFile("http://track.g-bot.net/crossdomain.xml");
               _loc1_ = new URLVariables();
               while(true)
               {
                  if(_loc5_)
                  {
                     _loc1_.id = "themehotel";
                     if(!_loc5_)
                     {
                        break;
                     }
                  }
                  _loc1_.ui = loaderInfo.url;
                  break;
               }
               _loc2_ = new URLRequest("http://track.g-bot.net/track.php");
               if(_loc5_ || Boolean(this))
               {
                  _loc2_.method = "POST";
                  if(_loc5_)
                  {
                     _loc2_.data = _loc1_;
                  }
               }
               _loc3_ = new URLLoader();
               if(!_loc4_)
               {
                  _loc3_.load(_loc2_);
               }
            }
            this.m_gui = new Hotel.Objects.Preloader();
         }
         this.m_gui.loading_bar.bar.width = 0;
         if(_loc5_ || Boolean(_loc3_))
         {
            SponsorLink.Attach(this.m_gui.sponsor_logo);
            addChild(this.m_gui);
         }
      }
      
      override protected function OnProgressChanged() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            this.m_gui.loading_bar.bar.width = GetProgress() * 360;
         }
      }
      
      override protected function OnLoadComplete() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc1_))
         {
            this.Startup();
         }
      }
      
      private function Startup() : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            removeChild(this.m_gui);
         }
         var _loc1_:Class = getDefinitionByName("Hotel.MainWindow") as Class;
         if(!(_loc2_ && _loc3_))
         {
            addChild(new _loc1_() as DisplayObject);
         }
      }
   }
}

