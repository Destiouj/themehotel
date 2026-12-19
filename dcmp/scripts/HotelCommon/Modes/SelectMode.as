package HotelCommon.Modes
{
   import FGKit.Graphics.Helper;
   import FGKit.Tracker.Tracker;
   import FGKit.World.Entity;
   import HotelCommon.Config;
   import HotelCommon.GUI.ElevatorPropsWindow;
   import HotelCommon.GUI.GuestPropsWindow;
   import HotelCommon.GUI.ReceptionPropsWindow;
   import HotelCommon.GUI.RoomPropsWindow;
   import HotelCommon.GUI.ServicePropsWindow;
   import HotelCommon.GUI.StaffPropsWindow;
   import HotelCommon.GUI.Window;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class SelectMode extends Mode
   {
      
      private var m_hoveredEntity:Entity;
      
      private var m_selectedEntity:Entity;
      
      private var m_propsWindow:Window;
      
      public function SelectMode()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc1_))
         {
            super("cursor");
         }
      }
      
      private function SortByLayerDesc(param1:Entity, param2:Entity) : int
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(param2.GetLayer());
         if(!_loc4_)
         {
            return §§pop() - param1.GetLayer();
         }
      }
      
      override public function OnScreenMouseDown(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
            {
               if(this.m_hoveredEntity == null)
               {
                  this.SelectNothing();
                  break;
               }
               if(!_loc2_)
               {
                  this.SelectEntity(this.m_hoveredEntity);
                  if(!(_loc3_ || Boolean(param1)))
                  {
                     break;
                  }
               }
            }
            break;
         }
      }
      
      private function SelectEntity(param1:Entity) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         Tracker.Message("Selected " + param1.GetTemplate().GetFriendlyName());
         this.m_selectedEntity = this.m_hoveredEntity;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc2_ || _loc2_)
               {
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(Config.EntityIsElevator(param1));
                        if(_loc2_ || Boolean(_loc3_))
                        {
                           if(§§pop())
                           {
                              if(_loc2_)
                              {
                                 this.m_propsWindow = new ElevatorPropsWindow(this.m_selectedEntity,m_gameLogic);
                                 break loop0;
                              }
                              break;
                           }
                           §§push(Config.EntityIsStaff(param1.GetTemplate().GetFriendlyName()));
                           if(!_loc3_)
                           {
                              if(§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    this.m_propsWindow = new StaffPropsWindow(this.m_selectedEntity,m_gameLogic);
                                 }
                                 break loop0;
                              }
                              §§push(Config.EntityIsGuest(param1.GetTemplate().GetFriendlyName()));
                              if(_loc3_)
                              {
                                 break loop2;
                              }
                           }
                        }
                        if(§§pop())
                        {
                           this.m_propsWindow = new GuestPropsWindow(this.m_selectedEntity);
                           if(_loc2_)
                           {
                              break loop0;
                           }
                           break;
                        }
                        §§push(Config.EntityIsGuestRoom(param1.GetTemplate().GetFriendlyName()));
                        break loop2;
                     }
                     this.m_propsWindow = new RoomPropsWindow(this.m_selectedEntity,m_gameLogic);
                     if(_loc2_ || _loc2_)
                     {
                        break loop0;
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        break loop3;
                     }
                     break;
                  }
                  if(param1.GetTemplate().GetFriendlyName() != "Reception")
                  {
                     this.m_propsWindow = new ServicePropsWindow(this.m_selectedEntity,m_gameLogic);
                     break loop0;
                  }
                  if(!(_loc2_ || Boolean(_loc3_)))
                  {
                     break loop0;
                  }
                  this.m_propsWindow = new ReceptionPropsWindow(this.m_selectedEntity,m_gameLogic);
                  if(!_loc2_)
                  {
                     break;
                  }
               }
               break loop0;
            }
            return;
         }
         m_gameLogic.GetGUI().SetDialog(this.m_propsWindow);
         m_gameLogic.GetCameraController().SetTargetEntity(this.m_selectedEntity);
         break loop1;
      }
      
      public function SelectNothing() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         this.m_selectedEntity = null;
         loop0:
         while(true)
         {
            if(_loc1_)
            {
               loop1:
               while(true)
               {
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this.m_propsWindow);
                        if(!_loc2_)
                        {
                           if(§§pop() == null)
                           {
                              break;
                           }
                           if(!(_loc1_ || Boolean(this)))
                           {
                              break loop0;
                           }
                           §§push(this.m_propsWindow);
                           if(_loc1_)
                           {
                              §§push(§§pop().GetParent());
                              if(!_loc1_)
                              {
                                 break loop2;
                              }
                              if(§§pop() == null)
                              {
                                 break loop1;
                              }
                              if(!_loc1_)
                              {
                                 break loop1;
                              }
                              §§push(this.m_propsWindow);
                           }
                        }
                        §§push(§§pop().GetParent());
                        break loop2;
                     }
                  }
                  §§pop().PopDialog(this.m_propsWindow);
                  break;
               }
               this.m_propsWindow = null;
               if(!_loc1_)
               {
                  break;
               }
            }
            m_gameLogic.GetCameraController().SetTargetEntity(null);
            break;
         }
      }
      
      private function UpdateHoveredEntity() : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc3_:Entity = null;
         var _loc1_:Point = new Point();
         if(_loc6_ || Boolean(_loc3_))
         {
            m_gameLogic.GetCamera().PointScreenToWorld(new Point(m_gameLogic.GetContainer().mouseX,m_gameLogic.GetContainer().mouseY),_loc1_,new Point(1,1));
         }
         var _loc2_:Array = m_gameLogic.GetWorld().GetEntitiesAtPoint(_loc1_,0,1000);
         loop1:
         while(true)
         {
            while(true)
            {
               if(_loc6_ || Boolean(this))
               {
                  if(_loc2_.length <= 0)
                  {
                     break;
                  }
                  if(_loc7_)
                  {
                     break loop1;
                  }
               }
               _loc2_.sort(this.SortByLayerDesc);
               break loop1;
            }
            this.m_hoveredEntity = null;
            §§goto(addr0185);
         }
         var _loc4_:int = 0;
         var _loc5_:* = _loc2_;
         while(true)
         {
            loop0:
            for each(_loc3_ in _loc5_)
            {
               if(_loc7_ && Boolean(this))
               {
                  break;
               }
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(Config.EntityIsBuilding(_loc3_));
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§push(Boolean(§§pop()));
                           if(_loc7_ && Boolean(_loc3_))
                           {
                              break;
                           }
                           var _temp_9:* = §§pop();
                           §§push(_temp_9);
                           §§push(_temp_9);
                           if(!(_loc6_ || Boolean(_loc2_)))
                           {
                              break loop4;
                           }
                           if(!§§pop())
                           {
                              §§pop();
                              if(_loc7_ && Boolean(_loc2_))
                              {
                                 break loop0;
                              }
                              §§push(Config.EntityIsStaff(_loc3_.GetTemplate().GetFriendlyName()));
                              if(_loc7_)
                              {
                                 break loop3;
                              }
                              §§push(Boolean(§§pop()));
                           }
                        }
                        var _temp_12:* = §§pop();
                        §§push(_temp_12);
                        §§push(_temp_12);
                        break loop4;
                     }
                     §§goto(addr013c);
                  }
                  if(!§§pop())
                  {
                     break;
                  }
                  §§goto(addr013d);
               }
               §§pop();
               if(_loc6_ || Boolean(this))
               {
                  addr013d:
                  addr013c:
                  if(Config.EntityIsGuest(_loc3_.GetTemplate().GetFriendlyName()))
                  {
                     if(_loc6_ || Boolean(_loc1_))
                     {
                        this.m_hoveredEntity = _loc3_;
                        if(!(_loc7_ && Boolean(this)))
                        {
                           break;
                        }
                     }
                  }
               }
            }
            if(!_loc7_)
            {
               break loop2;
            }
            addr0185:
            return;
         }
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:String = null;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  if(_loc3_)
                  {
                     this.UpdateHoveredEntity();
                     if(_loc4_ && Boolean(_loc2_))
                     {
                        break loop0;
                     }
                     while(true)
                     {
                        §§push(this.m_selectedEntity);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           var _temp_4:* = §§pop() != null;
                           §§push(_temp_4);
                           §§push(_temp_4);
                           if(!(_loc3_ || Boolean(this)))
                           {
                              break;
                           }
                           if(!§§pop())
                           {
                              break loop1;
                           }
                           §§pop();
                           if(_loc4_)
                           {
                              break loop2;
                           }
                           §§push(this.m_selectedEntity);
                        }
                        var _temp_6:* = §§pop().GetWorld() != m_gameLogic.GetWorld();
                        §§push(_temp_6);
                        §§push(_temp_6);
                        break;
                     }
                     if(§§pop())
                     {
                        break loop1;
                     }
                     if(!_loc3_)
                     {
                        break loop1;
                     }
                     §§pop();
                     if(!_loc3_)
                     {
                        break loop0;
                     }
                  }
                  §§push(this.m_propsWindow.GetParent() == null);
                  break loop1;
               }
               §§goto(addr00b1);
            }
            if(§§pop())
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  break;
               }
            }
            break loop2;
         }
         this.SelectNothing();
         addr00b1:
      }
      
      override public function Render() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:* = 0;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  if(this.m_selectedEntity == null)
                  {
                     break;
                  }
                  if(_loc3_)
                  {
                     break loop0;
                  }
               }
               while(true)
               {
                  §§push(Config.EntityIsStaff(this.m_selectedEntity.GetTemplate().GetFriendlyName()));
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(Boolean(§§pop()));
                     if(!_loc2_)
                     {
                        break;
                     }
                  }
                  var _temp_4:* = §§pop();
                  §§push(_temp_4);
                  if(_temp_4)
                  {
                     break;
                  }
                  if(_loc2_ || _loc2_)
                  {
                     §§pop();
                     if(!(_loc3_ && _loc2_))
                     {
                        break loop0;
                     }
                     §§goto(addr00c1);
                  }
                  §§goto(addr0096);
               }
               §§goto(addr0097);
            }
            return;
         }
         addr0097:
         §§push(Config.EntityIsGuest(this.m_selectedEntity.GetTemplate().GetFriendlyName()));
         if(_loc2_)
         {
            addr0096:
            §§push(Boolean(§§pop()));
         }
         if(§§pop())
         {
            if(!_loc2_)
            {
               break loop1;
            }
            §§push(1);
            if(_loc2_)
            {
            }
            addr00b2:
            §§push(int(§§pop()));
         }
         else
         {
            §§push(3);
            if(_loc2_)
            {
               §§goto(addr00b2);
            }
         }
         _loc1_ = §§pop();
         if(_loc2_ || Boolean(this))
         {
            Helper.RenderRect(m_gameLogic.GetScreen().bitmapData,this.m_selectedEntity.GetWorldBounds(),4278255360,1140915968,_loc1_,null,m_gameLogic.GetCamera().GetViewMatrix(new Point(1,1)));
            addr00c1:
         }
         break loop1;
      }
      
      override public function Init() : void
      {
      }
      
      override public function Dispose() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            this.SelectNothing();
         }
      }
   }
}

