package HotelCommon.Strategies.Guest
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import HotelCommon.ReceptionBehaviour;
   import HotelCommon.Strategies.NavigateToLocationStrategy;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.SequenceStrategy;
   import flash.geom.Point;
   
   public class CheckinStrategy extends SequenceStrategy
   {
      
      private var m_reception:Entity;
      
      public function CheckinStrategy(param1:Entity)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               super();
               if(!_loc2_)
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
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         if(!_loc5_)
         {
            super.Init();
         }
         var _loc1_:Point = this.m_reception.GetBehaviourByClass(ReceptionBehaviour).GetPointPropertyValue("queueRange");
         var _loc2_:int = m_person.GetWorldQuery().GetEntityFloor(this.m_reception);
         §§push(§§findproperty(NavigateToLocationStrategy));
         §§push(_loc2_);
         §§push(this.m_reception.GetX());
         if(_loc6_)
         {
            §§push(§§pop() + Utils.Random(_loc1_.x,_loc1_.y));
         }
         var _loc3_:NavigateToLocationStrategy = new §§pop().NavigateToLocationStrategy(§§pop(),§§pop());
         if(_loc6_ || Boolean(_loc1_))
         {
            m_strategies.push(_loc3_);
         }
         var _loc4_:PersonStrategy = new UseReceptionStrategy(this.m_reception,true);
         if(_loc6_)
         {
            m_strategies.push(_loc4_);
         }
      }
   }
}

