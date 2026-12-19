package Hotel
{
   import FGKit.AppStates.StateManager;
   import FGKit.Application;
   import FGKit.CrossFader;
   import FGKit.MainTimer;
   import FGKit.MainWindow;
   import FGKit.Tracker.Tracker;
   import FGKit.World.EntityTemplatesManager;
   import Hotel.AppStates.GamesFreeSplashState;
   import Hotel.AppStates.LevelState;
   import Hotel.AppStates.MainMenuState;
   import Hotel.AppStates.StartupState;
   import HotelCommon.RegisterClasses;
   import HotelCommon.Resources;
   import flash.xml.XMLDocument;
   
   public class Application extends FGKit.Application
   {
      
      public static const Templates_xml:Class;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_ || _loc2_)
      {
         Templates_xml = Application_Templates_xml;
      }
      
      private var m_stateManager:StateManager;
      
      private var m_crossFader:CrossFader;
      
      public function Application(param1:FGKit.MainWindow)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            super(param1);
         }
      }
      
      public static function Instance() : Hotel.Application
      {
         return FGKit.Application.Instance() as Hotel.Application;
      }
      
      override public function Initialize() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            super.Initialize();
            while(true)
            {
               if(_loc2_ || Boolean(this))
               {
                  RegisterClasses.Do();
                  if(_loc3_ && Boolean(_loc3_))
                  {
                     break;
                  }
               }
               Resources.Register();
               if(!_loc3_)
               {
                  this.m_crossFader = new CrossFader(4278190080);
               }
               break;
            }
         }
         var _loc1_:XMLDocument = new XMLDocument(Templates_xml.data.toXMLString());
         EntityTemplatesManager.Instance().Load(_loc1_);
         loop1:
         while(true)
         {
            while(true)
            {
               if(!_loc3_)
               {
                  this.m_stateManager = new StateManager();
                  if(!_loc2_)
                  {
                     break loop1;
                  }
                  §§push(this.m_stateManager);
                  if(_loc3_)
                  {
                     break;
                  }
                  §§pop().AddState("mainmenu",new MainMenuState());
                  if(_loc3_)
                  {
                     break loop1;
                  }
               }
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_stateManager);
                     if(!_loc3_)
                     {
                        §§pop().AddState("level",new LevelState());
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           break loop1;
                        }
                        §§goto(addr0111);
                     }
                     §§goto(addr014e);
                  }
                  §§goto(addr0151);
               }
               §§goto(addr015d);
            }
            §§pop().AddState("splash",new GamesFreeSplashState());
            if(!_loc3_)
            {
               MainTimer.Instance().UseFixedDt(true);
               §§goto(addr014e);
               §§push(this.m_stateManager);
            }
            §§goto(addr0156);
         }
         §§push(this.m_stateManager);
         if(!(_loc3_ && _loc2_))
         {
            while(true)
            {
               §§push("startup");
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§pop().AddState(§§pop(),new StartupState());
                  if(!(_loc2_ || Boolean(_loc3_)))
                  {
                     break;
                  }
                  §§push(this.m_stateManager);
                  if(!(_loc3_ && _loc2_))
                  {
                     break loop2;
                  }
                  §§push("startup");
               }
               addr0151:
               §§pop().SetCurrentState(§§pop(),null);
               addr0156:
               Tracker.Play();
               break;
            }
            addr015d:
            return;
         }
         break loop2;
      }
      
      public function GetStateManager() : StateManager
      {
         return this.m_stateManager;
      }
      
      override public function GetAppName() : String
      {
         return "Hotel";
      }
      
      override public function GetAppVersion() : String
      {
         return "1.0";
      }
   }
}

