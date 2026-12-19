package FGKit.Properties
{
   import FGKit.Utils;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class ObjectWithProperties
   {
      
      private var m_properties:Array;
      
      public function ObjectWithProperties()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            super();
            if(_loc1_ || Boolean(_loc2_))
            {
               this.m_properties = new Array();
            }
         }
      }
      
      public function AddProperty(param1:Property) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc2_)
         {
            if(this.GetProperty(param1.GetName()) != null)
            {
               if(_loc3_)
               {
                  throw new ArgumentError("Property with name " + param1.GetName() + " already exists");
               }
            }
            this.m_properties.push(param1);
            if(!(_loc2_ && Boolean(this)))
            {
               param1.OnAddedToObject(this);
            }
         }
      }
      
      public function ClearProperties() : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc1_:Property = null;
         var _loc2_:int = 0;
         for each(_loc1_ in this.m_properties)
         {
            if(_loc5_)
            {
               _loc1_.OnRemovedFromObject(this);
            }
         }
         if(_loc5_ || Boolean(_loc2_))
         {
            this.m_properties.length = 0;
         }
      }
      
      public function RemoveProperty(param1:String) : Boolean
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(this.GetPropertyIndex(param1));
         if(_loc3_)
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc3_ || _loc3_)
            {
               if(_loc2_ != -1)
               {
                  if(!_loc4_)
                  {
                     loop1:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(this.m_properties);
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(_loc2_);
                              if(_loc4_)
                              {
                                 break;
                              }
                              §§pop()[§§pop()].OnRemovedFromObject(this);
                              if(!(_loc3_ || Boolean(this)))
                              {
                                 break loop1;
                              }
                              §§push(this.m_properties);
                           }
                           §§push(_loc2_);
                           break;
                        }
                        §§pop().splice(§§pop(),1);
                        if(!(_loc4_ && _loc3_))
                        {
                           break;
                        }
                     }
                     §§push(true);
                     if(!_loc4_)
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
               return false;
            }
            break loop1;
         }
         return §§pop();
      }
      
      public function GetProperty(param1:String) : Property
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(this.GetPropertyIndex(param1));
         if(!_loc4_)
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ != -1)
            {
               if(!_loc4_)
               {
                  return this.m_properties[_loc2_];
               }
            }
         }
         return null;
      }
      
      public function GetPropertyCount() : int
      {
         return this.m_properties.length;
      }
      
      public function GetPropertyAt(param1:int) : Property
      {
         return this.m_properties[param1];
      }
      
      public function GetProperties() : Array
      {
         return this.m_properties;
      }
      
      private function GetPropertyIndex(param1:String) : int
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:Property = null;
         var _loc2_:int = 0;
         while(true)
         {
            §§push(_loc2_);
            if(!_loc5_)
            {
               break;
            }
            if(§§pop() >= this.m_properties.length)
            {
               §§push(-1);
               break;
            }
            _loc3_ = this.m_properties[_loc2_];
            if(_loc5_ || Boolean(_loc2_))
            {
               if(_loc3_.GetName() == param1)
               {
                  if(_loc5_)
                  {
                     return _loc2_;
                  }
               }
               else
               {
                  _loc2_++;
               }
            }
         }
         return §§pop();
      }
      
      public function CopyProperties(param1:ObjectWithProperties) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:Property = null;
         var _loc2_:int = 0;
         loop0:
         while(_loc2_ < this.m_properties.length)
         {
            _loc3_ = param1.GetProperty(this.m_properties[_loc2_].GetName());
            while(true)
            {
               if(_loc5_ || Boolean(_loc3_))
               {
                  if(_loc3_ != null)
                  {
                     break;
                  }
                  if(_loc4_)
                  {
                     continue loop0;
                  }
               }
               _loc3_ = new (Utils.GetClass(this.m_properties[_loc2_]))();
               if(_loc5_ || Boolean(this))
               {
                  _loc3_.SetName(this.m_properties[_loc2_].GetName());
                  if(!_loc5_)
                  {
                     break;
                  }
               }
               param1.AddProperty(_loc3_);
               break;
            }
            _loc3_.SetStringValue(this.m_properties[_loc2_].GetStringValue());
            if(!_loc4_)
            {
               _loc2_++;
            }
         }
      }
      
      public function HasEqualProperties(param1:ObjectWithProperties) : Boolean
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc3_:Property = null;
         var _loc4_:Property = null;
         while(true)
         {
            if(_loc6_)
            {
               §§push(this.GetPropertyCount());
               if(!_loc6_)
               {
                  break;
               }
               if(§§pop() != param1.GetPropertyCount())
               {
                  if(!_loc5_)
                  {
                     return false;
                  }
               }
            }
            §§push(0);
            break;
         }
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc2_ >= this.GetPropertyCount())
            {
               return true;
            }
            _loc3_ = this.GetPropertyAt(_loc2_);
            _loc4_ = param1.GetProperty(_loc3_.GetName());
            §§push(_loc4_ == null);
            if(!_loc5_)
            {
               var _temp_3:* = §§pop();
               §§push(_temp_3);
               if(!_temp_3)
               {
                  while(true)
                  {
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        §§pop();
                        if(!_loc6_)
                        {
                           continue loop0;
                        }
                        §§push(_loc3_.GetStringValue() == _loc4_.GetStringValue());
                        if(_loc5_)
                        {
                           break;
                        }
                     }
                     §§push(!§§pop());
                     if(_loc6_)
                     {
                        break;
                     }
                     break loop0;
                  }
               }
            }
            if(§§pop())
            {
               if(_loc6_ || Boolean(_loc3_))
               {
                  return false;
               }
            }
            else
            {
               _loc2_++;
            }
         }
         return §§pop();
      }
      
      public function OnPropertyChanged(param1:String) : void
      {
      }
      
      public function GetStringPropertyValue(param1:String) : String
      {
         return (this.GetProperty(param1) as StringProperty).GetValue();
      }
      
      public function GetBoolPropertyValue(param1:String) : Boolean
      {
         return (this.GetProperty(param1) as BoolProperty).GetValue();
      }
      
      public function GetPointPropertyValue(param1:String) : Point
      {
         return (this.GetProperty(param1) as PointProperty).GetValue();
      }
      
      public function GetArrayPropertyValue(param1:String) : Array
      {
         return (this.GetProperty(param1) as ArrayProperty).GetValue();
      }
      
      public function GetIntPropertyValue(param1:String) : int
      {
         return (this.GetProperty(param1) as IntProperty).GetValue();
      }
      
      public function GetNumberPropertyValue(param1:String) : Number
      {
         return (this.GetProperty(param1) as NumberProperty).GetValue();
      }
      
      public function GetDictionaryPropertyValue(param1:String) : Dictionary
      {
         return (this.GetProperty(param1) as DictionaryProperty).GetValue();
      }
      
      public function GetObjectPropertyValue(param1:String) : Object
      {
         return (this.GetProperty(param1) as ObjectProperty).GetValue();
      }
      
      public function SetStringPropertyValue(param1:String, param2:String) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_ || Boolean(param1))
         {
            (this.GetProperty(param1) as StringProperty).SetValue(param2);
         }
      }
      
      public function SetBoolPropertyValue(param1:String, param2:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            (this.GetProperty(param1) as BoolProperty).SetValue(param2);
         }
      }
      
      public function SetPointPropertyValue(param1:String, param2:Point) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_)
         {
            (this.GetProperty(param1) as PointProperty).SetValue(param2);
         }
      }
      
      public function SetArrayPropertyValue(param1:String, param2:Array) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!(_loc4_ && Boolean(param1)))
         {
            (this.GetProperty(param1) as ArrayProperty).SetValue(param2);
         }
      }
      
      public function SetIntPropertyValue(param1:String, param2:int) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_)
         {
            (this.GetProperty(param1) as IntProperty).SetValue(param2);
         }
      }
      
      public function AddIntPropertyValue(param1:String, param2:int) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:IntProperty = this.GetProperty(param1) as IntProperty;
         if(_loc5_ || Boolean(_loc3_))
         {
            _loc3_.SetValue(_loc3_.GetValue() + param2);
         }
      }
      
      public function SetNumberPropertyValue(param1:String, param2:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_)
         {
            (this.GetProperty(param1) as NumberProperty).SetValue(param2);
         }
      }
      
      public function AddNumberPropertyValue(param1:String, param2:Number) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:NumberProperty = this.GetProperty(param1) as NumberProperty;
         if(!(_loc4_ && Boolean(param2)))
         {
            §§push(_loc3_);
            §§push(_loc3_.GetValue());
            if(!_loc4_)
            {
               §§push(§§pop() + param2);
            }
            §§pop().SetValue(§§pop());
         }
      }
      
      public function SetDictionaryPropertyValue(param1:String, param2:Dictionary) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_ || Boolean(param1))
         {
            (this.GetProperty(param1) as DictionaryProperty).SetValue(param2);
         }
      }
      
      public function SetObjectPropertyValue(param1:String, param2:Object) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            (this.GetProperty(param1) as ObjectProperty).SetValue(param2);
         }
      }
   }
}

