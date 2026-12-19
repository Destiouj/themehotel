package FGKit.World
{
   import FGKit.Properties.ObjectWithProperties;
   import flash.events.Event;
   import flash.geom.Point;
   
   public class EntityTemplate extends ObjectWithProperties
   {
      
      private var m_graphic:Graphic = null;
      
      private var m_editorGraphic:Graphic = null;
      
      private var m_behaviours:Array;
      
      private var m_name:String;
      
      private var m_entityName:String;
      
      private var m_friendlyName:String;
      
      private var m_group:String;
      
      private var m_scale:Point;
      
      private var m_rotation:Number = 0;
      
      private var m_layer:int = 0;
      
      private var m_collisions:Array;
      
      private var m_updateOrder:int = 0;
      
      private var m_visible:Boolean = true;
      
      private var m_sharedGraphic:Boolean = false;
      
      private var m_sharedCollision:Boolean = false;
      
      public function EntityTemplate()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_)
            {
               this.m_behaviours = [];
               if(!(_loc2_ && Boolean(this)))
               {
                  this.m_scale = new Point(1,1);
                  if(!(_loc1_ || Boolean(_loc2_)))
                  {
                     break;
                  }
               }
            }
            this.m_collisions = [];
            if(_loc1_)
            {
               super();
               if(_loc2_)
               {
                  break;
               }
            }
            this.m_graphic = null;
            break;
         }
      }
      
      public function GetName() : String
      {
         return this.m_name;
      }
      
      public function SetName(param1:String) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_name = param1;
         }
      }
      
      public function GetEntityName() : String
      {
         return this.m_entityName;
      }
      
      public function SetEntityName(param1:String) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.m_entityName = param1;
         }
      }
      
      public function GetFriendlyName() : String
      {
         return this.m_friendlyName;
      }
      
      public function SetFriendlyName(param1:String) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            this.m_friendlyName = param1;
         }
      }
      
      public function GetGroup() : String
      {
         return this.m_group;
      }
      
      public function SetGroup(param1:String) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(param1)))
         {
            this.m_group = param1;
         }
      }
      
      public function GetScale() : Point
      {
         return this.m_scale;
      }
      
      public function GetRotation() : Number
      {
         return this.m_rotation;
      }
      
      public function GetLayer() : int
      {
         return this.m_layer;
      }
      
      public function SetLayer(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(this))
         {
            this.m_layer = param1;
         }
      }
      
      public function SetGraphic(param1:Graphic) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:Collision = null;
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               loop3:
               while(true)
               {
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     while(true)
                     {
                        §§push(this.m_graphic);
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           if(§§pop() == null)
                           {
                              break;
                           }
                           if(_loc6_)
                           {
                              break loop1;
                           }
                           §§push(this.m_graphic);
                           if(_loc6_)
                           {
                              break loop3;
                           }
                        }
                        §§push(Graphic.SHAPE_CHANGED);
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           §§pop().removeEventListener(§§pop(),this.OnGraphicShapeChanged,false);
                           if(_loc5_ || Boolean(param1))
                           {
                              break;
                           }
                           break loop1;
                        }
                        break loop2;
                     }
                     this.m_graphic = param1;
                     if(_loc6_ && Boolean(param1))
                     {
                        break loop1;
                     }
                  }
                  §§push(this.m_graphic);
                  break;
               }
               §§push(Graphic.SHAPE_CHANGED);
               break;
            }
            §§pop().addEventListener(§§pop(),this.OnGraphicShapeChanged,false,0,true);
            break;
         }
         for each(_loc2_ in this.m_collisions)
         {
            if(_loc5_ || Boolean(param1))
            {
               _loc2_.OnGraphicShapeChanged(param1);
            }
         }
      }
      
      private function OnGraphicShapeChanged(param1:Event) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:Collision = null;
         for each(_loc2_ in this.m_collisions)
         {
            if(_loc5_)
            {
               _loc2_.OnGraphicShapeChanged(this.m_graphic);
            }
         }
      }
      
      public function GetGraphic() : Graphic
      {
         return this.m_graphic;
      }
      
      public function SetEditorGraphic(param1:Graphic) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_editorGraphic = param1;
         }
      }
      
      public function GetEditorGraphic() : Graphic
      {
         return this.m_editorGraphic;
      }
      
      public function AddBehaviour(param1:Behaviour) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(this))
         {
            if(param1.GetEntity() != null)
            {
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr0050);
               }
            }
            this.m_behaviours.push(param1);
            return;
         }
         addr0050:
         throw "Behaviour is already in the entity";
      }
      
      public function GetBehaviourIndexByClass(param1:Class) : int
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:int = 0;
         do
         {
            §§push(_loc2_);
            if(_loc3_)
            {
               if(§§pop() >= this.m_behaviours.length)
               {
                  break;
               }
               if(this.m_behaviours[_loc2_].constructor != param1)
               {
                  continue;
               }
               if(!_loc3_)
               {
                  continue;
               }
               §§push(_loc2_);
               if(!(_loc4_ && Boolean(this)))
               {
                  return §§pop();
               }
            }
            §§goto(addr0085);
         }
         while(_loc2_++, _loc3_ || Boolean(_loc2_));
         addr0085:
         -1;
         return §§pop();
      }
      
      public function GetBehaviourIndex(param1:Behaviour) : int
      {
         return this.m_behaviours.indexOf(param1);
      }
      
      public function RemoveBehaviourAt(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.m_behaviours.splice(param1,1);
         }
      }
      
      public function GetBehaviourAt(param1:int) : Behaviour
      {
         return this.m_behaviours[param1];
      }
      
      public function GetBehaviourCount() : int
      {
         return this.m_behaviours.length;
      }
      
      public function GetBehaviours() : Array
      {
         return this.m_behaviours;
      }
      
      public function AddCollision(param1:Collision) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc2_)
         {
            while(true)
            {
               if(this.m_graphic != null)
               {
                  if(_loc2_)
                  {
                     break;
                  }
                  param1.OnGraphicShapeChanged(this.m_graphic);
                  if(!_loc3_)
                  {
                     break;
                  }
               }
               this.m_collisions.push(param1);
               break;
            }
         }
      }
      
      public function RemoveCollisionAt(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc3_)
         {
            this.m_collisions.splice(param1,1);
         }
      }
      
      public function GetCollisionAt(param1:int) : Collision
      {
         return this.m_collisions[param1];
      }
      
      public function GetCollisionCount() : int
      {
         return this.m_collisions.length;
      }
      
      public function GetCollisions() : Array
      {
         return this.m_collisions;
      }
      
      public function GetUpdateOrder() : int
      {
         return this.m_updateOrder;
      }
      
      public function SetUpdateOrder(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_updateOrder = param1;
         }
      }
      
      public function Clone() : EntityTemplate
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc2_:Behaviour = null;
         var _loc3_:Collision = null;
         var _loc1_:EntityTemplate = new EntityTemplate();
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               if(!(_loc6_ && Boolean(this)))
               {
                  _loc1_.m_name = this.m_name;
                  while(true)
                  {
                     if(_loc7_)
                     {
                        _loc1_.m_visible = this.m_visible;
                        _loc1_.m_entityName = this.m_entityName;
                        if(!(_loc7_ || Boolean(_loc3_)))
                        {
                           break loop3;
                        }
                        _loc1_.m_friendlyName = this.m_friendlyName;
                        if(!(_loc7_ || Boolean(_loc2_)))
                        {
                           break;
                        }
                        _loc1_.m_group = this.m_group;
                     }
                     _loc1_.m_scale = this.m_scale.clone();
                     break;
                  }
                  _loc1_.m_rotation = this.m_rotation;
                  if(!(_loc7_ || Boolean(_loc3_)))
                  {
                     break loop2;
                  }
               }
               _loc1_.m_layer = this.m_layer;
               if(!(_loc6_ && Boolean(_loc1_)))
               {
                  _loc1_.m_updateOrder = this.m_updateOrder;
                  _loc1_.m_sharedGraphic = this.m_sharedGraphic;
               }
               _loc1_.m_sharedCollision = this.m_sharedCollision;
               break;
            }
            if(this.m_graphic != null)
            {
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  break;
               }
               §§goto(addr011d);
            }
            §§goto(addr0107);
         }
         _loc1_.SetGraphic(this.m_graphic.Clone());
         if(_loc7_)
         {
            addr0107:
            if(this.m_editorGraphic != null)
            {
               _loc1_.SetEditorGraphic(this.m_editorGraphic.Clone());
            }
         }
         addr011d:
         var _loc4_:int = 0;
         var _loc5_:* = this.m_behaviours;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc5_,_loc4_));
            if(!_loc7_)
            {
               break;
            }
            if(§§pop())
            {
               _loc2_ = §§nextvalue(_loc4_,_loc5_);
               if(!(_loc6_ && Boolean(_loc1_)))
               {
                  _loc1_.AddBehaviour(_loc2_.Clone());
               }
               continue;
            }
            if(_loc7_)
            {
               while(true)
               {
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     if(!(_loc7_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                     _loc4_ = 0;
                     if(!_loc6_)
                     {
                        _loc5_ = this.m_collisions;
                        while(true)
                        {
                           §§push(§§hasnext(_loc5_,_loc4_));
                           break loop0;
                        }
                        addr01c1:
                        addr01ba:
                     }
                  }
                  break;
               }
               return _loc1_;
            }
            §§goto(addr01c1);
         }
         if(§§pop())
         {
            _loc3_ = §§nextvalue(_loc4_,_loc5_);
            if(_loc7_)
            {
               _loc1_.AddCollision(_loc3_.Clone());
            }
            §§goto(addr01ba);
         }
         §§goto(addr01c1);
      }
      
      public function SetSharedGraphic(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && _loc2_))
         {
            this.m_sharedGraphic = param1;
         }
      }
      
      public function IsSharedGraphic() : Boolean
      {
         return this.m_sharedGraphic;
      }
      
      public function SetSharedCollision(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(_loc3_))
         {
            this.m_sharedCollision = param1;
         }
      }
      
      public function IsSharedCollision() : Boolean
      {
         return this.m_sharedCollision;
      }
      
      public function IsVisible() : Boolean
      {
         return this.m_visible;
      }
      
      public function SetVisible(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc2_))
         {
            this.m_visible = param1;
         }
      }
   }
}

