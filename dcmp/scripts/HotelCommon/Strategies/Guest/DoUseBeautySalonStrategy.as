package HotelCommon.Strategies.Guest
{
   import FGKit.Properties.NumberProperty;
   import FGKit.World.Entity;
   import HotelCommon.PersonAppearance;
   
   public class DoUseBeautySalonStrategy extends DoUseTableBasedServiceStrategy
   {
      
      public function DoUseBeautySalonStrategy(param1:Entity, param2:NumberProperty, param3:String, param4:int)
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         if(!_loc6_)
         {
            super(param1,param2,param3,param4);
         }
      }
      
      override protected function OnComplete() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(_loc2_))
         {
            PersonAppearance.RandomizeGuestHair(GetPerson().GetEntity());
         }
      }
   }
}

