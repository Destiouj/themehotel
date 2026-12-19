package Hotel.AppStates
{
   import FGKit.AppStates.AppState;
   import FGKit.MainWindow;
   import FGKit.Utils;
   import Hotel.Application;
   import Hotel.Objects.Splash;
   import HotelCommon.Sounds;
   import HotelCommon.SponsorLink;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.media.SoundTransform;
   
   public class GamesFreeSplashState extends AppState
   {
      
      private var m_gui:Splash;
      
      public function GamesFreeSplashState()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function OnEnter(param1:Object) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            this.m_gui = new Splash();
         }
         var _loc2_:MainWindow = Application.Instance().GetMainWindow();
         _loc2_.addChild(this.m_gui);
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(!_loc4_)
               {
                  while(true)
                  {
                     §§push(this.m_gui);
                     if(!(_loc4_ && _loc3_))
                     {
                        §§pop().buttonMode = true;
                        §§push(this.m_gui);
                        if(_loc4_ && Boolean(_loc2_))
                        {
                           break loop0;
                        }
                        §§push(24.05);
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           §§pop().x = §§pop();
                           if(_loc4_ && Boolean(this))
                           {
                              break;
                           }
                           §§push(this.m_gui);
                           if(!(_loc3_ || Boolean(param1)))
                           {
                              break loop0;
                           }
                           §§push(13.65);
                        }
                        §§pop().y = §§pop();
                        §§push(this.m_gui);
                        if(!(_loc3_ || Boolean(_loc2_)))
                        {
                           break loop1;
                        }
                     }
                     §§pop().addEventListener(Event.ENTER_FRAME,this.OnEnterFrame,false,0,true);
                     break;
                  }
               }
               SponsorLink.Attach(this.m_gui);
               while(true)
               {
                  if(_loc3_)
                  {
                     if(Sounds.IsEnabled())
                     {
                        §§push(this.m_gui);
                        break loop1;
                     }
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        §§push(this.m_gui);
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           break loop0;
                        }
                        break loop1;
                     }
                  }
                  §§goto(addr0128);
               }
               §§goto(addr013c);
            }
            §§pop().soundTransform = new SoundTransform(2);
            §§goto(addr013c);
         }
         §§pop().soundTransform = new SoundTransform(0);
         if(!_loc4_)
         {
            addr0128:
         }
         addr013c:
      }
      
      private function OnEnterFrame(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc2_ || _loc2_)
            {
               while(true)
               {
                  §§push(this.m_gui);
                  if(!_loc3_)
                  {
                     if(§§pop().currentFrame < this.m_gui.totalFrames - 1)
                     {
                        break loop0;
                     }
                     if(!(_loc2_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                     §§push(this.m_gui);
                  }
                  §§pop().stop();
                  if(!(_loc3_ && Boolean(this)))
                  {
                     break;
                  }
                  break loop0;
               }
            }
            Application.Instance().GetStateManager().SetCurrentState("mainmenu",null);
            break;
         }
      }
      
      private function OnLogoClick(param1:Event) : void
      {
      }
      
      override public function OnLeave() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc1_)
               {
                  Utils.DeepStop(this.m_gui);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(this.m_gui);
                     if(!(_loc2_ || _loc2_))
                     {
                        break;
                     }
                     §§pop().removeEventListener(Event.ENTER_FRAME,this.OnEnterFrame);
                     if(_loc2_)
                     {
                        §§push(this.m_gui);
                        if(!(_loc2_ || _loc1_))
                        {
                           break;
                        }
                        §§pop().stage.removeEventListener(MouseEvent.CLICK,this.OnLogoClick);
                        if(!_loc2_)
                        {
                           break loop0;
                        }
                     }
                  }
               }
               §§push(this.m_gui);
               break;
            }
            §§pop().parent.removeChild(this.m_gui);
            if(!(_loc1_ && Boolean(this)))
            {
               this.m_gui = null;
            }
            break;
         }
      }
   }
}

