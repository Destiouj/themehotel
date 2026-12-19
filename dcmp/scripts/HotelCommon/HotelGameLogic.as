package HotelCommon
{
   import FGKit.DefaultGameLogic;
   import FGKit.FPSCounter;
   import FGKit.Graphics.ChartData;
   import FGKit.InputManager;
   import FGKit.KeyCodes;
   import FGKit.Properties.ObjectProperty;
   import FGKit.Serializers.WorldXmlSerializer;
   import FGKit.Tracker.Tracker;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import Hotel.LoadWindow;
   import HotelCommon.Events.IncomeEvent;
   import HotelCommon.GUI.GotStarWindow;
   import HotelCommon.GUI.InGameGui;
   import HotelCommon.GUI.PauseWindow;
   import HotelCommon.GUI.SaveWindow;
   import HotelCommon.GUI.WinWindow;
   import HotelCommon.GUI.YesNoWindow;
   import HotelCommon.Modes.DialogBasedMode;
   import HotelCommon.Modes.Mode;
   import HotelCommon.Modes.SelectMode;
   import HotelCommon.Tutorial.Tutorial;
   import flash.display.MovieClip;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.system.Capabilities;
   import flash.system.System;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   
   public class HotelGameLogic extends DefaultGameLogic
   {
      
      private static var s_defaultColorTransform:ColorTransform;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!(_loc2_ && Boolean(HotelGameLogic)))
      {
         s_defaultColorTransform = new ColorTransform();
      }
      
      private var m_chartData:ChartData;
      
      private var m_query:WorldQuery;
      
      private var m_infoBar:TextField;
      
      private var m_guestSpawner:GuestSpawner;
      
      private var m_gui:InGameGui;
      
      public var m_timeScale:Number = 1;
      
      private var m_gameStatus:GameStatus;
      
      private var m_reputationManager:ReputationManager;
      
      private var m_currentMode:Mode;
      
      private var m_tutorial:Tutorial;
      
      private var m_tutorialContainer:MovieClip;
      
      private var m_tutorialFlashFrame:int = 0;
      
      private var m_tutorialFlashTimer:Number = 0;
      
      private var m_guiContainer:MovieClip;
      
      private var m_floorDisplayer:FloorDisplayer;
      
      public function HotelGameLogic()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      override protected function InitGame() : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:TextFormat = null;
         this.m_guestSpawner = new GuestSpawner(this);
         this.m_guiContainer = new MovieClip();
         m_container.addChild(this.m_guiContainer);
         if(!(_loc4_ && _loc2_))
         {
            this.m_gui = new InGameGui(this);
            this.m_gui.InitAsRoot(this.m_guiContainer);
            while(true)
            {
               if(_loc5_)
               {
                  this.m_gameStatus = new GameStatus();
                  this.m_reputationManager = new ReputationManager(this);
                  if(_loc4_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  this.InitWorld();
               }
               this.SetMode(new SelectMode());
               break;
            }
         }
         while(true)
         {
            while(true)
            {
               §§push(Config.daysInGraph);
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push(Config.graphSnapshotInterval);
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§push(§§pop() / §§pop());
                  if(_loc4_)
                  {
                     continue loop3;
                  }
               }
               §§push(1);
               break;
            }
            §§push(§§pop() + §§pop());
            continue loop3;
         }
         var _loc1_:int = §§pop();
         loop3:
         while(true)
         {
            while(true)
            {
               if(_loc5_)
               {
                  this.m_chartData = new ChartData();
                  if(!_loc5_)
                  {
                     continue loop5;
                  }
                  §§push(this.m_chartData);
                  if(_loc4_)
                  {
                     break;
                  }
                  §§pop().AddGraph("money",4278190335,_loc1_);
                  if(_loc4_)
                  {
                     continue loop5;
                  }
                  §§push(this.m_chartData);
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§pop().AddGraph("rep",4278255360,_loc1_);
                  if(!_loc5_)
                  {
                     break loop3;
                  }
               }
               §§push(this.m_chartData);
               if(!_loc4_)
               {
                  break;
               }
               §§goto(addr013a);
            }
            §§pop().AddGraph("guests",4294901760,_loc1_);
            if(!_loc4_)
            {
               break;
            }
            continue loop5;
         }
         addr013a:
         this.m_chartData.AddGraph("rooms",4289374720,_loc1_);
         var _loc2_:Boolean = m_container.root.loaderInfo.parameters.showInfoBar == "true";
         loop5:
         while(true)
         {
            loop6:
            while(true)
            {
               if(_loc2_)
               {
                  if(_loc4_ && Boolean(_loc1_))
                  {
                     break;
                  }
                  this.m_infoBar = new TextField();
                  this.m_infoBar.width = 700;
                  this.m_infoBar.height = 100;
                  this.m_infoBar.y = 30;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.m_infoBar.mouseEnabled = false;
                     if(_loc4_ && Boolean(this))
                     {
                        break loop5;
                     }
                  }
                  this.m_infoBar.htmlText = "";
                  if(_loc5_)
                  {
                     this.m_infoBar.multiline = true;
                  }
                  m_container.addChild(this.m_infoBar);
                  _loc3_ = new TextFormat("Courier New",12,4294967295);
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     this.m_infoBar.defaultTextFormat = _loc3_;
                  }
               }
               this.m_tutorialContainer = new MovieClip();
               while(true)
               {
                  if(!_loc4_)
                  {
                     break loop6;
                  }
                  §§goto(addr023f);
               }
               §§goto(addr024b);
            }
            m_container.addChild(this.m_tutorialContainer);
            while(true)
            {
               if(_loc5_)
               {
                  break loop5;
               }
               §§goto(addr023f);
            }
            §§goto(addr024b);
         }
         this.m_tutorial = new Tutorial(this);
         if(_loc5_ || Boolean(this))
         {
            addr023f:
            this.m_floorDisplayer = new FloorDisplayer(this);
         }
         addr024b:
      }
      
      private function InitWorld() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!(_loc2_ && _loc1_))
            {
               this.m_query = new WorldQuery(m_world);
               if(_loc2_)
               {
                  break;
               }
            }
            this.m_query.Init();
            if(_loc1_)
            {
               m_world.AddProperty(ObjectProperty.Create("gameLogic",this));
               if(_loc1_)
               {
                  m_world.addEventListener("income",this.OnIncome,false,0,true);
               }
            }
            break;
         }
      }
      
      override protected function InitKeyboardInput() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            super.InitKeyboardInput();
         }
         var _loc1_:InputManager = m_world.GetInputManager();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.RegisterKeyboardAction(InputManager.ACTION_UP,KeyCodes.VK_UP);
                  if(!(_loc2_ || _loc2_))
                  {
                     break;
                  }
                  _loc1_.RegisterKeyboardAction(InputManager.ACTION_DOWN,KeyCodes.VK_DOWN);
                  if(_loc2_)
                  {
                     _loc1_.RegisterKeyboardAction(InputManager.ACTION_LEFT,KeyCodes.VK_LEFT);
                     _loc1_.RegisterKeyboardAction(InputManager.ACTION_RIGHT,KeyCodes.VK_RIGHT);
                  }
                  _loc1_.RegisterKeyboardAction(InputManager.ACTION_UP,KeyCodes.VK_W);
                  if(!_loc2_)
                  {
                     break loop0;
                  }
               }
               _loc1_.RegisterKeyboardAction(InputManager.ACTION_DOWN,KeyCodes.VK_S);
               break loop0;
            }
            _loc1_.RegisterKeyboardAction(InputManager.ACTION_RIGHT,KeyCodes.VK_D);
            return;
         }
         _loc1_.RegisterKeyboardAction(InputManager.ACTION_LEFT,KeyCodes.VK_A);
         break loop1;
      }
      
      override protected function OnKeyDown(param1:KeyboardEvent) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc2_))
         {
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  §§push(param1.keyCode == KeyCodes.VK_ESCAPE);
                  if(_loc3_ || Boolean(param1))
                  {
                     var _temp_5:* = §§pop();
                     loop2:
                     while(true)
                     {
                        §§push(_temp_5);
                        if(_temp_5)
                        {
                           while(true)
                           {
                              if(_loc3_ || Boolean(param1))
                              {
                                 §§pop();
                                 if(!(_loc3_ || _loc2_))
                                 {
                                    break loop0;
                                 }
                                 §§push(m_world == null);
                                 if(_loc2_ && _loc3_)
                                 {
                                    break;
                                 }
                              }
                              §§push(!§§pop());
                              if(!_loc2_)
                              {
                                 break;
                              }
                              break loop2;
                           }
                        }
                        if(§§pop())
                        {
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(this.m_currentMode is SelectMode);
                              break;
                           }
                           break loop0;
                        }
                        break loop1;
                     }
                  }
                  if(§§pop())
                  {
                     break;
                  }
                  if(!_loc2_)
                  {
                     break loop0;
                  }
               }
               super.OnKeyDown(param1);
            }
            this.SetMode(new SelectMode());
            if(!(_loc2_ && _loc2_))
            {
               break loop1;
            }
         }
      }
      
      override protected function DestroyGame() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(!(_loc2_ && Boolean(_loc2_)))
               {
                  super.DestroyGame();
                  if(_loc1_ || _loc1_)
                  {
                     while(true)
                     {
                        §§push(this.m_currentMode);
                        if(_loc1_ || Boolean(this))
                        {
                           if(§§pop() == null)
                           {
                              break;
                           }
                           if(_loc2_ && Boolean(this))
                           {
                              break loop1;
                           }
                           §§push(this.m_currentMode);
                        }
                        §§pop().Dispose();
                        break;
                     }
                     this.m_guestSpawner = null;
                     if(_loc2_)
                     {
                        break loop0;
                     }
                  }
                  this.m_gui.DestroyAsRoot();
               }
               this.m_gui = null;
               this.m_gameStatus = null;
               this.m_reputationManager = null;
               break loop0;
            }
            m_container.removeChild(this.m_infoBar);
            this.m_infoBar = null;
            §§goto(addr00aa);
         }
         if(this.m_infoBar != null)
         {
            if(_loc1_ || _loc1_)
            {
               break loop1;
            }
            §§goto(addr00f0);
         }
         addr00aa:
         this.m_guiContainer.parent.removeChild(this.m_guiContainer);
         this.m_guiContainer = null;
         while(true)
         {
            if(_loc1_)
            {
               this.m_tutorialContainer.parent.removeChild(this.m_tutorialContainer);
               this.m_tutorialContainer = null;
               this.m_tutorial = null;
               if(!_loc1_)
               {
                  break;
               }
            }
            this.m_floorDisplayer = null;
            break;
         }
         addr00f0:
      }
      
      override protected function InitCameraController() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_ || Boolean(this))
            {
               m_cameraController = new HotelCameraController(m_camera,this);
               if(!_loc1_)
               {
                  break;
               }
            }
            m_camera.SetPositionXY(Config.GetLeftBorderPos(this.m_gameStatus) + 320,m_world.GetHeight() - m_camera.GetHeight() * 0.5);
            break;
         }
      }
      
      private function OnIncome(param1:IncomeEvent) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         §§push(param1.service.GetTemplate().GetFriendlyName());
         if(!_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc5_)
               {
                  §§push(this.m_gameStatus);
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§push(this.m_gameStatus.money);
                  if(!_loc4_)
                  {
                     §§push(§§pop() + param1.amount);
                  }
                  §§pop().money = §§pop();
                  if(!(_loc5_ || Boolean(_loc2_)))
                  {
                     break loop0;
                  }
               }
               §§push(this.m_gameStatus);
               break;
            }
            §§pop().curMonthIncomes[_loc2_] = (this.m_gameStatus.curMonthIncomes[_loc2_] || 0) + param1.amount;
            break;
         }
         var _loc3_:Entity = new Entity(m_world.GetEntityTemplates().GetTemplateByFriendlyName("Payment"));
         while(true)
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               (_loc3_.GetGraphic() as PaymentGraphic).SetAmount(param1.amount);
               if(!_loc5_)
               {
                  break;
               }
            }
            _loc3_.SetPositionXY(param1.entity.GetX(),param1.entity.GetY());
            if(!_loc4_)
            {
               m_world.AddEntity(_loc3_);
            }
            break;
         }
      }
      
      public function Charge(param1:int, param2:Point) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         if(_loc4_ || Boolean(param2))
         {
            §§push(this.m_gameStatus);
            §§push(this.m_gameStatus.money);
            if(!_loc5_)
            {
               §§push(§§pop() - param1);
            }
            §§pop().money = §§pop();
         }
         var _loc3_:Entity = new Entity(m_world.GetEntityTemplates().GetTemplateByFriendlyName("Payment"));
         while(true)
         {
            if(_loc4_ || Boolean(param2))
            {
               (_loc3_.GetGraphic() as PaymentGraphic).SetAmount(-param1);
               if(_loc5_)
               {
                  break;
               }
            }
            _loc3_.SetPosition(param2);
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               m_world.AddEntity(_loc3_);
            }
            break;
         }
      }
      
      override protected function OnMouseDown(param1:MouseEvent) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§push(param1.target == m_container);
                  if(_loc2_ || _loc2_)
                  {
                     var _temp_3:* = §§pop();
                     §§push(_temp_3);
                     if(_temp_3)
                     {
                        if(!_loc3_)
                        {
                           §§pop();
                           if(_loc3_ && _loc2_)
                           {
                              break loop0;
                           }
                           §§push(this.m_currentMode);
                           if(!_loc2_)
                           {
                              break;
                           }
                           §§push(§§pop() == null);
                           if(!_loc3_)
                           {
                              §§push(!§§pop());
                           }
                        }
                     }
                  }
                  if(!§§pop())
                  {
                     break loop0;
                  }
                  if(_loc3_)
                  {
                     break loop0;
                  }
               }
               §§push(this.m_currentMode);
               break;
            }
            §§pop().OnScreenMouseDown(param1);
            break;
         }
      }
      
      override protected function OnDeactivate(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc3_)
         {
            this.m_gui.SetDialog(new PauseWindow(this));
         }
      }
      
      private function DayEnded() : void
      {
         var _temp_1:* = true;
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = _temp_1;
         var _loc2_:String = null;
         var _loc3_:ServiceBehaviour = null;
         var _loc4_:* = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:* = NaN;
         var _loc7_:int = 0;
         var _loc8_:* = NaN;
         while(true)
         {
            loop3:
            while(true)
            {
               loop13:
               while(true)
               {
                  while(true)
                  {
                     if(_loc12_ || Boolean(_loc3_))
                     {
                        §§push(this.m_gameStatus);
                        if(!_loc11_)
                        {
                           §§push(§§pop().borrowedMoney);
                           if(!_loc12_)
                           {
                              break;
                           }
                           if(§§pop() > 0)
                           {
                              var _temp_20:* = Math.min(this.m_gameStatus.loanSize / 365,this.m_gameStatus.borrowedMoney);
                              §§push(_temp_20);
                              §§push(_temp_20);
                              if(_loc11_)
                              {
                                 break loop13;
                              }
                              _loc4_ = §§pop();
                              §§push(Config.loanPercent);
                              if(!_loc12_)
                              {
                                 break loop13;
                              }
                              §§push(§§pop() * §§pop());
                              if(_loc11_)
                              {
                                 break loop3;
                              }
                              _loc5_ = §§pop();
                              if(!(_loc12_ || Boolean(_loc2_)))
                              {
                                 continue loop11;
                              }
                           }
                           else
                           {
                              §§goto(addr0127);
                           }
                        }
                        else
                        {
                           §§goto(addr00de);
                        }
                     }
                     §§push(_loc4_);
                     §§push(_loc5_);
                     break loop13;
                  }
                  §§push(Number(§§pop()));
                  break loop3;
               }
               §§push(§§pop() + §§pop());
               break loop14;
            }
            _loc6_ = §§pop();
            continue loop11;
         }
         loop4:
         while(true)
         {
            loop5:
            while(true)
            {
               loop6:
               while(true)
               {
                  loop11:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this.m_gameStatus);
                        if(_loc12_)
                        {
                           §§push(this.m_gameStatus);
                           if(_loc11_)
                           {
                              break;
                           }
                           §§push(§§pop().borrowedMoney);
                           if(_loc11_ && Boolean(_loc3_))
                           {
                              break loop11;
                           }
                           §§push(_loc4_);
                           if(_loc11_)
                           {
                              break loop6;
                           }
                           §§push(§§pop() - §§pop());
                           if(_loc11_)
                           {
                              break loop5;
                           }
                           §§pop().borrowedMoney = §§pop();
                           §§push(this.m_gameStatus);
                           if(!_loc12_)
                           {
                              break loop4;
                           }
                        }
                        addr00de:
                        §§push(this.m_gameStatus);
                        if(_loc12_)
                        {
                           break;
                        }
                        §§goto(addr0118);
                     }
                     §§push(§§pop().money);
                     if(!_loc12_)
                     {
                        break;
                     }
                     §§push(_loc6_);
                     if(!(_loc11_ && Boolean(_loc1_)))
                     {
                        break loop6;
                     }
                     §§goto(addr0123);
                  }
                  §§pop().money = §§pop();
                  §§push(this.m_gameStatus);
                  break loop4;
               }
               §§push(§§pop() - §§pop());
               if(_loc12_ || Boolean(_loc3_))
               {
                  break loop11;
               }
               break;
            }
            §§pop().curMonthLoanPayment = §§pop();
            addr0127:
            §§push(Utils.GetDaysInMonth(this.m_gameStatus.date.month,this.m_gameStatus.date.fullYear));
            if(_loc12_)
            {
               §§push(int(§§pop()));
            }
            var _loc1_:* = §§pop();
            var _loc9_:int = 0;
            var _loc10_:* = Config.keepCosts;
            loop0:
            while(true)
            {
               §§push(§§hasnext(_loc10_,_loc9_));
               if(!(_loc12_ || Boolean(this)))
               {
                  break;
               }
               if(!§§pop())
               {
                  if(_loc12_ || Boolean(_loc2_))
                  {
                     while(true)
                     {
                        if(!(_loc11_ && Boolean(_loc2_)))
                        {
                           if(!(_loc12_ || Boolean(this)))
                           {
                              break;
                           }
                           _loc9_ = 0;
                           if(_loc12_ || Boolean(_loc2_))
                           {
                              _loc10_ = this.m_query.GetServices();
                              while(true)
                              {
                                 §§push(§§hasnext(_loc10_,_loc9_));
                                 break loop0;
                              }
                              addr02c6:
                              addr02bf:
                           }
                        }
                        break;
                     }
                     return;
                  }
                  §§goto(addr02c6);
               }
               else
               {
                  _loc2_ = §§nextname(_loc9_,_loc10_);
                  loop8:
                  while(true)
                  {
                     if(_loc12_ || Boolean(this))
                     {
                        _loc7_ = int(Config.keepCosts[_loc2_]);
                        if(_loc12_ || Boolean(_loc2_))
                        {
                           loop9:
                           while(true)
                           {
                              while(true)
                              {
                                 §§push(Number(_loc7_) * this.m_query.GetEntitiesByTemplateName(_loc2_).length);
                                 if(!(_loc11_ && Boolean(_loc1_)))
                                 {
                                    §§push(_loc1_);
                                    if(!_loc12_)
                                    {
                                       break;
                                    }
                                    §§push(§§pop() / §§pop());
                                    if(!(_loc11_ && Boolean(_loc2_)))
                                    {
                                       §§push(Number(§§pop()));
                                       if(!(_loc12_ || Boolean(_loc2_)))
                                       {
                                          break loop9;
                                       }
                                    }
                                 }
                                 _loc8_ = §§pop();
                                 §§push(_loc8_);
                                 break loop9;
                              }
                              if(§§pop() <= §§pop())
                              {
                                 continue loop0;
                              }
                              if(_loc11_)
                              {
                                 break loop8;
                              }
                           }
                           §§push(0);
                           break loop10;
                        }
                        break;
                     }
                     §§push(this.m_gameStatus);
                     if(_loc12_ || Boolean(_loc1_))
                     {
                        §§pop().curMonthCosts[_loc2_] = (this.m_gameStatus.curMonthCosts[_loc2_] || 0) + _loc8_;
                        if(!_loc11_)
                        {
                           break;
                        }
                        continue loop0;
                     }
                     addr0220:
                     §§push(this.m_gameStatus.money);
                     if(!_loc11_)
                     {
                        §§push(§§pop() - _loc8_);
                     }
                     §§pop().money = §§pop();
                     continue loop0;
                  }
                  §§goto(addr0220);
               }
            }
            if(§§pop())
            {
               _loc3_ = §§nextvalue(_loc9_,_loc10_);
               if(!(_loc11_ && Boolean(_loc2_)))
               {
                  _loc3_.UpdateStats(_loc1_);
               }
               §§goto(addr02bf);
            }
            §§goto(addr02c6);
         }
         addr0118:
         §§push(this.m_gameStatus.curMonthLoanPayment);
         if(_loc12_)
         {
            addr0123:
            §§push(§§pop() + _loc6_);
         }
         break loop5;
      }
      
      private function IsPaused() : Boolean
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc2_)
               {
                  §§push(this.m_gui);
                  if(!(_loc1_ || Boolean(_loc2_)))
                  {
                     break;
                  }
                  §§push(§§pop().GetDialog() is PauseWindow);
                  if(!(_loc1_ || Boolean(this)))
                  {
                     break loop0;
                  }
                  var _temp_3:* = §§pop();
                  §§push(_temp_3);
                  if(_temp_3)
                  {
                     break loop0;
                  }
                  if(!(_loc1_ || Boolean(_loc2_)))
                  {
                     break loop0;
                  }
                  §§pop();
               }
               §§push(this.m_gui);
               break;
            }
            return §§pop().GetDialog() is LoadWindow;
         }
         return §§pop();
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               while(true)
               {
                  if(this.m_infoBar != null)
                  {
                     if(!_loc3_)
                     {
                        break loop0;
                     }
                     this.m_infoBar.htmlText = "FPS: " + FPSCounter.Instance().GetFPS() + "   RAM: " + int(System.totalMemory / 1024 / 1024) + "   Atlases: " + PersonGraphic.m_atlas.GetAtlasBitmaps().length + "   Ver: " + Capabilities.version;
                     if(!(_loc3_ || _loc3_))
                     {
                        break;
                     }
                  }
                  this.m_tutorialContainer.visible = !(this.m_gui.GetDialog() is PauseWindow || this.m_gui.GetDialog() is SaveWindow || this.m_gui.GetDialog() is YesNoWindow);
                  if(_loc3_ || _loc2_)
                  {
                     break;
                  }
                  break loop0;
               }
            }
            if(!this.IsPaused())
            {
               if(!_loc2_)
               {
                  super.Update(param1);
               }
            }
            break;
         }
      }
      
      override protected function UpdateGame(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:* = NaN;
         this.m_gui.Update(param1);
         if(_loc6_)
         {
            while(true)
            {
               §§push(this.m_currentMode);
               if(_loc6_ || Boolean(_loc3_))
               {
                  if(§§pop() == null)
                  {
                     break;
                  }
                  §§push(this.m_currentMode);
               }
               §§pop().Update(param1);
               break;
            }
            this.FlashTutor(param1);
            if(_loc6_ || Boolean(_loc2_))
            {
               while(true)
               {
                  §§push(param1);
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     §§push(§§pop() * this.m_timeScale);
                     if(_loc6_)
                     {
                        §§push(Number(§§pop()));
                        if(_loc5_)
                        {
                           break;
                        }
                     }
                  }
                  param1 = §§pop();
                  this.m_tutorial.Update(param1);
                  §§push(param1);
                  break;
               }
               if(§§pop() == 0)
               {
                  §§goto(addr0088);
               }
            }
            this.m_guestSpawner.Update(param1);
            this.m_reputationManager.Update(param1);
            §§push(this.m_gameStatus);
            §§push(this.m_gameStatus.dayTimer);
            if(!(_loc5_ && Boolean(param1)))
            {
               §§push(§§pop() + param1);
            }
            §§pop().dayTimer = §§pop();
            while(true)
            {
               loop8:
               while(true)
               {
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
                              loop17:
                              while(true)
                              {
                                 while(true)
                                 {
                                    loop19:
                                    while(true)
                                    {
                                       loop20:
                                       while(true)
                                       {
                                          §§push(this.m_gameStatus.dayTimer);
                                          if(!_loc5_)
                                          {
                                             loop1:
                                             while(true)
                                             {
                                                §§push(Config.secondsPerDay);
                                                if(!(_loc6_ || Boolean(param1)))
                                                {
                                                   break loop15;
                                                }
                                                loop21:
                                                while(true)
                                                {
                                                   loop22:
                                                   while(true)
                                                   {
                                                      while(true)
                                                      {
                                                         if(§§pop() <= §§pop())
                                                         {
                                                            if(_loc5_ && Boolean(param1))
                                                            {
                                                               break loop20;
                                                            }
                                                            §§push(this.m_gameStatus);
                                                            §§push(this.m_gameStatus);
                                                            if(_loc6_ || Boolean(_loc3_))
                                                            {
                                                               §§push(§§pop().timeSinceStarsIncreased);
                                                               if(_loc5_)
                                                               {
                                                                  break loop21;
                                                               }
                                                               continue loop11;
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(this.m_gameStatus);
                                                            if(_loc5_ && Boolean(this))
                                                            {
                                                               break loop14;
                                                            }
                                                            §§push(§§pop().day);
                                                            if(!(_loc6_ || Boolean(_loc2_)))
                                                            {
                                                               break loop13;
                                                            }
                                                            §§push(Config.graphSnapshotInterval);
                                                            if(!_loc6_)
                                                            {
                                                               break loop8;
                                                            }
                                                            §§push(§§pop() % §§pop());
                                                            if(_loc5_)
                                                            {
                                                               break;
                                                            }
                                                            loop24:
                                                            while(true)
                                                            {
                                                               while(true)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(0);
                                                                     if(!(_loc5_ && Boolean(param1)))
                                                                     {
                                                                        if(§§pop() != §§pop())
                                                                        {
                                                                           break;
                                                                        }
                                                                        if(_loc5_)
                                                                        {
                                                                           continue loop27;
                                                                        }
                                                                        §§push(this.m_gameStatus.date.valueOf() / 1000);
                                                                        if(_loc5_ && Boolean(_loc3_))
                                                                        {
                                                                           break loop24;
                                                                        }
                                                                        §§push(60);
                                                                        if(!(_loc6_ || Boolean(this)))
                                                                        {
                                                                           break loop1;
                                                                        }
                                                                     }
                                                                     §§push(§§pop() / §§pop());
                                                                     if(!(_loc5_ && Boolean(param1)))
                                                                     {
                                                                        §§push(60);
                                                                        if(_loc6_ || Boolean(_loc2_))
                                                                        {
                                                                           §§push(§§pop() / §§pop());
                                                                           §§push(24);
                                                                           if(_loc6_ || Boolean(_loc3_))
                                                                           {
                                                                              break loop1;
                                                                           }
                                                                           break loop16;
                                                                        }
                                                                        break loop1;
                                                                     }
                                                                     continue loop1;
                                                                  }
                                                                  this.DayEnded();
                                                                  var _loc3_:* = this.m_gameStatus.date;
                                                                  var _loc4_:* = _loc3_.date + 1;
                                                                  if(_loc6_ || Boolean(this))
                                                                  {
                                                                     _loc3_.date = _loc4_;
                                                                  }
                                                                  _loc3_ = this.m_gameStatus;
                                                                  §§push(_loc3_.day);
                                                                  if(_loc6_ || Boolean(_loc3_))
                                                                  {
                                                                     §§push(§§pop() + 1);
                                                                  }
                                                                  _loc4_ = §§pop();
                                                                  if(!(_loc5_ && Boolean(this)))
                                                                  {
                                                                     _loc3_.day = _loc4_;
                                                                  }
                                                                  §§push(this.m_gameStatus);
                                                                  if(!_loc6_)
                                                                  {
                                                                     break loop22;
                                                                  }
                                                                  if(§§pop().date.date == 1)
                                                                  {
                                                                     §§goto(addr0295);
                                                                  }
                                                                  §§goto(addr029a);
                                                               }
                                                               loop27:
                                                               while(true)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(this.m_chartData);
                                                                     if(!_loc5_)
                                                                     {
                                                                        §§pop().AddPoint("money",new Point(_loc2_,this.m_gameStatus.money));
                                                                        if(!(_loc6_ || Boolean(_loc2_)))
                                                                        {
                                                                           break;
                                                                        }
                                                                        §§push(this.m_chartData);
                                                                        if(!_loc6_)
                                                                        {
                                                                           break loop27;
                                                                        }
                                                                     }
                                                                     §§pop().AddPoint("rep",new Point(_loc2_,this.m_gameStatus.reputation));
                                                                     §§push(this.m_chartData);
                                                                     if(!(_loc5_ && Boolean(_loc2_)))
                                                                     {
                                                                        break loop27;
                                                                     }
                                                                     §§goto(addr01fe);
                                                                  }
                                                                  addr0295:
                                                                  this.NewMonthBegin();
                                                                  addr029a:
                                                                  §§push(this.m_gameStatus);
                                                                  if(_loc5_)
                                                                  {
                                                                     break loop19;
                                                                  }
                                                                  §§push(this.m_gameStatus);
                                                                  if(_loc6_ || Boolean(_loc3_))
                                                                  {
                                                                     §§push(§§pop().dayTimer);
                                                                     if(_loc5_ && Boolean(_loc2_))
                                                                     {
                                                                        break loop9;
                                                                     }
                                                                     §§push(Config.secondsPerDay);
                                                                     if(!_loc5_)
                                                                     {
                                                                        §§push(§§pop() - §§pop());
                                                                        if(!(_loc5_ && Boolean(param1)))
                                                                        {
                                                                           §§pop().dayTimer = §§pop();
                                                                           if(!(_loc5_ && Boolean(this)))
                                                                           {
                                                                              continue loop20;
                                                                           }
                                                                           continue loop6;
                                                                        }
                                                                        continue loop11;
                                                                     }
                                                                     §§goto(addr0395);
                                                                  }
                                                               }
                                                               §§pop().AddPoint("guests",new Point(_loc2_.valueOf(),this.m_query.GetTotalGuestsCount()));
                                                               if(!_loc5_)
                                                               {
                                                                  addr01fe:
                                                                  this.m_chartData.AddPoint("rooms",new Point(_loc2_.valueOf(),this.m_query.GetTotalGuestRoomsCount()));
                                                                  break loop26;
                                                               }
                                                               break loop17;
                                                            }
                                                            §§push(Number(§§pop()));
                                                            if(!_loc6_)
                                                            {
                                                               break;
                                                            }
                                                            _loc2_ = §§pop();
                                                            if(_loc6_ || Boolean(this))
                                                            {
                                                               break loop25;
                                                            }
                                                            §§goto(addr035d);
                                                         }
                                                         §§goto(addr0383);
                                                      }
                                                   }
                                                   §§goto(addr03a2);
                                                }
                                                §§goto(addr0394);
                                             }
                                             §§push(§§pop() / §§pop());
                                             break loop24;
                                          }
                                          §§goto(addr03a5);
                                       }
                                       §§goto(addr0422);
                                    }
                                    §§goto(addr0447);
                                 }
                                 §§goto(addr0452);
                              }
                              §§goto(addr03b4);
                           }
                           §§goto(addr03aa);
                        }
                        §§goto(addr03b0);
                     }
                     §§goto(addr0425);
                  }
                  §§goto(addr047c);
               }
               if(§§pop() == §§pop())
               {
                  if(!_loc5_)
                  {
                     continue loop6;
                  }
                  addr0425:
                  this.m_gameStatus.winDate.setTime(this.m_gameStatus.date.valueOf());
                  addr0422:
                  if(!(_loc6_ || Boolean(param1)))
                  {
                     break loop6;
                  }
               }
               addr0447:
               §§push(this.m_gameStatus);
               §§push(0);
               if(_loc5_)
               {
                  break loop5;
               }
               §§pop().timeSinceStarsIncreased = §§pop();
               §§goto(addr0452);
            }
            loop9:
            while(true)
            {
               loop10:
               while(true)
               {
                  loop11:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(param1);
                        if(!_loc5_)
                        {
                           §§push(§§pop() + §§pop());
                           if(!_loc6_)
                           {
                              break loop9;
                           }
                           §§pop().timeSinceStarsIncreased = §§pop();
                           if(_loc5_ && Boolean(_loc2_))
                           {
                              break;
                           }
                           if(StarChecker.IsStarCriteriaMet(this))
                           {
                              if(!_loc6_)
                              {
                                 break loop11;
                              }
                              §§push(this.m_gameStatus);
                              if(_loc5_ && Boolean(param1))
                              {
                                 break loop10;
                              }
                              §§push(this.m_gameStatus.timeStarCriteriaMet);
                              if(_loc5_ && Boolean(_loc2_))
                              {
                                 break loop9;
                              }
                              §§push(param1);
                           }
                           else
                           {
                              §§goto(addr04f1);
                              §§push(this.m_gameStatus);
                           }
                        }
                        addr0395:
                        §§push(§§pop() + §§pop());
                        break loop9;
                     }
                     §§goto(addr03d5);
                  }
                  §§goto(addr04a7);
               }
               §§push(0);
               if(!(_loc5_ && Boolean(param1)))
               {
                  break loop5;
               }
               break loop4;
            }
            §§pop().timeStarCriteriaMet = §§pop();
            if(!_loc5_)
            {
               addr03b0:
               addr03aa:
               addr03a2:
               addr03a5:
               if(this.m_gameStatus.timeStarCriteriaMet > Config.daysToIncreaseStars * Config.secondsPerDay)
               {
                  addr03b4:
                  _loc3_ = this.m_gameStatus;
                  §§push(_loc3_.stars);
                  if(!_loc5_)
                  {
                     §§push(§§pop() + 1);
                  }
                  _loc4_ = §§pop();
                  if(!_loc5_)
                  {
                     _loc3_.stars = _loc4_;
                  }
                  addr04f1:
                  addr03d5:
                  §§push(this.m_gameStatus);
                  if(!_loc5_)
                  {
                     §§push(§§pop().stars);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        §§push(5);
                        if(!(_loc5_ && Boolean(_loc2_)))
                        {
                           break loop8;
                        }
                        §§goto(addr047e);
                     }
                     addr047c:
                     addr047e:
                     if(§§pop() == §§pop())
                     {
                        this.SetMode(new DialogBasedMode(new WinWindow(this),"cursor"));
                        if(_loc5_ && Boolean(_loc2_))
                        {
                           break loop6;
                        }
                        addr04a7:
                     }
                     else
                     {
                        this.SetMode(new DialogBasedMode(new GotStarWindow(this),"cursor"));
                     }
                     Sounds.PlayStarGot();
                     Tracker.Message("Star got " + this.m_gameStatus.stars);
                     if(_loc6_)
                     {
                        break loop6;
                     }
                     return;
                     §§push(5);
                  }
                  §§push(0);
                  break loop4;
               }
               break loop6;
            }
            addr0452:
            §§push(this.m_gameStatus);
            if(!(_loc5_ && Boolean(this)))
            {
               break loop10;
            }
            §§goto(addr04f1);
         }
         addr0088:
      }
      
      override protected function UpdateWorld(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            §§push(this);
            §§push(param1);
            if(_loc3_)
            {
               §§push(§§pop() * this.m_timeScale);
            }
            §§pop().super.UpdateWorld(§§pop());
         }
      }
      
      private function NewMonthBegin() : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc1_:ServiceBehaviour = null;
         var _loc2_:Object = null;
         if(!_loc5_)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_gameStatus);
                     if(!_loc5_)
                     {
                        §§push(this.m_gameStatus);
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           §§pop().prevMonthCosts = §§pop().curMonthCosts;
                           if(_loc5_ && Boolean(_loc1_))
                           {
                              break;
                           }
                           §§push(this.m_gameStatus);
                           if(!(_loc6_ || Boolean(_loc2_)))
                           {
                              break loop1;
                           }
                           §§push(this.m_gameStatus);
                           if(!_loc6_)
                           {
                              break loop2;
                           }
                        }
                        §§pop().prevMonthIncomes = §§pop().curMonthIncomes;
                        §§push(this.m_gameStatus);
                        if(!(_loc6_ || Boolean(this)))
                        {
                           break loop1;
                        }
                     }
                     §§push(this.m_gameStatus);
                     break loop2;
                  }
                  §§goto(addr00b5);
               }
               §§pop().prevMonthLoanPayment = §§pop().curMonthLoanPayment;
               §§push(this.m_gameStatus);
               if(_loc6_)
               {
                  §§pop().curMonthCosts = new Dictionary();
                  §§push(this.m_gameStatus);
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     break;
                  }
               }
               §§goto(addr00b8);
            }
            §§pop().curMonthIncomes = new Dictionary();
            addr00b8:
            this.m_gameStatus.curMonthLoanPayment = 0;
            addr00b5:
         }
         var _loc3_:int = 0;
         for each(_loc1_ in this.m_query.GetServices())
         {
            if(_loc6_ || Boolean(_loc3_))
            {
               _loc1_.NewMonth();
            }
         }
         _loc2_ = {};
         while(true)
         {
            if(_loc6_)
            {
               this.Save(_loc2_);
               if(!_loc5_)
               {
                  ProgressManager.Instance().SaveGame(Config.AutoSaveSlot,_loc2_);
                  if(_loc5_ && Boolean(_loc2_))
                  {
                     break;
                  }
                  this.m_gui.Autosaved();
                  if(_loc5_)
                  {
                     break;
                  }
               }
            }
            §§push(Tracker);
            §§push("New month " + Utils.FormatDate(this.m_gameStatus.date) + " reputation ");
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               §§push(§§pop() + int(this.m_gameStatus.reputation) + " money " + int(this.m_gameStatus.money) + " borrowed " + int(this.m_gameStatus.borrowedMoney) + " guests ");
            }
            loop5:
            while(true)
            {
               while(true)
               {
                  §§push(this.m_query);
                  if(!_loc5_)
                  {
                     §§push(§§pop().GetTotalGuestsCount());
                     if(_loc5_ && Boolean(this))
                     {
                        break;
                     }
                     §§push(§§pop() + §§pop() + " rooms ");
                     if(!(_loc6_ || Boolean(_loc2_)))
                     {
                        break loop5;
                     }
                     §§push(this.m_query);
                  }
                  §§push(§§pop().GetTotalGuestRoomsCount());
                  break;
               }
               §§push(§§pop() + §§pop());
               break;
            }
            §§pop().Message(§§pop());
            break;
         }
      }
      
      override protected function ClearScreen() : void
      {
      }
      
      override protected function RenderWorld() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(this.IsPaused())
         {
            return;
         }
         super.RenderWorld();
         this.m_floorDisplayer.Render(m_screen.bitmapData);
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc1_)
               {
                  §§push(this.m_currentMode);
                  if(_loc2_ && Boolean(_loc2_))
                  {
                     break;
                  }
                  if(§§pop() == null)
                  {
                     break loop0;
                  }
                  if(!_loc1_)
                  {
                     break loop0;
                  }
               }
               §§push(this.m_currentMode);
               break;
            }
            §§pop().Render();
            break;
         }
      }
      
      public function GetGameStatus() : GameStatus
      {
         return this.m_gameStatus;
      }
      
      public function GetReputationManager() : ReputationManager
      {
         return this.m_reputationManager;
      }
      
      public function SetMode(param1:Mode) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         Tracker.Message("Mode set " + Utils.GetShortClassName(param1));
         while(true)
         {
            §§push(this.m_currentMode);
            if(_loc2_ || Boolean(_loc3_))
            {
               if(§§pop() == null)
               {
                  break;
               }
               §§push(this.m_currentMode);
            }
            §§pop().Dispose();
            break;
         }
         param1.SetGameLogic(this);
         param1.Init();
         if(!(_loc3_ && _loc2_))
         {
            this.m_currentMode = param1;
         }
      }
      
      public function GetWorldQuery() : WorldQuery
      {
         return this.m_query;
      }
      
      public function Save(param1:Object) : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc2_:Entity = null;
         var _loc3_:WorldXmlSerializer = null;
         var _loc4_:PersonBehaviour = null;
         if(_loc8_)
         {
            param1.progress = this.m_gameStatus.SaveToXML();
         }
         for each(_loc2_ in m_world.GetEntities())
         {
            _loc4_ = _loc2_.GetBehaviourByClass(PersonBehaviour) as PersonBehaviour;
            if(_loc4_ != null)
            {
               if(!_loc7_)
               {
                  _loc4_.OnBeforeSave();
               }
            }
         }
         _loc3_ = new WorldXmlSerializer();
         while(true)
         {
            if(!(_loc7_ && Boolean(_loc3_)))
            {
               param1.world = _loc3_.SerializeWorld(m_world).toString();
               if(_loc7_ && Boolean(param1))
               {
                  break;
               }
            }
            param1.metaData = {
               "saveName":this.m_gameStatus.hotelName,
               "money":this.m_gameStatus.money,
               "day":this.m_gameStatus.day,
               "gameTime":this.m_gameStatus.date.valueOf(),
               "realTime":new Date().valueOf(),
               "stars":this.m_gameStatus.stars
            };
            break;
         }
      }
      
      public function OnAfterLoad() : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc1_:Entity = null;
         var _loc2_:PersonBehaviour = null;
         var _loc3_:int = 0;
         for each(_loc1_ in m_world.GetEntities())
         {
            _loc2_ = _loc1_.GetBehaviourByClass(PersonBehaviour) as PersonBehaviour;
            if(_loc6_ || Boolean(_loc3_))
            {
               if(_loc2_ != null)
               {
                  if(_loc6_)
                  {
                     _loc2_.OnAfterLoad();
                  }
               }
            }
         }
         if(!_loc5_)
         {
            this.m_gui.OnAfterLoad();
         }
      }
      
      public function GetChartData() : ChartData
      {
         return this.m_chartData;
      }
      
      public function GetTargetGuestCount() : Number
      {
         return Config.GetTargetGuestCountByReptation(this.m_gameStatus.reputation,this.m_query.GetTotalGuestRoomsCount());
      }
      
      public function GetGUI() : InGameGui
      {
         return this.m_gui;
      }
      
      public function GetCameraController() : HotelCameraController
      {
         return m_cameraController as HotelCameraController;
      }
      
      public function GetCurrentMode() : Mode
      {
         return this.m_currentMode;
      }
      
      public function ShowTutorial(param1:MovieClip) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(this.m_tutorialContainer.numChildren > 0)
         {
            throw new IllegalOperationError();
         }
         this.m_tutorialContainer.mouseEnabled = param1.mouseEnabled;
         this.m_tutorialContainer.mouseChildren = this.m_tutorialContainer.mouseChildren = param1.mouseChildren;
         if(_loc3_)
         {
            this.m_tutorialContainer.addChild(param1);
            this.m_tutorialFlashFrame = 0;
            this.FlashTutor(0.001);
         }
      }
      
      public function HideTutorial() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            if(this.m_tutorialContainer.numChildren != 1)
            {
               if(!(_loc1_ && _loc2_))
               {
                  throw new IllegalOperationError();
               }
            }
            this.m_tutorialContainer.removeChildAt(0);
         }
      }
      
      private function FlashTutor(param1:Number) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc4_:* = NaN;
         if(_loc5_ || Boolean(param1))
         {
            if(this.m_tutorialContainer.numChildren == 0)
            {
               if(!(_loc6_ && Boolean(this)))
               {
                  return;
               }
            }
         }
         var _loc2_:MovieClip = this.m_tutorialContainer.getChildAt(0) as MovieClip;
         if(_loc5_ || Boolean(_loc3_))
         {
            if(_loc2_ == null)
            {
               if(_loc5_ || Boolean(this))
               {
                  return;
               }
            }
         }
         var _loc3_:MovieClip = _loc2_.getChildByName("tutorial_text") as MovieClip;
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.currentFrame != this.m_tutorialFlashFrame)
         {
            this.m_tutorialFlashFrame = _loc3_.currentFrame;
            this.m_tutorialFlashTimer = 1;
            if(_loc5_ || Boolean(_loc3_))
            {
            }
         }
         else
         {
            §§push(this);
            §§push(Utils);
            §§push(this.m_tutorialFlashTimer);
            §§push(0);
            §§push(param1);
            if(_loc5_)
            {
               §§push(§§pop() * 2);
            }
            §§pop().m_tutorialFlashTimer = §§pop().AdvanceNumber(§§pop(),§§pop(),§§pop());
         }
         while(true)
         {
            §§push(this.m_tutorialFlashTimer);
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               §§push(0);
               if(_loc5_)
               {
                  if(§§pop() <= §§pop())
                  {
                     _loc3_.transform.colorTransform = s_defaultColorTransform;
                     §§goto(addr014b);
                  }
                  §§push(this.m_tutorialFlashTimer);
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§push(255);
               }
               §§push(§§pop() * §§pop());
               if(_loc6_)
               {
                  break;
               }
            }
            §§push(Number(§§pop()));
            break;
         }
         _loc4_ = §§pop();
         _loc3_.transform.colorTransform = new ColorTransform(1,1,1,1,_loc4_,_loc4_,_loc4_);
         if(_loc6_)
         {
         }
         addr014b:
      }
      
      public function GetTutorial() : Tutorial
      {
         return this.m_tutorial;
      }
   }
}

