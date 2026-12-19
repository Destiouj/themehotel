package HotelCommon.Strategies.Receptionist
{
   import HotelCommon.ReceptionBehaviour;
   import HotelCommon.Strategies.NavigateToLocationStrategy;
   import HotelCommon.Strategies.SequenceStrategy;
   
   public class WorkAtReceptionStrategy extends SequenceStrategy
   {
      
      private var m_reception:ReceptionBehaviour;
      
      public function WorkAtReceptionStrategy(param1:ReceptionBehaviour)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc2_ && _loc2_))
            {
               super();
               if(_loc2_ && Boolean(param1))
               {
                  break;
               }
            }
            this.m_reception = param1;
            break;
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && _loc1_))
            {
               super.Init();
               if(!(_loc2_ || _loc1_))
               {
                  break;
               }
            }
            m_strategies.push(new NavigateToLocationStrategy(m_person.GetWorldQuery().GetEntityFloor(this.m_reception.GetEntity()),this.m_reception.GetEntity().GetX() + this.m_reception.GetNumberPropertyValue("workerPosition")));
            if(!_loc1_)
            {
               break;
            }
            §§goto(addr008c);
         }
         m_strategies.push(new DoWorkAtReceptionStrategy(this.m_reception));
         addr008c:
      }
   }
}

