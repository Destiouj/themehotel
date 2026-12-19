package HotelCommon.Strategies.Guest
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.ReceptionBehaviour;
   import HotelCommon.Strategies.NavigateToLocationStrategy;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.SequenceStrategy;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class CheckoutStrategy extends SequenceStrategy
   {
      
      private var m_reception:Entity;
      
      public function CheckoutStrategy(param1:Entity)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            super();
            if(!_loc2_)
            {
               this.m_reception = param1;
            }
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            super.Init();
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               if((m_person as GuestBehaviour).GetRoom() == null)
               {
                  if(!_loc6_)
                  {
                     §§goto(addr004b);
                  }
               }
               §§goto(addr0051);
            }
            addr004b:
            throw new IllegalOperationError();
         }
         addr0051:
         var _loc1_:PersonStrategy = new PackLuggageStrategy();
         if(!(_loc6_ && Boolean(this)))
         {
            m_strategies.push(_loc1_);
         }
         var _loc2_:Point = this.m_reception.GetBehaviourByClass(ReceptionBehaviour).GetPointPropertyValue("queueRange");
         var _loc3_:int = m_person.GetWorldQuery().GetEntityFloor(this.m_reception);
         §§push(§§findproperty(NavigateToLocationStrategy));
         §§push(_loc3_);
         §§push(this.m_reception.GetX());
         if(!_loc6_)
         {
            §§push(§§pop() + Utils.Random(_loc2_.x,_loc2_.y));
         }
         var _loc4_:NavigateToLocationStrategy = new §§pop().NavigateToLocationStrategy(§§pop(),§§pop());
         if(_loc7_)
         {
            m_strategies.push(_loc4_);
         }
         var _loc5_:PersonStrategy = new UseReceptionStrategy(this.m_reception,false);
         if(!(_loc6_ && Boolean(_loc2_)))
         {
            m_strategies.push(_loc5_);
         }
      }
   }
}

