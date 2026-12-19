package HotelCommon.GUI
{
   import FGKit.World.Entity;
   import FGKit.World.EntityTemplatesManager;
   import Hotel.Objects.Staff_Window;
   import HotelCommon.Config;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Modes.HireMode;
   import HotelCommon.PersonAppearance;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   
   public class HireWindow extends Window
   {
      
      private static const s_buttons:Object;
      
      private static var m_iconBitmap:Bitmap;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(!(_loc1_ && Boolean(HireWindow)))
      {
         s_buttons = {
            "receptioner":"Receptionist",
            "waiter":"Waiter",
            "cleaner":"Cleaner",
            "engineer":"Mechanic"
         };
         if(_loc2_)
         {
            m_iconBitmap = new Bitmap(new BitmapData(40,70,true,0));
         }
      }
      
      private var m_gui:Staff_Window;
      
      private var m_gameLogic:HotelGameLogic;
      
      private var m_closeTimer:Number = -1;
      
      public function HireWindow(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc3_))
         {
            super();
            if(_loc3_)
            {
               this.m_gameLogic = param1;
            }
         }
      }
      
      override protected function CreateControls() : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc1_:String = null;
         var _loc2_:SimpleButton = null;
         if(_loc6_ || Boolean(_loc3_))
         {
            this.m_gui = new Staff_Window();
            if(!(_loc5_ && Boolean(this)))
            {
               this.m_gui.exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
            }
         }
         var _loc3_:int = 0;
         for(_loc1_ in s_buttons)
         {
            _loc2_ = this.m_gui.getChildByName(_loc1_) as SimpleButton;
            if(_loc6_)
            {
               _loc2_.addEventListener(MouseEvent.CLICK,this.OnButtonClicked,false,0,true);
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  _loc2_.addEventListener(MouseEvent.MOUSE_OVER,this.OnButtonHover,false,0,true);
                  if(!(_loc6_ || Boolean(_loc2_)))
                  {
                     continue;
                  }
               }
               _loc2_.addEventListener(MouseEvent.MOUSE_OUT,this.OnButtonOut,false,0,true);
            }
         }
         loop3:
         while(true)
         {
            if(!(_loc5_ && Boolean(_loc1_)))
            {
               loop1:
               while(true)
               {
                  §§push(this.m_gui);
                  if(_loc6_)
                  {
                     while(§§pop().pers_template.numChildren > 0)
                     {
                        §§push(this.m_gui);
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§pop().pers_template.removeChildAt(0);
                           if(_loc5_ && Boolean(_loc3_))
                           {
                              §§goto(addr017c);
                           }
                           continue loop1;
                        }
                     }
                     if(_loc6_ || Boolean(_loc1_))
                     {
                        §§push(this.m_gui);
                        break;
                     }
                     break loop3;
                  }
                  break;
               }
               §§pop().pers_template.addChild(m_iconBitmap);
               if(_loc5_)
               {
                  break;
               }
            }
            m_container.addChild(this.m_gui);
            if(!_loc5_)
            {
               break;
            }
            §§goto(addr017c);
         }
         this.NothingHovered();
         addr017c:
      }
      
      private function NothingHovered() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc1_ || Boolean(this))
            {
               §§push(this.m_gui);
               if(!_loc2_)
               {
                  §§pop().description.text = "";
                  while(true)
                  {
                     if(!_loc2_)
                     {
                        §§push(this.m_gui);
                        if(_loc1_ || Boolean(this))
                        {
                           §§pop().salary.text = "";
                           if(!(_loc1_ || Boolean(_loc2_)))
                           {
                              break loop0;
                           }
                           §§push(this.m_gui);
                           if(!_loc1_)
                           {
                              break;
                           }
                        }
                        §§pop().centre_text.text = "Choose a position to hire";
                        if(!(_loc1_ || _loc1_))
                        {
                           break loop0;
                        }
                     }
                     §§push(this.m_gui);
                     break;
                  }
               }
               §§pop().per_month.visible = false;
               if(_loc2_ && Boolean(this))
               {
                  break;
               }
            }
            m_iconBitmap.bitmapData.fillRect(m_iconBitmap.bitmapData.rect,0);
            break;
         }
      }
      
      private function OnButtonHover(param1:MouseEvent) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            this.m_closeTimer = -1;
         }
         var _loc2_:String = s_buttons[param1.target.name];
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     §§push(this.m_gui);
                     if(!_loc5_)
                     {
                        break loop1;
                     }
                     §§pop().salary.htmlText = "Salary: <font color=\'#b80000\'>$" + Config.keepCosts[_loc2_] + "</font>";
                     if(_loc6_ && Boolean(_loc3_))
                     {
                        break;
                     }
                     §§push(this.m_gui);
                     if(_loc6_ && Boolean(param1))
                     {
                        break loop1;
                     }
                     §§pop().description.text = Config.staffDescriptions[_loc2_];
                     if(_loc6_)
                     {
                        break loop0;
                     }
                  }
                  §§push(this.m_gui);
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     break loop1;
                  }
                  §§goto(addr00d1);
               }
               §§goto(addr00d7);
            }
            §§pop().centre_text.text = "";
            if(_loc5_ || Boolean(param1))
            {
               break;
            }
            break loop3;
         }
         addr00d1:
         this.m_gui.per_month.visible = true;
         addr00d7:
         var _loc3_:Entity = new Entity(EntityTemplatesManager.Instance().GetTemplateByFriendlyName(s_buttons[param1.target.name]));
         if(_loc5_ || Boolean(param1))
         {
            PersonAppearance.Randomize(_loc3_);
         }
         var _loc4_:Matrix = new Matrix();
         _loc4_.tx = 20;
         while(true)
         {
            if(_loc5_ || Boolean(param1))
            {
               _loc4_.ty = 70;
               if(!_loc6_)
               {
                  _loc4_.a = 1.6;
                  if(!_loc5_)
                  {
                     break;
                  }
               }
            }
            _loc4_.d = 1.6;
            if(_loc5_ || Boolean(_loc3_))
            {
               m_iconBitmap.bitmapData.fillRect(m_iconBitmap.bitmapData.rect,0);
               if(!_loc6_)
               {
                  break;
               }
               §§goto(addr0190);
            }
            break;
         }
         _loc3_.GetGraphic().Render(m_iconBitmap.bitmapData,_loc4_,new Matrix());
         addr0190:
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc2_ || _loc2_)
               {
                  §§push(this.m_closeTimer);
                  if(_loc2_ || _loc2_)
                  {
                     if(§§pop() < 0)
                     {
                        break loop0;
                     }
                     if(_loc3_ && _loc2_)
                     {
                        break loop0;
                     }
                     §§push(this);
                     §§push(this.m_closeTimer);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(§§pop() + param1);
                     }
                     §§pop().m_closeTimer = §§pop();
                     if(_loc3_ && Boolean(param1))
                     {
                        break;
                     }
                     §§push(this.m_closeTimer);
                  }
                  if(§§pop() <= 0.05)
                  {
                     break loop0;
                  }
                  if(_loc3_)
                  {
                     break loop0;
                  }
               }
               this.m_closeTimer = -1;
               if(_loc2_)
               {
                  break;
               }
               break loop0;
            }
            this.NothingHovered();
            break;
         }
      }
      
      private function OnButtonOut(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(this))
         {
            this.m_closeTimer = 0;
         }
      }
      
      private function OnButtonClicked(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!(_loc3_ && Boolean(this)))
         {
            GetParent().PopDialog(this);
         }
         var _loc2_:Entity = new Entity(EntityTemplatesManager.Instance().GetTemplateByFriendlyName(s_buttons[param1.target.name]));
         if(_loc4_ || Boolean(_loc2_))
         {
            this.m_gameLogic.SetMode(new HireMode(_loc2_));
         }
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc1_))
         {
            this.m_gui.parent.removeChild(this.m_gui);
            if(!_loc1_)
            {
               this.m_gui = null;
            }
         }
      }
   }
}

