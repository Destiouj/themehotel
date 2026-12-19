package HotelCommon
{
   import FGKit.World.Entity;
   import HotelCommon.Strategies.LeaveStrategy;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.Receptionist.WorkAtReceptionStrategy;
   import HotelCommon.Strategies.WanderStrategy;
   
   public class ReceptionistBehaviour extends WorkerBeaviour
   {
      
      private var m_reception:ReceptionBehaviour;
      
      public function ReceptionistBehaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      override protected function ChooseStrategy() : PersonStrategy
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(!_loc2_)
            {
               if(!IsFired())
               {
                  break;
               }
               if(_loc2_ && _loc3_)
               {
                  break;
               }
            }
            while(true)
            {
               §§push(this.m_reception);
               if(_loc3_ || _loc3_)
               {
                  if(§§pop() == null)
                  {
                     break;
                  }
                  if(!(_loc3_ || Boolean(_loc1_)))
                  {
                     break loop0;
                  }
                  §§push(this.m_reception);
               }
               §§pop().RemoveReceptionist(this);
               if(_loc3_)
               {
                  break;
               }
               break loop0;
            }
            return new LeaveStrategy();
         }
         var _loc1_:Entity = this.GetMostSuitableReception();
         loop2:
         while(true)
         {
            while(true)
            {
               if(_loc3_ || Boolean(this))
               {
                  if(_loc1_ == null)
                  {
                     break;
                  }
                  if(!(_loc3_ || Boolean(_loc1_)))
                  {
                     break loop2;
                  }
               }
               this.m_reception = _loc1_.GetBehaviourByClass(ReceptionBehaviour) as ReceptionBehaviour;
               if(_loc3_ || _loc2_)
               {
                  break loop2;
               }
               break;
            }
            return new WanderStrategy();
         }
         this.m_reception.SetReceptionist(this);
         if(!_loc2_)
         {
            return new WorkAtReceptionStrategy(this.m_reception);
         }
         break loop3;
      }
      
      public function GetMostSuitableReception() : Entity
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc3_:Entity = null;
         var _loc4_:ReceptionBehaviour = null;
         var _loc5_:* = NaN;
         var _loc1_:Entity = null;
         var _loc2_:* = Number.MAX_VALUE;
         loop0:
         for each(_loc3_ in GetEntity().GetWorld().GetEntities())
         {
            while(true)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     _loc4_ = _loc3_.GetBehaviourByClass(ReceptionBehaviour) as ReceptionBehaviour;
                     §§push(_loc4_ == null);
                     if(!(_loc8_ && Boolean(_loc3_)))
                     {
                        §§push(!§§pop());
                        if(!_loc8_)
                        {
                           var _temp_9:* = §§pop();
                           §§push(_temp_9);
                           §§push(_temp_9);
                           if(!_loc9_)
                           {
                              break;
                           }
                           if(!§§pop())
                           {
                              break loop2;
                           }
                           if(_loc8_)
                           {
                              continue loop3;
                           }
                        }
                     }
                     §§pop();
                     if(_loc9_ || Boolean(_loc1_))
                     {
                        §§push(_loc4_.GetReceptionist() == null);
                        if(_loc9_ || Boolean(_loc3_))
                        {
                           break loop2;
                        }
                        §§goto(addr00e5);
                     }
                     §§goto(addr00ef);
                  }
                  if(§§pop())
                  {
                     if(!(_loc8_ && Boolean(_loc3_)))
                     {
                        continue loop3;
                     }
                  }
                  §§goto(addr00e5);
               }
               var _temp_8:* = §§pop();
               §§push(_temp_8);
               §§push(_temp_8);
               break loop6;
            }
            §§pop();
            loop3:
            while(true)
            {
               loop4:
               while(true)
               {
                  if(_loc9_)
                  {
                     addr00e5:
                     if(!GetWorldQuery().IsReachable(GetEntity(),_loc3_))
                     {
                        continue loop0;
                     }
                     if(_loc8_)
                     {
                        break loop3;
                     }
                     while(true)
                     {
                        §§push(GetWorldQuery().GetHeurDistance(GetEntity(),_loc3_));
                        if(_loc9_ || Boolean(_loc3_))
                        {
                           var _temp_5:* = §§pop();
                           §§push(_temp_5);
                           §§push(_temp_5);
                           if(_loc8_ && Boolean(_loc3_))
                           {
                              break;
                           }
                           _loc5_ = §§pop();
                           if(!_loc9_)
                           {
                              break loop4;
                           }
                        }
                        §§push(_loc2_);
                        break;
                     }
                     if(§§pop() >= §§pop())
                     {
                        continue loop0;
                     }
                     if(_loc8_ && Boolean(this))
                     {
                        break loop3;
                     }
                  }
                  §§push(_loc5_);
                  if(!_loc8_)
                  {
                     break;
                  }
                  addr014e:
                  _loc2_ = §§pop();
                  break loop3;
               }
               §§goto(addr014e);
            }
            _loc1_ = _loc3_;
         }
         return _loc1_;
      }
   }
}

