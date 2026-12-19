package HotelCommon.GUI
{
   import FGKit.AppStates.StateManager;
   import FGKit.Application;
   import FGKit.Tooltip;
   import FGKit.Tracker.Tracker;
   import FGKit.Utils;
   import Hotel.Objects.GUI;
   import Hotel.Objects.Left_Line;
   import Hotel.Objects.Right_Line;
   import Hotel.Objects.tooltip_01_cursor;
   import Hotel.Objects.tooltip_02_build;
   import Hotel.Objects.tooltip_03_staff;
   import Hotel.Objects.tooltip_04_stat;
   import Hotel.Objects.tooltip_05_hotel_stat;
   import Hotel.Objects.tooltip_06_delete;
   import Hotel.Objects.tooltip_07_money;
   import Hotel.Objects.tooltip_08_loan;
   import Hotel.Objects.tooltip_09_guests;
   import Hotel.Objects.tooltip_10_reputation;
   import Hotel.Objects.tooltip_11_stars;
   import Hotel.Objects.tooltip_12_exit;
   import Hotel.Objects.tooltip_13_save;
   import Hotel.Objects.tooltip_14_scale50;
   import Hotel.Objects.tooltip_15_scale100;
   import Hotel.Objects.tooltip_16_scale150;
   import Hotel.Objects.tooltip_17_pause;
   import Hotel.Objects.tooltip_18_time1x;
   import Hotel.Objects.tooltip_19_time2x;
   import Hotel.Objects.tooltip_20_time4x;
   import Hotel.Objects.tooltip_21_sound;
   import Hotel.Objects.tooltip_22_music;
   import Hotel.Objects.tooltip_23_sponsor;
   import HotelCommon.Config;
   import HotelCommon.GameStatus;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Modes.DeleteMode;
   import HotelCommon.Modes.DialogBasedMode;
   import HotelCommon.Modes.SelectMode;
   import HotelCommon.Music;
   import HotelCommon.Sounds;
   import HotelCommon.SponsorLink;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   
   public class InGameGui extends Window
   {
      
      private static var m_sTimings:Dictionary;
      
      private static var m_sZooms:Dictionary;
      
      internal var m_gameLogic:HotelGameLogic;
      
      private var m_guiMC:GUI;
      
      private var m_leftBorderMC:Left_Line;
      
      private var m_rightBorderMC:Right_Line;
      
      private var m_leftBorderPos:Number = 0;
      
      private var m_rightBorderPos:Number = 0;
      
      private var m_smallBarWidth:Number = 0;
      
      private var m_activeButton:MovieClip;
      
      private var m_autoSaveTimer:Number = 0;
      
      private var m_starFlashTimer:Number = 0;
      
      public function InGameGui(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || Boolean(this))
            {
               super();
               if(!_loc3_)
               {
                  break;
               }
            }
            this.m_gameLogic = param1;
            break;
         }
      }
      
      override protected function CreateControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         this.m_leftBorderMC = new Left_Line();
         m_container.addChild(this.m_leftBorderMC);
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_leftBorderMC);
                     if(!_loc1_)
                     {
                        §§push(true);
                        if(!_loc2_)
                        {
                           break;
                        }
                        §§pop().cacheAsBitmap = §§pop();
                        if(!_loc1_)
                        {
                           §§push(this.m_leftBorderMC);
                           if(!(_loc1_ && _loc1_))
                           {
                              §§pop().expand_btn.addEventListener(MouseEvent.CLICK,this.OnExpandLeftClick,false,0,true);
                              if(_loc1_ && _loc2_)
                              {
                                 break loop1;
                              }
                              §§push(this.m_leftBorderMC);
                              if(_loc1_ && _loc2_)
                              {
                                 break loop0;
                              }
                           }
                        }
                        else
                        {
                           §§goto(addr0100);
                        }
                     }
                     §§push(false);
                     if(_loc2_)
                     {
                        break;
                     }
                     §§goto(addr0091);
                  }
                  §§pop().mouseEnabled = §§pop();
                  if(!_loc1_)
                  {
                     §§push(this.m_leftBorderMC);
                     break loop0;
                  }
                  break;
               }
               §§goto(addr0663);
            }
            §§push(this.m_guiMC);
            break loop15;
         }
         addr0091:
         §§pop().mouseChildren = true;
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  loop14:
                  while(true)
                  {
                     loop18:
                     while(true)
                     {
                        loop19:
                        while(true)
                        {
                           loop20:
                           while(true)
                           {
                              loop21:
                              while(true)
                              {
                                 loop22:
                                 while(true)
                                 {
                                    if(_loc2_ || _loc2_)
                                    {
                                       this.m_rightBorderMC = new Right_Line();
                                       m_container.addChild(this.m_rightBorderMC);
                                       if(_loc2_)
                                       {
                                          loop23:
                                          while(true)
                                          {
                                             while(true)
                                             {
                                                §§push(this.m_rightBorderMC);
                                                if(_loc2_ || _loc2_)
                                                {
                                                   §§push(true);
                                                   if(!(_loc2_ || _loc2_))
                                                   {
                                                      break;
                                                   }
                                                   §§pop().cacheAsBitmap = §§pop();
                                                   §§push(this.m_rightBorderMC);
                                                   if(!(_loc2_ || Boolean(this)))
                                                   {
                                                      break loop23;
                                                   }
                                                }
                                                §§pop().expand_btn.addEventListener(MouseEvent.CLICK,this.OnExpandRightClick,false,0,true);
                                                addr0100:
                                                §§push(this.m_rightBorderMC);
                                                if(_loc2_)
                                                {
                                                   §§push(false);
                                                   if(!(_loc1_ && _loc1_))
                                                   {
                                                      §§pop().mouseEnabled = §§pop();
                                                      §§push(this.m_rightBorderMC);
                                                      break loop23;
                                                   }
                                                   break;
                                                }
                                                break loop23;
                                             }
                                             §§pop().mouseChildren = §§pop();
                                             this.m_guiMC = new GUI();
                                             this.m_guiMC.cursor.addEventListener(MouseEvent.CLICK,this.OnCursorClick,false,0,true);
                                             if(_loc1_ && Boolean(this))
                                             {
                                                break loop22;
                                             }
                                             §§push(this.m_guiMC);
                                             if(_loc2_)
                                             {
                                                §§pop().staff.addEventListener(MouseEvent.CLICK,this.OnStaffClick,false,0,true);
                                                if(!(_loc2_ || _loc2_))
                                                {
                                                   break loop9;
                                                }
                                                §§push(this.m_guiMC);
                                                if(_loc2_ || _loc2_)
                                                {
                                                   §§pop().build.addEventListener(MouseEvent.CLICK,this.OnBuildClick,false,0,true);
                                                   if(_loc1_)
                                                   {
                                                      break loop9;
                                                   }
                                                   this.m_guiMC.stat.addEventListener(MouseEvent.CLICK,this.OnStatClick,false,0,true);
                                                   if(_loc1_ && _loc2_)
                                                   {
                                                      break loop21;
                                                   }
                                                   this.m_guiMC.del.addEventListener(MouseEvent.CLICK,this.OnDelClick,false,0,true);
                                                   this.m_guiMC.stat_hotel.addEventListener(MouseEvent.CLICK,this.OnChartsClick,false,0,true);
                                                   if(!_loc2_)
                                                   {
                                                      break loop20;
                                                   }
                                                   §§push(this.m_guiMC);
                                                   if(_loc2_)
                                                   {
                                                      §§pop().music_on.visible = Music.Instance().IsEnabled();
                                                      §§push(this.m_guiMC);
                                                      if(!(_loc1_ && Boolean(this)))
                                                      {
                                                         §§pop().music_off.visible = !Music.Instance().IsEnabled();
                                                         §§push(this.m_guiMC);
                                                         if(_loc1_ && _loc2_)
                                                         {
                                                            continue loop16;
                                                         }
                                                         §§pop().sound_on.visible = Sounds.IsEnabled();
                                                         this.m_guiMC.sound_off.visible = !Sounds.IsEnabled();
                                                         §§push(this.m_guiMC);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr03d6);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr04ed);
                                                   }
                                                }
                                                §§pop().music_on.addEventListener(MouseEvent.CLICK,this.OnMusicToggle,false,0,true);
                                                if(!_loc2_)
                                                {
                                                   break loop3;
                                                }
                                                §§push(this.m_guiMC);
                                             }
                                             §§pop().music_off.addEventListener(MouseEvent.CLICK,this.OnMusicToggle,false,0,true);
                                             if(_loc1_ && Boolean(this))
                                             {
                                                break loop2;
                                             }
                                          }
                                          §§push(true);
                                          break loop24;
                                       }
                                       §§goto(addr044b);
                                    }
                                    this.m_guiMC.sound_on.addEventListener(MouseEvent.CLICK,this.OnSoundToggle,false,0,true);
                                    if(_loc1_)
                                    {
                                       break loop14;
                                    }
                                    this.m_guiMC.sound_off.addEventListener(MouseEvent.CLICK,this.OnSoundToggle,false,0,true);
                                    if(_loc2_ || _loc1_)
                                    {
                                       this.RegisterButton(this.m_guiMC.cursor);
                                       if(_loc1_ && Boolean(this))
                                       {
                                          break loop19;
                                       }
                                       this.RegisterButton(this.m_guiMC.build);
                                       while(true)
                                       {
                                          if(_loc2_ || Boolean(this))
                                          {
                                             break loop21;
                                          }
                                          §§goto(addr0351);
                                       }
                                       §§goto(addr0738);
                                    }
                                    §§goto(addr0605);
                                 }
                                 §§goto(addr061d);
                              }
                              this.RegisterButton(this.m_guiMC.staff);
                              this.RegisterButton(this.m_guiMC.stat);
                              this.RegisterButton(this.m_guiMC.stat_hotel);
                              if(_loc2_)
                              {
                                 this.RegisterButton(this.m_guiMC.del);
                                 this.RegisterButton(this.m_guiMC.pause);
                                 if(!(_loc2_ || _loc1_))
                                 {
                                    break loop18;
                                 }
                                 this.RegisterButton(this.m_guiMC.time1x);
                                 if(_loc2_)
                                 {
                                    addr0351:
                                    this.RegisterButton(this.m_guiMC.time2x);
                                    if(!(_loc1_ && _loc1_))
                                    {
                                       break loop3;
                                    }
                                    break;
                                 }
                                 §§goto(addr0738);
                              }
                              §§goto(addr06da);
                           }
                           §§goto(addr05a1);
                        }
                        §§goto(addr055b);
                     }
                     §§goto(addr05b4);
                  }
                  §§goto(addr05f2);
               }
               §§pop().pause.addEventListener(MouseEvent.CLICK,this.OnTimeClick,false,0,true);
               while(true)
               {
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc2_)
                        {
                           §§goto(addr0412);
                           §§push(this.m_guiMC);
                        }
                        §§goto(addr04a9);
                     }
                     §§goto(addr04ea);
                  }
                  §§goto(addr075a);
               }
               §§goto(addr04c1);
            }
            this.RegisterButton(this.m_guiMC.time4x);
            loop6:
            while(true)
            {
               loop7:
               while(true)
               {
                  loop8:
                  while(true)
                  {
                     loop9:
                     while(true)
                     {
                        loop10:
                        while(true)
                        {
                           if(_loc2_ || _loc1_)
                           {
                              this.RegisterButton(this.m_guiMC.zoom05x);
                              this.RegisterButton(this.m_guiMC.zoom1x);
                              this.RegisterButton(this.m_guiMC.zoom2x);
                              §§push(this.m_guiMC);
                              if(!_loc1_)
                              {
                                 §§pop().menu.addEventListener(MouseEvent.CLICK,this.OnMenuClick,false,0,true);
                                 loop11:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(this.m_guiMC);
                                       if(!(_loc1_ && Boolean(this)))
                                       {
                                          addr03d6:
                                          §§pop().save.addEventListener(MouseEvent.CLICK,this.OnSaveClick,false,0,true);
                                          addr05b4:
                                          if(!(_loc1_ && _loc1_))
                                          {
                                             §§push(this.m_guiMC);
                                             break loop5;
                                          }
                                          new Tooltip(new tooltip_08_loan(),this.m_guiMC.add_money);
                                          if(!_loc2_)
                                          {
                                             break loop6;
                                          }
                                          new Tooltip(new tooltip_09_guests(),this.m_guiMC.guests);
                                          new Tooltip(new tooltip_10_reputation(),this.m_guiMC.rep_sel);
                                          new Tooltip(new tooltip_10_reputation(),this.m_guiMC.rep);
                                          new Tooltip(new tooltip_11_stars(),this.m_guiMC.stars);
                                          while(true)
                                          {
                                             if(_loc2_)
                                             {
                                                addr061d:
                                                new Tooltip(new tooltip_12_exit(),this.m_guiMC.menu);
                                                if(!(_loc2_ || _loc1_))
                                                {
                                                   break;
                                                }
                                             }
                                             new Tooltip(new tooltip_13_save(),this.m_guiMC.save);
                                             new Tooltip(new tooltip_14_scale50(),this.m_guiMC.zoom05x);
                                             addr0663:
                                             new Tooltip(new tooltip_15_scale100(),this.m_guiMC.zoom1x);
                                             if(_loc2_)
                                             {
                                                break loop8;
                                             }
                                             break loop10;
                                          }
                                          §§goto(addr0738);
                                       }
                                       addr04c1:
                                       §§pop().stars.buttonMode = true;
                                       if(!(_loc1_ && _loc2_))
                                       {
                                          §§push(this.m_guiMC);
                                          break loop11;
                                       }
                                       break loop9;
                                    }
                                    addr04ed:
                                    this.m_guiMC.add_money.addEventListener(MouseEvent.CLICK,this.OnMoneyClick,false,0,true);
                                    addr04ea:
                                    if(!_loc1_)
                                    {
                                       m_container.addChild(this.m_guiMC);
                                       this.m_smallBarWidth = this.m_guiMC.small_bar.bar.width;
                                       if(_loc2_)
                                       {
                                          new Tooltip(new tooltip_01_cursor(),this.m_guiMC.cursor);
                                          new Tooltip(new tooltip_02_build(),this.m_guiMC.build);
                                          new Tooltip(new tooltip_03_staff(),this.m_guiMC.staff);
                                          addr055b:
                                          new Tooltip(new tooltip_04_stat(),this.m_guiMC.stat);
                                       }
                                       new Tooltip(new tooltip_05_hotel_stat(),this.m_guiMC.stat_hotel);
                                       new Tooltip(new tooltip_06_delete(),this.m_guiMC.del);
                                       if(_loc1_ && _loc1_)
                                       {
                                          break loop7;
                                       }
                                       new Tooltip(new tooltip_07_money(),this.m_guiMC.money);
                                    }
                                    §§goto(addr05b4);
                                 }
                                 §§pop().stars.addEventListener(MouseEvent.CLICK,this.OnStarsClick,false,0,true);
                                 break loop12;
                              }
                              addr0412:
                              §§pop().time1x.addEventListener(MouseEvent.CLICK,this.OnTimeClick,false,0,true);
                              if(!_loc2_)
                              {
                                 break loop8;
                              }
                              this.m_guiMC.time2x.addEventListener(MouseEvent.CLICK,this.OnTimeClick,false,0,true);
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 addr044b:
                                 this.m_guiMC.time4x.addEventListener(MouseEvent.CLICK,this.OnTimeClick,false,0,true);
                                 §§push(this.m_guiMC);
                                 if(!(_loc2_ || _loc1_))
                                 {
                                    break loop11;
                                 }
                                 §§pop().zoom05x.addEventListener(MouseEvent.CLICK,this.OnZoomClick,false,0,true);
                                 if(!_loc2_)
                                 {
                                    break;
                                 }
                                 §§push(this.m_guiMC);
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§pop().zoom1x.addEventListener(MouseEvent.CLICK,this.OnZoomClick,false,0,true);
                                    addr04a9:
                                    this.m_guiMC.zoom2x.addEventListener(MouseEvent.CLICK,this.OnZoomClick,false,0,true);
                                    break loop1;
                                 }
                                 §§goto(addr04c1);
                              }
                              §§goto(addr04ea);
                           }
                           §§goto(addr05f2);
                        }
                        §§goto(addr075a);
                     }
                     §§goto(addr06fa);
                  }
                  new Tooltip(new tooltip_16_scale150(),this.m_guiMC.zoom2x);
                  break loop2;
               }
               §§goto(addr0771);
            }
            §§goto(addr06b4);
         }
         new Tooltip(new tooltip_17_pause(),this.m_guiMC.pause);
         new Tooltip(new tooltip_18_time1x(),this.m_guiMC.time1x);
         addr06b4:
         new Tooltip(new tooltip_19_time2x(),this.m_guiMC.time2x);
         new Tooltip(new tooltip_20_time4x(),this.m_guiMC.time4x);
         addr06da:
         new Tooltip(new tooltip_21_sound(),this.m_guiMC.sound_on);
         if(!(_loc1_ && _loc2_))
         {
            addr06fa:
            new Tooltip(new tooltip_21_sound(),this.m_guiMC.sound_off);
            if(!_loc1_)
            {
               new Tooltip(new tooltip_22_music(),this.m_guiMC.music_on);
               new Tooltip(new tooltip_22_music(),this.m_guiMC.music_off);
            }
         }
         addr0738:
         new Tooltip(new tooltip_23_sponsor(),this.m_guiMC.sponsorBtn,0.1);
         while(true)
         {
            if(!(_loc1_ && _loc2_))
            {
               addr075a:
               this.SetZoom("zoom1x");
               if(!_loc2_)
               {
                  break;
               }
            }
            addr0771:
            this.SetTime("time1x");
            SponsorLink.Attach(this.m_guiMC.sponsorBtn);
            break;
         }
      }
      
      public function OnAfterLoad() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               this.m_guiMC.hotel_name.text = this.m_gameLogic.GetGameStatus().hotelName;
               if(!(_loc1_ || Boolean(this)))
               {
                  break;
               }
            }
            this.UpdateBorderButtons();
            if(!_loc2_)
            {
               break;
            }
            §§goto(addr0086);
         }
         this.m_leftBorderPos = Config.GetLeftBorderPos(this.m_gameLogic.GetGameStatus());
         if(!(_loc2_ && Boolean(this)))
         {
            this.m_rightBorderPos = Config.GetRightBorderPos(this.m_gameLogic.GetGameStatus());
         }
         addr0086:
      }
      
      private function OnMouseWheel(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Number = this.m_gameLogic.GetCamera().GetScale().x;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(!_loc3_)
               {
                  while(true)
                  {
                     if(param1.delta > 0)
                     {
                        §§push(_loc2_);
                        if(_loc4_ || Boolean(param1))
                        {
                           §§push(1);
                           if(_loc4_)
                           {
                              if(§§pop() < §§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    this.SetZoom("zoom1x");
                                    addr0063:
                                    break loop1;
                                 }
                                 addr0091:
                                 break loop0;
                              }
                              this.SetZoom("zoom2x");
                              break loop1;
                           }
                           break;
                        }
                     }
                     else
                     {
                        §§push(_loc2_);
                     }
                     §§push(1);
                     break;
                  }
                  if(§§pop() <= §§pop())
                  {
                     this.SetZoom("zoom05x");
                     break loop0;
                  }
                  this.SetZoom("zoom1x");
                  if(_loc3_)
                  {
                     break loop0;
                  }
                  §§goto(addr0091);
               }
               §§goto(addr0063);
            }
            break;
         }
      }
      
      private function OnExpandLeftClick(param1:Event) : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc4_:Point = null;
         var _loc2_:GameStatus = this.m_gameLogic.GetGameStatus();
         §§push(Config.GetBorderIncreasePrice(_loc2_));
         if(!(_loc8_ && Boolean(this)))
         {
            §§push(int(§§pop()));
         }
         var _loc3_:* = §§pop();
         if(_loc7_ || Boolean(param1))
         {
            if(_loc2_.money >= _loc3_)
            {
               if(_loc7_)
               {
                  _loc4_ = new Point(m_container.mouseX,m_container.mouseY);
                  loop0:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this.m_gameLogic);
                        if(_loc7_ || Boolean(param1))
                        {
                           §§pop().GetCamera().PointScreenToWorld(_loc4_,_loc4_,new Point(1,1));
                           if(_loc8_)
                           {
                              break;
                           }
                           §§push(this.m_gameLogic);
                           if(_loc8_ && Boolean(this))
                           {
                              break loop0;
                           }
                        }
                        var _loc5_:* = §§pop().GetGameStatus();
                        §§push(_loc5_.leftBorderPos);
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           §§push(§§pop() + 1);
                        }
                        var _loc6_:* = §§pop();
                        if(!_loc8_)
                        {
                           _loc5_.leftBorderPos = _loc6_;
                        }
                        addr0124:
                        if(_loc7_)
                        {
                           §§push(this.m_gameLogic);
                           break loop0;
                        }
                     }
                     Tracker.Message("Expanded left");
                     §§goto(addr0124);
                  }
                  §§pop().Charge(_loc3_,_loc4_);
                  this.UpdateBorderButtons();
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     Sounds.PlayHire();
                  }
                  break loop1;
               }
            }
            else
            {
               Sounds.PlayWrong();
            }
         }
      }
      
      private function OnExpandRightClick(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc4_:Point = null;
         var _loc2_:GameStatus = this.m_gameLogic.GetGameStatus();
         §§push(Config.GetBorderIncreasePrice(_loc2_));
         if(_loc8_ || Boolean(this))
         {
            §§push(int(§§pop()));
         }
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc8_ || Boolean(_loc3_))
               {
                  if(_loc2_.money < _loc3_)
                  {
                     Sounds.PlayWrong();
                     break;
                  }
                  if(_loc7_)
                  {
                     break loop0;
                  }
               }
               var _loc5_:GameStatus = this.m_gameLogic.GetGameStatus();
               §§push(_loc5_.rightBorderPos);
               if(_loc8_ || Boolean(this))
               {
                  §§push(§§pop() + 1);
               }
               var _loc6_:* = §§pop();
               if(!(_loc7_ && Boolean(param1)))
               {
                  _loc5_.rightBorderPos = _loc6_;
               }
               if(_loc8_ || Boolean(param1))
               {
                  break loop0;
               }
               break;
            }
            return;
         }
         _loc4_ = new Point(m_container.mouseX,m_container.mouseY);
         if(_loc8_)
         {
            while(true)
            {
               §§push(this.m_gameLogic);
               if(!_loc7_)
               {
                  §§pop().GetCamera().PointScreenToWorld(_loc4_,_loc4_,new Point(1,1));
                  if(_loc7_)
                  {
                     break;
                  }
                  §§push(this.m_gameLogic);
               }
               §§pop().Charge(_loc3_,_loc4_);
               if(_loc8_)
               {
                  break;
               }
            }
            this.UpdateBorderButtons();
            if(_loc8_ || Boolean(param1))
            {
               Sounds.PlayHire();
               if(!_loc7_)
               {
                  Tracker.Message("Expanded right");
               }
            }
         }
         break loop1;
      }
      
      override public function SetDialog(param1:Window) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            Tracker.Message("Dialog set " + Utils.GetShortClassName(param1));
            if(!(_loc3_ && Boolean(_loc3_)))
            {
               super.SetDialog(param1);
            }
         }
      }
      
      private function OnCursorClick(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_gameLogic.SetMode(new SelectMode());
         }
      }
      
      private function OnStaffClick(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(this)))
         {
            this.m_gameLogic.SetMode(new DialogBasedMode(new HireWindow(this.m_gameLogic),"staff"));
         }
      }
      
      private function OnStarsClick(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            while(true)
            {
               §§push(this.m_gameLogic);
               if(_loc2_)
               {
                  if(§§pop().GetGameStatus().stars < 5)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                        break;
                     }
                     §§push(this.m_gameLogic);
                     if(!_loc3_)
                     {
                        addr004b:
                        §§pop().SetMode(new DialogBasedMode(new StarsWindow(this.m_gameLogic),"cursor"));
                        if(_loc3_ && _loc2_)
                        {
                        }
                        break;
                     }
                  }
                  else
                  {
                     §§push(this.m_gameLogic);
                  }
                  §§pop().SetMode(new DialogBasedMode(new WinWindow(this.m_gameLogic),"cursor"));
                  break;
               }
               §§goto(addr004b);
            }
         }
      }
      
      private function OnMoneyClick(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.m_gameLogic.SetMode(new DialogBasedMode(new BorrowWindow(this.m_gameLogic),"cursor"));
         }
      }
      
      private function OnBuildClick(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.m_gameLogic.SetMode(new DialogBasedMode(new BuildWindow(this.m_gameLogic),"build"));
         }
      }
      
      private function OnStatClick(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(param1))
         {
            this.m_gameLogic.SetMode(new DialogBasedMode(new FeedbackWindow(this.m_gameLogic),"stat"));
         }
      }
      
      private function OnSettingsClick(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            this.m_gameLogic.SetMode(new DialogBasedMode(new PauseWindow(this.m_gameLogic),"cursor"));
         }
      }
      
      private function OnChartsClick(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_gameLogic.SetMode(new DialogBasedMode(new ChartWindow(this.m_gameLogic),"stat_hotel"));
         }
      }
      
      private function OnDelClick(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_gameLogic.SetMode(new DeleteMode("del"));
         }
      }
      
      private function OnMusicToggle(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc3_))
         {
            Music.Instance().Toggle();
            loop0:
            while(true)
            {
               while(true)
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§push(this.m_guiMC);
                     if(!_loc3_)
                     {
                        break;
                     }
                     §§pop().music_on.visible = Music.Instance().IsEnabled();
                     if(_loc2_ && _loc3_)
                     {
                        break loop0;
                     }
                  }
                  §§push(this.m_guiMC);
                  break;
               }
               §§pop().music_off.visible = !Music.Instance().IsEnabled();
               if(_loc3_ || Boolean(param1))
               {
                  break;
               }
            }
            Tracker.Message("Music enabled=" + Music.Instance().IsEnabled());
         }
      }
      
      private function OnSoundToggle(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(!(_loc2_ && Boolean(param1)))
            {
               Sounds.Toggle();
               if(!(_loc3_ || Boolean(param1)))
               {
                  break;
               }
            }
            while(true)
            {
               §§push(this.m_guiMC);
               if(_loc3_ || _loc2_)
               {
                  §§pop().sound_on.visible = Sounds.IsEnabled();
                  if(_loc2_)
                  {
                     break;
                  }
                  §§push(this.m_guiMC);
               }
               §§pop().sound_off.visible = !Sounds.IsEnabled();
               if(!(_loc2_ && Boolean(param1)))
               {
                  break;
               }
               break loop0;
            }
            Tracker.Message("Sounds enabled=" + Sounds.IsEnabled());
            break;
         }
      }
      
      private function SetTime(param1:String) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:* = null;
         while(true)
         {
            if(m_sTimings == null)
            {
               if(!_loc6_)
               {
                  m_sTimings = new Dictionary();
               }
               m_sTimings["pause"] = 0;
               if(_loc6_)
               {
                  break;
               }
               m_sTimings["time1x"] = 1;
               m_sTimings["time2x"] = 2;
               m_sTimings["time4x"] = 4;
               if(!(_loc5_ || Boolean(_loc2_)))
               {
                  break;
               }
            }
            this.m_gameLogic.m_timeScale = m_sTimings[param1];
            break;
         }
         var _loc3_:* = 0;
         var _loc4_:* = m_sTimings;
         loop0:
         for(_loc3_ in _loc4_)
         {
            while(true)
            {
               §§push(_loc3_);
               if(_loc5_ || Boolean(_loc3_))
               {
                  _loc2_ = §§pop();
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§push(_loc2_);
               }
               if(§§pop() == param1)
               {
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     break;
                  }
               }
               else
               {
                  this.UNHLightButton(this.m_guiMC[_loc2_]);
               }
               continue loop0;
            }
            this.HLightButton(this.m_guiMC[_loc2_]);
            if(_loc6_)
            {
            }
         }
         if(!(_loc6_ && Boolean(param1)))
         {
            Tracker.Message("TimeScale set " + param1);
         }
      }
      
      public function OnTimeClick(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.SetTime(param1.target.name);
         }
      }
      
      private function SetZoom(param1:String) : void
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc3_:* = null;
         loop1:
         while(true)
         {
            while(true)
            {
               if(!(_loc6_ && Boolean(param1)))
               {
                  if(m_sZooms != null)
                  {
                     break;
                  }
                  if(!(_loc7_ || Boolean(_loc2_)))
                  {
                     break loop1;
                  }
               }
               m_sZooms = new Dictionary();
               if(!_loc6_)
               {
                  break loop1;
               }
               §§goto(addr0065);
            }
            var _loc2_:Point = m_sZooms[param1];
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               this.m_gameLogic.GetCamera().SetScale(_loc2_.x,_loc2_.y);
            }
            var _loc4_:* = 0;
            var _loc5_:* = m_sZooms;
            for(_loc4_ in _loc5_)
            {
               while(true)
               {
                  §§push(_loc4_);
                  if(_loc7_)
                  {
                     _loc3_ = §§pop();
                     if(_loc6_ && Boolean(this))
                     {
                        break;
                     }
                     §§push(_loc3_);
                  }
                  if(§§pop() == param1)
                  {
                     if(!(_loc7_ || Boolean(_loc2_)))
                     {
                        break;
                     }
                     this.HLightButton(this.m_guiMC[_loc3_]);
                     if(_loc7_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     this.UNHLightButton(this.m_guiMC[_loc3_]);
                  }
                  break;
               }
            }
            if(_loc7_)
            {
               Tracker.Message("Zoom set " + param1);
            }
            return;
         }
         m_sZooms["zoom05x"] = new Point(0.5,0.5);
         if(_loc7_)
         {
            addr0065:
            m_sZooms["zoom1x"] = new Point(1,1);
            if(!(_loc7_ || Boolean(param1)))
            {
               break loop2;
            }
         }
         m_sZooms["zoom2x"] = new Point(1.6,1.6);
         break loop2;
      }
      
      public function OnZoomClick(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.SetZoom(param1.target.name);
         }
      }
      
      private function OnMenuClick(param1:Event) : void
      {
         var e:Event;
         var doQuit:Function;
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            §§push(§§newactivation());
            if(!_loc4_)
            {
               §§pop().§§slot[1] = param1;
               if(!_loc3_)
               {
                  break;
               }
               §§push(§§newactivation());
            }
            §§pop().§§slot[2] = function():void
            {
               (Application.Instance()["GetStateManager"]() as StateManager).SetCurrentState("mainmenu",null);
            };
            if(_loc3_)
            {
               PushDialog(new YesNoWindow("Quit to main menu?",doQuit,null));
            }
            break;
         }
      }
      
      private function OnSaveClick(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.SetDialog(new SaveWindow(this.m_gameLogic));
         }
      }
      
      private function UpdateBorderButtons() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc1_:GameStatus = this.m_gameLogic.GetGameStatus();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(_loc4_)
               {
                  while(true)
                  {
                     §§push(this.m_leftBorderMC);
                     if(!(_loc3_ && Boolean(_loc2_)))
                     {
                        §§pop().expand_btn.visible = Config.GetLeftBorderPos(_loc1_) > 500;
                        if(!_loc4_)
                        {
                           break;
                        }
                        §§push(this.m_rightBorderMC);
                        if(_loc3_ && _loc3_)
                        {
                           break loop1;
                        }
                        §§pop().expand_btn.visible = Config.GetRightBorderPos(_loc1_) < this.m_gameLogic.GetWorld().GetWidth() - 500;
                        if(!(_loc4_ || Boolean(_loc2_)))
                        {
                           break;
                        }
                        §§push(this.m_leftBorderMC);
                     }
                     §§pop().price.visible = this.m_leftBorderMC.expand_btn.visible;
                     if(!_loc3_)
                     {
                        break;
                     }
                     break loop0;
                  }
               }
               §§push(this.m_rightBorderMC);
               break;
            }
            §§pop().price.visible = this.m_rightBorderMC.expand_btn.visible;
            break;
         }
         §§push(Config.GetBorderIncreasePrice(this.m_gameLogic.GetGameStatus()));
         if(_loc4_ || _loc3_)
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(!_loc3_)
         {
            this.m_leftBorderMC.price.text = "$" + _loc2_;
            if(!_loc3_)
            {
               this.m_rightBorderMC.price.text = "$" + _loc2_;
            }
         }
      }
      
      public function Autosaved() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            this.m_autoSaveTimer = 2.5;
         }
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         if(!_loc9_)
         {
            this.m_autoSaveTimer = Utils.AdvanceNumber(this.m_autoSaveTimer,0,param1);
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     if(_loc8_ || Boolean(param1))
                     {
                        this.m_guiMC.autosaving.alpha = Math.min(this.m_autoSaveTimer,1);
                        this.m_guiMC.autosaving.visible = this.m_autoSaveTimer > 0;
                        while(true)
                        {
                           §§push(this.m_guiMC);
                           if(_loc8_)
                           {
                              if(§§pop().stage.focus is TextField)
                              {
                                 break;
                              }
                              §§push(this.m_guiMC);
                              if(!(_loc8_ || Boolean(_loc2_)))
                              {
                                 break loop4;
                              }
                           }
                           §§pop().stage.focus = this.m_guiMC.stage.stage;
                           break;
                        }
                        §§push(this.m_guiMC);
                        if(_loc9_)
                        {
                           break loop1;
                        }
                        §§pop().date.text = Utils.FormatDate(this.m_gameLogic.GetGameStatus().date);
                        if(!_loc8_)
                        {
                           break loop0;
                        }
                     }
                     while(true)
                     {
                        while(true)
                        {
                           §§push(this.m_guiMC);
                           if(!(_loc9_ && Boolean(this)))
                           {
                              break loop1;
                           }
                           §§goto(addr0135);
                        }
                     }
                     §§goto(addr0162);
                  }
                  §§goto(addr0100);
               }
               §§pop().money.text = "$" + Math.round(this.m_gameLogic.GetGameStatus().money);
               while(true)
               {
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     break loop0;
                  }
                  §§goto(addr012c);
               }
            }
            loop2:
            while(true)
            {
               §§push(this.m_guiMC);
               if(_loc8_ || Boolean(param1))
               {
                  addr0100:
                  §§pop().guests.text = this.m_gameLogic.GetWorldQuery().GetTotalGuestsCount() + "/" + this.m_gameLogic.GetWorldQuery().GetTotalGuestRoomsCount();
                  if(_loc9_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  while(true)
                  {
                     §§push(this.m_guiMC);
                     if(_loc8_)
                     {
                        addr0135:
                        §§pop().rep.text = "" + int(this.m_gameLogic.GetGameStatus().reputation);
                        if(!(_loc8_ || Boolean(param1)))
                        {
                           break loop2;
                        }
                        §§push(this.m_guiMC);
                        if(!_loc8_)
                        {
                           break;
                        }
                     }
                     addr0162:
                     §§pop().reputation_bar.x = 26 + int(this.m_gameLogic.GetGameStatus().reputation) / 1000 * 90;
                     §§push(this.m_guiMC);
                     break;
                  }
               }
               §§pop().reputation_bar.width = 90 - int(this.m_gameLogic.GetGameStatus().reputation) / 1000 * 90;
               break;
            }
         }
         §§push(this.m_gameLogic.GetGameStatus().stars);
         if(!(_loc9_ && Boolean(this)))
         {
            §§push(int(§§pop() + 1));
         }
         var _loc2_:* = §§pop();
         loop9:
         while(true)
         {
            loop10:
            while(true)
            {
               while(true)
               {
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     §§push(this.m_guiMC);
                     if(!(_loc8_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                     if(§§pop().stars.currentFrame == _loc2_)
                     {
                        break loop10;
                     }
                     if(_loc9_ && Boolean(_loc2_))
                     {
                        break loop9;
                     }
                  }
                  §§push(this.m_guiMC);
                  if(_loc9_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  §§pop().stars.gotoAndStop(_loc2_);
                  if(!_loc9_)
                  {
                     break loop10;
                  }
                  §§goto(addr027d);
               }
               §§pop().small_bar.visible = _loc2_ <= 5;
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  this.m_leftBorderPos = Utils.AdvanceNumber(this.m_leftBorderPos,Config.GetLeftBorderPos(this.m_gameLogic.GetGameStatus()),1000 * param1);
                  if(_loc8_)
                  {
                     break loop9;
                  }
               }
               §§goto(addr027d);
            }
            §§push(this.m_guiMC);
            break loop19;
         }
         this.m_rightBorderPos = Utils.AdvanceNumber(this.m_rightBorderPos,Config.GetRightBorderPos(this.m_gameLogic.GetGameStatus()),1000 * param1);
         addr027d:
         var _loc3_:Point = new Point(1,1);
         var _loc4_:Point = new Point();
         var _loc5_:Point = new Point(this.m_leftBorderPos,this.m_gameLogic.GetWorld().GetHeight() - Config.floorHeight);
         loop11:
         while(true)
         {
            §§push(this.m_gameLogic);
            if(!_loc9_)
            {
               §§pop().GetCamera().PointWorldToScreen(_loc5_,_loc4_,_loc3_);
               while(true)
               {
                  if(_loc8_)
                  {
                     §§push(this.m_leftBorderMC);
                     if(_loc9_)
                     {
                        break;
                     }
                     §§pop().x = _loc4_.x;
                     if(!(_loc8_ || Boolean(_loc3_)))
                     {
                        break loop11;
                     }
                  }
                  §§push(this.m_leftBorderMC);
                  if(_loc8_)
                  {
                     §§pop().y = _loc4_.y;
                     §§push(this.m_leftBorderMC);
                  }
                  break;
               }
               §§pop().expand_btn.dispatchEvent(new MouseEvent(MouseEvent.MOUSE_OUT));
               if(_loc8_)
               {
                  _loc5_.x = this.m_rightBorderPos;
               }
            }
            §§pop().GetCamera().PointWorldToScreen(_loc5_,_loc4_,_loc3_);
            §§push(this.m_rightBorderMC);
            if(!(_loc9_ && Boolean(this)))
            {
               §§pop().x = _loc4_.x;
               §§push(this.m_rightBorderMC);
            }
            §§pop().y = _loc4_.y;
            break;
         }
         var _loc6_:Object = Config.GetStarProgress(this.m_gameLogic);
         var _loc7_:Number = _loc6_.moneyProgress + _loc6_.roomsProgress + _loc6_.reputationProgress;
         loop13:
         while(true)
         {
            loop14:
            while(true)
            {
               loop15:
               while(true)
               {
                  loop16:
                  while(true)
                  {
                     if(!_loc9_)
                     {
                        while(true)
                        {
                           §§push(this.m_guiMC);
                           if(_loc8_)
                           {
                              §§pop().small_bar.bar.width = this.m_smallBarWidth * _loc7_ / 3;
                              §§push(_loc7_);
                              if(_loc8_)
                              {
                                 while(true)
                                 {
                                    §§push(§§pop() == 3);
                                    if(!_loc9_)
                                    {
                                       var _temp_13:* = §§pop();
                                       §§push(_temp_13);
                                       if(!_temp_13)
                                       {
                                          break;
                                       }
                                       if(_loc9_)
                                       {
                                          break;
                                       }
                                    }
                                    §§pop();
                                    §§push(this.m_gameLogic.GetGameStatus().stars < 5);
                                    break;
                                 }
                                 if(§§pop())
                                 {
                                    §§push(this.m_guiMC);
                                    if(_loc8_ || Boolean(this))
                                    {
                                       §§pop().stars.alpha = this.m_starFlashTimer >= 0 ? 1 : 0;
                                       addr03cd:
                                       if(_loc8_)
                                       {
                                          §§push(this);
                                          §§push(this.m_starFlashTimer);
                                          if(!(_loc9_ && Boolean(this)))
                                          {
                                             §§push(§§pop() + param1);
                                          }
                                          §§pop().m_starFlashTimer = §§pop();
                                          if(!(_loc9_ && Boolean(_loc2_)))
                                          {
                                             §§push(this.m_starFlashTimer);
                                             break;
                                          }
                                          break loop14;
                                       }
                                       break loop15;
                                    }
                                 }
                                 else
                                 {
                                    §§push(this.m_guiMC);
                                 }
                                 §§pop().stars.alpha = 1;
                                 break loop16;
                              }
                              break;
                           }
                           §§goto(addr03cd);
                        }
                        if(§§pop() <= 0.45)
                        {
                           break loop13;
                        }
                     }
                     §§push(this);
                     §§push(this.m_starFlashTimer);
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§push(§§pop() - 0.9);
                     }
                     §§pop().m_starFlashTimer = §§pop();
                     if(!(_loc9_ && Boolean(this)))
                     {
                        break loop13;
                     }
                     break;
                  }
                  this.m_starFlashTimer = 0;
                  break;
               }
               §§goto(addr0468);
            }
            return;
         }
         addr0468:
         if(m_dialog != null)
         {
            m_dialog.Update(param1);
         }
         break loop14;
      }
      
      override protected function DestroyControls() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            m_container.stage.removeEventListener(MouseEvent.MOUSE_WHEEL,this.OnMouseWheel);
            while(true)
            {
               if(_loc1_)
               {
                  this.m_guiMC.parent.removeChild(this.m_guiMC);
                  if(_loc2_)
                  {
                     break;
                  }
                  this.m_guiMC = null;
                  if(_loc1_ || Boolean(this))
                  {
                     this.m_leftBorderMC.parent.removeChild(this.m_leftBorderMC);
                     if(!(_loc1_ || Boolean(_loc2_)))
                     {
                        break;
                     }
                  }
               }
               this.m_rightBorderMC.parent.removeChild(this.m_rightBorderMC);
               break;
            }
         }
      }
      
      private function RegisterButton(param1:MovieClip) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc2_)
               {
                  param1.buttonMode = true;
                  if(_loc2_)
                  {
                     break;
                  }
                  param1.gotoAndStop(1);
                  if(_loc2_)
                  {
                     break loop0;
                  }
               }
               param1.addEventListener(MouseEvent.MOUSE_OVER,this.OnBMouseOver,false,0,true);
               if(!_loc2_)
               {
                  break loop0;
               }
               break;
            }
            return;
         }
         param1.addEventListener(MouseEvent.MOUSE_OUT,this.OnBMouseOut,false,0,true);
         break loop1;
      }
      
      private function UNHLightButton(param1:MovieClip) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || Boolean(this))
            {
               if(param1.currentFrame <= 2)
               {
                  break;
               }
               if(!_loc3_)
               {
                  break;
               }
            }
            param1.gotoAndStop(param1.currentFrame - 2);
            break;
         }
      }
      
      private function HLightButton(param1:MovieClip) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(param1))
         {
            if(param1.currentFrame <= 2)
            {
               if(_loc2_)
               {
                  param1.gotoAndStop(param1.currentFrame + 2);
               }
            }
         }
      }
      
      private function OnBMouseOver(param1:MouseEvent) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:MovieClip = param1.target as MovieClip;
         if(!_loc4_)
         {
            _loc2_.gotoAndStop(_loc2_.currentFrame == 3 ? 4 : 2);
         }
      }
      
      private function OnBMouseOut(param1:MouseEvent) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:MovieClip = param1.target as MovieClip;
         if(_loc3_ || Boolean(param1))
         {
            _loc2_.gotoAndStop(_loc2_.currentFrame == 4 ? 3 : 1);
         }
      }
      
      public function SetActiveButton(param1:String) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:MovieClip = this.m_guiMC.getChildByName(param1) as MovieClip;
         if(this.m_activeButton == _loc2_)
         {
            return;
         }
         while(true)
         {
            if(this.m_activeButton != null)
            {
               if(!(_loc3_ || Boolean(this)))
               {
                  break;
               }
               this.UNHLightButton(this.m_activeButton);
               if(_loc4_ && _loc3_)
               {
                  break;
               }
            }
            this.m_activeButton = _loc2_;
            break;
         }
         if(this.m_activeButton != null)
         {
            this.HLightButton(this.m_activeButton);
         }
      }
   }
}

