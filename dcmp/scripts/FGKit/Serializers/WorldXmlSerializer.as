package FGKit.Serializers
{
   import FGKit.Graphics.ParticleData;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Properties.Property;
   import FGKit.Shapes.AxisAlignedBoxShape;
   import FGKit.Shapes.CircleShape;
   import FGKit.Shapes.PolygonShape;
   import FGKit.Shapes.Shape;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.Collision;
   import FGKit.World.Entity;
   import FGKit.World.EntityTemplate;
   import FGKit.World.Graphic;
   import FGKit.World.Parallax;
   import FGKit.World.World;
   import flash.errors.IllegalOperationError;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   import flash.xml.XMLDocument;
   import flash.xml.XMLNode;
   
   public class WorldXmlSerializer
   {
      
      public function WorldXmlSerializer()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(_loc2_))
         {
            super();
         }
      }
      
      public function SerializeParticlesData(param1:Dictionary) : XMLDocument
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc4_:String = null;
         var _loc5_:XMLNode = null;
         var _loc6_:ParticleData = null;
         var _loc2_:XMLDocument = new XMLDocument();
         var _loc3_:XMLNode = new XMLNode(1,"particles");
         if(_loc9_ || Boolean(param1))
         {
            _loc2_.appendChild(_loc3_);
         }
         for(_loc4_ in param1)
         {
            _loc5_ = new XMLNode(1,"particle");
            _loc5_.attributes._name = _loc4_;
            _loc6_ = param1[_loc4_];
            if(_loc9_ || Boolean(_loc2_))
            {
               this.SerializeParticleData(_loc5_,_loc6_);
               if(_loc9_ || Boolean(_loc2_))
               {
                  _loc3_.appendChild(_loc5_);
               }
            }
         }
         return _loc2_;
      }
      
      public function SerializeParticleData(param1:XMLNode, param2:ParticleData) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         param1.attributes.gravity = Utils.PointToString(param2.gravity);
         loop0:
         while(true)
         {
            if(!(_loc4_ && _loc3_))
            {
               param1.attributes.interval = param2.interval;
               while(true)
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     param1.attributes.duration = param2.duration;
                     if(_loc3_)
                     {
                        param1.attributes.minLifeTime = param2.minLifeTime;
                        param1.attributes.maxLifeTime = param2.maxLifeTime;
                        param1.attributes.minBaseScale = param2.minBaseScale;
                        while(true)
                        {
                           if(_loc3_)
                           {
                              param1.attributes.maxBaseScale = param2.maxBaseScale;
                              param1.attributes.scale = Utils.NumberArrayToString(param2.scale);
                              param1.attributes.alpha = Utils.NumberArrayToString(param2.alpha);
                              param1.attributes.bitmaps = Utils.StringArrayToString(param2.bitmaps);
                              if(_loc3_ || Boolean(this))
                              {
                                 param1.attributes.minSpin = param2.minSpin;
                                 if(_loc4_ && Boolean(param2))
                                 {
                                    break;
                                 }
                              }
                              param1.attributes.maxSpin = param2.maxSpin;
                              param1.attributes.randomAngle = param2.randomAngle;
                              param1.attributes.rotateForward = param2.rotateForward;
                              param1.attributes.positionMinRadius = param2.positionMinRadius;
                           }
                           param1.attributes.positionMaxRadius = param2.positionMaxRadius;
                           break;
                        }
                        param1.attributes.positionMinAngle = param2.positionMinAngle;
                        param1.attributes.positionMaxAngle = param2.positionMaxAngle;
                        param1.attributes.speedMinRadius = param2.speedMinRadius;
                        if(!(_loc3_ || Boolean(param1)))
                        {
                           break;
                        }
                     }
                     param1.attributes.speedMaxRadius = param2.speedMaxRadius;
                  }
                  param1.attributes.speedMinAngle = param2.speedMinAngle;
                  if(_loc3_ || Boolean(param2))
                  {
                     param1.attributes.speedMaxAngle = param2.speedMaxAngle;
                     if(!_loc4_)
                     {
                        break;
                     }
                     break loop0;
                  }
                  break;
               }
            }
            param1.attributes.friction = param2.friction;
            param1.attributes.blendMode = param2.blendMode;
            break;
         }
      }
      
      public function SerializeEntityTemplates(param1:Array) : XMLDocument
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc4_:EntityTemplate = null;
         var _loc5_:XMLNode = null;
         var _loc2_:XMLDocument = new XMLDocument();
         var _loc3_:XMLNode = new XMLNode(1,"templates");
         if(_loc9_)
         {
            _loc2_.appendChild(_loc3_);
         }
         for each(_loc4_ in param1)
         {
            _loc5_ = new XMLNode(1,"template");
            if(_loc9_)
            {
               this.SerializeEntityTemplate(_loc5_,_loc4_);
               if(_loc8_ && Boolean(this))
               {
                  continue;
               }
            }
            _loc3_.appendChild(_loc5_);
         }
         return _loc2_;
      }
      
      public function SerializeEntityTemplate(param1:XMLNode, param2:EntityTemplate) : void
      {
         §§push(false);
         var _loc11_:Boolean = true;
         var _loc12_:* = §§pop();
         var _loc4_:Behaviour = null;
         var _loc5_:Collision = null;
         var _loc6_:XMLNode = null;
         var _loc7_:XMLNode = null;
         var _loc8_:XMLNode = null;
         param1.attributes.name = param2.GetName();
         loop2:
         while(true)
         {
            while(true)
            {
               §§push(param2.GetGroup());
               if(_loc11_ || Boolean(param1))
               {
                  §§push(null);
                  if(_loc12_)
                  {
                     break;
                  }
                  if(§§pop() != §§pop())
                  {
                     param1.attributes.group = param2.GetGroup();
                  }
                  §§push(param2.GetFriendlyName());
                  if(_loc12_ && Boolean(param1))
                  {
                     break loop2;
                  }
               }
               §§push(null);
               if(!_loc12_)
               {
                  break;
               }
               §§goto(addr0091);
            }
            if(§§pop() != §§pop())
            {
               param1.attributes.friendlyName = param2.GetFriendlyName();
            }
            §§push(param2.GetEntityName());
            break;
         }
         addr0091:
         loop4:
         while(true)
         {
            if(§§pop() != null)
            {
               if(_loc12_ && Boolean(param2))
               {
                  break;
               }
               param1.attributes.entityName = param2.GetEntityName();
            }
            §§push(param2.GetLayer());
            if(_loc11_ || Boolean(_loc3_))
            {
               §§push(0);
               if(!_loc12_)
               {
                  if(§§pop() == §§pop())
                  {
                     break;
                  }
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc11_ || Boolean(this))
                        {
                           param1.attributes.layer = param2.GetLayer();
                           while(true)
                           {
                              if(!(_loc12_ && Boolean(_loc3_)))
                              {
                                 break loop4;
                              }
                              addr0151:
                              param1.attributes.sharedCollision = true;
                              break;
                           }
                        }
                        addr0158:
                        §§push(param2.IsVisible());
                        break;
                     }
                     addr0168:
                     if(!§§pop())
                     {
                        if(_loc11_ || Boolean(param1))
                        {
                           break;
                        }
                     }
                     §§goto(addr0181);
                  }
                  param1.attributes.visible = false;
                  addr0181:
                  var _loc3_:XMLNode = new XMLNode(1,"properties");
                  loop7:
                  while(true)
                  {
                     if(_loc11_)
                     {
                        while(true)
                        {
                           if(this.SerializeEntityProperties(_loc3_,param2,new (Utils.GetClass(param2))()))
                           {
                              if(_loc11_)
                              {
                                 param1.appendChild(_loc3_);
                                 if(_loc12_ && Boolean(this))
                                 {
                                    break;
                                 }
                              }
                           }
                           if(param2.GetGraphic() != null)
                           {
                              break;
                           }
                           break loop7;
                        }
                     }
                     _loc6_ = new XMLNode(1,"graphic");
                     if(_loc11_ || Boolean(this))
                     {
                        this.SerializeGraphic(_loc6_,param2.GetGraphic());
                        if(!(_loc12_ && Boolean(_loc3_)))
                        {
                           param1.appendChild(_loc6_);
                        }
                     }
                     break;
                  }
                  var _loc9_:int = 0;
                  var _loc10_:* = param2.GetBehaviours();
                  loop0:
                  while(true)
                  {
                     §§push(§§hasnext(_loc10_,_loc9_));
                     if(_loc12_)
                     {
                        break;
                     }
                     if(!§§pop())
                     {
                        if(_loc11_ || Boolean(param1))
                        {
                           loop9:
                           while(true)
                           {
                              while(true)
                              {
                                 if(!_loc12_)
                                 {
                                    if(!_loc11_)
                                    {
                                       break;
                                    }
                                    _loc9_ = 0;
                                    if(_loc12_)
                                    {
                                       break loop9;
                                    }
                                 }
                                 _loc10_ = param2.GetCollisions();
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc10_,_loc9_));
                                    break loop0;
                                 }
                                 addr02d4:
                              }
                              return;
                           }
                           break loop10;
                        }
                        addr02db:
                        break loop9;
                     }
                     _loc4_ = §§nextvalue(_loc9_,_loc10_);
                     _loc7_ = new XMLNode(1,"behaviour");
                     if(_loc11_)
                     {
                        this.SerializeBehaviour(_loc7_,_loc4_);
                        if(_loc12_)
                        {
                           continue;
                        }
                     }
                     param1.appendChild(_loc7_);
                  }
                  if(§§pop())
                  {
                     _loc5_ = §§nextvalue(_loc9_,_loc10_);
                     _loc8_ = new XMLNode(1,"collision");
                     if(!(_loc12_ && Boolean(param1)))
                     {
                        this.SerializeCollision(_loc8_,_loc5_);
                        if(!_loc12_)
                        {
                           param1.appendChild(_loc8_);
                        }
                     }
                     §§goto(addr02d4);
                  }
                  §§goto(addr02db);
               }
               addr00fb:
               loop12:
               while(true)
               {
                  if(§§pop() != §§pop())
                  {
                     param1.attributes.updateOrder = param2.GetUpdateOrder();
                     if(!_loc11_)
                     {
                        break;
                     }
                  }
                  while(true)
                  {
                     §§push(param2.IsSharedGraphic());
                     if(!_loc12_)
                     {
                        if(!§§pop())
                        {
                           break loop12;
                        }
                        if(_loc12_)
                        {
                           break loop5;
                        }
                        param1.attributes.sharedGraphic = true;
                        while(true)
                        {
                           if(_loc11_ || Boolean(_loc3_))
                           {
                              break loop12;
                           }
                           §§goto(addr0151);
                        }
                        §§goto(addr0158);
                     }
                     addr014d:
                     if(§§pop())
                     {
                        §§goto(addr0151);
                     }
                     §§goto(addr0158);
                  }
                  §§goto(addr0168);
               }
               §§push(param2.IsSharedCollision());
               if(_loc11_ || Boolean(param1))
               {
                  §§goto(addr014d);
               }
               §§goto(addr0168);
            }
            addr00f9:
            §§goto(addr00fb);
         }
         §§goto(addr00f9);
      }
      
      public function SerializeWorld(param1:World) : XMLDocument
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc7_:XMLNode = null;
         var _loc8_:XMLNode = null;
         var _loc2_:Array = this.GetEntityBatches(param1);
         var _loc3_:XMLDocument = new XMLDocument();
         var _loc4_:XMLNode = new XMLNode(1,"world");
         _loc3_.appendChild(_loc4_);
         _loc4_.attributes.width = param1.GetWidth();
         _loc4_.attributes.height = param1.GetHeight();
         _loc4_.attributes.tileSize = Utils.PointToString(param1.GetTileSize());
         _loc4_.attributes.parallaxes = this.SerializeParallaxes(param1.GetParallaxes());
         if(param1.GetProperties().length > 0)
         {
            _loc7_ = new XMLNode(1,"properties");
            if(_loc10_ || Boolean(_loc2_))
            {
               _loc4_.appendChild(_loc7_);
               if(_loc10_ || Boolean(_loc2_))
               {
                  this.SerializeProperties(_loc7_,param1);
               }
            }
         }
         var _loc5_:XMLNode = new XMLNode(1,"entities");
         if(_loc10_)
         {
            _loc4_.appendChild(_loc5_);
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc8_ = new XMLNode(1,"entity");
            if(_loc10_)
            {
               this.SerializeEntityBatch(_loc8_,_loc2_[_loc6_]);
               if(_loc9_ && Boolean(this))
               {
                  continue;
               }
            }
            _loc5_.appendChild(_loc8_);
            if(!(_loc9_ && Boolean(_loc2_)))
            {
               _loc6_++;
            }
         }
         return _loc3_;
      }
      
      private function SerializeParallaxes(param1:Array) : String
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc3_:Parallax = null;
         var _loc2_:* = "";
         loop0:
         for each(_loc3_ in param1)
         {
            if(!_loc6_)
            {
               §§push(_loc2_);
               if(_loc7_ || Boolean(_loc2_))
               {
                  loop1:
                  while(true)
                  {
                     loop2:
                     while(true)
                     {
                        while(true)
                        {
                           §§push("");
                           if(_loc7_)
                           {
                              if(§§pop() != §§pop())
                              {
                                 if(_loc6_)
                                 {
                                    continue loop0;
                                 }
                                 §§push(_loc2_);
                                 if(!(_loc7_ || Boolean(_loc3_)))
                                 {
                                    break loop2;
                                 }
                                 §§push(§§pop() + ",");
                                 if(!_loc7_)
                                 {
                                    break;
                                 }
                                 _loc2_ = §§pop();
                                 if(_loc6_ && Boolean(this))
                                 {
                                    continue loop0;
                                 }
                              }
                              §§push(_loc2_);
                              if(_loc6_)
                              {
                                 break loop2;
                              }
                              §§push(_loc3_.Scale.x + " ");
                              if(_loc6_)
                              {
                                 break loop1;
                              }
                              §§push(§§pop() + _loc3_.Scale.y);
                              if(!(_loc7_ || Boolean(this)))
                              {
                                 break loop1;
                              }
                           }
                           §§push(§§pop() + " ");
                           if(_loc7_)
                           {
                              break loop1;
                           }
                           §§goto(addr00d5);
                        }
                        §§goto(addr00d6);
                     }
                  }
                  addr00d5:
                  addr00d6:
                  §§push(§§pop() + (§§pop() + _loc3_.MaxLayer));
               }
               break loop2;
            }
         }
         return _loc2_;
      }
      
      public function SerializeEntityBatch(param1:XMLNode, param2:Batch) : void
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc7_:XMLNode = null;
         var _loc8_:XMLNode = null;
         var _loc3_:Entity = param2.GetEntity();
         var _loc4_:EntityTemplate = _loc3_.GetTemplate();
         if(!_loc10_)
         {
            param1.attributes.template = _loc4_.GetName();
         }
         loop1:
         while(true)
         {
            if(_loc3_.GetName() != _loc3_.GetTemplate().GetEntityName())
            {
               param1.attributes.name = _loc3_.GetName();
               if(!_loc9_)
               {
                  break;
               }
            }
            if(_loc3_.IsVisible() != _loc4_.IsVisible())
            {
               param1.attributes.visible = _loc3_.IsVisible();
            }
            if(!_loc3_.GetScale().equals(_loc4_.GetScale()))
            {
               while(true)
               {
                  while(true)
                  {
                     if(_loc9_)
                     {
                        break loop1;
                     }
                     addr00e2:
                     §§push(_loc3_.GetLayer());
                     break;
                  }
                  addr00e7:
                  if(§§pop() != _loc4_.GetLayer())
                  {
                     param1.attributes.layer = _loc3_.GetLayer().toString();
                  }
                  param1.attributes.positions = Utils.PointArrayToString(param2.GetPositions());
                  break;
               }
               var _loc5_:XMLNode = new XMLNode(1,"properties");
               while(true)
               {
                  if(!(_loc10_ && Boolean(param2)))
                  {
                     if(!this.SerializeEntityProperties(_loc5_,_loc3_,_loc4_))
                     {
                        break;
                     }
                     if(_loc10_)
                     {
                        break;
                     }
                  }
                  param1.appendChild(_loc5_);
                  if(_loc9_)
                  {
                     break;
                  }
                  §§goto(addr0165);
               }
               if(_loc3_.GetGraphic() != null)
               {
                  addr0165:
                  _loc7_ = new XMLNode(1,"graphic");
                  if(!_loc10_)
                  {
                     if(this.SerializeEntityGraphic(_loc7_,_loc3_.GetGraphic(),_loc4_.GetGraphic()))
                     {
                        if(_loc9_ || Boolean(this))
                        {
                           param1.appendChild(_loc7_);
                        }
                     }
                  }
                  §§goto(addr01a2);
               }
               addr01a2:
               var _loc6_:int = 0;
               while(_loc6_ < _loc3_.GetBehaviourCount())
               {
                  _loc8_ = new XMLNode(1,"behaviour");
                  _loc8_.attributes.behaviourPos = _loc6_;
                  if(!_loc10_)
                  {
                     if(this.SerializeEntityBehaviour(_loc8_,_loc3_.GetBehaviourAt(_loc6_),_loc4_.GetBehaviourAt(_loc6_)))
                     {
                        if(!_loc10_)
                        {
                           param1.appendChild(_loc8_);
                           if(_loc10_ && Boolean(param1))
                           {
                              continue;
                           }
                        }
                     }
                  }
                  _loc6_++;
               }
               return;
            }
            addr00a8:
            §§push(_loc3_.GetRotation());
            if(!(_loc10_ && Boolean(_loc3_)))
            {
               if(§§pop() != _loc4_.GetRotation())
               {
                  if(_loc10_ && Boolean(this))
                  {
                     break loop2;
                  }
                  param1.attributes.rotation = _loc3_.GetRotation().toString();
               }
               §§goto(addr00e2);
            }
            §§goto(addr00e7);
         }
         param1.attributes.scale = Utils.PointToString(_loc3_.GetScale());
         §§goto(addr00a8);
      }
      
      public function SerializeGraphic(param1:XMLNode, param2:Graphic) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         if(_loc5_ || Boolean(_loc3_))
         {
            param1.attributes.className = getQualifiedClassName(param2);
         }
         var _loc3_:XMLNode = new XMLNode(1,"properties");
         if(!(_loc4_ && Boolean(param2)))
         {
            if(this.SerializeEntityProperties(_loc3_,param2,new (Utils.GetClass(param2))()))
            {
               if(_loc5_ || Boolean(this))
               {
                  param1.appendChild(_loc3_);
               }
            }
         }
      }
      
      public function SerializeCollision(param1:XMLNode, param2:Collision) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc3_:XMLNode = null;
         var _loc4_:Shape = null;
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!_loc5_)
                  {
                     §§push(param2.GetShape() is AxisAlignedBoxShape);
                     if(!_loc6_)
                     {
                        break;
                     }
                     while(true)
                     {
                        if(!§§pop())
                        {
                           if(_loc6_)
                           {
                              param1.attributes.shapeClassName = getQualifiedClassName(param2.GetShape());
                              if(_loc5_)
                              {
                                 break;
                              }
                           }
                        }
                        if(param2.GetTypeMask() == Collision.WALL)
                        {
                           break loop1;
                        }
                        if(_loc6_ || Boolean(param1))
                        {
                           break;
                        }
                        continue loop3;
                     }
                  }
                  param1.attributes.typeMask = param2.GetTypeMask();
                  if(_loc6_ || Boolean(param1))
                  {
                     break loop1;
                  }
                  continue loop3;
               }
               if(§§pop())
               {
                  break loop3;
               }
               continue loop3;
            }
            §§push(param2.IsCreatedFromGraphic());
            break loop5;
         }
         _loc3_ = new XMLNode(1,"properties");
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  _loc4_ = param2.GetShape();
                  §§push(_loc4_ is CircleShape);
                  if(_loc6_)
                  {
                     if(§§pop())
                     {
                        _loc3_.attributes.radius = (_loc4_ as CircleShape).GetRadius();
                        break;
                     }
                     §§push(_loc4_ is PolygonShape);
                     if(_loc5_)
                     {
                        break loop2;
                     }
                  }
                  if(§§pop())
                  {
                     _loc3_.attributes.points = Utils.PointArrayToString((_loc4_ as PolygonShape).GetPoints());
                     if(_loc6_ || Boolean(param2))
                     {
                        break;
                     }
                     break loop3;
                  }
                  §§push(_loc4_ is AxisAlignedBoxShape);
                  break loop2;
               }
               §§goto(addr0143);
            }
            return;
         }
         if(§§pop())
         {
            _loc3_.attributes.rect = Utils.RectToString((_loc4_ as AxisAlignedBoxShape).GetRectangle());
         }
         addr0143:
         param1.appendChild(_loc3_);
         break loop3;
      }
      
      public function SerializeBehaviour(param1:XMLNode, param2:Behaviour) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         loop0:
         while(true)
         {
            if(!(_loc5_ && Boolean(param2)))
            {
               param1.attributes.className = getQualifiedClassName(param2);
               if(!_loc4_)
               {
                  break;
               }
            }
            loop1:
            while(true)
            {
               §§push(param2.IsActive());
               if(_loc4_ || Boolean(this))
               {
                  if(!§§pop())
                  {
                     param1.attributes.active = "false";
                     if(!(_loc4_ || Boolean(_loc3_)))
                     {
                        break loop0;
                     }
                  }
                  while(true)
                  {
                     §§push(param2.GetName());
                     if(_loc4_)
                     {
                        §§push(§§pop() == null);
                        if(!_loc5_)
                        {
                           §§push(!§§pop());
                           if(_loc4_)
                           {
                              var _temp_4:* = §§pop();
                              §§push(_temp_4);
                              if(!_temp_4)
                              {
                                 break loop1;
                              }
                              if(!_loc4_)
                              {
                                 break;
                              }
                           }
                        }
                        §§pop();
                        §§push(param2.GetName());
                     }
                     §§push(§§pop() == "");
                     if(_loc4_ || Boolean(this))
                     {
                        break;
                     }
                     break loop1;
                  }
               }
               §§push(!§§pop());
               break;
            }
            if(§§pop())
            {
               if(_loc4_ || Boolean(this))
               {
                  param1.attributes.name = param2.GetName();
               }
            }
            break;
         }
         var _loc3_:XMLNode = new XMLNode(1,"properties");
         if(_loc4_ || Boolean(_loc3_))
         {
            if(this.SerializeEntityProperties(_loc3_,param2,new (Utils.GetClass(param2))()))
            {
               if(_loc4_ || Boolean(param2))
               {
                  param1.appendChild(_loc3_);
               }
            }
         }
      }
      
      public function SerializeEntityGraphic(param1:XMLNode, param2:Graphic, param3:Graphic) : Boolean
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         if(_loc6_ || Boolean(this))
         {
            if(Utils.GetClass(param2) != Utils.GetClass(param3))
            {
               if(_loc6_)
               {
                  throw new IllegalOperationError("Different classes for template graphic is not supported yet");
               }
            }
         }
         var _loc4_:XMLNode = new XMLNode(1,"properties");
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc6_ || Boolean(param1))
                  {
                     §§push(this.SerializeEntityProperties(_loc4_,param2,param3));
                     if(!_loc6_)
                     {
                        break;
                     }
                     if(!§§pop())
                     {
                        break loop1;
                     }
                     if(_loc5_)
                     {
                        break loop0;
                     }
                  }
                  param1.appendChild(_loc4_);
                  if(!_loc5_)
                  {
                     break loop0;
                  }
                  break loop1;
               }
               §§goto(addr00a4);
            }
            §§goto(addr00a6);
         }
         §§push(true);
         if(!_loc5_)
         {
            addr00a4:
            return §§pop();
         }
         addr00a6:
         return §§pop();
      }
      
      public function SerializeEntityBehaviour(param1:XMLNode, param2:Behaviour, param3:Behaviour) : Boolean
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         if(!(_loc7_ && Boolean(param1)))
         {
            if(Utils.GetClass(param2) != Utils.GetClass(param3))
            {
               if(_loc6_ || Boolean(this))
               {
                  §§goto(addr0043);
               }
            }
            var _loc4_:* = false;
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     if(_loc6_ || Boolean(param1))
                     {
                        §§push(param2.IsActive());
                        if(_loc7_ && Boolean(this))
                        {
                           break;
                        }
                        if(§§pop() == param3.IsActive())
                        {
                           break loop1;
                        }
                        if(_loc7_ && Boolean(param2))
                        {
                           break loop0;
                        }
                     }
                     param1.attributes.active = param2.IsActive() ? "true" : "false";
                     if(!(_loc7_ && Boolean(this)))
                     {
                        break loop0;
                     }
                     break loop1;
                  }
                  §§goto(addr00be);
               }
               var _loc5_:XMLNode = new XMLNode(1,"properties");
               loop3:
               while(true)
               {
                  while(true)
                  {
                     if(!(_loc7_ && Boolean(param2)))
                     {
                        §§push(this.SerializeEntityProperties(_loc5_,param2,param3));
                        if(_loc7_)
                        {
                           break;
                        }
                        if(!§§pop())
                        {
                           break loop3;
                        }
                        if(!(_loc6_ || Boolean(param3)))
                        {
                           break loop3;
                        }
                        param1.appendChild(_loc5_);
                        if(_loc7_ && Boolean(param3))
                        {
                           break loop3;
                        }
                     }
                     §§push(true);
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        break;
                     }
                     §§goto(addr0130);
                  }
                  _loc4_ = §§pop();
                  break;
               }
               addr0130:
               return _loc4_;
            }
            addr00be:
            _loc4_ = true;
            break loop1;
         }
         addr0043:
         throw new IllegalOperationError("Different classes for template behaviour is not supported yet");
      }
      
      public function SerializeProperties(param1:XMLNode, param2:ObjectWithProperties) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc4_:Property = null;
         var _loc3_:int = 0;
         while(_loc3_ < param2.GetPropertyCount())
         {
            _loc4_ = param2.GetPropertyAt(_loc3_);
            if(!_loc5_)
            {
               param1.attributes[_loc4_.GetName()] = _loc4_.GetStringValue();
               if(_loc6_ || Boolean(param1))
               {
                  _loc3_++;
               }
            }
         }
      }
      
      public function SerializeEntityProperties(param1:XMLNode, param2:ObjectWithProperties, param3:ObjectWithProperties) : Boolean
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc6_:Property = null;
         var _loc7_:Property = null;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         while(_loc5_ < param2.GetPropertyCount())
         {
            _loc6_ = param2.GetPropertyAt(_loc5_);
            _loc7_ = param3.GetProperty(_loc6_.GetName());
            if(_loc7_ == null)
            {
               throw new IllegalOperationError("Serializing object properties, which are missing in template is not implemented yet");
            }
            if(Utils.GetClass(_loc6_) != Utils.GetClass(_loc7_))
            {
               if(_loc8_)
               {
                  throw new IllegalOperationError("Serializing object properties, which are having another class in template is not implemented yet");
               }
            }
            if(_loc6_.GetStringValue() != _loc7_.GetStringValue())
            {
               if(_loc8_)
               {
                  param1.attributes[_loc6_.GetName()] = _loc6_.GetStringValue();
                  if(!_loc8_)
                  {
                     continue;
                  }
                  _loc4_ = true;
                  if(_loc9_ && Boolean(this))
                  {
                     continue;
                  }
               }
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      private function GetEntityBatches(param1:World) : Array
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc4_:Entity = null;
         var _loc5_:* = false;
         var _loc6_:* = 0;
         var _loc2_:Array = new Array();
         var _loc3_:int = 0;
         while(_loc3_ < param1.GetEntityCount())
         {
            _loc4_ = param1.GetEntity(_loc3_);
            loop2:
            while(true)
            {
               loop3:
               while(true)
               {
                  §§push(false);
                  if(_loc7_)
                  {
                     _loc5_ = §§pop();
                     loop4:
                     while(true)
                     {
                        if(!(_loc8_ && Boolean(_loc2_)))
                        {
                           §§push(0);
                           if(!_loc7_)
                           {
                              break;
                           }
                           _loc6_ = §§pop();
                           if(_loc8_ && Boolean(param1))
                           {
                              break loop3;
                           }
                        }
                        addr0076:
                        while(true)
                        {
                           §§push(_loc6_);
                           break loop4;
                        }
                        §§goto(addr0076);
                        addr00c8:
                     }
                     if(§§pop() >= _loc2_.length)
                     {
                        break;
                     }
                     if(!_loc2_[_loc6_].AllowsEntity(_loc4_))
                     {
                        _loc6_++;
                        if(!_loc8_)
                        {
                           §§goto(addr00c8);
                        }
                        §§goto(addr00f7);
                     }
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        _loc2_[_loc6_].AddEntity(_loc4_);
                     }
                     §§push(true);
                     if(_loc8_)
                     {
                        break loop2;
                     }
                  }
                  _loc5_ = §§pop();
                  if(!(_loc8_ && Boolean(_loc3_)))
                  {
                     break;
                  }
                  §§goto(addr00d7);
               }
               §§push(_loc5_);
               break;
            }
            if(!§§pop())
            {
               _loc2_.push(new Batch(_loc4_));
               addr00d7:
               if(_loc8_)
               {
                  continue;
               }
            }
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

