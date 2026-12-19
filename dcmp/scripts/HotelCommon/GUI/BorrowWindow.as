package HotelCommon.GUI
{
   import FGKit.Tracker.Tracker;
   import Hotel.Objects.Loan_Window;
   import HotelCommon.Config;
   import HotelCommon.GameStatus;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.Sounds;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class BorrowWindow extends Window
   {
      
      private var m_gui:Loan_Window;
      
      private var m_gameLogic:HotelGameLogic;
      
      public function BorrowWindow(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
            {
               super();
               if(!(_loc3_ || Boolean(this)))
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
         loop0:
         while(true)
         {
            if(_loc2_ || _loc2_)
            {
               this.m_gui = new Loan_Window();
               if(_loc1_)
               {
                  break;
               }
            }
            while(true)
            {
               §§push(this.m_gui);
               if(_loc2_)
               {
                  §§pop().exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
                  if(_loc1_ && _loc1_)
                  {
                     break;
                  }
                  m_container.addChild(this.m_gui);
                  if(_loc1_ && Boolean(this))
                  {
                     break loop0;
                  }
                  §§push(this.m_gui);
               }
               §§pop().borrow.addEventListener(MouseEvent.CLICK,this.OnBorrowClicked,false,0,true);
               if(_loc2_ || Boolean(this))
               {
                  break;
               }
               break loop0;
            }
            this.Refresh();
            break;
         }
      }
      
      public function Refresh() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc1_:Number = Config.GetMaxLoan(this.m_gameLogic);
         §§push(this.m_gameLogic.GetGameStatus().borrowedMoney);
         if(_loc4_)
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§push(this.m_gui);
                     if(_loc3_)
                     {
                        break;
                     }
                     §§pop().borrowed.text = "$" + int(_loc2_).toString();
                     if(_loc4_)
                     {
                        §§push(this.m_gui);
                        if(_loc3_)
                        {
                           break loop1;
                        }
                        §§pop().limit.text = "$" + int(_loc1_).toString();
                        if(!_loc4_)
                        {
                           break loop0;
                        }
                     }
                  }
                  §§push(this.m_gui);
                  if(_loc4_ || Boolean(this))
                  {
                     break;
                  }
                  break loop1;
               }
               §§pop().rate.text = Config.loanPercent * 100 + "%";
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§push(this.m_gui);
                  break;
               }
               break loop0;
            }
            §§pop().borrow.enabled = _loc2_ < _loc1_;
            break;
         }
      }
      
      private function OnBorrowClicked(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc2_:GameStatus = this.m_gameLogic.GetGameStatus();
         var _loc3_:Number = Config.GetMaxLoan(this.m_gameLogic);
         §§push(_loc2_.borrowedMoney);
         if(_loc7_ || Boolean(_loc3_))
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         var _loc5_:Number = Math.min(10000,_loc3_ - _loc4_);
         §§push(_loc2_);
         §§push(_loc2_.borrowedMoney);
         if(!(_loc6_ && Boolean(param1)))
         {
            §§push(§§pop() + _loc5_);
         }
         §§pop().borrowedMoney = §§pop();
         _loc2_.loanSize = _loc2_.borrowedMoney;
         §§push(_loc2_);
         §§push(_loc2_.money);
         if(_loc7_ || Boolean(_loc3_))
         {
            §§push(§§pop() + _loc5_);
         }
         §§pop().money = §§pop();
         if(!_loc6_)
         {
            this.Refresh();
            while(true)
            {
               if(_loc5_ > 0)
               {
                  Sounds.PlayHire();
                  if(!(_loc7_ || Boolean(this)))
                  {
                     break;
                  }
               }
               else
               {
                  Sounds.PlayWrong();
               }
               Tracker.Message("Borrowed money");
               break;
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(_loc3_))
         {
            this.Refresh();
         }
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               this.m_gui.parent.removeChild(this.m_gui);
               if(!_loc2_)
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

