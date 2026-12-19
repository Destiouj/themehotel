package FGKit.World
{
   import FGKit.InputManager;
   import FGKit.Messages.Message;
   import FGKit.Physics.ContactListener;
   import FGKit.Physics.PhysicalWorld;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Sounds.FGSoundContext;
   import FGKit.Utils;
   import FGKit.World.Events.EntityEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class World extends ObjectWithProperties implements IEventDispatcher
   {
      
      private var m_entities:Array;
      
      private var m_collider:WorldCollider;
      
      private var m_inputManager:InputManager;
      
      private var m_width:int;
      
      private var m_height:int;
      
      private var m_sectorMap:SectorMap;
      
      private var m_tileSize:Point;
      
      private var m_soundContext:FGSoundContext;
      
      private var m_parallaxes:Array;
      
      private var m_updatableEntities:Array;
      
      private var m_updatableEntitiesSorted:Boolean = true;
      
      private var m_entityTemplatesManager:EntityTemplatesManager;
      
      private var m_physicalWorld:PhysicalWorld;
      
      private var m_physicsSteps:int = 1;
      
      private var m_physicalWorldDemandGravity:Point = null;
      
      private var m_currentlyUpdating:Boolean = false;
      
      private var m_addedWhileUpdating:Array;
      
      private var m_removedWhileUpdating:Array;
      
      private var m_dispatcher:EventDispatcher;
      
      public function World(param1:int, param2:int)
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         loop0:
         while(true)
         {
            if(!(_loc4_ && _loc3_))
            {
               this.m_inputManager = new InputManager();
               if(_loc4_ && Boolean(param2))
               {
                  break;
               }
            }
            this.m_tileSize = new Point(14,14);
            while(true)
            {
               if(!_loc4_)
               {
                  this.m_updatableEntities = new Array();
                  this.m_addedWhileUpdating = [];
                  if(!(_loc4_ && _loc3_))
                  {
                     this.m_removedWhileUpdating = [];
                  }
                  super();
                  this.m_width = param1;
                  this.m_height = param2;
                  break loop0;
               }
               this.m_parallaxes = [new Parallax(new Point(1,1),int.MAX_VALUE)];
               addr0127:
               break;
            }
            §§goto(addr014d);
         }
         this.m_entities = new Array();
         this.m_collider = new WorldCollider(this);
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               loop4:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_width);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(0);
                        if(_loc4_ && Boolean(param2))
                        {
                           break;
                        }
                        §§push(§§pop() == §§pop());
                        if(!(_loc4_ && Boolean(param2)))
                        {
                           §§push(!§§pop());
                           if(_loc4_)
                           {
                              break loop3;
                           }
                           var _temp_8:* = §§pop();
                           §§push(_temp_8);
                           if(!_temp_8)
                           {
                              break loop4;
                           }
                           if(_loc4_)
                           {
                              break loop3;
                           }
                        }
                        §§pop();
                        if(_loc4_ && Boolean(param2))
                        {
                           break loop2;
                        }
                        §§push(this.m_height);
                     }
                     §§push(0);
                     break;
                  }
                  §§push(§§pop() == §§pop());
                  if(_loc3_)
                  {
                     break loop3;
                  }
                  break;
               }
               if(§§pop())
               {
                  if(_loc3_ || Boolean(param2))
                  {
                     break loop2;
                  }
                  addr014d:
                  this.m_dispatcher = new EventDispatcher(this);
                  return;
               }
               §§goto(addr0127);
            }
            §§push(!§§pop());
            break loop4;
         }
         this.m_sectorMap = new SectorMap(this.m_width,this.m_height,160,160,80,80);
         §§goto(addr0127);
      }
      
      public function OnEntityUpdatableChanged(param1:Entity) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Boolean = this.m_updatableEntities.indexOf(param1) == -1;
         if(_loc4_ || _loc2_)
         {
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  §§push(param1.IsUpdatable());
                  if(_loc4_)
                  {
                     var _temp_3:* = §§pop();
                     while(true)
                     {
                        §§push(_temp_3);
                        §§push(_temp_3);
                        if(_loc4_ || _loc3_)
                        {
                           if(§§pop())
                           {
                              if(!_loc4_)
                              {
                                 break;
                              }
                              §§pop();
                              §§push(!_loc2_);
                              if(_loc3_ && Boolean(this))
                              {
                                 break;
                              }
                           }
                           if(§§pop())
                           {
                              this.AddUpdatableEntity(param1);
                              if(!_loc3_)
                              {
                                 §§goto(addr00b6);
                              }
                              break loop1;
                           }
                           §§push(!param1.IsUpdatable());
                           if(_loc3_)
                           {
                              break;
                           }
                           var _temp_6:* = §§pop();
                           §§push(_temp_6);
                           §§push(_temp_6);
                        }
                        if(§§pop())
                        {
                           §§pop();
                           if(_loc4_)
                           {
                              §§push(_loc2_);
                              if(!_loc3_)
                              {
                                 break;
                              }
                              break loop0;
                           }
                           break loop1;
                        }
                        break loop0;
                     }
                  }
                  §§push(Boolean(§§pop()));
                  break loop0;
               }
               this.RemoveUpdatableEntity(param1);
            }
            if(§§pop())
            {
               break loop1;
            }
         }
         addr00b6:
      }
      
      private function AddUpdatableEntity(param1:Entity) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  if(this.m_currentlyUpdating)
                  {
                     if(!_loc3_)
                     {
                        break;
                     }
                     §§push(this.m_addedWhileUpdating);
                     if(!_loc2_)
                     {
                        §§pop().push(param1);
                        if(_loc2_ && _loc3_)
                        {
                        }
                        break loop0;
                     }
                  }
                  else
                  {
                     §§push(this.m_updatableEntities);
                  }
                  §§pop().push(param1);
                  if(_loc3_)
                  {
                     break;
                  }
                  break loop0;
               }
               this.m_updatableEntitiesSorted = false;
               break;
            }
         }
         break loop0;
      }
      
      private function RemoveUpdatableEntity(param1:Entity) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(this))
         {
            if(this.m_currentlyUpdating)
            {
               while(true)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     this.m_removedWhileUpdating.push(param1);
                     if(!(_loc3_ || _loc3_))
                     {
                        break;
                     }
                  }
                  break;
               }
            }
            else
            {
               Utils.ArrayRemove(this.m_updatableEntities,param1);
            }
         }
      }
      
      public function AddEntity(param1:Entity) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(param1.GetWorld() != null)
         {
            throw "Entity is already in the world";
         }
         this.m_entities.push(param1);
         this.m_sectorMap.AddEntity(param1);
         if(!(_loc2_ && Boolean(param1)))
         {
            param1.OnAddedToWorld(this);
            while(true)
            {
               if(param1.IsUpdatable())
               {
                  if(_loc2_)
                  {
                     break;
                  }
                  this.AddUpdatableEntity(param1);
                  if(_loc2_ && Boolean(param1))
                  {
                     break;
                  }
               }
               this.dispatchEvent(new EntityEvent("entityAdded",param1));
               break;
            }
         }
      }
      
      public function RemoveEntity(param1:Entity) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!_loc2_)
                  {
                     if(param1.GetWorld() != this)
                     {
                        if(_loc3_)
                        {
                           throw "Entity is not in this world";
                        }
                     }
                     else
                     {
                        §§push(Utils.ArrayRemove(this.m_entities,param1));
                        if(!_loc3_)
                        {
                           break;
                        }
                        if(!§§pop())
                        {
                           if(_loc3_)
                           {
                              throw "Entity is not in the array";
                           }
                           break loop1;
                        }
                     }
                     Utils.ArrayRemove(this.m_entities,param1);
                     this.m_sectorMap.RemoveEntity(param1);
                     param1.OnRemovedFromWorld(this);
                  }
                  §§push(param1.IsUpdatable());
                  break;
               }
               if(§§pop())
               {
                  break;
               }
               break loop0;
            }
            this.RemoveUpdatableEntity(param1);
            break;
         }
         this.dispatchEvent(new EntityEvent("entityRemoved",param1));
      }
      
      internal function OnEntityMoved(param1:Point, param2:Entity) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_ || Boolean(this))
         {
            this.m_sectorMap.MoveEntity(param1,param2);
         }
      }
      
      public function GetEntityCount() : int
      {
         return this.m_entities.length;
      }
      
      public function GetEntity(param1:int) : Entity
      {
         return this.m_entities[param1];
      }
      
      public function GetEntities() : Array
      {
         return this.m_entities;
      }
      
      public function FindEntityByName(param1:String) : Entity
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:Entity = null;
         var _loc3_:int = 0;
         var _loc4_:* = this.m_entities;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!(_loc5_ || Boolean(param1)))
               {
                  break;
               }
               if(_loc2_.GetName() == param1)
               {
                  if(!_loc6_)
                  {
                     break;
                  }
               }
            }
            return null;
         }
         return _loc2_;
      }
      
      public function GetEntitiesAtPoint(param1:Point, param2:int, param3:int) : Array
      {
         return this.GetEntitiesInRect(new Rectangle(param1.x,param1.y),param2,param3);
      }
      
      public function GetEntitiesInRect(param1:Rectangle, param2:int, param3:int) : Array
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push(param1.width == 0);
                  if(_loc5_ || Boolean(param2))
                  {
                     var _temp_4:* = §§pop();
                     §§push(_temp_4);
                     if(_temp_4)
                     {
                        break;
                     }
                     if(!_loc5_)
                     {
                        break;
                     }
                  }
                  §§pop();
                  if(!_loc5_)
                  {
                     break loop0;
                  }
               }
               §§push(param1.height == 0);
               break;
            }
            if(§§pop())
            {
               break;
            }
            §§goto(addr0094);
         }
         param1 = new Rectangle(param1.left,param1.top,Math.max(param1.width,1),Math.max(param1.height,1));
         addr0094:
         return this.m_sectorMap.GetEntitiesInRect(param1,param2,param3);
      }
      
      public function GetCollider() : WorldCollider
      {
         return this.m_collider;
      }
      
      public function GetInputManager() : InputManager
      {
         return this.m_inputManager;
      }
      
      public function GetWidth() : int
      {
         return this.m_width;
      }
      
      public function GetHeight() : int
      {
         return this.m_height;
      }
      
      public function SetSize(param1:int, param2:int) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc3_:Entity = null;
         if(_loc6_ || Boolean(this))
         {
            this.m_width = param1;
            while(true)
            {
               if(_loc6_ || Boolean(param1))
               {
                  this.m_height = param2;
                  if(!(_loc6_ || Boolean(param1)))
                  {
                     break;
                  }
               }
               this.m_sectorMap = new SectorMap(this.m_width,this.m_height,160,160,80,80);
               break;
            }
         }
         for each(_loc3_ in this.m_entities)
         {
            if(_loc6_ || Boolean(param1))
            {
               this.m_sectorMap.AddEntity(_loc3_);
            }
         }
      }
      
      public function GetTileSize() : Point
      {
         return this.m_tileSize;
      }
      
      public function SetTileSize(param1:Point) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_tileSize = param1;
         }
      }
      
      public function BroadcastMessage(param1:Message) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:Entity = null;
         for each(_loc2_ in this.m_entities)
         {
            if(_loc5_ || Boolean(param1))
            {
               _loc2_.AcceptMessage(param1);
            }
         }
      }
      
      public function GetParallaxes() : Array
      {
         return this.m_parallaxes;
      }
      
      public function SetParallaxes(param1:Array) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc3_))
         {
            this.m_parallaxes = param1;
         }
      }
      
      public function GetParallaxScaleForLayer(param1:int) : Point
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:Parallax = null;
         var _loc3_:int = 0;
         var _loc4_:* = this.m_parallaxes;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc5_)
               {
                  break;
               }
               if(_loc2_.MaxLayer >= param1)
               {
                  if(_loc5_)
                  {
                     break;
                  }
               }
            }
            return new Point(1,1);
         }
         return _loc2_.Scale;
      }
      
      private function SortByUpdateOrder(param1:Entity, param2:Entity) : int
      {
         return param1.GetUpdateOrder() - param2.GetUpdateOrder();
      }
      
      public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc2_:Entity = null;
         var _loc3_:Entity = null;
         var _loc4_:Entity = null;
         var _loc5_:int = 0;
         var _loc6_:Entity = null;
         this.m_currentlyUpdating = true;
         loop5:
         while(true)
         {
            if(_loc9_ || Boolean(_loc3_))
            {
               while(true)
               {
                  §§push(this.m_collider);
                  if(_loc9_ || Boolean(this))
                  {
                     if(§§pop() == null)
                     {
                        break;
                     }
                     if(_loc10_ && Boolean(this))
                     {
                        break loop5;
                     }
                     §§push(this.m_collider);
                  }
                  §§pop().Update();
                  break;
               }
               if(!this.m_updatableEntitiesSorted)
               {
                  if(_loc9_)
                  {
                     this.m_updatableEntities.sort(this.SortByUpdateOrder);
                  }
                  this.m_updatableEntitiesSorted = true;
                  if(!(_loc9_ || Boolean(_loc3_)))
                  {
                     break;
                  }
               }
            }
            loop7:
            while(true)
            {
               loop8:
               while(true)
               {
                  if(this.m_physicalWorld != null)
                  {
                     if(_loc9_)
                     {
                        break loop5;
                     }
                     addr00ab:
                     loop0:
                     while(true)
                     {
                        §§push(_loc5_);
                        if(_loc10_ && Boolean(param1))
                        {
                           break loop8;
                        }
                        loop12:
                        while(true)
                        {
                           if(§§pop() >= this.m_physicsSteps)
                           {
                              if(!_loc9_)
                              {
                                 break loop7;
                              }
                              §§push(0);
                              if(!(_loc9_ || Boolean(_loc2_)))
                              {
                                 break loop8;
                              }
                              var _loc7_:* = §§pop();
                              §§push(this.m_updatableEntities);
                              if(_loc9_)
                              {
                                 var _loc8_:* = §§pop();
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc8_,_loc7_));
                                    if(_loc10_)
                                    {
                                       break;
                                    }
                                    if(§§pop())
                                    {
                                       _loc2_ = §§nextvalue(_loc7_,_loc8_);
                                       if(_loc9_)
                                       {
                                          _loc2_.Update(param1);
                                       }
                                       continue;
                                    }
                                    if(_loc9_)
                                    {
                                       break loop0;
                                    }
                                    §§goto(addr0242);
                                 }
                                 addr0230:
                                 if(§§pop())
                                 {
                                    _loc3_ = §§nextvalue(_loc7_,_loc8_);
                                    if(_loc9_)
                                    {
                                       if(_loc3_.GetWorld() == this)
                                       {
                                          if(!(_loc10_ && Boolean(this)))
                                          {
                                             this.m_updatableEntities.push(_loc3_);
                                             if(!_loc10_)
                                             {
                                                this.m_updatableEntitiesSorted = false;
                                             }
                                          }
                                       }
                                    }
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc8_,_loc7_));
                                       if(!_loc9_)
                                       {
                                          break loop12;
                                       }
                                       §§goto(addr0230);
                                    }
                                    break loop0;
                                    addr0227:
                                 }
                                 if(_loc10_ && Boolean(_loc3_))
                                 {
                                    break loop9;
                                 }
                                 §§goto(addr0242);
                              }
                              else
                              {
                                 addr01e7:
                                 _loc8_ = §§pop();
                              }
                              §§goto(addr0227);
                           }
                           else
                           {
                              §§push(0);
                              if(_loc9_ || Boolean(_loc3_))
                              {
                                 _loc7_ = §§pop();
                                 §§push(this.m_updatableEntities);
                                 if(!(_loc10_ && Boolean(param1)))
                                 {
                                    _loc8_ = §§pop();
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc8_,_loc7_));
                                       if(!(_loc9_ || Boolean(_loc2_)))
                                       {
                                          break loop12;
                                       }
                                       if(!§§pop())
                                       {
                                          if(!_loc9_)
                                          {
                                             break loop0;
                                          }
                                          if(_loc10_ && Boolean(_loc2_))
                                          {
                                             addr01c4:
                                             break loop7;
                                          }
                                          §§push(this.m_physicalWorld);
                                          §§push(param1);
                                          if(!(_loc10_ && Boolean(this)))
                                          {
                                             §§push(this.m_physicsSteps);
                                             if(!_loc9_)
                                             {
                                                continue loop0;
                                             }
                                             §§push(§§pop() / §§pop());
                                          }
                                          §§push(7);
                                          continue loop0;
                                       }
                                       _loc6_ = §§nextvalue(_loc7_,_loc8_);
                                       §§push(_loc6_);
                                       §§push(param1);
                                       if(!_loc10_)
                                       {
                                          §§push(§§pop() / this.m_physicsSteps);
                                       }
                                       §§pop().OnPhysicsStep(§§pop());
                                    }
                                    break;
                                 }
                                 §§goto(addr01e7);
                              }
                           }
                           §§goto(addr0248);
                        }
                        §§goto(addr027d);
                        §§pop().Update(§§pop(),§§pop());
                        _loc5_++;
                     }
                     if(!_loc10_)
                     {
                        §§goto(addr01c4);
                     }
                     else
                     {
                        §§goto(addr0283);
                     }
                  }
                  §§goto(addr0172);
               }
               _loc7_ = §§pop();
               while(true)
               {
                  §§push(this.m_addedWhileUpdating);
                  if(_loc9_)
                  {
                     §§goto(addr01e7);
                  }
                  §§goto(addr024e);
               }
               §§goto(addr027d);
            }
            this.m_currentlyUpdating = false;
            while(true)
            {
               loop10:
               while(true)
               {
                  §§push(0);
                  if(_loc9_ || Boolean(_loc2_))
                  {
                     break loop8;
                  }
                  addr0248:
                  _loc7_ = §§pop();
                  addr024e:
                  _loc8_ = this.m_removedWhileUpdating;
                  while(true)
                  {
                     §§push(§§hasnext(_loc8_,_loc7_));
                     break loop10;
                  }
                  §§goto(addr0248);
                  addr027a:
                  addr0242:
               }
               addr027d:
               if(!§§pop())
               {
                  break;
               }
               _loc4_ = §§nextvalue(_loc7_,_loc8_);
               if(_loc4_.GetWorld() != this)
               {
                  if(!_loc10_)
                  {
                     Utils.ArrayRemove(this.m_updatableEntities,_loc4_);
                  }
               }
               §§goto(addr027a);
            }
            addr0283:
            if(_loc9_)
            {
               while(true)
               {
                  §§push(this.m_addedWhileUpdating);
                  if(!_loc10_)
                  {
                     §§push(0);
                     if(_loc10_ && Boolean(_loc2_))
                     {
                        break;
                     }
                     §§pop().length = §§pop();
                     §§push(this.m_removedWhileUpdating);
                  }
                  §§push(0);
                  break;
               }
               §§pop().length = §§pop();
            }
            return;
         }
         _loc5_ = 0;
         §§goto(addr00ab);
      }
      
      public function GetEntityTemplates() : EntityTemplatesManager
      {
         return this.m_entityTemplatesManager;
      }
      
      public function SetEntityTemplates(param1:EntityTemplatesManager) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.m_entityTemplatesManager = param1;
         }
      }
      
      public function GetSoundContext() : FGSoundContext
      {
         return this.m_soundContext;
      }
      
      public function SetSoundContext(param1:FGSoundContext) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_soundContext = param1;
         }
      }
      
      public function RegisterContactListener(param1:ContactListener) : void
      {
      }
      
      public function CreatePhysicalWorld(param1:Point) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            this.m_physicalWorldDemandGravity = param1;
         }
      }
      
      public function GetPhysicalWorld() : PhysicalWorld
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && _loc1_))
            {
               §§push(this.m_physicalWorld);
               if(_loc2_)
               {
                  loop1:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(§§pop() == null);
                        if(!(_loc1_ && _loc2_))
                        {
                           var _temp_4:* = §§pop();
                           §§push(_temp_4);
                           if(!_temp_4)
                           {
                              break loop1;
                           }
                           if(!_loc1_)
                           {
                              §§pop();
                              if(_loc1_ && _loc1_)
                              {
                                 break;
                              }
                              §§push(this.m_physicalWorldDemandGravity == null);
                              if(_loc1_ && _loc2_)
                              {
                                 break loop1;
                              }
                           }
                        }
                        §§push(!§§pop());
                        break loop1;
                     }
                  }
                  if(!§§pop())
                  {
                  }
                  break loop2;
               }
               break;
            }
            return this.m_physicalWorld;
         }
         return §§pop();
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         if(!_loc7_)
         {
            this.m_dispatcher.addEventListener(param1,param2,param3,param4);
         }
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return this.m_dispatcher.dispatchEvent(param1);
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return this.m_dispatcher.hasEventListener(param1);
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         if(_loc5_ || param3)
         {
            this.m_dispatcher.removeEventListener(param1,param2,param3);
         }
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return this.m_dispatcher.willTrigger(param1);
      }
      
      public function SetPhysicsSteps(param1:int) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || _loc2_)
         {
            this.m_physicsSteps = param1;
         }
      }
   }
}

