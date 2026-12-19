package HotelCommon.GUI
{
   import FGKit.World.Entity;
   import FGKit.World.EntityTemplatesManager;
   import Hotel.Objects.Build_Window;
   import Hotel.Objects.Lock_Button;
   import Hotel.Objects.New_Room;
   import HotelCommon.Config;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Modes.BuildElevatorMode;
   import HotelCommon.Modes.BuildMode;
   import HotelCommon.StarChecker;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   
   public class BuildWindow extends Window
   {
      
      private static var m_iconBitmap:Bitmap;
      
      private static const s_categories:Object;
      
      private static const s_iconShifts:Object;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      while(true)
      {
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            m_iconBitmap = new Bitmap(new BitmapData(120,60,true,0));
            if(_loc2_)
            {
               break;
            }
         }
         s_categories = {
            "rooms":"sub_rooms",
            "utility":"sub_service",
            "food":"sub_food",
            "elevator":"sub_elevator",
            "health":"sub_health",
            "entertanment":"sub_entertainment"
         };
         if(_loc1_)
         {
            s_iconShifts = {
               "Reception":102,
               "Room_Lux":20,
               "Room_Lux_Pr":129,
               "Restaurant":38,
               "Gym":150,
               "BeautySalon":3,
               "Arcade":40,
               "Bowling":180,
               "Cinema":5,
               "DiscoBar":120,
               "RoofCafe":20,
               "Pool":20
            };
            if(!(_loc2_ && Boolean(BuildWindow)))
            {
               break;
            }
         }
         §§goto(addr014e);
      }
      
      private static const s_buttons:Object = {
         "standard":"Room",
         "lux":"Room_Lux",
         "pr_lux":"Room_Lux_Pr",
         "reception":"Reception",
         "laundry":"Laundry",
         "gym":"Gym",
         "beauty":"BeautySalon",
         "cafe":"Cafe",
         "restaurant":"Restaurant",
         "roof_cafe":"RoofCafe",
         "elevator_5p":"Elevator",
         "elevator_10p":"Elevator10",
         "elevator_staff":"ServiceElevator",
         "arcade":"Arcade",
         "bar":"DiscoBar",
         "internet_cafe":"Internet",
         "cinema":"Cinema",
         "bowling":"Bowling",
         "pool":"Pool"
      };
      
      addr014e:
      
      private var m_closeTimer:Number = -1;
      
      private var m_gui:Build_Window;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function BuildWindow(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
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
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = _temp_1;
         var _loc1_:* = null;
         var _loc2_:* = null;
         var _loc3_:Boolean = false;
         var _loc4_:MovieClip = null;
         var _loc5_:* = 0;
         var _loc6_:SimpleButton = null;
         var _loc7_:MovieClip = null;
         if(!(_loc10_ && Boolean(this)))
         {
            this.m_gui = new Build_Window();
            if(_loc11_ || Boolean(this))
            {
               this.m_gui.exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
            }
         }
         var _loc8_:* = 0;
         var _loc9_:* = s_categories;
         loop0:
         for(_loc8_ in _loc9_)
         {
            loop3:
            while(true)
            {
               loop4:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc8_);
                     if(_loc11_)
                     {
                        _loc1_ = §§pop();
                        if(!(_loc11_ || Boolean(this)))
                        {
                           break loop3;
                        }
                        §§push(this.m_gui);
                        if(_loc10_ && Boolean(_loc2_))
                        {
                           break;
                        }
                        §§push(_loc1_);
                        if(!_loc11_)
                        {
                           break loop4;
                        }
                        §§pop().getChildByName(§§pop()).addEventListener(MouseEvent.CLICK,this.OnCategoryClicked,false,0,true);
                        if(_loc10_ && Boolean(_loc2_))
                        {
                           break loop3;
                        }
                        §§push(s_categories[_loc1_]);
                     }
                     _loc2_ = §§pop();
                     if(!(_loc10_ && Boolean(_loc2_)))
                     {
                        break loop3;
                     }
                     §§goto(addr00e7);
                  }
                  §§goto(addr00eb);
               }
               _loc4_ = §§pop().getChildByName(§§pop()) as MovieClip;
               _loc4_.visible = false;
               if(!(_loc10_ && Boolean(_loc1_)))
               {
                  §§push(0);
                  if(_loc11_ || Boolean(_loc1_))
                  {
                     _loc5_ = §§pop();
                     if(_loc10_ && Boolean(_loc1_))
                     {
                        continue loop0;
                     }
                     while(true)
                     {
                     }
                     break loop0;
                     addr025a:
                  }
                  if(§§pop() < _loc4_.numChildren)
                  {
                     _loc6_ = _loc4_.getChildAt(_loc5_) as SimpleButton;
                     §§push(_loc6_ == null);
                     if(!(_loc10_ && _loc3_))
                     {
                        var _temp_10:* = !§§pop();
                        while(true)
                        {
                           §§push(_temp_10);
                           if(_temp_10)
                           {
                              §§pop();
                              addr0162:
                              §§push(s_buttons[_loc6_.name] != null);
                              if(!_loc10_)
                              {
                                 addr0169:
                                 if(§§pop())
                                 {
                                    addr0183:
                                    if(StarChecker.IsAllowedToBuild(s_buttons[_loc6_.name],this.m_gameLogic))
                                    {
                                       _loc6_.addEventListener(MouseEvent.CLICK,this.OnBuildClicked,false,0,true);
                                       _loc6_.addEventListener(MouseEvent.MOUSE_OVER,this.OnBuildHover,false,0,true);
                                       _loc6_.addEventListener(MouseEvent.MOUSE_OUT,this.OnBuildOut,false,0,true);
                                       if(!(_loc10_ && Boolean(_loc2_)))
                                       {
                                          _loc3_ = true;
                                       }
                                       if(StarChecker.IsNewToBuild(s_buttons[_loc6_.name],this.m_gameLogic))
                                       {
                                          if(_loc11_)
                                          {
                                             _loc7_ = new New_Room();
                                             if(!(_loc10_ && Boolean(_loc1_)))
                                             {
                                                _loc6_.parent.addChild(_loc7_);
                                                if(_loc11_)
                                                {
                                                   _loc7_.x = _loc6_.x;
                                                   if(_loc11_ || Boolean(_loc1_))
                                                   {
                                                      addr0237:
                                                      _loc7_.y = _loc6_.y;
                                                   }
                                                }
                                                addr0258:
                                                _loc5_++;
                                                §§goto(addr025a);
                                                addr023f:
                                             }
                                             §§goto(addr0237);
                                          }
                                          §§goto(addr0258);
                                       }
                                       §§goto(addr023f);
                                    }
                                    this.Lock(_loc6_);
                                    if(_loc11_ || Boolean(_loc1_))
                                    {
                                       §§goto(addr0258);
                                    }
                                    §§goto(addr025a);
                                 }
                                 §§goto(addr0258);
                              }
                              §§goto(addr0183);
                           }
                           §§goto(addr0169);
                        }
                        addr0265:
                        if(!(_loc10_ && _loc3_))
                        {
                           addr0273:
                           if(_loc3_)
                           {
                           }
                        }
                        continue loop0;
                     }
                     §§goto(addr0162);
                  }
                  §§goto(addr0265);
               }
               §§goto(addr0273);
            }
            _loc3_ = false;
            addr00e7:
            addr00eb:
            §§push(this.m_gui);
            §§push(_loc2_);
            break loop4;
         }
         loop7:
         while(true)
         {
            loop8:
            while(true)
            {
               §§push(this.m_gui);
               if(_loc11_ || Boolean(this))
               {
                  §§pop().text_back.visible = false;
                  while(true)
                  {
                     if(!_loc10_)
                     {
                        §§push(this.m_gui);
                        if(_loc10_ && Boolean(_loc2_))
                        {
                           break loop7;
                        }
                        §§pop().choose_text.visible = true;
                        if(_loc10_ && Boolean(this))
                        {
                           break;
                        }
                        this.m_gui.description.text = "";
                     }
                     §§push(this.m_gui);
                     if(!(_loc10_ && Boolean(this)))
                     {
                        §§pop().price.text = "";
                        §§push(this.m_gui);
                        if(!_loc10_)
                        {
                           §§pop().keep.text = "";
                           §§push(this.m_gui);
                           if(_loc11_)
                           {
                              §§pop().frame.visible = false;
                              this.m_gui.centre_text.text = "";
                              break;
                           }
                           break loop7;
                        }
                     }
                  }
                  addr0317:
                  while(true)
                  {
                     §§push(this.m_gui);
                     if(!(_loc11_ || Boolean(_loc2_)))
                     {
                        break loop7;
                     }
                     if(§§pop().room_template.numChildren <= 0)
                     {
                        break loop8;
                     }
                     §§push(this.m_gui);
                  }
                  §§goto(addr0317);
                  addr0329:
               }
               §§pop().room_template.removeChildAt(0);
               §§goto(addr0329);
            }
            if(!(_loc10_ && Boolean(_loc2_)))
            {
               if(this.m_gameLogic.GetTutorial().GetCurrentItem() != null)
               {
                  if(!_loc10_)
                  {
                     §§push(this.m_gui);
                     break;
                  }
               }
            }
            §§goto(addr0381);
         }
         §§pop().y = 40;
         addr0381:
         m_container.addChild(this.m_gui);
      }
      
      private function NothingHovered() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(this.m_gui);
               if(_loc1_)
               {
                  §§pop().centre_text.htmlText = "Choose a room to build";
                  if(!_loc1_)
                  {
                     break;
                  }
                  §§push(this.m_gui);
                  if(_loc1_ || _loc1_)
                  {
                     §§pop().description.text = "";
                     if(!(_loc1_ || Boolean(this)))
                     {
                        break;
                     }
                     §§push(this.m_gui);
                     if(_loc2_)
                     {
                        break loop0;
                     }
                  }
               }
               §§pop().price.text = "";
               if(_loc1_)
               {
                  §§push(this.m_gui);
                  if(_loc1_ || _loc1_)
                  {
                     break loop0;
                  }
                  §§goto(addr008c);
               }
               §§goto(addr0088);
            }
            m_iconBitmap.bitmapData.fillRect(m_iconBitmap.bitmapData.rect,0);
            return;
         }
         §§pop().keep.text = "";
         if(!_loc2_)
         {
            this.m_gui.frame.visible = false;
            addr008c:
            addr0088:
         }
         break loop1;
      }
      
      private function Lock(param1:SimpleButton) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_)
         {
            param1.visible = false;
         }
         var _loc2_:Lock_Button = new Lock_Button();
         if(_loc4_)
         {
            param1.parent.addChild(_loc2_);
            _loc2_.x = param1.x;
            while(true)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc2_.y = param1.y;
                  _loc2_.enabled = false;
                  if(!(_loc4_ || Boolean(param1)))
                  {
                     break;
                  }
                  _loc2_.width = param1.width;
               }
               _loc2_.addEventListener(MouseEvent.MOUSE_OVER,this.OnLockHover,false,0,true);
               break;
            }
         }
         _loc2_.addEventListener(MouseEvent.MOUSE_OUT,this.OnLockOut,false,0,true);
      }
      
      private function OnCategoryClicked(param1:Event) : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc4_:String = null;
         var _loc2_:SimpleButton = param1.target as SimpleButton;
         var _loc3_:String = s_categories[_loc2_.name];
         for each(_loc4_ in s_categories)
         {
            if(!(_loc8_ && Boolean(param1)))
            {
               this.m_gui.getChildByName(_loc4_).visible = _loc4_ == _loc3_;
            }
         }
         loop1:
         while(true)
         {
            while(true)
            {
               if(_loc7_ || Boolean(_loc3_))
               {
                  §§push(this.m_gui);
                  if(_loc8_)
                  {
                     break;
                  }
                  §§pop().text_back.visible = true;
                  if(!_loc7_)
                  {
                     break loop1;
                  }
               }
               §§push(this.m_gui);
               if(!(_loc7_ || Boolean(param1)))
               {
                  break;
               }
               §§pop().choose_text.visible = false;
               if(_loc7_ || Boolean(_loc2_))
               {
                  §§push(this.m_gui);
                  break;
               }
               §§goto(addr00ed);
            }
            §§pop().room_template.addChild(m_iconBitmap);
            if(_loc7_)
            {
               break;
            }
            §§goto(addr00ed);
         }
         this.NothingHovered();
         addr00ed:
      }
      
      private function OnLockHover(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            §§push(this.m_gui);
            if(_loc2_ || Boolean(param1))
            {
               §§pop().centre_text.htmlText = "Locked";
               §§push(this.m_gui);
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§pop().price.text = "";
                  §§push(this.m_gui);
                  if(!(_loc2_ || Boolean(_loc3_)))
                  {
                     break;
                  }
                  §§pop().keep.text = "";
                  §§push(this.m_gui);
                  if(!(_loc2_ || _loc2_))
                  {
                     break;
                  }
               }
            }
            §§pop().description.htmlText = "Achieve higher star status<br/> to unlock this room";
            §§push(this.m_gui);
            break;
         }
         §§pop().frame.visible = false;
         if(_loc2_)
         {
            this.m_closeTimer = -1;
            if(!_loc3_)
            {
               m_iconBitmap.bitmapData.fillRect(m_iconBitmap.bitmapData.rect,0);
            }
         }
      }
      
      private function OnLockOut(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_closeTimer = 0;
         }
      }
      
      private function OnBuildHover(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc2_:SimpleButton = param1.target as SimpleButton;
         var _loc3_:String = s_buttons[_loc2_.name];
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  while(true)
                  {
                     §§push(this.m_gui);
                     if(!_loc6_)
                     {
                        §§pop().price.htmlText = "Build Cost: <font color=\'#b80000\'>$" + Config.GetBuildCost(_loc3_) + "</font>";
                        §§push(this.m_gui);
                        if(!_loc7_)
                        {
                           break loop1;
                        }
                        §§pop().keep.htmlText = "Keep expense: <font color=\'#b80000\'>$" + Config.keepCosts[_loc3_] + "</font>";
                        if(_loc6_ && Boolean(param1))
                        {
                           break;
                        }
                        §§push(this.m_gui);
                        if(_loc7_ || Boolean(this))
                        {
                           §§pop().description.text = Config.roomDescriptions[_loc3_];
                           §§push(this.m_gui);
                           if(!(_loc7_ || Boolean(_loc3_)))
                           {
                              break loop1;
                           }
                        }
                     }
                     §§pop().centre_text.htmlText = "";
                     if(!(_loc6_ && Boolean(_loc2_)))
                     {
                        break;
                     }
                     break loop0;
                  }
               }
               §§push(this.m_gui);
               break;
            }
            §§pop().frame.visible = true;
            if(!(_loc6_ && Boolean(this)))
            {
               this.m_closeTimer = -1;
            }
            break;
         }
         var _loc4_:Entity = new Entity(EntityTemplatesManager.Instance().GetTemplateByFriendlyName(_loc3_));
         var _loc5_:Matrix = new Matrix();
         _loc5_.ty = 60;
         if(_loc7_ || Boolean(param1))
         {
            _loc5_.tx = -s_iconShifts[_loc3_] || 0;
            if(_loc7_ || Boolean(this))
            {
               m_iconBitmap.bitmapData.fillRect(m_iconBitmap.bitmapData.rect,4285572307);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  _loc4_.GetGraphic().Render(m_iconBitmap.bitmapData,_loc5_,new Matrix());
               }
            }
         }
      }
      
      private function OnBuildOut(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(this))
         {
            this.m_closeTimer = 0;
         }
      }
      
      public function GetActiveSubWindow() : String
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc3_:* = s_categories;
         while(true)
         {
            if(!(§§hasnext(_loc3_,_loc2_)))
            {
               return "";
            }
         }
         return §§pop();
      }
      
      private function OnBuildClicked(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc4_:Entity = null;
         var _loc2_:SimpleButton = param1.target as SimpleButton;
         var _loc3_:String = s_buttons[_loc2_.name];
         loop0:
         while(true)
         {
            if(_loc6_ || Boolean(this))
            {
               if(_loc3_ == null)
               {
                  break;
               }
            }
            _loc4_ = new Entity(this.m_gameLogic.GetWorld().GetEntityTemplates().GetTemplateByFriendlyName(_loc3_));
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc6_ || Boolean(this))
                  {
                     if(!Config.EntityIsElevator(_loc4_))
                     {
                        §§push(this.m_gameLogic);
                        break;
                     }
                     if(!(_loc6_ || Boolean(param1)))
                     {
                        break loop1;
                     }
                  }
                  §§push(this.m_gameLogic);
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     §§pop().SetMode(new BuildElevatorMode(_loc4_));
                     if(!_loc5_)
                     {
                        break loop1;
                     }
                     break loop0;
                  }
                  break;
               }
               §§pop().SetMode(new BuildMode(_loc4_));
               break loop0;
            }
            break;
         }
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            this.m_gui.parent.removeChild(this.m_gui);
            if(!_loc1_)
            {
               this.m_gui = null;
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§push(this.m_closeTimer);
                     if(!_loc3_)
                     {
                        break;
                     }
                     if(§§pop() < 0)
                     {
                        break loop1;
                     }
                     if(_loc2_ && _loc2_)
                     {
                        break loop0;
                     }
                  }
                  §§push(this);
                  §§push(this.m_closeTimer);
                  if(!(_loc2_ && _loc3_))
                  {
                     §§push(§§pop() + param1);
                  }
                  §§pop().m_closeTimer = §§pop();
                  if(_loc3_)
                  {
                     break loop0;
                  }
                  §§goto(addr0076);
               }
               §§goto(addr006b);
            }
            return;
         }
         addr006b:
         if(this.m_closeTimer > 0.05)
         {
            if(!_loc2_)
            {
               addr0076:
               this.m_closeTimer = -1;
               if(_loc3_ || Boolean(this))
               {
                  this.NothingHovered();
               }
            }
         }
         break loop1;
      }
   }
}

