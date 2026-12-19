package HotelCommon.Strategies.Guest
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.Strategies.StateBasedPersonStrategy;
   import HotelCommon.Strategies.StrategyResult;
   import HotelCommon.Strategies.WalkToPositionStrategy;
   import flash.errors.IllegalOperationError;
   
   public class DoUseServiceStrategyBase extends StateBasedPersonStrategy
   {
      
      private var m_walkStrategy:WalkToPositionStrategy;
      
      private var m_service:Entity;
      
      public function DoUseServiceStrategyBase(param1:Entity)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               super();
               if(!(_loc3_ || _loc3_))
               {
                  break;
               }
            }
            this.m_service = param1;
            break;
         }
      }
      
      protected function StartWalking(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               §§push(this);
               §§push(§§findproperty(WalkToPositionStrategy));
               §§push(param1);
               if(!_loc3_)
               {
                  §§push(§§pop() + this.m_service.GetX());
               }
               §§pop().m_walkStrategy = new §§pop().WalkToPositionStrategy(§§pop());
               if(!_loc2_)
               {
                  break;
               }
            }
            m_person.InitStrategy(this.m_walkStrategy);
            break;
         }
      }
      
      protected function IsWalking() : Boolean
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         §§push(this.m_walkStrategy == null);
         if(_loc2_ || _loc1_)
         {
            return !§§pop();
         }
      }
      
      protected function ContinueWalking(param1:Number) : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(_loc3_))
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(this.m_walkStrategy);
                  if(_loc2_ || Boolean(_loc3_))
                  {
                     if(§§pop() == null)
                     {
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§goto(addr004e);
                        }
                        break;
                     }
                     §§push(this.m_walkStrategy);
                  }
                  if(§§pop().Update(param1) == StrategyResult.FINISHED)
                  {
                     if(!_loc2_)
                     {
                        break;
                     }
                     this.m_walkStrategy = null;
                     if(!_loc3_)
                     {
                        break;
                     }
                  }
                  §§push(false);
                  break loop0;
               }
               §§push(true);
               if(!(_loc3_ && Boolean(_loc3_)))
               {
                  return §§pop();
               }
               break;
            }
            return §§pop();
         }
         addr004e:
         throw new IllegalOperationError();
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_ || Boolean(param1))
            {
               if(this.m_service.GetWorld() != m_person.GetEntity().GetWorld())
               {
                  if(_loc2_)
                  {
                     §§push(StrategyResult.FAILED);
                     if(!_loc3_)
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
            }
            return super.Update(param1);
         }
         return §§pop();
      }
      
      public function ApplyQueuePenalty(param1:int, param2:int) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_ || _loc3_)
         {
            while(true)
            {
               §§push(m_person as GuestBehaviour);
               §§push(param1);
               §§push(Utils);
               §§push(param2 - 1);
               if(_loc4_ || _loc3_)
               {
                  §§push(40);
                  if(_loc3_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
               }
               §§push(0);
               break;
            }
            §§pop().AddReputationRecord(§§pop(),§§pop().Clamp(§§pop(),§§pop(),200));
         }
      }
   }
}

