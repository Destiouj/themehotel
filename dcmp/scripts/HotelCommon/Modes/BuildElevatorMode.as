package HotelCommon.Modes
{
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Tracker.Tracker;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import FGKit.World.Graphic;
   import Hotel.Objects.Elevator_Add;
   import HotelCommon.CorridorManager;
   import HotelCommon.WorldQuery;
   import flash.errors.IllegalOperationError;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class BuildElevatorMode extends BuildMode
   {
      
      private static var m_hint:MovieClipEx;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_ || _loc1_)
      {
         m_hint = new MovieClipEx(new Elevator_Add());
      }
      
      private var m_lowerElevator:Entity;
      
      private var m_upperElevator:Entity;
      
      public function BuildElevatorMode(param1:Entity)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            super(param1);
         }
      }
      
      override protected function DoRender() : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc1_:* = 0;
         var _loc2_:Matrix = null;
         super.DoRender();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  if(m_buildAllowed)
                  {
                     §§push(0);
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_ = §§pop();
                        loop2:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(this.m_lowerElevator);
                              if(!(_loc4_ && Boolean(_loc2_)))
                              {
                                 §§push(null);
                                 if(_loc4_ && Boolean(_loc1_))
                                 {
                                    break;
                                 }
                                 loop4:
                                 while(true)
                                 {
                                    loop5:
                                    while(true)
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(!(_loc4_ && Boolean(_loc2_)))
                                       {
                                          §§push(!§§pop());
                                          if(!(_loc4_ && Boolean(_loc1_)))
                                          {
                                             var _temp_10:* = §§pop();
                                             §§push(_temp_10);
                                             if(_temp_10)
                                             {
                                                while(true)
                                                {
                                                   if(_loc3_)
                                                   {
                                                      §§pop();
                                                      §§push(this.m_upperElevator);
                                                      if(!(_loc3_ || Boolean(_loc2_)))
                                                      {
                                                         break loop5;
                                                      }
                                                      §§push(null);
                                                      if(!(_loc3_ || Boolean(this)))
                                                      {
                                                         break loop4;
                                                      }
                                                      §§push(§§pop() == §§pop());
                                                      if(!(_loc3_ || Boolean(_loc1_)))
                                                      {
                                                         break;
                                                      }
                                                   }
                                                   §§push(!§§pop());
                                                   break;
                                                }
                                             }
                                          }
                                       }
                                       if(!§§pop())
                                       {
                                          §§push(this.m_upperElevator);
                                          break;
                                       }
                                       if(!(_loc4_ && Boolean(_loc1_)))
                                       {
                                          §§push(3);
                                          if(_loc3_ || Boolean(_loc2_))
                                          {
                                             _loc1_ = §§pop();
                                             break loop0;
                                          }
                                          §§goto(addr0146);
                                       }
                                       §§goto(addr014c);
                                    }
                                    §§push(null);
                                    break;
                                 }
                                 if(§§pop() != §§pop())
                                 {
                                    §§push(2);
                                    if(_loc3_)
                                    {
                                       _loc1_ = §§pop();
                                       if(!(_loc4_ && Boolean(this)))
                                       {
                                          addr010e:
                                       }
                                       break loop0;
                                    }
                                    break loop2;
                                 }
                                 §§push(this.m_lowerElevator);
                              }
                              §§push(null);
                              break;
                           }
                           if(§§pop() != §§pop())
                           {
                              §§push(1);
                              if(!(_loc3_ || Boolean(_loc1_)))
                              {
                                 break;
                              }
                           }
                           else
                           {
                              §§push(4);
                              if(!_loc4_)
                              {
                                 break;
                              }
                              §§goto(addr0146);
                           }
                        }
                        _loc1_ = §§pop();
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           break loop0;
                        }
                        §§goto(addr014c);
                     }
                     _loc1_ = §§pop();
                     break loop0;
                  }
                  break;
               }
               §§goto(addr010e);
            }
            return;
         }
         addr0146:
         if(_loc1_ != 0)
         {
            addr014c:
            _loc2_ = Utils.Concat(m_buildTransform,m_gameLogic.GetCamera().GetViewMatrix(new Point(1,1)));
            if(!(_loc4_ && Boolean(this)))
            {
               m_hint.Render(m_gameLogic.GetScreen().bitmapData,_loc1_,_loc2_,true);
            }
         }
         break loop1;
      }
      
      private function ExpandBoth() : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc1_:Graphic = this.m_upperElevator.GetGraphic();
         var _loc2_:Graphic = this.m_lowerElevator.GetGraphic();
         var _loc3_:int = _loc2_.GetIntPropertyValue("floors") + _loc1_.GetIntPropertyValue("floors") + 1;
         if(_loc4_)
         {
            _loc2_.SetIntPropertyValue("floors",_loc3_);
            if(!_loc5_)
            {
               this.m_upperElevator.RemoveFromWorld();
            }
         }
      }
      
      private function ExpandLower() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc1_:Graphic = this.m_lowerElevator.GetGraphic();
         var _loc2_:int = _loc1_.GetIntPropertyValue("floors") + 1;
         if(_loc4_)
         {
            _loc1_.SetIntPropertyValue("floors",_loc2_);
         }
      }
      
      private function ExpandUpper() : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc1_:Graphic = this.m_upperElevator.GetGraphic();
         var _loc2_:int = _loc1_.GetIntPropertyValue("floors") + 1;
         if(_loc6_ || Boolean(_loc1_))
         {
            _loc1_.SetIntPropertyValue("floors",_loc2_);
         }
         var _loc3_:WorldQuery = m_gameLogic.GetWorldQuery();
         §§push(_loc3_.GetPositionByFloor(_loc3_.GetFloorByPosition(this.m_upperElevator.GetY()) - 1));
         if(_loc6_)
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         if(_loc6_)
         {
            this.m_upperElevator.SetY(_loc4_);
         }
      }
      
      private function ExtendExisingElevator() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Point = new Point(m_buildTransform.tx,m_buildTransform.ty);
         CorridorManager.OnBeforeRoomPlaced(_loc1_,m_entity.GetGraphic().GetWidth(),m_gameLogic);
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
                        §§push(this.m_lowerElevator);
                        if(_loc2_ || Boolean(_loc3_))
                        {
                           §§push(null);
                           if(_loc3_ && Boolean(_loc1_))
                           {
                              break;
                           }
                           while(true)
                           {
                              §§push(§§pop() == §§pop());
                              if(_loc2_ || Boolean(_loc3_))
                              {
                                 §§push(!§§pop());
                                 if(!_loc2_)
                                 {
                                    break;
                                 }
                              }
                              var _temp_5:* = §§pop();
                              §§push(_temp_5);
                              if(_temp_5)
                              {
                                 if(!_loc3_)
                                 {
                                    §§pop();
                                    if(_loc3_)
                                    {
                                       break loop1;
                                    }
                                    §§push(this.m_upperElevator);
                                    if(_loc3_)
                                    {
                                       break loop3;
                                    }
                                    §§push(null);
                                    if(_loc3_ && Boolean(_loc1_))
                                    {
                                       break loop2;
                                    }
                                    §§push(§§pop() == §§pop());
                                    if(!_loc2_)
                                    {
                                       break;
                                    }
                                 }
                                 §§push(!§§pop());
                              }
                              break;
                           }
                           if(§§pop())
                           {
                              this.ExpandBoth();
                              break loop1;
                           }
                           §§push(this.m_lowerElevator);
                        }
                        §§push(null);
                        break;
                     }
                     if(§§pop() == §§pop())
                     {
                        §§push(this.m_upperElevator);
                        break;
                     }
                     this.ExpandLower();
                     if(!(_loc3_ && _loc2_))
                     {
                        break loop1;
                     }
                     §§goto(addr0141);
                  }
                  §§push(null);
                  break;
               }
               if(§§pop() != §§pop())
               {
                  this.ExpandUpper();
                  if(_loc2_)
                  {
                     break;
                  }
                  break loop0;
               }
               throw new IllegalOperationError();
            }
            this.m_lowerElevator = null;
            break;
         }
         this.m_upperElevator = null;
         if(_loc2_ || _loc2_)
         {
            m_gameLogic.GetWorldQuery().ElevatorChanged();
            Tracker.Message("Elevator expanded " + m_entity.GetTemplate().GetFriendlyName());
         }
         addr0141:
      }
      
      private function GetLowerElevator(param1:Point) : Entity
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Entity = m_gameLogic.GetWorldQuery().GetBuildingAtCell(param1,0,1,false);
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  §§push(_loc2_ == null);
                  if(_loc4_)
                  {
                     §§push(!§§pop());
                     if(_loc4_)
                     {
                        var _temp_3:* = §§pop();
                        while(true)
                        {
                           §§push(_temp_3);
                           §§push(_temp_3);
                           if(_loc4_ || Boolean(param1))
                           {
                              if(§§pop())
                              {
                                 if(!(_loc4_ || Boolean(this)))
                                 {
                                    break;
                                 }
                                 §§pop();
                                 if(_loc3_)
                                 {
                                    break loop0;
                                 }
                                 §§push(_loc2_.GetTemplate() == m_entity.GetTemplate());
                                 if(_loc3_ && _loc3_)
                                 {
                                    break;
                                 }
                              }
                              var _temp_7:* = §§pop();
                              §§push(_temp_7);
                              §§push(_temp_7);
                           }
                           if(§§pop())
                           {
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 §§pop();
                                 if(_loc4_ || _loc3_)
                                 {
                                    §§push(Math.abs(_loc2_.GetX() - param1.x) < 1);
                                    break;
                                 }
                                 break loop1;
                              }
                           }
                           break;
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        break loop0;
                     }
                  }
                  break;
               }
            }
            return _loc2_;
         }
         return null;
      }
      
      private function GetUpperElevator(param1:Point) : Entity
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:Entity = m_gameLogic.GetWorldQuery().GetBuildingAtCell(param1,0,-1,false);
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
                        if(!_loc4_)
                        {
                           §§push(_loc2_ == null);
                           if(_loc3_)
                           {
                              §§push(!§§pop());
                              if(_loc4_)
                              {
                                 break;
                              }
                              var _temp_3:* = §§pop();
                              §§push(_temp_3);
                              §§push(_temp_3);
                              if(_loc4_)
                              {
                                 break loop3;
                              }
                              if(!§§pop())
                              {
                                 break loop2;
                              }
                              if(!(_loc3_ || _loc3_))
                              {
                                 break loop1;
                              }
                           }
                           §§pop();
                           if(!_loc3_)
                           {
                              break loop0;
                           }
                        }
                        §§push(_loc2_.GetTemplate() == m_entity.GetTemplate());
                        if(!_loc4_)
                        {
                           break loop2;
                        }
                        break;
                     }
                     §§pop();
                     if(!(_loc4_ && Boolean(this)))
                     {
                        break loop0;
                     }
                     §§goto(addr00bf);
                  }
                  if(§§pop())
                  {
                     if(!(_loc4_ && Boolean(this)))
                     {
                        break loop4;
                     }
                  }
                  break loop1;
               }
               var _temp_1:* = §§pop();
               §§push(_temp_1);
               §§push(_temp_1);
               break loop3;
            }
            if(§§pop())
            {
               if(!_loc4_)
               {
                  return _loc2_;
               }
            }
            addr00bf:
            return null;
         }
         §§push(Math.abs(_loc2_.GetX() - param1.x) < 1);
         break loop1;
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!_loc4_)
         {
            super.Update(param1);
         }
         var _loc2_:Point = new Point(m_buildTransform.tx,m_buildTransform.ty);
         if(!_loc4_)
         {
            this.m_lowerElevator = this.GetLowerElevator(_loc2_);
            if(!(_loc4_ && Boolean(param1)))
            {
               this.m_upperElevator = this.GetUpperElevator(_loc2_);
            }
         }
      }
      
      override protected function GetBuildCost() : Number
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  §§push(this.m_lowerElevator == null);
                  if(_loc2_)
                  {
                     while(true)
                     {
                        §§push(!§§pop());
                        if(!(_loc1_ && Boolean(this)))
                        {
                           var _temp_4:* = §§pop();
                           §§push(_temp_4);
                           if(_temp_4)
                           {
                              break loop0;
                           }
                           if(!(_loc2_ || Boolean(this)))
                           {
                              break;
                           }
                        }
                        §§pop();
                        if(_loc2_)
                        {
                           §§push(this.m_upperElevator == null);
                           if(_loc2_ || _loc1_)
                           {
                              break;
                           }
                           break loop0;
                        }
                        break loop1;
                     }
                  }
                  §§push(!§§pop());
                  break loop0;
               }
               return super.GetBuildCost();
            }
            if(!§§pop())
            {
               break loop1;
            }
            if(_loc1_ && Boolean(this))
            {
               break loop1;
            }
         }
         return 100;
      }
      
      override public function DoBuild() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc1_)
               {
                  §§push(this.m_lowerElevator == null);
                  if(_loc1_ || Boolean(_loc2_))
                  {
                     §§push(!§§pop());
                     if(!(_loc1_ || _loc1_))
                     {
                        break;
                     }
                  }
                  var _temp_3:* = §§pop();
                  §§push(_temp_3);
                  if(_temp_3)
                  {
                     break;
                  }
                  if(!_loc1_)
                  {
                     break;
                  }
                  §§pop();
                  if(_loc2_)
                  {
                     break loop0;
                  }
               }
               §§push(this.m_upperElevator == null);
               if(!(_loc2_ && _loc1_))
               {
                  §§push(!§§pop());
               }
               break;
            }
            if(§§pop())
            {
               if(!(_loc2_ && Boolean(_loc2_)))
               {
                  this.ExtendExisingElevator();
                  if(!_loc1_)
                  {
                     break;
                  }
               }
               break;
            }
            super.DoBuild();
            break;
         }
      }
   }
}

