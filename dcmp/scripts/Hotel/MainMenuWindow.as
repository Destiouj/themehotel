package Hotel
{
   import FGKit.Tracker.Tracker;
   import Hotel.Objects.Main_Menu;
   import HotelCommon.GUI.NewHotelNameWindow;
   import HotelCommon.GUI.Window;
   import HotelCommon.Music;
   import HotelCommon.Sounds;
   import HotelCommon.SponsorLink;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class MainMenuWindow extends Window
   {
      
      private var m_gui:Main_Menu;
      
      public function MainMenuWindow()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override protected function CreateControls() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         this.m_gui = new Main_Menu();
         m_container.addChild(this.m_gui);
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc1_)
               {
                  SponsorLink.Attach(this.m_gui.sponsorBtn);
                  if(_loc2_)
                  {
                     break;
                  }
                  SponsorLink.Attach(this.m_gui.more_games);
                  this.m_gui.new_game.addEventListener(MouseEvent.CLICK,this.OnNewGameClicked,false,0,true);
                  §§push(this.m_gui);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop().load_game.addEventListener(MouseEvent.CLICK,this.OnLoadGameClicked,false,0,true);
                     while(true)
                     {
                        §§push(this.m_gui);
                        if(!(_loc2_ && Boolean(_loc2_)))
                        {
                           §§pop().credits.addEventListener(MouseEvent.CLICK,this.OnCreditsClicked,false,0,true);
                           §§push(this.m_gui);
                           if(!(_loc1_ || Boolean(this)))
                           {
                              break;
                           }
                        }
                        §§pop().music_on.visible = Music.Instance().IsEnabled();
                        §§push(this.m_gui);
                        if(_loc1_ || Boolean(this))
                        {
                           break;
                        }
                        break loop0;
                     }
                  }
                  §§pop().music_off.visible = !Music.Instance().IsEnabled();
               }
               §§push(this.m_gui);
               if(!_loc2_)
               {
                  §§pop().sound_on.visible = Sounds.IsEnabled();
                  if(_loc1_)
                  {
                     this.m_gui.sound_off.visible = !Sounds.IsEnabled();
                     if(_loc2_)
                     {
                        break;
                     }
                     §§push(this.m_gui);
                     if(_loc1_ || Boolean(this))
                     {
                        §§pop().music_on.addEventListener(MouseEvent.CLICK,this.OnMusicToggle,false,0,true);
                        if(_loc1_)
                        {
                           §§push(this.m_gui);
                           break loop0;
                        }
                        §§goto(addr0165);
                     }
                     §§goto(addr0169);
                  }
                  §§goto(addr0180);
               }
               §§goto(addr018e);
            }
            return;
         }
         §§pop().music_off.addEventListener(MouseEvent.CLICK,this.OnMusicToggle,false,0,true);
         if(_loc1_)
         {
            addr0169:
            this.m_gui.sound_on.addEventListener(MouseEvent.CLICK,this.OnSoundToggle,false,0,true);
            addr0165:
            if(!_loc2_)
            {
               addr018e:
               this.m_gui.sound_off.addEventListener(MouseEvent.CLICK,this.OnSoundToggle,false,0,true);
               addr0180:
            }
         }
         break loop1;
      }
      
      private function OnNewGameClicked(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_ || _loc2_)
            {
               Tracker.Message("NewGame clicked");
               if(_loc3_ && _loc2_)
               {
                  break;
               }
            }
            PushDialog(new NewHotelNameWindow());
            break;
         }
      }
      
      private function OnLoadGameClicked(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               Tracker.Message("LoadGame clicked");
               if(_loc2_)
               {
                  break;
               }
               if(m_dialog != null)
               {
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     PopDialog(m_dialog);
                     if(_loc2_)
                     {
                        break;
                     }
                  }
               }
            }
            PushDialog(new LoadWindow());
            break;
         }
      }
      
      private function OnCreditsClicked(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(_loc3_)
            {
               Tracker.Message("Credits clicked");
               while(true)
               {
                  if(!_loc2_)
                  {
                     if(m_dialog == null)
                     {
                        break;
                     }
                     if(_loc2_)
                     {
                        break;
                     }
                  }
                  PopDialog(m_dialog);
                  if(_loc3_ || _loc3_)
                  {
                     break;
                  }
                  break loop0;
               }
            }
            PushDialog(new CreditsWindow());
            break;
         }
      }
      
      private function OnMusicToggle(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(param1))
         {
            Music.Instance().Toggle();
            loop0:
            while(true)
            {
               while(true)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     §§push(this.m_gui);
                     if(_loc2_ && _loc2_)
                     {
                        break;
                     }
                     §§pop().music_on.visible = Music.Instance().IsEnabled();
                     if(!(_loc3_ || _loc2_))
                     {
                        break loop0;
                     }
                  }
                  §§push(this.m_gui);
                  break;
               }
               §§pop().music_off.visible = !Music.Instance().IsEnabled();
               if(_loc3_)
               {
                  Tracker.Message("Music enabled=" + Music.Instance().IsEnabled());
               }
               break;
            }
         }
         break loop0;
      }
      
      private function OnSoundToggle(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            Sounds.Toggle();
            if(_loc2_)
            {
               while(true)
               {
                  §§push(this.m_gui);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§pop().sound_on.visible = Sounds.IsEnabled();
                     if(!_loc2_)
                     {
                        break;
                     }
                     §§push(this.m_gui);
                  }
                  §§pop().sound_off.visible = !Sounds.IsEnabled();
                  if(!(_loc3_ && Boolean(this)))
                  {
                     break;
                  }
               }
               Tracker.Message("Sounds enabled=" + Sounds.IsEnabled());
            }
         }
      }
      
      override protected function DestroyControls() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            this.m_gui.parent.removeChild(this.m_gui);
         }
      }
   }
}

