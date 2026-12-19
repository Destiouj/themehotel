package HotelCommon.Strategies.Guest
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.IReceptionUser;
   import HotelCommon.ReceptionBehaviour;
   import HotelCommon.ReputationManager;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.StrategyResult;
   import HotelCommon.Strategies.WalkToPositionStrategy;
   import flash.errors.IllegalOperationError;
   
   public class UseReceptionStrategy extends PersonStrategy implements IReceptionUser
   {
      
      private static const STATE_WAIT_IN_QUEUE:int = 0;
      
      private static const STATE_WALK_TO_DESC:int = 1;
      
      private static const STATE_NEAR_DESC:int = 2;
      
      private static const STATE_FINISHED:int = 3;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      while(true)
      {
         if(!_loc2_)
         {
            STATE_WAIT_IN_QUEUE = 0;
            if(_loc2_ && Boolean(UseReceptionStrategy))
            {
               break;
            }
         }
         STATE_WALK_TO_DESC = 1;
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            STATE_NEAR_DESC = 2;
            if(_loc1_ || Boolean(_loc2_))
            {
               STATE_FINISHED = 3;
            }
         }
         break;
      }
      
      private var m_state:int = 0;
      
      private var m_reception:ReceptionBehaviour;
      
      private var m_walkToDeskStrategy:WalkToPositionStrategy;
      
      private var m_checkin:Boolean = false;
      
      private var m_waitTimer:Number = 0;
      
      public function UseReceptionStrategy(param1:Entity, param2:Boolean)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc3_)
            {
               super();
               if(_loc4_ || param2)
               {
                  this.m_reception = param1.GetBehaviourByClass(ReceptionBehaviour) as ReceptionBehaviour;
                  if(!_loc4_)
                  {
                     break;
                  }
               }
            }
            this.m_checkin = param2;
            break;
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(!(_loc1_ && _loc1_))
            {
               super.Init();
               while(true)
               {
                  if(_loc2_)
                  {
                     m_person.SetAnimation("PersonStay");
                     if(!(_loc1_ && Boolean(this)))
                     {
                        m_person.LookRight();
                        if(_loc1_ && Boolean(this))
                        {
                           break;
                        }
                     }
                  }
                  this.m_reception.AddRequest(this);
                  if(_loc2_)
                  {
                     break;
                  }
                  break loop0;
               }
            }
            while(true)
            {
               §§push(m_person as GuestBehaviour);
               §§push(ReputationManager.WAIT_RECEPTION);
               §§push(Utils);
               §§push(this.m_reception.GetActualQueueLength() - 1);
               if(_loc2_)
               {
                  §§push(30);
                  if(!_loc2_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
               }
               §§push(0);
               break;
            }
            §§pop().AddReputationRecord(§§pop(),§§pop().Clamp(§§pop(),§§pop(),200));
            break;
         }
      }
      
      override public function Update(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc2_:* = false;
         if(_loc5_)
         {
            if(this.m_reception.GetEntity().GetWorld() != m_person.GetEntity().GetWorld())
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  return StrategyResult.FAILED;
               }
            }
         }
         var _loc3_:int = this.m_state;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(STATE_WAIT_IN_QUEUE);
                        §§push(_loc3_);
                        if(_loc5_ || Boolean(param1))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc5_)
                              {
                                 break;
                              }
                              §§push(0);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 break loop1;
                              }
                           }
                           else
                           {
                              §§push(STATE_WALK_TO_DESC);
                           }
                           §§push(_loc3_);
                           if(!_loc5_)
                           {
                              break loop2;
                           }
                        }
                        if(§§pop() !== §§pop())
                        {
                           §§push(STATE_FINISHED);
                           if(!(_loc4_ && Boolean(_loc3_)))
                           {
                              §§push(_loc3_);
                              break loop2;
                           }
                           break loop1;
                        }
                        if(!_loc5_)
                        {
                           break;
                        }
                     }
                     §§push(2);
                     if(!_loc4_)
                     {
                        break loop0;
                     }
                     break loop1;
                  }
                  if(§§pop() === §§pop())
                  {
                     break loop3;
                  }
                  §§push(3);
                  break;
               }
               §§push(1);
               if(!(_loc4_ && Boolean(param1)))
               {
                  break;
               }
               break loop0;
            }
            switch(§§pop())
            {
               case 0:
                  §§push(this);
                  §§push(this.m_waitTimer);
                  if(_loc5_ || Boolean(param1))
                  {
                     §§push(§§pop() + param1);
                  }
                  §§pop().m_waitTimer = §§pop();
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.m_waitTimer <= 30)
                     {
                        break;
                     }
                     if(_loc4_)
                     {
                        break;
                     }
                     this.m_reception.CancelRequest(this);
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        return StrategyResult.FAILED;
                     }
                  }
                  §§goto(addr0141);
               case 1:
                  if(this.m_walkToDeskStrategy.Update(param1) == StrategyResult.FINISHED)
                  {
                     if(_loc4_ && Boolean(_loc2_))
                     {
                        addr0155:
                        break;
                     }
                     this.m_state = STATE_NEAR_DESC;
                     if(!_loc4_)
                     {
                        this.m_walkToDeskStrategy = null;
                        m_person.SetAnimation("PersonStay");
                        if(_loc5_)
                        {
                           addr00e5:
                           break;
                        }
                     }
                     §§goto(addr0130);
                  }
                  §§goto(addr00e5);
               default:
                  §§goto(addr0155);
               case 2:
                  if(this.m_checkin)
                  {
                     addr0128:
                     §§push((m_person as GuestBehaviour).AssignRoom());
                     if(_loc5_)
                     {
                        _loc2_ = §§pop();
                        addr0130:
                        §§goto(addr0131);
                     }
                  }
                  else
                  {
                     §§push((m_person as GuestBehaviour).UnassignRoom());
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        §§goto(addr0128);
                     }
                  }
                  addr0131:
                  if(_loc2_)
                  {
                     if(!_loc4_)
                     {
                        return StrategyResult.FINISHED;
                     }
                  }
                  addr0141:
                  return StrategyResult.FAILED;
            }
            return StrategyResult.ACTIVE;
         }
         break loop1;
      }
      
      override public function GetCurrentSubStrategy() : PersonStrategy
      {
         return this.m_walkToDeskStrategy;
      }
      
      public function StartProcess() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc1_)
            {
               if(this.m_state != STATE_WAIT_IN_QUEUE)
               {
                  if(!_loc1_)
                  {
                     throw new IllegalOperationError();
                  }
               }
               else
               {
                  this.m_state = STATE_WALK_TO_DESC;
                  if(!_loc2_)
                  {
                     break;
                  }
               }
            }
            this.m_walkToDeskStrategy = new WalkToPositionStrategy(this.m_reception.GetEntity().GetX() + this.m_reception.GetNumberPropertyValue("guestPosition"));
            if(!_loc1_)
            {
               m_person.InitStrategy(this.m_walkToDeskStrategy);
            }
            break;
         }
      }
      
      public function FinishProcess() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            this.m_state = STATE_FINISHED;
         }
      }
   }
}

