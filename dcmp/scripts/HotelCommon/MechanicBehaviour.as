package HotelCommon
{
   import FGKit.Properties.NumberProperty;
   import FGKit.World.Entity;
   import HotelCommon.Strategies.LeaveStrategy;
   import HotelCommon.Strategies.Mechanic.FixStrategy;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.WanderStrategy;
   
   public class MechanicBehaviour extends WorkerBeaviour
   {
      
      private var m_currentPoint:Object;
      
      private var m_loadTicks:NumberProperty;
      
      private var m_allTicks:NumberProperty;
      
      public function MechanicBehaviour()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super();
            loop0:
            while(true)
            {
               if(_loc1_ || Boolean(_loc2_))
               {
                  this.m_loadTicks = NumberProperty.Create("loadTicks",0);
                  while(true)
                  {
                     if(_loc1_ || _loc1_)
                     {
                        this.m_allTicks = NumberProperty.Create("allTicks",0);
                        if(!_loc1_)
                        {
                           break;
                        }
                     }
                     AddProperty(this.m_loadTicks);
                     if(_loc1_)
                     {
                        break;
                     }
                     break loop0;
                  }
               }
               AddProperty(this.m_allTicks);
               break;
            }
         }
      }
      
      override protected function ChooseStrategy() : PersonStrategy
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(this.m_currentPoint != null)
            {
               if(!_loc1_)
               {
                  break;
               }
               this.m_currentPoint.room.RemoveMechanic(this.m_currentPoint.point,this);
               this.m_currentPoint = null;
            }
            if(IsFired())
            {
               return new LeaveStrategy();
            }
            this.m_currentPoint = this.GetPointToFix();
            break;
         }
         if(this.m_currentPoint != null)
         {
            this.m_currentPoint.room.SetMechanic(this.m_currentPoint.point,this);
            if(_loc1_ || _loc1_)
            {
               return new FixStrategy(this.m_currentPoint.room,this.m_currentPoint.point);
            }
         }
         return new WanderStrategy();
      }
      
      private function GetHotPenalty(param1:Entity, param2:Entity) : Number
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc3_:MechanicBehaviour = param1.GetBehaviourByClass(MechanicBehaviour) as MechanicBehaviour;
         var _loc4_:* = 0;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  if(_loc3_.m_currentPoint == null)
                  {
                     §§push(GetWorldQuery().GetHeurDistance(param1,param2));
                     break;
                  }
                  if(!_loc6_)
                  {
                     break loop0;
                  }
               }
               §§push(GetWorldQuery().GetHeurDistance(_loc3_.m_currentPoint.room.GetEntity(),param2));
               if(!_loc6_)
               {
                  break;
               }
               _loc4_ = §§pop();
               if(!_loc5_)
               {
                  break loop0;
               }
               §§goto(addr0095);
            }
            _loc4_ = §§pop();
            §§goto(addr0095);
         }
         addr0095:
         return Math.max(5000 - _loc4_ * 10,0);
      }
      
      private function GetPointToFix() : Object
      {
         var _temp_1:* = true;
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = _temp_1;
         var _loc1_:Object = null;
         var _loc3_:BreakableBehaviour = null;
         var _loc4_:* = NaN;
         var _loc5_:* = 0;
         var _loc6_:* = NaN;
         var _loc7_:Vector.<Entity> = null;
         var _loc8_:Entity = null;
         var _loc2_:* = -1000000;
         for each(_loc3_ in GetWorldQuery().GetBreakableRooms())
         {
            if(!(_loc13_ && Boolean(_loc3_)))
            {
               if(!GetWorldQuery().IsReachable(GetEntity(),_loc3_.GetEntity()))
               {
                  continue;
               }
               §§push(GetWorldQuery().GetHeurDistance(GetEntity(),_loc3_.GetEntity()));
               if(_loc14_ || Boolean(_loc2_))
               {
                  _loc4_ = §§pop();
                  if(_loc14_ || Boolean(_loc2_))
                  {
                     §§push(0);
                     if(!(_loc13_ && Boolean(this)))
                     {
                        _loc5_ = §§pop();
                        while(true)
                        {
                        }
                        break;
                        addr0251:
                     }
                     if(§§pop() >= _loc3_.GetBreakPositions().length)
                     {
                        continue;
                     }
                     §§push(_loc3_.IsBroken(_loc5_));
                     if(_loc14_)
                     {
                        §§push(Boolean(§§pop()));
                        if(!_loc13_)
                        {
                           var _temp_7:* = §§pop();
                           §§push(_temp_7);
                           if(_temp_7)
                           {
                              if(_loc14_ || Boolean(this))
                              {
                                 §§pop();
                                 addr00ff:
                                 §§push(_loc3_.HasMechanic(_loc5_));
                                 if(_loc14_ || Boolean(_loc3_))
                                 {
                                    addr00fe:
                                    §§push(!§§pop());
                                 }
                                 if(§§pop())
                                 {
                                    addr0103:
                                    §§push(_loc3_.GetBrokenTimer(_loc5_));
                                    if(!(_loc13_ && Boolean(_loc1_)))
                                    {
                                       §§push(§§pop() * 100);
                                       if(_loc14_)
                                       {
                                          §§push(_loc4_);
                                          if(!(_loc13_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop() - §§pop());
                                             if(!(_loc13_ && Boolean(this)))
                                             {
                                                addr014f:
                                                §§push(Number(§§pop()));
                                                if(!(_loc13_ && Boolean(this)))
                                                {
                                                   addr015e:
                                                   var _temp_14:* = §§pop();
                                                   §§push(_temp_14);
                                                   §§push(_temp_14);
                                                   if(_loc14_)
                                                   {
                                                      addr0165:
                                                      _loc6_ = §§pop();
                                                      addr0167:
                                                      §§push(_loc2_);
                                                   }
                                                   if(§§pop() > §§pop())
                                                   {
                                                      addr016c:
                                                      _loc7_ = GetWorldQuery().GetEntitiesByTemplateName("Mechanic");
                                                      if(_loc14_ || Boolean(_loc3_))
                                                      {
                                                         var _loc11_:int = 0;
                                                         if(!_loc13_)
                                                         {
                                                            for each(_loc8_ in _loc7_)
                                                            {
                                                               if(_loc8_ != GetEntity())
                                                               {
                                                                  if(!(_loc13_ && Boolean(this)))
                                                                  {
                                                                     §§push(_loc6_);
                                                                     if(!(_loc13_ && Boolean(_loc2_)))
                                                                     {
                                                                        §§push(§§pop() - this.GetHotPenalty(_loc8_,_loc3_.GetEntity()));
                                                                        if(!_loc13_)
                                                                        {
                                                                           §§push(Number(§§pop()));
                                                                        }
                                                                     }
                                                                     _loc6_ = §§pop();
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         if(_loc14_ || Boolean(this))
                                                         {
                                                            §§push(_loc6_);
                                                            if(_loc14_ || Boolean(_loc2_))
                                                            {
                                                               if(§§pop() > _loc2_)
                                                               {
                                                                  if(!(_loc13_ && Boolean(this)))
                                                                  {
                                                                     addr0221:
                                                                     §§push(_loc6_);
                                                                     if(_loc14_ || Boolean(_loc3_))
                                                                     {
                                                                        addr0231:
                                                                        §§push(Number(§§pop()));
                                                                     }
                                                                     _loc2_ = §§pop();
                                                                  }
                                                                  addr0233:
                                                                  _loc1_ = {
                                                                     "room":_loc3_,
                                                                     "point":_loc5_
                                                                  };
                                                               }
                                                               addr0241:
                                                               _loc5_++;
                                                               if(_loc13_ && Boolean(_loc2_))
                                                               {
                                                                  continue;
                                                               }
                                                               §§goto(addr0251);
                                                            }
                                                            §§goto(addr0231);
                                                         }
                                                         §§goto(addr0233);
                                                      }
                                                      §§goto(addr0221);
                                                   }
                                                   §§goto(addr0241);
                                                }
                                             }
                                             §§goto(addr0167);
                                          }
                                          §§goto(addr0165);
                                       }
                                       §§goto(addr014f);
                                    }
                                    §§goto(addr0167);
                                 }
                                 §§goto(addr0241);
                              }
                              §§goto(addr00fe);
                           }
                        }
                     }
                     §§goto(addr00ff);
                  }
                  §§goto(addr016c);
               }
               §§goto(addr015e);
            }
            §§goto(addr0103);
         }
         return _loc1_;
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         super.Update(param1);
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     loop4:
                     while(true)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           loop5:
                           while(true)
                           {
                              loop6:
                              while(true)
                              {
                                 loop7:
                                 while(true)
                                 {
                                    loop8:
                                    while(true)
                                    {
                                       if(this.m_currentPoint != null)
                                       {
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§push(this.m_loadTicks);
                                             if(!(_loc3_ || Boolean(this)))
                                             {
                                                break;
                                             }
                                             §§push(this.m_loadTicks);
                                             if(!(_loc3_ || _loc3_))
                                             {
                                                break loop7;
                                             }
                                             §§push(§§pop().GetValue());
                                             if(_loc2_)
                                             {
                                                break loop5;
                                             }
                                             §§push(param1);
                                             if(!_loc3_)
                                             {
                                                break loop6;
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(_loc2_ && _loc2_)
                                             {
                                                break loop5;
                                             }
                                             §§pop().SetValue(§§pop());
                                          }
                                       }
                                       §§push(this.m_allTicks);
                                       if(_loc2_ && Boolean(this))
                                       {
                                          break loop1;
                                       }
                                       §§push(this.m_allTicks);
                                       if(_loc2_ && _loc3_)
                                       {
                                          break loop4;
                                       }
                                       §§push(§§pop().GetValue());
                                       if(_loc2_ && Boolean(param1))
                                       {
                                          break loop2;
                                       }
                                       §§push(param1);
                                       if(_loc2_)
                                       {
                                          break loop3;
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(_loc2_)
                                       {
                                          break loop2;
                                       }
                                       §§pop().SetValue(§§pop());
                                       while(true)
                                       {
                                          if(_loc3_)
                                          {
                                             §§push(this.m_allTicks);
                                             if(!(_loc3_ || Boolean(this)))
                                             {
                                                break loop1;
                                             }
                                             if(§§pop().GetValue() <= 60)
                                             {
                                                break loop0;
                                             }
                                             if(_loc2_ && _loc3_)
                                             {
                                                break;
                                             }
                                          }
                                          §§push(this.m_loadTicks);
                                          break loop8;
                                       }
                                    }
                                    §§push(this.m_loadTicks);
                                    break;
                                 }
                                 §§push(§§pop().GetValue());
                                 if(!_loc2_)
                                 {
                                    break loop5;
                                 }
                                 §§goto(addr010a);
                              }
                              addr010a:
                              §§pop().SetValue(§§pop() * §§pop());
                              if(!(_loc3_ || _loc2_))
                              {
                                 break loop0;
                              }
                           }
                           §§push(0.5);
                           break loop6;
                        }
                        §§push(this.m_allTicks);
                        break loop1;
                     }
                     §§goto(addr0130);
                  }
                  §§goto(addr013a);
               }
               §§pop().SetValue(§§pop());
               break loop0;
            }
            addr0130:
            §§push(this.m_allTicks.GetValue());
            if(_loc3_)
            {
               addr013a:
               §§push(§§pop() * 0.5);
            }
            break loop2;
         }
      }
      
      public function GetLoad() : Number
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc1_)
            {
               §§push(this.m_allTicks.GetValue());
               if(!_loc1_)
               {
                  if(§§pop() > 0)
                  {
                     if(!_loc1_)
                     {
                        §§goto(addr0037);
                     }
                  }
                  return 0;
               }
               break;
            }
            addr0037:
            §§push(this.m_loadTicks.GetValue());
            if(_loc2_)
            {
               break;
            }
            §§goto(addr0055);
         }
         addr0055:
         return §§pop();
      }
   }
}

