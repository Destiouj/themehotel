package HotelCommon
{
   import FGKit.Properties.DictionaryProperty;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import HotelCommon.Events.IncomeEvent;
   import HotelCommon.Strategies.Guest.CheckinStrategy;
   import HotelCommon.Strategies.Guest.CheckoutStrategy;
   import HotelCommon.Strategies.Guest.RelaxStrategy;
   import HotelCommon.Strategies.Guest.UnpackLuggageStrategy;
   import HotelCommon.Strategies.Guest.UseServiceStrategy;
   import HotelCommon.Strategies.LeaveStrategy;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.WanderStrategy;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class GuestBehaviour extends PersonBehaviour
   {
      
      private var m_room:Entity;
      
      private var m_penaltiesProperty:DictionaryProperty;
      
      private var m_fullnessProperty:NumberProperty;
      
      private var m_cleannessProperty:NumberProperty;
      
      private var m_funProperty:NumberProperty;
      
      private var m_fitnessProperty:NumberProperty;
      
      private var m_knowledgeProperty:NumberProperty;
      
      private var m_totalStayTime:NumberProperty;
      
      private var m_curStayTime:NumberProperty;
      
      private var m_roomPositionProperty:PointProperty;
      
      private var m_walkSpeedProperty:NumberProperty;
      
      private var m_roomNotFound:Boolean = false;
      
      private const CHARACTER_FUN:int = 1;
      
      private const CHARACTER_KNOWLEDGE:int = 2;
      
      private const CHARACTER_FITNESS:int = 3;
      
      private const CHARACTER_FIRST:int = 1;
      
      private const CHARACTER_LAST:int = 3;
      
      private var m_characterProperty:IntProperty;
      
      private var m_dirtyTimer:Number = 0;
      
      public function GuestBehaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         super();
         this.m_fullnessProperty = NumberProperty.Create("fullness",50);
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc2_)
                  {
                     this.m_cleannessProperty = NumberProperty.Create("cleanness",50);
                     this.m_fitnessProperty = NumberProperty.Create("fitness",50);
                     if(_loc1_)
                     {
                        break;
                     }
                     this.m_funProperty = NumberProperty.Create("fun",50);
                     if(!(_loc1_ && _loc1_))
                     {
                        this.m_knowledgeProperty = NumberProperty.Create("knowledge",50);
                        this.m_totalStayTime = NumberProperty.Create("totalStayTime",0);
                        this.m_curStayTime = NumberProperty.Create("curStayTime",0);
                        if(!_loc1_)
                        {
                           this.m_roomPositionProperty = PointProperty.Create("roomPosition",Number.NaN,Number.NaN);
                           if(_loc1_ && Boolean(this))
                           {
                              break loop1;
                           }
                           this.m_walkSpeedProperty = NumberProperty.Create("walkSpeed",150);
                           this.m_characterProperty = IntProperty.Create("character",0);
                           if(_loc2_)
                           {
                              AddProperty(this.m_fullnessProperty);
                              AddProperty(this.m_cleannessProperty);
                              AddProperty(this.m_fitnessProperty);
                           }
                           AddProperty(this.m_funProperty);
                           if(_loc1_ && Boolean(this))
                           {
                              break loop0;
                           }
                        }
                        AddProperty(this.m_knowledgeProperty);
                     }
                     AddProperty(this.m_totalStayTime);
                  }
                  AddProperty(this.m_curStayTime);
                  if(!_loc1_)
                  {
                     break loop0;
                  }
                  §§goto(addr018e);
               }
               §§goto(addr014b);
            }
            return;
         }
         AddProperty(this.m_roomPositionProperty);
         AddProperty(this.m_characterProperty);
         if(_loc2_)
         {
            addr014b:
            AddProperty(this.m_walkSpeedProperty);
            AddProperty(IntProperty.Create("moneySpent",0));
         }
         AddProperty(IntProperty.Create("servicesUsed",0));
         AddProperty(IntProperty.Create("liftsUsed",0));
         addr018e:
         AddProperty(NumberProperty.Create("checkinDate",0));
         break loop1;
      }
      
      private function CreateSleepStrategy() : PersonStrategy
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(_loc1_)
               {
                  while(true)
                  {
                     §§push(this.m_room == null);
                     if(_loc1_ || Boolean(_loc2_))
                     {
                        §§push(!§§pop());
                        if(_loc2_ && Boolean(this))
                        {
                           break;
                        }
                     }
                     var _temp_3:* = §§pop();
                     §§push(_temp_3);
                     if(_temp_3)
                     {
                        if(!_loc2_)
                        {
                           break;
                        }
                     }
                     break loop1;
                  }
                  §§pop();
                  if(_loc2_)
                  {
                     break loop0;
                  }
               }
               §§push(GetWorldQuery().IsReachable(GetEntity(),this.m_room));
               break;
            }
            if(§§pop())
            {
               if(!_loc2_)
               {
                  break;
               }
            }
            return null;
         }
         return new RelaxStrategy();
      }
      
      private function CreateServiceStrategy(param1:String) : PersonStrategy
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:Entity = this.GetMostSuitableService(param1);
         while(true)
         {
            if(_loc3_)
            {
               if(_loc2_ == null)
               {
                  §§push(null);
                  break;
               }
            }
            return new UseServiceStrategy(_loc2_.GetBehaviourAt(0));
         }
         return §§pop();
      }
      
      public function CreateServiceDesire(param1:Array, param2:String, param3:NumberProperty, param4:int) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc5_ && Boolean(param3)))
            {
               if(!StarChecker.CanHaveDesire(param2,GetGameLogic().GetGameStatus()))
               {
                  break;
               }
               if(!_loc6_)
               {
                  break;
               }
            }
            param1.push({
               "power":100 - param3.GetValue() + Math.random(),
               "handler":null,
               "penalty":param4,
               "template":param2
            });
            break;
         }
      }
      
      private function GetDesires() : Array
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc1_:GameStatus = GetGameLogic().GetGameStatus();
         var _loc2_:Array = [];
         this.CreateServiceDesire(_loc2_,"Cafe",this.m_fullnessProperty,ReputationManager.MISSING_CAFE);
         this.CreateServiceDesire(_loc2_,"RoofCafe",this.m_fullnessProperty,ReputationManager.MISSING_ROOFCAFE);
         this.CreateServiceDesire(_loc2_,"Restaurant",this.m_fullnessProperty,ReputationManager.MISSING_RESTO);
         while(true)
         {
            if(!_loc4_)
            {
               this.CreateServiceDesire(_loc2_,"Laundry",this.m_cleannessProperty,ReputationManager.MISSING_LAUNDRY);
               this.CreateServiceDesire(_loc2_,"DiscoBar",this.m_funProperty,ReputationManager.MISSING_BAR);
               if(!_loc3_)
               {
                  break;
               }
               this.CreateServiceDesire(_loc2_,"Arcade",this.m_funProperty,ReputationManager.MISSING_ARCADE);
               if(!_loc4_)
               {
                  this.CreateServiceDesire(_loc2_,"Bowling",this.m_funProperty,ReputationManager.MISSING_BOWLING);
               }
            }
            this.CreateServiceDesire(_loc2_,"Cinema",this.m_funProperty,ReputationManager.MISSING_CINEMA);
            break;
         }
         this.CreateServiceDesire(_loc2_,"Gym",this.m_fitnessProperty,ReputationManager.MISSING_GYM);
         while(true)
         {
            if(!_loc4_)
            {
               this.CreateServiceDesire(_loc2_,"Pool",this.m_fitnessProperty,ReputationManager.MISSING_POOL);
               if(_loc3_)
               {
                  this.CreateServiceDesire(_loc2_,"BeautySalon",this.m_fitnessProperty,ReputationManager.MISSING_BEAUTY);
                  if(!(_loc3_ || Boolean(this)))
                  {
                     break;
                  }
               }
            }
            this.CreateServiceDesire(_loc2_,"Internet",this.m_knowledgeProperty,ReputationManager.MISSING_INTERNET);
            break;
         }
         return _loc2_;
      }
      
      override protected function ChooseStrategy() : PersonStrategy
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc1_:Entity = null;
         var _loc2_:Entity = null;
         var _loc3_:Array = null;
         var _loc4_:Object = null;
         var _loc5_:PersonStrategy = null;
         var _loc6_:* = NaN;
         while(true)
         {
            if(_loc9_)
            {
               if(this.m_roomNotFound)
               {
                  if(!_loc10_)
                  {
                     return new LeaveStrategy();
                  }
                  break;
               }
            }
            if(this.m_curStayTime.GetValue() < this.m_totalStayTime.GetValue())
            {
               if(this.m_room != null)
               {
                  if(this.HasLuggage())
                  {
                     if(_loc9_ || Boolean(_loc3_))
                     {
                        §§goto(addr0166);
                     }
                  }
                  _loc3_ = this.GetDesires();
                  if(!(_loc10_ && Boolean(_loc2_)))
                  {
                     _loc3_.sortOn("power",Array.DESCENDING | Array.NUMERIC);
                  }
                  loop0:
                  for each(_loc4_ in _loc3_)
                  {
                     while(true)
                     {
                        if(_loc4_.power < 15)
                        {
                           if(_loc9_)
                           {
                              break loop0;
                           }
                        }
                        else if(_loc4_.handler == null)
                        {
                           §§push(this.CreateServiceStrategy(_loc4_.template));
                           break;
                        }
                        §§push(_loc4_.handler());
                        break;
                     }
                     _loc5_ = §§pop();
                     if(_loc5_ != null)
                     {
                        if(_loc4_.penalty != -1)
                        {
                           this.ReplaceReputationRecord(_loc4_.penalty,0);
                           if(!(_loc9_ || Boolean(_loc3_)))
                           {
                              addr0232:
                              §§push(StarChecker.GetPenaltyforMissingService(_loc4_.template,GetGameLogic().GetGameStatus()));
                              if(_loc9_ || Boolean(_loc3_))
                              {
                                 §§push(Number(§§pop()));
                              }
                              _loc6_ = §§pop();
                              if(!_loc10_)
                              {
                                 this.ReplaceReputationRecord(_loc4_.penalty,_loc6_);
                              }
                              continue;
                           }
                        }
                        return _loc5_;
                     }
                     if(_loc4_.penalty == -1)
                     {
                        continue;
                     }
                     §§goto(addr0232);
                  }
                  §§goto(addr0283);
               }
               if(_loc9_)
               {
                  _loc2_ = this.GetMostSuitableReception();
                  if(_loc9_ || Boolean(_loc1_))
                  {
                     if(_loc2_ == null)
                     {
                        return new WanderStrategy();
                     }
                     this.AddReputationRecord(ReputationManager.MISSING_RECEPTION,0);
                  }
                  return new CheckinStrategy(_loc2_);
               }
               addr0166:
               return new UnpackLuggageStrategy();
            }
            if(!_loc9_)
            {
               break;
            }
            if(this.m_room == null)
            {
               return new LeaveStrategy();
            }
            if(!_loc10_)
            {
               break;
            }
            addr0283:
            return new WanderStrategy();
         }
         _loc1_ = this.GetMostSuitableReception();
         if(!(_loc10_ && Boolean(_loc3_)))
         {
            if(_loc1_ != null)
            {
               if(_loc9_ || Boolean(_loc3_))
               {
                  this.AddReputationRecord(ReputationManager.MISSING_RECEPTION,0);
                  return new CheckoutStrategy(_loc1_);
               }
            }
            else
            {
               this.AddReputationRecord(ReputationManager.MISSING_RECEPTION,200);
            }
         }
         return new WanderStrategy();
      }
      
      public function GetMostSuitableReception() : Entity
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc3_:Entity = null;
         var _loc4_:ReceptionBehaviour = null;
         var _loc5_:* = 0;
         var _loc1_:* = int.MAX_VALUE;
         var _loc2_:Array = [];
         loop0:
         for each(_loc3_ in GetEntity().GetWorld().GetEntities())
         {
            loop1:
            while(true)
            {
               _loc4_ = _loc3_.GetBehaviourByClass(ReceptionBehaviour) as ReceptionBehaviour;
               §§push(_loc4_ != null);
               if(!(_loc8_ && Boolean(_loc3_)))
               {
                  var _temp_4:* = §§pop();
                  while(true)
                  {
                     §§push(_temp_4);
                     §§push(_temp_4);
                     if(_loc9_ || Boolean(_loc3_))
                     {
                        if(§§pop())
                        {
                           if(_loc8_ && Boolean(this))
                           {
                              break;
                           }
                           §§pop();
                           if(!_loc9_)
                           {
                              continue loop0;
                           }
                           §§push(GetWorldQuery().IsReachable(GetEntity(),_loc3_));
                        }
                        var _temp_7:* = §§pop();
                        §§push(_temp_7);
                        §§push(_temp_7);
                     }
                     if(§§pop())
                     {
                        if(!(_loc8_ && Boolean(_loc1_)))
                        {
                           §§pop();
                           if(_loc9_ || Boolean(_loc1_))
                           {
                              §§push(_loc4_.GetReceptionist() == null);
                              break;
                           }
                           break loop1;
                        }
                        break;
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc8_ && Boolean(this))
                  {
                     break;
                  }
                  loop3:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc4_.GetActualQueueLength());
                        if(!(_loc8_ && Boolean(_loc3_)))
                        {
                           §§push(int(§§pop()));
                           if(_loc8_)
                           {
                              break loop3;
                           }
                           var _temp_13:* = §§pop();
                           §§push(_temp_13);
                           §§push(_temp_13);
                           if(!(_loc9_ || Boolean(this)))
                           {
                              break;
                           }
                           _loc5_ = §§pop();
                           if(_loc8_ && Boolean(this))
                           {
                              break loop3;
                           }
                        }
                        §§push(_loc1_);
                        if(_loc9_)
                        {
                           break;
                        }
                        §§goto(addr0163);
                     }
                     if(§§pop() >= §§pop())
                     {
                        §§push(_loc5_);
                        break;
                     }
                     if(_loc9_)
                     {
                        break loop1;
                     }
                     continue loop0;
                  }
                  addr0163:
                  if(§§pop() == _loc1_)
                  {
                     if(!(_loc8_ && Boolean(_loc1_)))
                     {
                        _loc2_.push(_loc3_);
                     }
                  }
               }
               continue loop0;
            }
            _loc2_ = [_loc3_];
            if(_loc9_ || Boolean(_loc2_))
            {
               §§push(_loc5_);
               if(!_loc8_)
               {
                  §§push(int(§§pop()));
               }
               _loc1_ = §§pop();
            }
         }
         if(!(_loc8_ && Boolean(this)))
         {
            if(_loc2_.length > 0)
            {
               if(!_loc8_)
               {
                  return _loc2_[Utils.RandomInt(0,_loc2_.length - 1)];
                  addr01a2:
               }
            }
            return null;
         }
         §§goto(addr01a2);
      }
      
      public function GetMostSuitableService(param1:String) : Entity
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc3_:Entity = null;
         var _loc4_:* = false;
         var _loc5_:TableBasedServiceBehaviour = null;
         var _loc2_:Vector.<Entity> = new Vector.<Entity>();
         loop0:
         for each(_loc3_ in GetWorldQuery().GetEntitiesByTemplateName(param1))
         {
            if(_loc8_ || Boolean(param1))
            {
               if(!GetWorldQuery().IsReachable(GetEntity(),_loc3_))
               {
                  continue;
               }
               if(!_loc9_)
               {
                  _loc4_ = true;
               }
            }
            while(true)
            {
               _loc5_ = _loc3_.GetBehaviourByClass(TableBasedServiceBehaviour) as TableBasedServiceBehaviour;
               if(_loc5_ != null)
               {
                  if(_loc8_)
                  {
                     §§push(_loc5_.IsEnterAllowed());
                     if(!_loc8_)
                     {
                        break;
                     }
                     §§push(Boolean(§§pop()));
                     if(!(_loc8_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                     _loc4_ = §§pop();
                     if(!_loc8_)
                     {
                        continue loop0;
                     }
                  }
               }
               §§push(_loc4_);
               break;
            }
            if(§§pop())
            {
               if(!_loc9_)
               {
                  _loc2_.push(_loc3_);
               }
            }
         }
         if(_loc8_)
         {
            if(_loc2_.length > 0)
            {
               if(!(_loc9_ && Boolean(this)))
               {
                  return _loc2_[Utils.RandomInt(0,_loc2_.length - 1)];
                  addr00f8:
               }
            }
            return null;
         }
         §§goto(addr00f8);
      }
      
      private function FindAnyRoom() : RoomBehaviour
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:RoomBehaviour = null;
         var _loc1_:Vector.<RoomBehaviour> = new Vector.<RoomBehaviour>();
         loop0:
         for each(_loc2_ in GetWorldQuery().GetGuestRooms())
         {
            if(_loc6_ || Boolean(_loc1_))
            {
               while(true)
               {
                  §§push(_loc2_.GetGuest() == null);
                  if(!(_loc5_ && Boolean(_loc1_)))
                  {
                     var _temp_4:* = §§pop();
                     §§push(_temp_4);
                     if(_temp_4)
                     {
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc5_ && Boolean(_loc2_))
                           {
                              break;
                           }
                           §§push(GetWorldQuery().IsReachable(GetEntity(),_loc2_.GetEntity()));
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc6_)
                     {
                        break;
                     }
                  }
                  continue loop0;
               }
            }
            _loc1_.push(_loc2_);
         }
         if(!(_loc5_ && Boolean(_loc1_)))
         {
            if(_loc1_.length > 0)
            {
               if(_loc6_ || Boolean(_loc1_))
               {
                  return _loc1_[Utils.RandomInt(0,_loc1_.length - 1)];
               }
            }
         }
         return null;
      }
      
      private function FindRoomByTemplate(param1:String) : RoomBehaviour
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc3_:Entity = null;
         var _loc4_:RoomBehaviour = null;
         var _loc2_:Vector.<RoomBehaviour> = new Vector.<RoomBehaviour>();
         loop0:
         for each(_loc3_ in GetWorldQuery().GetEntitiesByTemplateName(param1))
         {
            while(true)
            {
               _loc4_ = _loc3_.GetBehaviourByClass(RoomBehaviour) as RoomBehaviour;
               §§push(_loc4_.GetGuest() == null);
               if(_loc7_ || Boolean(_loc2_))
               {
                  var _temp_3:* = §§pop();
                  §§push(_temp_3);
                  if(!_temp_3)
                  {
                     break;
                  }
                  if(!(_loc7_ || Boolean(_loc2_)))
                  {
                     break;
                  }
               }
               §§pop();
               addr00b5:
               if(!(_loc8_ && Boolean(param1)))
               {
                  §§push(GetWorldQuery().IsReachable(GetEntity(),_loc3_));
                  break;
               }
               _loc2_.push(_loc4_);
               continue loop0;
            }
            if(!§§pop())
            {
               continue;
            }
            if(!_loc7_)
            {
               continue;
            }
            §§goto(addr00b5);
         }
         if(!_loc8_)
         {
            if(_loc2_.length > 0)
            {
               if(!(_loc8_ && Boolean(_loc3_)))
               {
                  return _loc2_[Utils.RandomInt(0,_loc2_.length - 1)];
                  addr00e3:
               }
            }
            return null;
         }
         §§goto(addr00e3);
      }
      
      private function GetMostSuitableRoom() : RoomBehaviour
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc5_:* = NaN;
         §§push(Utils.Random(0,100));
         if(!_loc6_)
         {
            §§push(Number(§§pop()));
         }
         var _loc1_:* = §§pop();
         var _loc2_:String = "Room";
         var _loc3_:* = -1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop5:
               while(true)
               {
                  loop7:
                  while(true)
                  {
                     loop8:
                     while(true)
                     {
                        loop9:
                        while(true)
                        {
                           if(_loc7_)
                           {
                              §§push(_loc1_);
                              if(!(_loc7_ || Boolean(_loc3_)))
                              {
                                 break loop7;
                              }
                              §§push(20);
                              if(!(_loc7_ || Boolean(_loc1_)))
                              {
                                 break loop5;
                              }
                              while(true)
                              {
                                 §§push(§§pop() < §§pop());
                                 if(_loc7_)
                                 {
                                    var _temp_14:* = §§pop();
                                    §§push(_temp_14);
                                    §§push(_temp_14);
                                    if(_loc6_ && Boolean(_loc1_))
                                    {
                                       break loop1;
                                    }
                                    if(§§pop())
                                    {
                                       §§pop();
                                       if(!(_loc7_ || Boolean(_loc2_)))
                                       {
                                          break;
                                       }
                                       §§push(StarChecker.CanHaveDesire("Room_Lux",GetGameLogic().GetGameStatus()));
                                       if(!(_loc7_ || Boolean(_loc2_)))
                                       {
                                          break loop9;
                                       }
                                       §§push(Boolean(§§pop()));
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(!(_loc6_ && Boolean(_loc2_)))
                                    {
                                       break;
                                    }
                                    break loop0;
                                 }
                                 break loop8;
                              }
                           }
                           _loc2_ = "Room_Lux";
                           if(_loc7_ || Boolean(this))
                           {
                              §§push(ReputationManager.GOT_NO_LUX);
                              if(_loc7_)
                              {
                                 §§push(int(§§pop()));
                              }
                              _loc3_ = §§pop();
                           }
                           break loop8;
                        }
                        §§goto(addr00d8);
                     }
                     §§push(_loc1_);
                     break;
                  }
                  §§push(95);
                  break;
               }
               addr00d8:
               var _temp_11:* = §§pop() > §§pop();
               §§push(_temp_11);
               §§push(_temp_11);
               break;
            }
            if(§§pop())
            {
               §§pop();
               while(true)
               {
                  if(!_loc6_)
                  {
                     break loop0;
                  }
                  §§goto(addr0119);
               }
               §§goto(addr0131);
            }
            §§goto(addr0115);
         }
         addr0115:
         §§push(StarChecker.CanHaveDesire("Room_Lux_Pr",GetGameLogic().GetGameStatus()));
         if(_loc7_ || Boolean(_loc3_))
         {
            §§push(Boolean(§§pop()));
         }
         if(§§pop())
         {
            addr0119:
            _loc2_ = "Room_Lux_Pr";
            if(_loc7_)
            {
               §§push(ReputationManager.GOT_NO_PRLUX);
               if(_loc7_)
               {
                  §§push(int(§§pop()));
               }
               _loc3_ = §§pop();
            }
         }
         addr0131:
         var _loc4_:RoomBehaviour = this.FindRoomByTemplate(_loc2_);
         if(_loc4_ == null)
         {
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               loop2:
               while(true)
               {
                  _loc4_ = this.FindAnyRoom();
                  §§push(_loc4_ == null);
                  if(_loc7_)
                  {
                     §§push(!§§pop());
                     if(!(_loc6_ && Boolean(this)))
                     {
                        var _temp_7:* = §§pop();
                        §§push(_temp_7);
                        if(!_temp_7)
                        {
                           break;
                        }
                        if(_loc6_)
                        {
                           break;
                        }
                     }
                  }
                  §§pop();
                  while(true)
                  {
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        §§push(_loc3_ == -1);
                        if(_loc7_ || Boolean(_loc1_))
                        {
                           §§push(!§§pop());
                        }
                        break loop2;
                     }
                     addr01af:
                     §§push(StarChecker.GetPenaltyforMissingService(_loc2_,GetGameLogic().GetGameStatus()));
                     if(!_loc6_)
                     {
                        §§push(Number(§§pop()));
                     }
                     _loc5_ = §§pop();
                     if(_loc7_)
                     {
                        break;
                     }
                     addr01d8:
                  }
                  addr01d0:
                  this.AddReputationRecord(_loc3_,_loc5_);
                  §§goto(addr01d8);
               }
               if(§§pop())
               {
                  while(true)
                  {
                     if(_loc7_ || Boolean(this))
                     {
                        §§goto(addr01af);
                     }
                     §§goto(addr01d0);
                  }
               }
               §§goto(addr01d8);
            }
         }
         else if(_loc3_ != -1)
         {
            if(_loc7_)
            {
               this.AddReputationRecord(_loc3_,0);
            }
         }
         return _loc4_;
      }
      
      public function AssignRoom() : Boolean
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:int = 0;
         if(_loc4_)
         {
            if(this.m_room != null)
            {
               if(_loc4_)
               {
                  throw new IllegalOperationError();
               }
            }
         }
         var _loc1_:RoomBehaviour = this.GetMostSuitableRoom();
         while(true)
         {
            if(_loc1_ != null)
            {
               this.m_room = _loc1_.GetEntity();
               _loc1_.SetGuest(this);
               if(!_loc3_)
               {
                  §§push(Config.GetRoomPrice(this.m_room.GetTemplate().GetFriendlyName(),GetGameLogic()));
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§push(this.m_totalStayTime.GetValue());
                     if(_loc4_)
                     {
                        §§push(§§pop() / Config.secondsPerDay);
                     }
                     §§push(§§pop() * §§pop());
                  }
                  _loc2_ = §§pop();
                  this.Pay(this.m_room,_loc2_);
                  SetNumberPropertyValue("checkinDate",GetGameLogic().GetGameStatus().date.valueOf());
                  if(!_loc4_)
                  {
                     addr00e8:
                     §§push(false);
                     break;
                  }
               }
               §§push(true);
               if(_loc4_ || Boolean(_loc2_))
               {
                  return §§pop();
               }
               break;
            }
            this.m_roomNotFound = true;
            §§goto(addr00e8);
         }
         return §§pop();
      }
      
      public function Pay(param1:Entity, param2:int) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:ServiceBehaviour = param1.GetBehaviourByClass(ServiceBehaviour) as ServiceBehaviour;
         while(true)
         {
            if(!_loc4_)
            {
               if(_loc3_ != null)
               {
                  if(_loc4_ && Boolean(this))
                  {
                     break;
                  }
                  _loc3_.PaymentRecieved(param2);
                  if(!(_loc5_ || Boolean(param1)))
                  {
                     break;
                  }
               }
            }
            SetIntPropertyValue("moneySpent",GetIntPropertyValue("moneySpent") + param2);
            if(!_loc4_)
            {
               break;
            }
            §§goto(addr009c);
         }
         GetEntity().GetWorld().dispatchEvent(new IncomeEvent(GetEntity(),param1,param2));
         addr009c:
      }
      
      public function UnassignRoom() : Boolean
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc1_)
            {
               while(true)
               {
                  §§push(this.m_room);
                  if(_loc1_)
                  {
                     if(§§pop() == null)
                     {
                        if(_loc1_)
                        {
                           addr0032:
                           §§push(false);
                           if(_loc1_)
                           {
                              return §§pop();
                           }
                           break loop0;
                        }
                        break;
                     }
                     §§push(this.m_room);
                  }
                  (§§pop().GetBehaviourByClass(RoomBehaviour) as RoomBehaviour).RemoveGuest(this);
                  if(_loc1_)
                  {
                     this.m_room = null;
                  }
                  break;
               }
               §§push(true);
               break;
            }
            §§goto(addr0032);
         }
         return §§pop();
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!_loc4_)
         {
            §§push(this);
            §§push(param1);
            if(_loc3_)
            {
               §§push(-§§pop());
            }
            §§pop().AddFullness(§§pop());
            if(!_loc4_)
            {
               §§push(this);
               §§push(param1);
               if(_loc3_)
               {
                  §§push(-§§pop());
               }
               §§pop().AddCleanness(§§pop());
            }
         }
         §§push(this.m_characterProperty.GetValue());
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc3_)
            {
               loop1:
               while(true)
               {
                  §§push(this);
                  §§push(param1);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§push(-§§pop());
                     if(_loc4_ && Boolean(_loc2_))
                     {
                        break;
                     }
                  }
                  while(true)
                  {
                     if(_loc2_ == this.CHARACTER_FUN)
                     {
                        if(_loc4_)
                        {
                           break loop1;
                        }
                        §§push(0.9);
                        if(_loc3_ || _loc3_)
                        {
                           §§push(§§pop());
                           break;
                        }
                     }
                     else
                     {
                        §§push(0.3);
                     }
                     §§push(§§pop());
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  break;
               }
               §§pop().AddFun(§§pop());
               while(true)
               {
                  §§push(this);
                  §§push(param1);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(-§§pop());
                     if(!_loc3_)
                     {
                        break;
                     }
                  }
                  if(_loc2_ == this.CHARACTER_FITNESS)
                  {
                     if(!_loc4_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     addr00d9:
                     addr00da:
                     §§push(§§pop() * 0.3);
                  }
                  §§pop().AddFitness(§§pop());
                  loop4:
                  while(true)
                  {
                     loop5:
                     while(true)
                     {
                        loop6:
                        while(true)
                        {
                           while(true)
                           {
                              if(!_loc4_)
                              {
                                 loop9:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(this);
                                       §§push(param1);
                                       if(!(_loc4_ && Boolean(param1)))
                                       {
                                          §§push(-§§pop());
                                          if(_loc4_)
                                          {
                                             break loop9;
                                          }
                                          if(_loc2_ != this.CHARACTER_KNOWLEDGE)
                                          {
                                             §§push(0.3);
                                             break;
                                          }
                                          if(_loc4_ && Boolean(this))
                                          {
                                             break loop9;
                                          }
                                       }
                                       §§push(0.9);
                                       if(_loc3_)
                                       {
                                          addr012f:
                                          §§push(§§pop() * §§pop());
                                          break loop9;
                                       }
                                       break;
                                    }
                                    §§goto(addr012f);
                                 }
                                 §§pop().AddKnowledge(§§pop());
                                 §§push(this.m_curStayTime);
                                 §§push(this.m_curStayTime.GetValue());
                                 if(_loc3_)
                                 {
                                    §§push(§§pop() + param1);
                                 }
                                 §§pop().SetValue(§§pop());
                                 §§push(this.m_room);
                                 if(!_loc3_)
                                 {
                                    break;
                                 }
                                 §§push(null);
                                 if(_loc4_ && Boolean(this))
                                 {
                                    break loop6;
                                 }
                                 §§push(§§pop() == §§pop());
                                 if(!(_loc4_ && Boolean(param1)))
                                 {
                                    §§push(!§§pop());
                                    if(!_loc4_)
                                    {
                                       var _temp_10:* = §§pop();
                                       §§push(_temp_10);
                                       if(!_temp_10)
                                       {
                                          break loop5;
                                       }
                                       if(!(_loc3_ || Boolean(this)))
                                       {
                                          break loop4;
                                       }
                                    }
                                 }
                                 §§pop();
                                 if(!_loc3_)
                                 {
                                    break loop0;
                                 }
                              }
                              §§push(this.m_room);
                              if(!_loc4_)
                              {
                                 §§push(§§pop().GetWorld() == GetEntity().GetWorld());
                                 if(!_loc4_)
                                 {
                                    break loop4;
                                 }
                                 break loop5;
                              }
                              break;
                           }
                           §§goto(addr01f7);
                        }
                        if(§§pop() != §§pop())
                        {
                           this.AddReputationRecord(ReputationManager.DIRTY_ROOM,Config.GetRoomCleannessPenalty(this.m_room.GetBehaviourByClass(RoomBehaviour) as RoomBehaviour));
                           if(_loc4_)
                           {
                              break loop0;
                           }
                        }
                     }
                     while(true)
                     {
                        if(§§pop())
                        {
                           if(_loc4_)
                           {
                              break;
                           }
                           this.UnassignRoom();
                           if(!_loc3_)
                           {
                              break loop0;
                           }
                        }
                        §§push(this);
                        §§push(this.m_dirtyTimer);
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           §§push(§§pop() + param1);
                        }
                        §§pop().m_dirtyTimer = §§pop();
                        if(this.m_dirtyTimer > 10)
                        {
                           §§push(this);
                           §§push(this.m_dirtyTimer);
                           if(!_loc4_)
                           {
                              §§push(§§pop() - 10);
                           }
                           §§pop().m_dirtyTimer = §§pop();
                           break;
                        }
                     }
                     addr01f7:
                     §§push(this.m_room);
                     §§push(null);
                     break loop6;
                  }
                  §§push(!§§pop());
                  break loop5;
               }
               §§push(0.9);
               if(_loc3_ || _loc3_)
               {
                  §§push(§§pop());
               }
               else
               {
                  §§goto(addr00d9);
               }
               §§goto(addr00da);
            }
            super.Update(param1);
            break;
         }
      }
      
      public function AddFullness(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(Utils);
         §§push(this.m_fullnessProperty.GetValue());
         if(_loc4_ || Boolean(param1))
         {
            §§push(§§pop() + param1);
         }
         §§push(§§pop().Clamp(§§pop(),0,100));
         if(_loc4_ || Boolean(_loc2_))
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(!(_loc3_ && Boolean(param1)))
         {
            this.m_fullnessProperty.SetValue(_loc2_);
         }
      }
      
      public function AddFreshness(param1:Number) : void
      {
         throw new IllegalOperationError();
      }
      
      public function AddCleanness(param1:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(Utils);
         §§push(this.m_cleannessProperty.GetValue());
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§push(§§pop() + param1);
         }
         §§push(§§pop().Clamp(§§pop(),0,100));
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(_loc3_)
         {
            this.m_cleannessProperty.SetValue(_loc2_);
         }
      }
      
      public function AddFun(param1:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(Utils);
         §§push(this.m_funProperty.GetValue());
         if(!_loc4_)
         {
            §§push(§§pop() + param1);
         }
         §§push(§§pop().Clamp(§§pop(),0,100));
         if(_loc3_)
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(_loc3_ || Boolean(param1))
         {
            this.m_funProperty.SetValue(_loc2_);
         }
      }
      
      public function AddFitness(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(Utils);
         §§push(this.m_fitnessProperty.GetValue());
         if(!_loc3_)
         {
            §§push(§§pop() + param1);
         }
         §§push(§§pop().Clamp(§§pop(),0,100));
         if(_loc4_)
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(!(_loc3_ && _loc3_))
         {
            this.m_fitnessProperty.SetValue(_loc2_);
         }
      }
      
      public function AddKnowledge(param1:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(Utils);
         §§push(this.m_knowledgeProperty.GetValue());
         if(_loc3_ || Boolean(param1))
         {
            §§push(§§pop() + param1);
         }
         §§push(§§pop().Clamp(§§pop(),0,100));
         if(!(_loc4_ && Boolean(param1)))
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(!(_loc4_ && Boolean(this)))
         {
            this.m_knowledgeProperty.SetValue(_loc2_);
         }
      }
      
      public function GetFullness() : Number
      {
         return this.m_fullnessProperty.GetValue();
      }
      
      public function GetFreshness() : Number
      {
         throw new IllegalOperationError();
      }
      
      public function GetCleanness() : Number
      {
         return this.m_cleannessProperty.GetValue();
      }
      
      public function GetFun() : Number
      {
         return this.m_funProperty.GetValue();
      }
      
      public function GetFitness() : Number
      {
         return this.m_fitnessProperty.GetValue();
      }
      
      public function GetKnowledge() : Number
      {
         return this.m_knowledgeProperty.GetValue();
      }
      
      public function GetTotalStateTime() : Number
      {
         return this.m_totalStayTime.GetValue();
      }
      
      public function GetCurStateTime() : Number
      {
         return this.m_curStayTime.GetValue();
      }
      
      public function GetRoom() : Entity
      {
         return this.m_room;
      }
      
      public function AddReputationRecord(param1:int, param2:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_)
         {
            GetGameLogic().GetReputationManager().AddRecord(param1,param2);
         }
      }
      
      public function ReplaceReputationRecord(param1:int, param2:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_)
         {
            GetGameLogic().GetReputationManager().ReplaceRecord(param1,param2);
         }
      }
      
      public function RandomizeDesires() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            this.m_totalStayTime.SetValue(Utils.Random(Config.minStayTime,Config.maxStayTime));
         }
         this.m_characterProperty.SetValue(Utils.RandomInt(this.CHARACTER_FIRST,this.CHARACTER_LAST));
         loop0:
         while(true)
         {
            if(!_loc2_)
            {
               this.m_fullnessProperty.SetValue(Utils.Random(20,80));
               if(_loc2_ && Boolean(_loc2_))
               {
                  break;
               }
            }
            this.m_cleannessProperty.SetValue(Utils.Random(20,80));
            this.m_funProperty.SetValue(Utils.Random(20,80));
            while(true)
            {
               if(_loc1_ || Boolean(_loc2_))
               {
                  break loop0;
               }
               addr00d6:
               this.m_walkSpeedProperty.SetValue(Utils.Random(100,200));
               break;
            }
            §§goto(addr00e8);
         }
         this.m_fitnessProperty.SetValue(Utils.Random(20,80));
         if(!(_loc2_ && _loc1_))
         {
            this.m_knowledgeProperty.SetValue(Utils.Random(20,80));
            §§goto(addr00d6);
         }
         addr00e8:
      }
      
      override public function OnBeforeSave() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(!(_loc1_ && Boolean(this)))
            {
               super.OnBeforeSave();
               loop1:
               while(true)
               {
                  while(true)
                  {
                     if(!_loc1_)
                     {
                        if(this.m_room == null)
                        {
                           §§push(this.m_roomPositionProperty);
                           break;
                        }
                        if(_loc1_ && _loc1_)
                        {
                           break loop1;
                        }
                     }
                     §§push(this.m_roomPositionProperty);
                     if(_loc2_)
                     {
                        §§pop().SetValueXY(this.m_room.GetX(),this.m_room.GetY());
                        if(!(_loc1_ && _loc2_))
                        {
                           break loop1;
                        }
                        break loop0;
                     }
                     break;
                  }
                  §§pop().SetValueXY(Number.NaN,Number.NaN);
                  break loop0;
               }
            }
            break loop1;
         }
      }
      
      override public function OnAfterLoad() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         super.OnAfterLoad();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!isNaN(this.m_roomPositionProperty.GetValue().x))
               {
                  if(_loc2_)
                  {
                     this.m_room = GetWorldQuery().GetBuildingAtPosition(this.m_roomPositionProperty.GetValue().add(new Point(5,-5)));
                     if(!(_loc2_ || _loc2_))
                     {
                        break;
                     }
                  }
                  (this.m_room.GetBehaviourByClass(RoomBehaviour) as RoomBehaviour).RestoreGuestAfterLoad(this);
                  if(!_loc2_)
                  {
                     break loop0;
                  }
               }
               GetEntity().SetVisible(true);
               break loop0;
            }
            return;
         }
         GetEntity().SetLayer(GetEntity().GetTemplate().GetLayer());
         break loop1;
      }
      
      public function ShowLuggage(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || param1)
         {
            GetEntity().GetGraphic().SetBoolPropertyValue("hasBag",param1);
         }
      }
      
      public function HasLuggage() : Boolean
      {
         return GetEntity().GetGraphic().GetBoolPropertyValue("hasBag");
      }
      
      private function IsInRoom() : Boolean
      {
         return GetEntity().GetLayer() < GetEntity().GetTemplate().GetLayer();
      }
      
      public function IsOccupyingRoom() : Boolean
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               if(this.m_room == null)
               {
                  if(!(_loc2_ && Boolean(_loc2_)))
                  {
                     addr0035:
                     §§push(false);
                     if(!(_loc2_ && Boolean(_loc2_)))
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
               §§push(true);
               break;
            }
            §§goto(addr0035);
         }
         return §§pop();
      }
      
      override public function GetWalkSpeed() : Number
      {
         return this.m_walkSpeedProperty.GetValue();
      }
   }
}

