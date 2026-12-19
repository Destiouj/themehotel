package HotelCommon.Strategies
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import HotelCommon.ElevatorBehaviour;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.ReputationManager;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class NavigateToFloorStrategy extends SequenceStrategy
   {
      
      private var m_targetFloor:int;
      
      public function NavigateToFloorStrategy(param1:int)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            super();
            if(_loc3_ || _loc2_)
            {
               this.m_targetFloor = param1;
            }
         }
      }
      
      override public function Init() : void
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc3_:Boolean = false;
         var _loc4_:Entity = null;
         var _loc5_:Point = null;
         var _loc6_:WalkToPositionStrategy = null;
         var _loc7_:int = 0;
         var _loc8_:UseElevatorStrategy = null;
         if(!_loc10_)
         {
            super.Init();
         }
         var _loc1_:int = m_person.GetMyFloor();
         var _loc2_:Number = m_person.GetEntity().GetX();
         loop0:
         while(true)
         {
            §§push(_loc1_);
            loop1:
            while(true)
            {
               §§push(this.m_targetFloor);
               while(true)
               {
                  if(§§pop() == §§pop())
                  {
                     break loop1;
                  }
                  §§push(_loc1_);
                  if(_loc10_)
                  {
                     break;
                  }
                  §§push(this.m_targetFloor);
                  if(_loc9_ || Boolean(_loc1_))
                  {
                     _loc3_ = §§pop() < §§pop();
                     if(!_loc9_)
                     {
                        break loop1;
                     }
                     _loc4_ = m_person.GetWorldQuery().GetMostSuitableElevator(_loc1_,_loc2_,_loc3_,!(m_person is GuestBehaviour));
                     if(_loc4_ == null)
                     {
                        m_strategies.push(new AlwaysFailStrategy());
                        break loop0;
                     }
                     if(_loc10_)
                     {
                        break loop0;
                     }
                     _loc5_ = _loc4_.GetBehaviourByClass(ElevatorBehaviour).GetPointPropertyValue("queueRange");
                     §§push(§§findproperty(WalkToPositionStrategy));
                     §§push(_loc4_.GetX());
                     if(_loc9_)
                     {
                        §§push(§§pop() + Utils.Random(_loc5_.x,_loc5_.y));
                     }
                     continue loop4;
                  }
               }
            }
            §§goto(addr01da);
         }
         addr01da:
      }
      
      override protected function OnComplete() : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc1_:* = NaN;
         var _loc2_:* = 0;
         var _loc3_:PersonStrategy = null;
         var _loc4_:Number = NaN;
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               if(!_loc8_)
               {
                  if(m_person.GetMyFloor() != this.m_targetFloor)
                  {
                     if(_loc7_)
                     {
                        throw new IllegalOperationError();
                     }
                     break;
                  }
               }
               if(m_person is GuestBehaviour)
               {
                  if(!_loc8_)
                  {
                     while(true)
                     {
                        §§push(0);
                        if(!(_loc8_ && Boolean(_loc3_)))
                        {
                           _loc1_ = Number(§§pop());
                           if(!(_loc7_ || Boolean(_loc3_)))
                           {
                              break loop2;
                           }
                           §§push(0);
                           if(_loc8_)
                           {
                              break;
                           }
                        }
                        _loc2_ = §§pop();
                        break loop2;
                     }
                     addr0087:
                     loop0:
                     for each(_loc3_ in m_strategies)
                     {
                        while(true)
                        {
                           if(_loc7_)
                           {
                              if(!(_loc3_ is UseElevatorStrategy))
                              {
                                 continue loop0;
                              }
                              if(!(_loc8_ && Boolean(_loc3_)))
                              {
                                 §§push(_loc1_);
                                 if(!_loc8_)
                                 {
                                    §§push(§§pop() + (_loc3_ as UseElevatorStrategy).GetWaitTimer());
                                    if(!(_loc8_ && Boolean(_loc1_)))
                                    {
                                       §§push(Number(§§pop()));
                                       if(!_loc7_)
                                       {
                                          break;
                                       }
                                    }
                                 }
                                 _loc1_ = §§pop();
                                 if(!_loc7_)
                                 {
                                    continue loop0;
                                 }
                              }
                           }
                           addr0105:
                           §§push(_loc2_);
                           if(!_loc8_)
                           {
                              §§push(§§pop() + (_loc3_ as UseElevatorStrategy).GetStopsCount());
                              break;
                           }
                           _loc2_ = §§pop();
                           continue loop0;
                        }
                        §§goto(addr0105);
                     }
                     if(_loc7_ || Boolean(this))
                     {
                        _loc4_ = Math.max(0,(_loc2_ - 4) * 6);
                        if(!(_loc7_ || Boolean(_loc1_)))
                        {
                           break loop1;
                        }
                     }
                     (m_person as GuestBehaviour).AddReputationRecord(ReputationManager.WAIT_ELEVATOR,_loc4_);
                     break loop1;
                  }
                  break;
               }
               break loop1;
            }
            §§goto(addr0087);
         }
      }
   }
}

