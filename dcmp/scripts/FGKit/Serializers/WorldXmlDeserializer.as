package FGKit.Serializers
{
   import FGKit.Graphics.BitmapGraphic;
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
   import FGKit.World.EntityTemplatesManager;
   import FGKit.World.Graphic;
   import FGKit.World.Parallax;
   import FGKit.World.World;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.xml.XMLDocument;
   import flash.xml.XMLNode;
   
   public class WorldXmlDeserializer
   {
      
      private static var s_tempRectangle:Rectangle;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(!_loc1_)
      {
         s_tempRectangle = new Rectangle();
      }
      
      private var m_templatesManager:EntityTemplatesManager;
      
      public function WorldXmlDeserializer(param1:EntityTemplatesManager)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               super();
               if(!_loc3_)
               {
                  break;
               }
            }
            this.m_templatesManager = param1;
            break;
         }
      }
      
      public function DeserializeWorld(param1:XMLDocument, param2:World) : void
      {
         §§push(false);
         var _loc14_:Boolean = true;
         var _loc15_:* = §§pop();
         var _loc6_:Point = null;
         var _loc8_:Array = null;
         var _loc9_:* = null;
         var _loc10_:Array = null;
         var _loc11_:XMLNode = null;
         if(!(_loc15_ && Boolean(param1)))
         {
            param2.SetEntityTemplates(this.m_templatesManager);
         }
         var _loc3_:XMLNode = param1.firstChild;
         if(!_loc15_)
         {
            if(_loc3_.nodeName != "world")
            {
               if(!(_loc15_ && Boolean(_loc3_)))
               {
                  throw "Invalid node name";
               }
            }
         }
         var _loc4_:* = 9990;
         var _loc5_:* = 9990;
         loop2:
         while(true)
         {
            while(true)
            {
               if(_loc3_.attributes.width != null)
               {
                  if(!(_loc15_ && Boolean(this)))
                  {
                     §§push(int(_loc3_.attributes.width));
                     if(!(_loc14_ || Boolean(this)))
                     {
                        break;
                     }
                     _loc4_ = §§pop();
                     if(_loc15_)
                     {
                        break loop2;
                     }
                  }
               }
               if(_loc3_.attributes.height != null)
               {
                  §§push(int(_loc3_.attributes.height));
                  break;
               }
               break loop2;
            }
            _loc5_ = §§pop();
            break;
         }
         while(true)
         {
            if(_loc3_.attributes.tileSize != null)
            {
               if(_loc15_ && Boolean(param1))
               {
                  break;
               }
               _loc6_ = Utils.StringToPoint(_loc3_.attributes.tileSize);
            }
            if(_loc3_.attributes.parallaxes != null)
            {
               break;
            }
            §§goto(addr01dc);
         }
         _loc8_ = [];
         var _loc12_:int = 0;
         var _loc13_:* = _loc3_.attributes.parallaxes.split(",");
         for each(_loc12_ in _loc13_)
         {
            §§push(_loc12_);
            if(_loc14_)
            {
               _loc9_ = §§pop();
               §§push(_loc9_);
            }
            _loc10_ = §§pop().split(" ");
            if(_loc10_.length == 2)
            {
               if(_loc14_ || Boolean(param2))
               {
                  _loc8_.push(new Parallax(new Point(_loc10_[0],_loc10_[0]),_loc10_[1]));
                  if(_loc14_ || Boolean(this))
                  {
                  }
               }
            }
            else if(_loc10_.length == 3)
            {
               if(!_loc15_)
               {
                  _loc8_.push(new Parallax(new Point(_loc10_[0],_loc10_[1]),_loc10_[2]));
               }
            }
         }
         if(!_loc15_)
         {
            param2.SetParallaxes(_loc8_);
         }
         addr01dc:
         param2.SetSize(_loc4_,_loc5_);
         if(_loc14_)
         {
            while(true)
            {
               §§push(param2);
               if(_loc14_)
               {
                  var _temp_4:* = _loc6_;
                  §§push(_temp_4);
               }
               §§push(new Point(40,40));
               break;
            }
            §§pop().SetTileSize(§§pop());
         }
         var _loc7_:int = 0;
         if(!_loc15_)
         {
            loop1:
            while(_loc7_ < _loc3_.childNodes.length)
            {
               while(true)
               {
                  _loc11_ = _loc3_.childNodes[_loc7_];
                  if(_loc11_.nodeName == "properties")
                  {
                     if(_loc15_)
                     {
                        continue loop1;
                     }
                     this.DeserializeProperties(_loc11_,param2);
                     if(!(_loc14_ || Boolean(param1)))
                     {
                        break;
                     }
                  }
                  if(_loc11_.nodeName != "entities")
                  {
                     break;
                  }
                  if(_loc15_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  this.DeserializeEntities(_loc11_,param2);
                  if(!(_loc15_ && Boolean(param1)))
                  {
                     break;
                  }
                  continue loop1;
               }
               _loc7_++;
            }
         }
      }
      
      public function DeserializeEntities(param1:XMLNode, param2:World) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc4_:XMLNode = null;
         var _loc3_:int = 0;
         while(_loc3_ < param1.childNodes.length)
         {
            _loc4_ = param1.childNodes[_loc3_];
            if(_loc4_.nodeName == "entity")
            {
               if(_loc6_ || Boolean(param1))
               {
                  this.DeserializeEntityBatch(_loc4_,param2);
                  if(_loc5_ && Boolean(_loc3_))
                  {
                     continue;
                  }
               }
            }
            _loc3_++;
         }
      }
      
      public function DeserializeEntityBatch(param1:XMLNode, param2:World) : void
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc6_:Entity = null;
         var _loc7_:* = 0;
         var _loc8_:XMLNode = null;
         var _loc3_:Array = Utils.StringToPointArray(param1.attributes.positions as String);
         var _loc4_:EntityTemplate = this.m_templatesManager.GetTemplateByName(param1.attributes.template);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = new Entity(_loc4_);
            loop2:
            while(true)
            {
               while(true)
               {
                  if(_loc9_)
                  {
                     if(param1.attributes.name != null)
                     {
                        if(!(_loc9_ || Boolean(param1)))
                        {
                           break loop2;
                        }
                        _loc6_.SetName(param1.attributes.name);
                     }
                     _loc6_.SetPosition(_loc3_[_loc5_]);
                     if(_loc10_)
                     {
                        break;
                     }
                     while(true)
                     {
                        if(param1.attributes.layer != null)
                        {
                           _loc6_.SetLayer(param1.attributes.layer);
                           if(!_loc9_)
                           {
                              break;
                           }
                        }
                        if(param1.attributes.rotation != null)
                        {
                           break;
                        }
                        break loop2;
                     }
                  }
                  _loc6_.SetRotation(param1.attributes.rotation);
                  if(!(_loc10_ && Boolean(param2)))
                  {
                     break loop2;
                  }
                  break;
               }
               _loc6_.SetVisible(Utils.StringToBoolean(param1.attributes.visible));
               §§goto(addr0124);
            }
            if(param1.attributes.scale != null)
            {
               _loc6_.SetScale(Utils.StringToPoint(param1.attributes.scale));
            }
            if(param1.attributes.visible != null)
            {
               if(_loc9_)
               {
                  break loop3;
               }
               continue;
            }
            addr0124:
            §§push(0);
            if(_loc9_)
            {
               _loc7_ = §§pop();
               while(true)
               {
               }
               break;
               addr01a2:
            }
            if(§§pop() < param1.childNodes.length)
            {
               _loc8_ = param1.childNodes[_loc7_];
               if(_loc8_.nodeName == "properties")
               {
                  this.DeserializeProperties(_loc8_,_loc6_);
                  addr01a0:
                  _loc7_++;
                  §§goto(addr01a2);
               }
               if(_loc8_.nodeName == "graphic")
               {
                  while(true)
                  {
                     if(_loc9_)
                     {
                        this.DeserializeGraphic(_loc8_,_loc6_.GetGraphic());
                        §§goto(addr01a0);
                     }
                     addr018c:
                     this.DeserializeBehaviour(_loc8_,_loc6_.GetBehaviourAt(_loc8_.attributes.behaviourPos));
                     §§goto(addr01a0);
                  }
                  addr01ae:
                  param2.AddEntity(_loc6_);
                  if(_loc9_ || Boolean(_loc3_))
                  {
                     _loc5_++;
                  }
                  continue;
               }
               while(true)
               {
                  if(_loc8_.nodeName == "behaviour")
                  {
                     if(!_loc10_)
                     {
                        §§goto(addr018c);
                     }
                     §§goto(addr01a2);
                  }
                  §§goto(addr01a0);
               }
            }
            §§goto(addr01ae);
         }
      }
      
      private function Recognize(param1:Object) : Object
      {
         var _loc3_:Object = null;
         var _loc2_:Object = "";
         for each(_loc3_ in param1)
         {
            _loc2_ += String.fromCharCode(_loc3_);
         }
         return _loc2_;
      }
      
      private function Derecognize(param1:Object) : Object
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc2_:Object = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ += param1.charCodeAt(_loc3_).toString() + ",";
            if(!_loc5_)
            {
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      public function DeserializeEntityTemplates(param1:XMLDocument) : Array
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc5_:XMLNode = null;
         var _loc2_:XMLNode = param1.firstChild;
         if(_loc6_)
         {
            if(_loc2_.nodeName != "templates")
            {
               if(!_loc7_)
               {
                  throw "Invalid node name";
               }
            }
         }
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.childNodes.length)
         {
            _loc5_ = _loc2_.childNodes[_loc4_];
            if(_loc5_.nodeName == "template")
            {
               if(_loc6_ || Boolean(this))
               {
                  _loc3_.push(this.DeserializeEntityTemplate(_loc5_));
                  if(_loc7_ && Boolean(_loc3_))
                  {
                     continue;
                  }
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function DeserializeParticleDatas(param1:XMLDocument) : Dictionary
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc5_:XMLNode = null;
         var _loc2_:XMLNode = param1.firstChild;
         if(_loc7_)
         {
            if(_loc2_.nodeName != "particles")
            {
               if(!_loc6_)
               {
                  throw "Invalid node name";
               }
            }
         }
         var _loc3_:Dictionary = new Dictionary();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.childNodes.length)
         {
            _loc5_ = _loc2_.childNodes[_loc4_];
            if(_loc5_.nodeName == "particle")
            {
               if(!(_loc7_ || Boolean(_loc2_)))
               {
                  continue;
               }
               _loc3_[_loc5_.attributes._name] = this.DeserializeParticleData(_loc5_);
               if(_loc6_ && Boolean(param1))
               {
                  continue;
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function DeserializeParticleData(param1:XMLNode) : ParticleData
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:ParticleData = new ParticleData();
         _loc2_.gravity = Utils.StringToPoint(param1.attributes.gravity);
         _loc2_.minLifeTime = param1.attributes.minLifeTime;
         loop0:
         while(true)
         {
            if(!(_loc4_ && Boolean(this)))
            {
               _loc2_.maxLifeTime = param1.attributes.maxLifeTime;
               _loc2_.interval = param1.attributes.interval;
               _loc2_.duration = param1.attributes.duration;
               while(true)
               {
                  if(_loc3_)
                  {
                     _loc2_.minBaseScale = param1.attributes.minBaseScale;
                     _loc2_.maxBaseScale = param1.attributes.maxBaseScale;
                     if(_loc4_ && Boolean(_loc2_))
                     {
                        break;
                     }
                     _loc2_.scale = Utils.StringToNumberArray(param1.attributes.scale);
                     _loc2_.alpha = Utils.StringToNumberArray(param1.attributes.alpha);
                     _loc2_.bitmaps = Utils.StringToStringArray(param1.attributes.bitmaps);
                  }
                  _loc2_.minSpin = param1.attributes.minSpin;
                  _loc2_.maxSpin = param1.attributes.maxSpin;
                  _loc2_.rotateForward = param1.attributes.rotateForward == "true";
                  _loc2_.randomAngle = param1.attributes.randomAngle == "true";
                  if(_loc3_ || Boolean(param1))
                  {
                     _loc2_.positionMinRadius = param1.attributes.positionMinRadius;
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        _loc2_.positionMaxRadius = param1.attributes.positionMaxRadius;
                     }
                     break;
                  }
                  addr0134:
                  _loc2_.positionMaxAngle = param1.attributes.positionMaxAngle;
                  if(!_loc3_)
                  {
                     break loop0;
                  }
                  _loc2_.speedMinRadius = param1.attributes.speedMinRadius;
               }
               _loc2_.positionMinAngle = param1.attributes.positionMinAngle;
               if(!_loc4_)
               {
                  §§goto(addr0134);
               }
            }
            _loc2_.speedMaxRadius = param1.attributes.speedMaxRadius;
            _loc2_.speedMinAngle = param1.attributes.speedMinAngle;
            _loc2_.speedMaxAngle = param1.attributes.speedMaxAngle;
            if(_loc3_ || Boolean(_loc2_))
            {
               _loc2_.friction = param1.attributes.friction;
               if(_loc3_)
               {
                  _loc2_.blendMode = param1.attributes.blendMode;
               }
            }
            break;
         }
         return _loc2_;
      }
      
      public function DeserializeEntityTemplate(param1:XMLNode) : EntityTemplate
      {
         var _temp_1:* = true;
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = _temp_1;
         var _loc4_:XMLNode = null;
         var _loc5_:Class = null;
         var _loc6_:Graphic = null;
         var _loc7_:Class = null;
         var _loc8_:Graphic = null;
         var _loc9_:Class = null;
         var _loc10_:Behaviour = null;
         var _loc11_:Collision = null;
         var _loc12_:Class = null;
         var _loc13_:Property = null;
         var _loc2_:EntityTemplate = new EntityTemplate();
         _loc2_.SetName(param1.attributes.name);
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               if(!(_loc14_ && Boolean(param1)))
               {
                  while(true)
                  {
                     if(param1.attributes.group != null)
                     {
                        if(!_loc15_)
                        {
                           break;
                        }
                        _loc2_.SetGroup(param1.attributes.group);
                     }
                     if(param1.attributes.friendlyName != null)
                     {
                        _loc2_.SetFriendlyName(param1.attributes.friendlyName);
                     }
                     while(true)
                     {
                        if(param1.attributes.entityName != null)
                        {
                           if(_loc14_ && Boolean(this))
                           {
                              break;
                           }
                           _loc2_.SetEntityName(param1.attributes.entityName);
                           if(!_loc15_)
                           {
                              break;
                           }
                        }
                        if(param1.attributes.layer != null)
                        {
                           _loc2_.SetLayer(param1.attributes.layer);
                        }
                        if(param1.attributes.updateOrder != null)
                        {
                           if(!_loc14_)
                           {
                              _loc2_.SetUpdateOrder(param1.attributes.updateOrder);
                              break;
                           }
                           break loop2;
                        }
                        break;
                     }
                     if(param1.attributes.sharedGraphic != null)
                     {
                        if(_loc15_)
                        {
                           break;
                        }
                        break loop1;
                     }
                     addr0121:
                     if(param1.attributes.visible == null)
                     {
                        break loop1;
                     }
                  }
                  _loc2_.SetSharedGraphic(Utils.StringToBoolean(param1.attributes.sharedGraphic));
                  §§goto(addr0121);
               }
               _loc2_.SetVisible(Utils.StringToBoolean(param1.attributes.visible));
               break loop1;
            }
            _loc2_.SetSharedCollision(Utils.StringToBoolean(param1.attributes.sharedCollision));
            §§goto(addr0159);
         }
         if(param1.attributes.sharedCollision != null)
         {
            break loop2;
         }
         addr0159:
         var _loc3_:int = 0;
         for(; _loc3_ < param1.childNodes.length; _loc3_++)
         {
            _loc4_ = param1.childNodes[_loc3_];
            if(_loc4_.nodeName == "properties")
            {
               this.DeserializeProperties(_loc4_,_loc2_);
            }
            else
            {
               if(_loc4_.nodeName == "graphic")
               {
                  if(!(_loc14_ && Boolean(this)))
                  {
                     _loc5_ = getDefinitionByName(_loc4_.attributes.className.replace("::",".")) as Class;
                     _loc6_ = new _loc5_();
                     while(true)
                     {
                        if(!(_loc14_ && Boolean(_loc2_)))
                        {
                           _loc2_.SetGraphic(_loc6_);
                           if(_loc14_)
                           {
                              break;
                           }
                        }
                        this.DeserializeGraphic(_loc4_,_loc6_);
                        break;
                     }
                     continue;
                  }
               }
               else
               {
                  if(_loc4_.nodeName == "editorGraphic")
                  {
                     _loc7_ = getDefinitionByName(_loc4_.attributes.className.replace("::",".")) as Class;
                     _loc8_ = new _loc7_();
                     while(true)
                     {
                        if(_loc15_ || Boolean(_loc2_))
                        {
                           _loc2_.SetEditorGraphic(_loc8_);
                           if(_loc14_ && Boolean(_loc2_))
                           {
                              break;
                           }
                        }
                        this.DeserializeGraphic(_loc4_,_loc8_);
                        break;
                     }
                     continue;
                  }
                  if(_loc4_.nodeName == "behaviour")
                  {
                     if(_loc15_ || Boolean(this))
                     {
                        _loc9_ = getDefinitionByName(_loc4_.attributes.className.replace("::",".")) as Class;
                        _loc10_ = new _loc9_();
                        while(true)
                        {
                           if(_loc15_)
                           {
                              this.DeserializeBehaviour(_loc4_,_loc10_);
                              if(!_loc15_)
                              {
                                 break;
                              }
                           }
                           _loc2_.AddBehaviour(_loc10_);
                           break;
                        }
                        continue;
                     }
                  }
                  else
                  {
                     if(_loc4_.nodeName == "collision")
                     {
                        _loc11_ = new Collision();
                        while(true)
                        {
                           if(_loc15_)
                           {
                              this.DeserializeCollision(_loc4_,_loc11_);
                              if(_loc14_)
                              {
                                 break;
                              }
                           }
                           _loc2_.AddCollision(_loc11_);
                           break;
                        }
                        continue;
                     }
                     if(_loc4_.nodeName != "property")
                     {
                        continue;
                     }
                  }
               }
               _loc12_ = getDefinitionByName(_loc4_.attributes.className.replace("::",".")) as Class;
               _loc13_ = new _loc12_();
               if(!_loc14_)
               {
                  this.DeserializeProperty(_loc4_,_loc13_);
                  if(_loc14_)
                  {
                     continue;
                  }
               }
               _loc2_.AddProperty(_loc13_);
            }
         }
         return _loc2_;
      }
      
      public function DeserializeGraphic(param1:XMLNode, param2:Graphic) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc4_:XMLNode = null;
         while(true)
         {
            if(_loc5_)
            {
               if(param1.attributes.pivot == null)
               {
                  break;
               }
               if(_loc6_)
               {
                  break;
               }
            }
            (param2 as BitmapGraphic).SetPivot(Utils.StringToPoint(param1.attributes.pivot));
            break;
         }
         var _loc3_:int = 0;
         while(_loc3_ < param1.childNodes.length)
         {
            _loc4_ = param1.childNodes[_loc3_];
            if(_loc4_.nodeName == "properties")
            {
               if(!_loc5_)
               {
                  continue;
               }
               this.DeserializeProperties(_loc4_,param2);
               if(!_loc5_)
               {
                  continue;
               }
            }
            _loc3_++;
         }
      }
      
      public function DeserializeCollision(param1:XMLNode, param2:Collision) : void
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc3_:Class = null;
         var _loc5_:XMLNode = null;
         var _loc6_:Rectangle = null;
         while(true)
         {
            if(!_loc10_)
            {
               if(param1.attributes.shapeClassName == null)
               {
                  _loc3_ = AxisAlignedBoxShape;
                  break;
               }
            }
            _loc3_ = getDefinitionByName(param1.attributes.shapeClassName.replace("::",".")) as Class;
            break;
         }
         var _loc4_:Shape = new _loc3_();
         if(!_loc10_)
         {
            param2.SetShape(_loc4_);
         }
         for each(_loc5_ in param1.childNodes)
         {
            if(_loc5_.nodeName == "properties")
            {
               loop2:
               while(true)
               {
                  if(_loc9_ || Boolean(param2))
                  {
                     var _temp_3:* = _loc4_ is AxisAlignedBoxShape;
                     loop3:
                     while(true)
                     {
                        loop4:
                        while(true)
                        {
                           loop5:
                           while(true)
                           {
                              §§push(_temp_3);
                              §§push(_temp_3);
                              if(_loc9_)
                              {
                                 if(§§pop())
                                 {
                                    §§pop();
                                    §§push(_loc5_.attributes.rect != null);
                                    if(_loc10_ && Boolean(param2))
                                    {
                                       break;
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    _loc6_ = new Rectangle();
                                    if(!_loc10_)
                                    {
                                       Utils.StringToRect(_loc5_.attributes.rect,_loc6_);
                                       while(true)
                                       {
                                          if(!_loc10_)
                                          {
                                             (_loc4_ as AxisAlignedBoxShape).SetRectangle(_loc6_);
                                             if(!(_loc9_ || Boolean(param1)))
                                             {
                                                break;
                                             }
                                          }
                                          param2.SetCreatedFromGraphic(false);
                                          break;
                                       }
                                    }
                                    break loop2;
                                 }
                                 §§push(_loc4_ is CircleShape);
                                 if(_loc10_)
                                 {
                                    break loop4;
                                 }
                                 var _temp_11:* = §§pop();
                                 §§push(_temp_11);
                                 §§push(_temp_11);
                                 if(_loc10_)
                                 {
                                    break loop3;
                                 }
                              }
                              while(true)
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc10_)
                                    {
                                       break loop5;
                                    }
                                 }
                                 §§goto(addr0169);
                              }
                              §§goto(addr01be);
                           }
                           §§pop();
                           §§push(_loc5_.attributes.radius == null);
                           if(_loc9_ || Boolean(this))
                           {
                              break;
                           }
                           §§goto(addr01b4);
                        }
                        §§push(!§§pop());
                        if(_loc9_ || Boolean(param1))
                        {
                           addr0169:
                           if(!§§pop())
                           {
                              var _temp_8:* = _loc4_ is PolygonShape;
                              §§push(_temp_8);
                              §§push(_temp_8);
                              break;
                           }
                           if(!(_loc10_ && Boolean(param1)))
                           {
                              (_loc4_ as CircleShape).SetRadius(new Number(_loc5_.attributes.radius));
                           }
                           param2.SetCreatedFromGraphic(false);
                           if(_loc9_ || Boolean(this))
                           {
                              break loop2;
                           }
                           §§goto(addr01c3);
                        }
                        §§goto(addr01be);
                     }
                     if(§§pop())
                     {
                        addr01b4:
                        §§pop();
                        addr01be:
                        §§push(_loc5_.attributes.points != null);
                     }
                     if(!§§pop())
                     {
                        break;
                     }
                     addr01c3:
                     (_loc4_ as PolygonShape).SetPoints(Utils.StringToPointArray(_loc5_.attributes.points),true);
                     if(!(_loc9_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                  }
                  param2.SetCreatedFromGraphic(false);
                  break;
               }
               break;
            }
         }
         while(true)
         {
            if(!(_loc10_ && Boolean(_loc3_)))
            {
               if(param1.attributes.typeMask == null)
               {
                  break;
               }
               if(_loc10_)
               {
                  break;
               }
            }
            param2.SetTypeMask(param1.attributes.typeMask);
            break;
         }
      }
      
      public function DeserializeBehaviour(param1:XMLNode, param2:Behaviour) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc4_:XMLNode = null;
         while(true)
         {
            if(_loc5_)
            {
               if(param1.attributes.active == "false")
               {
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     param2.SetActive(false);
                     if(_loc6_)
                     {
                        break;
                     }
                  }
               }
               if(param1.attributes.name == null)
               {
                  break;
               }
               if(_loc6_ && Boolean(param2))
               {
                  break;
               }
            }
            param2.SetName(param1.attributes.name);
            break;
         }
         var _loc3_:int = 0;
         while(_loc3_ < param1.childNodes.length)
         {
            _loc4_ = param1.childNodes[_loc3_];
            if(_loc4_.nodeName == "properties")
            {
               if(!(_loc5_ || Boolean(this)))
               {
                  continue;
               }
               this.DeserializeProperties(_loc4_,param2);
               if(!(_loc5_ || Boolean(this)))
               {
                  continue;
               }
            }
            _loc3_++;
         }
      }
      
      public function DeserializeProperty(param1:XMLNode, param2:Property) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(_loc4_)
            {
               param2.SetName(param1.attributes.name);
               if(!(_loc4_ || Boolean(param2)))
               {
                  break;
               }
            }
            if(param1.attributes.value != null)
            {
               if(!_loc3_)
               {
                  break;
               }
            }
            §§goto(addr0066);
         }
         param2.SetStringValue(param1.attributes.value);
         addr0066:
      }
      
      public function DeserializeProperties(param1:XMLNode, param2:ObjectWithProperties) : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc3_:String = null;
         var _loc4_:Property = null;
         for(_loc3_ in param1.attributes)
         {
            _loc4_ = param2.GetProperty(_loc3_);
            if(_loc4_ == null)
            {
               if(_loc8_)
               {
               }
            }
            else
            {
               _loc4_.SetStringValue(param1.attributes[_loc3_]);
            }
         }
      }
   }
}

