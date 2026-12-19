package HotelCommon.Strategies.Guest
{
   import HotelCommon.GuestBehaviour;
   import HotelCommon.Strategies.IdleStrategy;
   
   public class ProcessLuggageStrategy extends IdleStrategy
   {
      
      private var m_hide:Boolean = false;
      
      public function ProcessLuggageStrategy(param1:Boolean)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || _loc2_)
            {
               super(1);
               if(_loc2_ && _loc3_)
               {
                  break;
               }
            }
            this.m_hide = param1;
            break;
         }
      }
      
      override public function Init() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && _loc1_))
         {
            super.Init();
            if(_loc1_ || _loc1_)
            {
               §§push(m_person as GuestBehaviour);
               §§push(this.m_hide);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(!§§pop());
               }
               §§pop().ShowLuggage(§§pop());
            }
         }
      }
   }
}

