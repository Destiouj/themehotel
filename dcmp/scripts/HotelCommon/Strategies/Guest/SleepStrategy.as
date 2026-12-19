package HotelCommon.Strategies.Guest
{
   import FGKit.World.Entity;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.RoomBehaviour;
   import HotelCommon.Strategies.SequenceStrategy;
   import HotelCommon.Strategies.StrategyResult;
   
   public class SleepStrategy extends SequenceStrategy
   {
      
      private var m_targetFreshness:Number;
      
      private var m_room:RoomBehaviour;
      
      private var m_sleptTime:Number = 0;
      
      public function SleepStrategy(param1:Entity)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(this))
         {
            super();
            if(!_loc3_)
            {
               this.m_room = param1.GetBehaviourByClass(RoomBehaviour) as RoomBehaviour;
            }
         }
      }
      
      override public function Init() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super.Init();
            if(_loc1_ || _loc1_)
            {
               this.m_targetFreshness = 95;
            }
         }
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc3_)
               {
                  if(this.m_room.GetEntity().GetWorld() != m_person.GetEntity().GetWorld())
                  {
                     if(!_loc2_)
                     {
                        break;
                     }
                     §§push(StrategyResult.FAILED);
                     if(!_loc3_)
                     {
                        return §§pop();
                     }
                     §§goto(addr00b1);
                  }
                  else
                  {
                     §§push(this);
                     §§push(this.m_sleptTime);
                     if(_loc2_ || Boolean(param1))
                     {
                        §§push(§§pop() + param1);
                     }
                     §§pop().m_sleptTime = §§pop();
                     if(_loc3_ && Boolean(_loc3_))
                     {
                        break loop0;
                     }
                     §§push(m_person as GuestBehaviour);
                     §§push(param1);
                     if(_loc2_)
                     {
                        §§push(§§pop() * 10);
                     }
                     §§pop().AddFreshness(§§pop());
                  }
               }
               if((m_person as GuestBehaviour).GetFreshness() >= this.m_targetFreshness)
               {
                  break loop0;
               }
               break;
            }
            §§goto(addr00b7);
         }
         §§push(StrategyResult.FINISHED);
         if(_loc2_ || Boolean(param1))
         {
            addr00b1:
            return §§pop();
         }
         addr00b7:
         return §§pop();
      }
   }
}

