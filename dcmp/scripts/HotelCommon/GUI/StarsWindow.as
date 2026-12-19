package HotelCommon.GUI
{
   import Hotel.Objects.Stars_Window;
   import HotelCommon.Config;
   import HotelCommon.HotelGameLogic;
   import flash.events.MouseEvent;
   
   public class StarsWindow extends Window
   {
      
      private var m_gui:Stars_Window;
      
      private var m_gameLogic:HotelGameLogic;
      
      private var m_timer:int = 0;
      
      private var m_barWidth:int;
      
      public function StarsWindow(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               super();
               if(_loc3_ && _loc2_)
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
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(_loc1_ || _loc1_)
               {
                  this.m_gui = new Stars_Window();
                  while(true)
                  {
                     §§push(this.m_gui);
                     if(!_loc2_)
                     {
                        §§pop().exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
                        if(this.m_gameLogic.GetTutorial().GetCurrentItem() == null)
                        {
                           break;
                        }
                        if(!_loc1_)
                        {
                           break loop1;
                        }
                        §§push(this.m_gui);
                     }
                     §§pop().y = 40;
                     break;
                  }
                  m_container.addChild(this.m_gui);
                  if(!(_loc1_ || _loc1_))
                  {
                     break loop0;
                  }
               }
               this.m_barWidth = this.m_gui.bar_reputation.bar.width;
               break;
            }
            this.Refresh();
            break;
         }
      }
      
      public function Refresh() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Object = Config.GetStarProgress(this.m_gameLogic);
         loop0:
         while(true)
         {
            if(_loc2_)
            {
               this.m_gui.max_reputation.text = "Required: " + _loc1_.targetReputation;
               if(!_loc3_)
               {
                  §§push(this.m_gui);
                  if(!_loc2_)
                  {
                     break;
                  }
                  §§pop().max_money.text = "Required: $ " + _loc1_.targetMoney;
               }
               this.m_gui.max_rooms.text = "Required: " + _loc1_.targetRooms;
            }
            loop1:
            while(true)
            {
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_gui);
                     if(!(_loc3_ && _loc2_))
                     {
                        break loop0;
                     }
                     addr0144:
                     §§pop().bar_total.bar.width = this.m_barWidth * (_loc1_.moneyProgress + _loc1_.roomsProgress + _loc1_.reputationProgress) / 3;
                     break loop1;
                  }
                  §§goto(addr016c);
               }
               return;
            }
            §§push(this.m_gui);
            if(_loc2_)
            {
               §§pop().keep.visible = _loc1_.moneyProgress == 1 && _loc1_.roomsProgress == 1 && _loc1_.reputationProgress == 1;
               addr016c:
               if(!_loc2_)
               {
                  break loop2;
               }
               §§push(this.m_gui);
            }
            §§pop().stars.gotoAndStop(this.m_gameLogic.GetGameStatus().stars + 2);
            break loop2;
         }
         §§pop().bar_money.bar.width = this.m_barWidth * _loc1_.moneyProgress;
         this.m_gui.bar_rooms.bar.width = this.m_barWidth * _loc1_.roomsProgress;
         if(_loc3_ && Boolean(_loc3_))
         {
            break loop2;
         }
         §§push(this.m_gui);
         if(_loc2_)
         {
            §§pop().bar_reputation.bar.width = this.m_barWidth * _loc1_.reputationProgress;
            if(!_loc2_)
            {
               break loop2;
            }
            while(true)
            {
               §§push(this.m_gui);
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§pop().current_money.text = "$" + int(this.m_gameLogic.GetGameStatus().money);
                  this.m_gui.current_rooms.text = this.m_gameLogic.GetWorldQuery().GetTotalGuestRoomsCount().toString();
                  §§push(this.m_gui);
                  if(_loc3_)
                  {
                     break;
                  }
               }
               §§pop().current_reputation.text = int(this.m_gameLogic.GetGameStatus().reputation).toString();
               if(!(_loc3_ && Boolean(_loc3_)))
               {
                  §§push(this.m_gui);
                  break;
               }
               break loop1;
            }
            §§goto(addr0144);
         }
         §§goto(addr016c);
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            if(_loc4_)
            {
               var _loc2_:StarsWindow = this;
               §§push(_loc2_.m_timer);
               if(_loc4_)
               {
                  §§push(§§pop() + 1);
               }
               var _loc3_:* = §§pop();
               if(_loc4_ || Boolean(param1))
               {
                  _loc2_.m_timer = _loc3_;
               }
               if(_loc4_ || Boolean(this))
               {
                  if(this.m_timer <= 15)
                  {
                     break;
                  }
                  if(!(_loc4_ || Boolean(param1)))
                  {
                     break;
                  }
                  this.m_timer = 0;
                  if(_loc5_)
                  {
                     break;
                  }
               }
            }
            this.Refresh();
            break;
         }
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || _loc2_)
            {
               this.m_gui.parent.removeChild(this.m_gui);
               if(!(_loc2_ || _loc2_))
               {
                  break;
               }
            }
            this.m_gui = null;
            break;
         }
      }
   }
}

