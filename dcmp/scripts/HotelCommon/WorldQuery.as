package HotelCommon
{
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   import FGKit.World.Events.EntityEvent;
   import FGKit.World.World;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class WorldQuery
   {
      
      private var m_world:World;
      
      private var m_elevators:Vector.<ElevatorBehaviour>;
      
      private var m_rooms:Vector.<RoomBehaviour>;
      
      private var m_entitiesByTemplate:Dictionary;
      
      private var m_reachableDictionary:Dictionary;
      
      private var m_breakableRooms:Vector.<BreakableBehaviour>;
      
      private var m_services:Vector.<ServiceBehaviour>;
      
      public function WorldQuery(param1:World)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_elevators = new Vector.<ElevatorBehaviour>();
            this.m_rooms = new Vector.<RoomBehaviour>();
            this.m_entitiesByTemplate = new Dictionary();
            this.m_reachableDictionary = new Dictionary();
         }
         this.m_breakableRooms = new Vector.<BreakableBehaviour>();
         if(_loc3_ || Boolean(this))
         {
            this.m_services = new Vector.<ServiceBehaviour>();
            super();
         }
         this.m_world = param1;
      }
      
      public function Init() : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc1_:Entity = null;
         var _loc2_:int = 0;
         var _loc3_:* = this.m_world.GetEntities();
         for each(_loc1_ in _loc3_)
         {
            if(_loc5_ || Boolean(_loc2_))
            {
               this.ProcessEntityAdded(_loc1_);
            }
         }
         if(!_loc4_)
         {
            while(true)
            {
               §§push(this.m_world);
               if(_loc5_ || Boolean(_loc3_))
               {
                  §§pop().addEventListener("entityAdded",this.OnEntityAdded,false,0,true);
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§push(this.m_world);
               }
               §§pop().addEventListener("entityRemoved",this.OnEntityRemoved,false,0,true);
               break;
            }
         }
      }
      
      private function OnEntityAdded(param1:EntityEvent) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc2_))
         {
            this.ProcessEntityAdded(param1.GetEntity());
         }
      }
      
      public function ElevatorChanged() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(_loc2_))
         {
            this.m_reachableDictionary = new Dictionary();
         }
      }
      
      private function ProcessEntityAdded(param1:Entity) : void
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         §§push(param1.GetTemplate().GetFriendlyName());
         if(!_loc6_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Vector.<Entity> = this.m_entitiesByTemplate[_loc2_];
         if(_loc3_ == null)
         {
            _loc3_ = new Vector.<Entity>();
            if(!_loc6_)
            {
               this.m_entitiesByTemplate[_loc2_] = _loc3_;
            }
         }
         _loc3_.push(param1);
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
                     while(true)
                     {
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           §§push(param1.GetBehaviourByClass(ElevatorBehaviour));
                           if(!_loc7_)
                           {
                              break;
                           }
                           §§push(null);
                           if(!(_loc7_ || Boolean(this)))
                           {
                              break loop3;
                           }
                           if(§§pop() == §§pop())
                           {
                              break loop2;
                           }
                           if(!_loc7_)
                           {
                              break loop1;
                           }
                           this.m_elevators.push(param1.GetBehaviourByClass(ElevatorBehaviour));
                           if(!_loc7_)
                           {
                              break loop0;
                           }
                        }
                        this.ElevatorChanged();
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           break loop2;
                        }
                        break loop1;
                     }
                     §§goto(addr00ce);
                  }
                  if(§§pop() != §§pop())
                  {
                     break loop1;
                  }
                  §§goto(addr00e5);
               }
               §§push(param1.GetBehaviourByClass(RoomBehaviour));
               if(!_loc6_)
               {
                  addr00ce:
                  §§push(null);
                  break loop3;
               }
               §§goto(addr00ec);
            }
            this.m_rooms.push(param1.GetBehaviourByClass(RoomBehaviour));
            break;
         }
         this.ElevatorChanged();
         addr00ec:
         addr00e5:
         var _loc4_:Behaviour = param1.GetBehaviourByClass(BreakableBehaviour);
         if(_loc4_ != null)
         {
            if(_loc7_)
            {
               this.m_breakableRooms.push(_loc4_);
            }
         }
         var _temp_4:* = param1.GetBehaviourByClass(ServiceBehaviour);
         var _loc5_:Behaviour = param1.GetBehaviourByClass(ServiceBehaviour);
         if(_loc5_ != null)
         {
            if(_loc7_)
            {
               this.m_services.push(_loc5_);
            }
         }
      }
      
      private function OnEntityRemoved(param1:EntityEvent) : void
      {
         §§push(false);
         var _loc14_:Boolean = true;
         var _loc15_:* = §§pop();
         var _loc10_:* = 0;
         var _loc11_:* = 0;
         var _loc12_:* = 0;
         var _loc13_:* = 0;
         var _loc2_:Entity = param1.GetEntity();
         §§push(_loc2_.GetTemplate().GetFriendlyName());
         if(!_loc15_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         var _loc4_:Vector.<Entity> = this.m_entitiesByTemplate[_loc3_];
         var _loc5_:int = _loc4_.indexOf(_loc2_);
         if(_loc5_ == -1)
         {
            if(_loc14_ || Boolean(_loc3_))
            {
               throw new IllegalOperationError();
            }
         }
         _loc4_.splice(_loc5_,1);
         var _loc6_:ElevatorBehaviour = _loc2_.GetBehaviourByClass(ElevatorBehaviour) as ElevatorBehaviour;
         if(_loc6_ != null)
         {
            if(_loc14_ || Boolean(_loc2_))
            {
               while(true)
               {
                  §§push(int(this.m_elevators.indexOf(_loc6_)));
                  if(_loc14_)
                  {
                     var _temp_6:* = §§pop();
                     §§push(_temp_6);
                     §§push(_temp_6);
                     if(!(_loc14_ || Boolean(param1)))
                     {
                        break;
                     }
                     _loc10_ = §§pop();
                  }
                  §§push(-1);
                  break;
               }
               if(§§pop() == §§pop())
               {
                  if(!_loc15_)
                  {
                     throw new IllegalOperationError();
                  }
                  addr010d:
                  this.ElevatorChanged();
               }
               else
               {
                  this.m_elevators.splice(_loc10_,1);
                  if(_loc14_ || Boolean(_loc2_))
                  {
                     §§goto(addr010d);
                  }
               }
            }
         }
         var _loc7_:RoomBehaviour = _loc2_.GetBehaviourByClass(RoomBehaviour) as RoomBehaviour;
         if(_loc7_ != null)
         {
            if(_loc14_)
            {
               while(true)
               {
                  §§push(int(this.m_rooms.indexOf(_loc7_)));
                  if(_loc14_ || Boolean(_loc3_))
                  {
                     var _temp_11:* = §§pop();
                     §§push(_temp_11);
                     §§push(_temp_11);
                     if(!_loc14_)
                     {
                        break;
                     }
                     _loc11_ = §§pop();
                  }
                  §§push(-1);
                  break;
               }
               if(§§pop() == §§pop())
               {
                  if(!_loc15_)
                  {
                     §§goto(addr0159);
                  }
               }
               else
               {
                  this.m_rooms.splice(_loc11_,1);
               }
               §§goto(addr0171);
            }
            addr0159:
            throw new IllegalOperationError();
         }
         addr0171:
         var _loc8_:Behaviour = _loc2_.GetBehaviourByClass(BreakableBehaviour);
         if(_loc8_ != null)
         {
            if(!_loc15_)
            {
               while(true)
               {
                  §§push(int(this.m_breakableRooms.indexOf(_loc8_)));
                  if(!_loc15_)
                  {
                     var _temp_13:* = §§pop();
                     §§push(_temp_13);
                     §§push(_temp_13);
                     if(!(_loc14_ || Boolean(_loc2_)))
                     {
                        break;
                     }
                     _loc12_ = §§pop();
                  }
                  §§push(-1);
                  break;
               }
               if(§§pop() == §§pop())
               {
                  if(_loc14_)
                  {
                     §§goto(addr01b6);
                  }
               }
               else
               {
                  this.m_breakableRooms.splice(_loc12_,1);
               }
               §§goto(addr01d6);
            }
            addr01b6:
            throw new IllegalOperationError();
         }
         addr01d6:
         var _loc9_:Behaviour = _loc2_.GetBehaviourByClass(ServiceBehaviour);
         if(_loc9_ != null)
         {
            if(!_loc15_)
            {
               while(true)
               {
                  §§push(int(this.m_services.indexOf(_loc9_)));
                  if(!_loc15_)
                  {
                     var _temp_16:* = §§pop();
                     §§push(_temp_16);
                     §§push(_temp_16);
                     if(!_loc14_)
                     {
                        break;
                     }
                     _loc13_ = §§pop();
                  }
                  §§push(-1);
                  break;
               }
               if(§§pop() == §§pop())
               {
                  if(!_loc15_)
                  {
                     throw new IllegalOperationError();
                     addr0213:
                  }
               }
               else
               {
                  this.m_services.splice(_loc13_,1);
               }
               §§goto(addr0239);
            }
            §§goto(addr0213);
         }
         addr0239:
      }
      
      public function GetFloorByPosition(param1:Number) : int
      {
         return int(this.m_world.GetHeight() - param1 + Config.floorHeight * 0.5) / int(Config.floorHeight);
      }
      
      public function GetPositionByFloor(param1:int) : Number
      {
         return this.m_world.GetHeight() - param1 * Config.floorHeight;
      }
      
      public function GetRoomTopFloor(param1:Entity) : int
      {
         return this.GetFloorByPosition(param1.GetWorldBounds().top + Config.floorHeight);
      }
      
      public function GetRoomBottomFloor(param1:Entity) : int
      {
         return this.GetFloorByPosition(param1.GetY());
      }
      
      public function GetEntityFloor(param1:Entity) : int
      {
         return this.GetFloorByPosition(param1.GetY());
      }
      
      public function IsReachable(param1:Entity, param2:Entity) : Boolean
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(this.GetEntityFloor(param1));
         if(!_loc5_)
         {
            §§push(int(§§pop()));
         }
         var _loc3_:* = §§pop();
         §§push(this.GetEntityFloor(param2));
         if(_loc6_)
         {
            §§push(int(§§pop()));
         }
         var _loc4_:* = §§pop();
         return this.IsReachableFloor(_loc3_,_loc4_);
      }
      
      public function IsReachableFloor(param1:int, param2:int) : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         §§push(param1.toString() + "-");
         if(_loc4_)
         {
            §§push(§§pop() + param2);
         }
         var _loc3_:String = §§pop();
         if(_loc4_)
         {
            if(this.m_reachableDictionary[_loc3_] == null)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  this.m_reachableDictionary[_loc3_] = this.IsReachableFloorInt(param1,param2);
               }
            }
         }
         return this.m_reachableDictionary[_loc3_];
      }
      
      private function IsReachableFloorInt(param1:int, param2:int) : Boolean
      {
         var _temp_1:* = true;
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = _temp_1;
         var _loc3_:* = false;
         var _loc4_:ElevatorBehaviour = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         loop0:
         while(true)
         {
            §§push(param1);
            while(true)
            {
               if(§§pop() == param2)
               {
                  break loop0;
               }
               §§push(false);
               if(!(_loc11_ || Boolean(param1)))
               {
                  break;
               }
               _loc3_ = §§pop();
               if(!(_loc11_ || Boolean(param1)))
               {
                  break loop0;
               }
               §§push(0);
               if(!_loc10_)
               {
                  var _loc8_:* = §§pop();
                  var _loc9_:* = this.m_elevators;
                  while(true)
                  {
                     if(!(§§hasnext(_loc9_,_loc8_)))
                     {
                        if(_loc11_)
                        {
                           §§push(_loc3_);
                           if(!_loc10_)
                           {
                              if(§§pop())
                              {
                                 continue loop0;
                              }
                              if(_loc10_ && Boolean(param1))
                              {
                                 continue loop0;
                              }
                              return false;
                           }
                        }
                        continue loop0;
                     }
                  }
                  return §§pop();
               }
            }
            §§goto(addr01d2);
         }
         addr01d2:
         true;
         return §§pop();
      }
      
      public function GetMostSuitableElevator(param1:int, param2:Number, param3:Boolean, param4:Boolean) : Entity
      {
         var _temp_1:* = true;
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = _temp_1;
         var _loc7_:ElevatorBehaviour = null;
         var _loc8_:* = 0;
         var _loc9_:int = 0;
         var _loc10_:* = false;
         var _loc11_:* = NaN;
         var _loc12_:* = NaN;
         var _loc5_:* = -1000000;
         var _loc6_:Entity = null;
         loop0:
         for each(_loc7_ in this.m_elevators)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop12:
                  while(true)
                  {
                     loop13:
                     while(true)
                     {
                        loop14:
                        while(true)
                        {
                           loop15:
                           while(true)
                           {
                              loop16:
                              while(true)
                              {
                                 loop17:
                                 while(true)
                                 {
                                    if(_loc16_ || Boolean(param1))
                                    {
                                       §§push(this.GetRoomTopFloor(_loc7_.GetEntity()));
                                       if(!(_loc16_ || Boolean(param1)))
                                       {
                                          break loop15;
                                       }
                                       _loc8_ = §§pop();
                                       _loc9_ = this.GetRoomBottomFloor(_loc7_.GetEntity());
                                       if(_loc16_)
                                       {
                                          while(true)
                                          {
                                             §§push(_loc8_);
                                             §§push(param1);
                                             if(!(_loc15_ && Boolean(param1)))
                                             {
                                                var _temp_19:* = §§pop() >= §§pop();
                                                §§push(_temp_19);
                                                §§push(_temp_19);
                                                if(_loc15_)
                                                {
                                                   break loop13;
                                                }
                                                if(!§§pop())
                                                {
                                                   break;
                                                }
                                                §§pop();
                                                §§push(_loc9_);
                                                if(!_loc16_)
                                                {
                                                   break loop17;
                                                }
                                                §§push(param1);
                                                if(!(_loc16_ || Boolean(this)))
                                                {
                                                   break loop16;
                                                }
                                             }
                                             §§push(§§pop() <= §§pop());
                                             break;
                                          }
                                          var _temp_21:* = §§pop();
                                          §§push(_temp_21);
                                          §§push(_temp_21);
                                          if(_loc15_)
                                          {
                                             break loop13;
                                          }
                                          if(!§§pop())
                                          {
                                             break loop12;
                                          }
                                          if(_loc15_)
                                          {
                                             break loop2;
                                          }
                                          §§pop();
                                          if(!_loc16_)
                                          {
                                             break loop1;
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr0125);
                                       }
                                    }
                                    §§push(param3);
                                    if(!_loc15_)
                                    {
                                       var _temp_22:* = §§pop();
                                       §§push(_temp_22);
                                       §§push(_temp_22);
                                       if(!_loc15_)
                                       {
                                          break loop13;
                                       }
                                       break loop14;
                                    }
                                    break loop3;
                                 }
                                 §§goto(addr0157);
                              }
                              §§goto(addr0158);
                           }
                           §§goto(addr00f7);
                        }
                        §§goto(addr0169);
                     }
                     if(§§pop())
                     {
                        if(_loc16_)
                        {
                           §§pop();
                           break loop1;
                        }
                        §§goto(addr012d);
                     }
                     §§goto(addr00ff);
                  }
                  §§goto(addr0159);
               }
               §§pop();
               if(!_loc16_)
               {
                  break loop9;
               }
               addr0157:
               §§goto(addr0158);
               §§push(_loc9_);
               §§push(param1);
            }
            addr00f7:
            §§push(_loc8_);
            §§push(param1);
            if(!_loc15_)
            {
               addr00ff:
               var _temp_3:* = §§pop() > §§pop();
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     §§push(_temp_3);
                     §§push(_temp_3);
                     if(!(_loc15_ && Boolean(param2)))
                     {
                        while(true)
                        {
                           if(!§§pop())
                           {
                              §§pop();
                              if(_loc15_)
                              {
                                 break loop4;
                              }
                              §§push(param3);
                              if(!_loc16_)
                              {
                                 break loop3;
                              }
                              var _temp_12:* = !§§pop();
                              §§push(_temp_12);
                              §§push(_temp_12);
                              if(_loc15_ && param3)
                              {
                                 break;
                              }
                              if(§§pop())
                              {
                                 if(_loc16_ || Boolean(param1))
                                 {
                                    break loop2;
                                 }
                                 continue loop9;
                              }
                           }
                           addr0159:
                           §§push(Boolean(§§pop()));
                           if(!(_loc15_ && Boolean(this)))
                           {
                              var _temp_16:* = §§pop();
                              §§push(_temp_16);
                              §§push(_temp_16);
                              break;
                           }
                           break loop3;
                        }
                     }
                     addr0169:
                     _loc10_ = §§pop();
                     break loop3;
                  }
                  §§goto(addr0222);
               }
               if(§§pop())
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
                           while(true)
                           {
                              §§push(Math.abs(param2 - _loc7_.GetEntity().GetX()));
                              if(_loc16_ || Boolean(this))
                              {
                                 var _temp_8:* = §§pop();
                                 §§push(_temp_8);
                                 §§push(_temp_8);
                                 if(_loc16_)
                                 {
                                    _loc11_ = §§pop();
                                    if(!_loc16_)
                                    {
                                       break;
                                    }
                                    §§push(-§§pop());
                                    if(!(_loc16_ || Boolean(this)))
                                    {
                                       break loop7;
                                    }
                                    §§push(_loc7_.GetQueueLength());
                                    if(!(_loc16_ || Boolean(param1)))
                                    {
                                       break loop6;
                                    }
                                    §§push(§§pop() * 700);
                                    if(_loc15_ && param3)
                                    {
                                       break loop5;
                                    }
                                 }
                                 §§push(§§pop() - §§pop());
                              }
                              §§push(Number(§§pop()));
                              break loop7;
                           }
                           §§push(20000);
                           break loop6;
                        }
                        _loc12_ = §§pop();
                        while(true)
                        {
                           while(true)
                           {
                              if(Utils.Xor(param4,_loc7_.GetBoolPropertyValue("service")))
                              {
                                 if(_loc16_)
                                 {
                                    §§push(_loc12_);
                                    break loop8;
                                 }
                              }
                              §§goto(addr0217);
                           }
                           §§goto(addr0222);
                        }
                        §§goto(addr0232);
                     }
                     §§push(§§pop() - §§pop());
                     if(_loc16_ || Boolean(param2))
                     {
                        _loc12_ = Number(§§pop());
                        addr0232:
                        if(_loc16_ || Boolean(param1))
                        {
                           addr0217:
                           §§push(_loc12_);
                           §§push(_loc5_);
                           break;
                        }
                        _loc6_ = _loc7_.GetEntity();
                        continue loop0;
                     }
                     addr0222:
                     _loc5_ = §§pop();
                     §§goto(addr0232);
                  }
                  if(§§pop() > §§pop())
                  {
                     break loop4;
                  }
               }
               continue;
            }
            addr0158:
            §§goto(addr0159);
         }
         return _loc6_;
      }
      
      public function GetEntitiesByTemplateName(param1:String) : Vector.<Entity>
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Vector.<Entity> = this.m_entitiesByTemplate[param1];
         while(true)
         {
            if(!_loc3_)
            {
               if(_loc2_ != null)
               {
                  break;
               }
            }
            _loc2_ = new Vector.<Entity>();
            if(!(_loc3_ && Boolean(param1)))
            {
               this.m_entitiesByTemplate[param1] = _loc2_;
            }
            break;
         }
         return _loc2_;
      }
      
      public function GetGuestRooms() : Vector.<RoomBehaviour>
      {
         return this.m_rooms;
      }
      
      public function GetTotalGuestsCount() : int
      {
         return this.GetEntitiesByTemplateName("Guest").length;
      }
      
      public function GetTotalGuestRoomsCount() : int
      {
         return this.m_rooms.length;
      }
      
      public function GetBuildingAtCell(param1:Point, param2:int, param3:int, param4:Boolean = false) : Entity
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc6_:Entity = null;
         var _loc5_:Array = this.m_world.GetEntitiesAtPoint(param1.add(new Point((param2 + 0.5) * Config.tileWidth,(param3 - 0.5) * Config.floorHeight)),0,1000);
         loop0:
         for each(_loc6_ in _loc5_)
         {
            while(true)
            {
               if(_loc10_)
               {
                  §§push(Config.EntityIsBuilding(_loc6_));
                  if(!_loc9_)
                  {
                     if(§§pop())
                     {
                        if(!_loc9_)
                        {
                           return _loc6_;
                        }
                        continue loop0;
                     }
                     §§push(param4);
                     if(_loc10_)
                     {
                        §§push(Boolean(§§pop()));
                        if(_loc9_)
                        {
                           break;
                        }
                        var _temp_2:* = §§pop();
                        §§push(_temp_2);
                        if(!_temp_2)
                        {
                           break;
                        }
                        if(_loc9_)
                        {
                           break;
                        }
                     }
                  }
                  §§pop();
                  if(!_loc10_)
                  {
                     continue loop0;
                  }
               }
               §§push(_loc6_.GetTemplate().GetFriendlyName() == "Corridor");
               break;
            }
            if(§§pop())
            {
               if(!(_loc9_ && Boolean(param2)))
               {
                  return _loc6_;
               }
            }
         }
         return null;
      }
      
      public function GetBuildingAtPosition(param1:Point, param2:Boolean = false) : Entity
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc4_:Entity = null;
         var _loc3_:Array = this.m_world.GetEntitiesAtPoint(param1,0,1000);
         var _loc5_:int = 0;
         var _loc6_:* = _loc3_;
         while(true)
         {
            loop0:
            for each(_loc4_ in _loc6_)
            {
               if(!(_loc7_ && Boolean(this)))
               {
                  loop1:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(Config.EntityIsBuilding(_loc4_));
                        if(!_loc7_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc7_ && param2))
                              {
                                 break loop0;
                              }
                           }
                           §§push(param2);
                           if(!(_loc8_ || param2))
                           {
                              break;
                           }
                           §§push(Boolean(§§pop()));
                           if(_loc7_ && Boolean(param1))
                           {
                              break loop1;
                           }
                        }
                        var _temp_7:* = §§pop();
                        §§push(_temp_7);
                        if(_temp_7)
                        {
                           if(_loc8_ || Boolean(_loc3_))
                           {
                              break loop1;
                           }
                        }
                        break;
                     }
                     if(!§§pop())
                     {
                        continue loop0;
                     }
                     if(!(_loc8_ || Boolean(_loc3_)))
                     {
                        continue loop0;
                     }
                     §§goto(addr00f5);
                  }
                  §§pop();
                  addr00f5:
                  if(_loc8_ || Boolean(this))
                  {
                     §§push(_loc4_.GetTemplate().GetFriendlyName() == "Corridor");
                     break loop2;
                  }
                  return _loc4_;
               }
               break;
            }
            return null;
         }
         return _loc4_;
      }
      
      public function GetAllBuildingsAtTheFloor(param1:int, param2:Boolean = false) : Array
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc6_:Entity = null;
         var _loc3_:Array = [];
         §§push(this.GetPositionByFloor(param1));
         if(!(_loc9_ && param2))
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         var _loc5_:Array = this.m_world.GetEntitiesInRect(new Rectangle(0,_loc4_ - 10,this.m_world.GetWidth(),1),0,1000);
         loop0:
         for each(_loc6_ in _loc5_)
         {
            if(_loc10_)
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     §§push(Config.EntityIsBuilding(_loc6_));
                     if(!(_loc9_ && param2))
                     {
                        if(§§pop())
                        {
                           if(_loc10_ || Boolean(this))
                           {
                              _loc3_.push(_loc6_);
                              if(_loc9_)
                              {
                                 break;
                              }
                           }
                           addr00bb:
                           continue loop0;
                        }
                        §§push(param2);
                        if(_loc9_ && param2)
                        {
                           break loop1;
                        }
                     }
                     §§push(Boolean(§§pop()));
                     if(!_loc9_)
                     {
                        break loop1;
                     }
                     §§goto(addr00f3);
                  }
                  _loc3_.push(_loc6_);
                  continue loop0;
               }
               var _temp_4:* = §§pop();
               §§push(_temp_4);
               if(_temp_4)
               {
                  if(!_loc9_)
                  {
                     §§pop();
                     if(_loc9_)
                     {
                        continue;
                     }
                     §§push(_loc6_.GetTemplate().GetFriendlyName() == "Corridor");
                  }
               }
               addr00f3:
               if(§§pop())
               {
                  if(!_loc9_)
                  {
                     break loop2;
                  }
               }
               continue;
            }
            §§goto(addr00bb);
         }
         return _loc3_;
      }
      
      public function GetFloorRange(param1:int) : Object
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc4_:Entity = null;
         var _loc5_:Rectangle = null;
         var _loc2_:* = this.m_world.GetWidth();
         var _loc3_:* = 0;
         loop0:
         for each(_loc4_ in this.GetAllBuildingsAtTheFloor(param1))
         {
            while(true)
            {
               _loc5_ = _loc4_.GetWorldBounds();
               if(_loc5_.x < _loc2_)
               {
                  if(_loc8_ || Boolean(_loc3_))
                  {
                     §§push(_loc5_.x);
                     if(!_loc8_)
                     {
                        break;
                     }
                     _loc2_ = §§pop();
                     if(!_loc8_)
                     {
                        continue loop0;
                     }
                  }
               }
               if(_loc5_.right > _loc3_)
               {
                  if(_loc8_)
                  {
                     §§push(_loc5_.right);
                     break;
                  }
               }
               continue loop0;
            }
            _loc3_ = §§pop();
         }
         return {
            "min":_loc2_,
            "max":_loc3_
         };
      }
      
      public function GetHeurDistance(param1:Entity, param2:Entity) : Number
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc3_:int = Math.abs(this.GetEntityFloor(param1) - this.GetEntityFloor(param2)) * 2000;
         var _loc4_:* = 0;
         var _loc5_:Rectangle = param1.GetWorldBounds();
         var _loc6_:Rectangle = param2.GetWorldBounds();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc7_)
               {
                  if(_loc5_.right < _loc6_.left)
                  {
                     if(_loc8_ || Boolean(this))
                     {
                        §§push(int(Math.abs(_loc6_.left - _loc5_.right)));
                        if(!(_loc7_ && Boolean(this)))
                        {
                           _loc4_ = §§pop();
                           if(_loc8_ || Boolean(_loc3_))
                           {
                           }
                           break;
                        }
                        break loop0;
                     }
                  }
                  else
                  {
                     if(_loc6_.right >= _loc5_.left)
                     {
                        break;
                     }
                     if(_loc7_ && Boolean(param2))
                     {
                        break;
                     }
                  }
               }
               §§push(int(Math.abs(_loc5_.left - _loc6_.right)));
               if(_loc8_)
               {
                  _loc4_ = §§pop();
                  break;
               }
               break loop0;
            }
            §§push(_loc3_);
            break;
         }
         return §§pop() + _loc4_;
      }
      
      public function GetTotalBuildingsCount() : int
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:String = null;
         var _loc1_:* = 0;
         var _loc3_:int = 0;
         for(_loc2_ in Config.starBuildRequirements)
         {
            if(_loc5_ || Boolean(this))
            {
               §§push(_loc1_);
               if(_loc5_ || Boolean(_loc3_))
               {
                  §§push(int(§§pop() + this.GetEntitiesByTemplateName(_loc2_).length));
               }
               _loc1_ = §§pop();
            }
         }
         return _loc1_;
      }
      
      public function GetTotalStaffCount() : int
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:String = null;
         var _loc1_:* = 0;
         var _loc3_:int = 0;
         for each(_loc2_ in Config.staffTemplates)
         {
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               §§push(_loc1_);
               if(_loc5_)
               {
                  §§push(int(§§pop() + this.GetEntitiesByTemplateName(_loc2_).length));
               }
               _loc1_ = §§pop();
            }
         }
         return _loc1_;
      }
      
      public function GetBreakableRooms() : Vector.<BreakableBehaviour>
      {
         return this.m_breakableRooms;
      }
      
      public function GetServices() : Vector.<ServiceBehaviour>
      {
         return this.m_services;
      }
   }
}

