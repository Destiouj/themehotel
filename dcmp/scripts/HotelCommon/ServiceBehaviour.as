package HotelCommon
{
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.World.Behaviour;
   
   public class ServiceBehaviour extends Behaviour
   {
      
      private var m_curMonthLoadAcc:NumberProperty;
      
      private var m_curMonthIncomeAcc:IntProperty;
      
      public function ServiceBehaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         super();
         while(true)
         {
            if(_loc2_ || _loc1_)
            {
               AddProperty(IntProperty.Create("guestsServed",0));
               if(!(_loc1_ && _loc1_))
               {
                  AddProperty(NumberProperty.Create("prevMonthLoad",0));
                  AddProperty(IntProperty.Create("prevMonthIncome",0));
                  if(!_loc1_)
                  {
                     this.m_curMonthLoadAcc = NumberProperty.Create("curMonthLoadAcc",0);
                  }
               }
               AddProperty(this.m_curMonthLoadAcc);
               if(_loc2_ || Boolean(this))
               {
                  this.m_curMonthIncomeAcc = IntProperty.Create("curMonthIncomeAcc",0);
                  if(!(_loc2_ || Boolean(this)))
                  {
                     break;
                  }
               }
            }
            AddProperty(this.m_curMonthIncomeAcc);
            break;
         }
      }
      
      public function PaymentRecieved(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_curMonthIncomeAcc.SetValue(this.m_curMonthIncomeAcc.GetValue() + param1);
            if(_loc3_)
            {
               SetIntPropertyValue("guestsServed",GetIntPropertyValue("guestsServed") + 1);
            }
         }
      }
      
      public function UpdateStats(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(_loc3_))
         {
            §§push(this.m_curMonthLoadAcc);
            §§push(this.m_curMonthLoadAcc.GetValue());
            if(!_loc3_)
            {
               §§push(this.GetLoad());
               if(!_loc3_)
               {
                  §§push(§§pop() / param1);
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().SetValue(§§pop());
         }
      }
      
      public function NewMonth() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            SetNumberPropertyValue("prevMonthLoad",this.m_curMonthLoadAcc.GetValue());
            while(true)
            {
               if(!(_loc1_ && _loc1_))
               {
                  SetIntPropertyValue("prevMonthIncome",this.m_curMonthIncomeAcc.GetValue());
                  if(_loc2_ || _loc2_)
                  {
                     this.m_curMonthIncomeAcc.SetValue(0);
                     if(!_loc2_)
                     {
                        break;
                     }
                  }
               }
               this.m_curMonthLoadAcc.SetValue(0);
               break;
            }
         }
      }
      
      protected function GetLoad() : Number
      {
         return -1;
      }
   }
}

