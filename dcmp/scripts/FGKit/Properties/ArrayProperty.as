package FGKit.Properties
{
   public class ArrayProperty extends Property
   {
      
      private var m_value:Array;
      
      public function ArrayProperty()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               this.m_value = [];
            }
         }
      }
      
      override public function GetStringValue() : String
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:Object = null;
         var _loc1_:* = "";
         var _loc3_:int = 0;
         loop0:
         for each(_loc2_ in this.m_value)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!_loc5_)
                  {
                     §§push(_loc1_);
                     if(_loc5_ && Boolean(_loc3_))
                     {
                        break;
                     }
                     if(§§pop() != "")
                     {
                        if(!(_loc5_ && Boolean(_loc2_)))
                        {
                           §§push(_loc1_);
                           if(!_loc6_)
                           {
                              break loop1;
                           }
                           _loc1_ = §§pop() + ",";
                           if(_loc5_ && Boolean(_loc2_))
                           {
                              continue loop0;
                           }
                        }
                     }
                  }
                  §§push(_loc1_);
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     break loop1;
                  }
                  break;
               }
               _loc1_ = §§pop();
               continue loop0;
            }
            §§push(§§pop() + this.ConvertToString(_loc2_));
            break loop2;
         }
         return _loc1_;
      }
      
      private function ValueEqualsTo(param1:Array) : Boolean
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!_loc4_)
         {
            if(this.m_value.length != param1.length)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§goto(addr0033);
               }
            }
            var _loc2_:int = 0;
            while(_loc2_ < param1.length)
            {
               §§push(this.Equals(param1[_loc2_],this.m_value[_loc2_]));
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     _loc2_++;
                     if(_loc4_)
                     {
                        break;
                     }
                     continue;
                  }
                  if(!_loc3_)
                  {
                     continue;
                  }
                  §§push(false);
                  if(!_loc4_)
                  {
                     return §§pop();
                  }
               }
               return §§pop();
            }
            §§goto(addr009b);
            §§push(true);
         }
         addr0033:
         return false;
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc3_:* = null;
         var _loc4_:Object = null;
         var _loc2_:Array = [];
         var _loc5_:int = 0;
         var _loc6_:* = param1.split(",");
         for each(_loc5_ in _loc6_)
         {
            while(true)
            {
               §§push(_loc5_);
               if(_loc7_)
               {
                  _loc3_ = §§pop();
                  if(_loc8_)
                  {
                     break;
                  }
                  §§push(_loc3_);
               }
               if(§§pop().length == 0)
               {
                  break;
               }
               _loc4_ = this.ConvertFromString(_loc3_);
               if(_loc4_ != null)
               {
                  if(!(_loc8_ && Boolean(_loc3_)))
                  {
                     _loc2_.push(_loc4_);
                  }
               }
               break;
            }
         }
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     §§push(this.ValueEqualsTo(_loc2_));
                     if(!_loc7_)
                     {
                        break;
                     }
                     if(§§pop())
                     {
                        break loop3;
                     }
                     if(!_loc7_)
                     {
                        break loop2;
                     }
                  }
                  this.m_value = _loc2_;
                  if(_loc7_)
                  {
                     break loop2;
                  }
                  break loop3;
               }
               return §§pop();
            }
            §§push(true);
            break loop4;
         }
         OnValueChanged();
         break loop3;
      }
      
      public function GetValue() : Array
      {
         return this.m_value;
      }
      
      public function GetValueAt(param1:int) : Object
      {
         return this.m_value[param1];
      }
      
      public function SetValue(param1:Array) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc3_)
            {
               if(this.ValueEqualsTo(param1))
               {
                  break;
               }
               if(_loc3_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            this.m_value = param1;
            if(_loc2_)
            {
               OnValueChanged();
            }
            break;
         }
      }
      
      public function SetValueAt(param1:int, param2:Object) : Boolean
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(!(_loc4_ && Boolean(param2)))
            {
               §§push(this.Equals(param2,this.m_value[param1]));
               if(!_loc4_)
               {
                  if(!§§pop())
                  {
                     if(!(_loc4_ && Boolean(this)))
                     {
                        this.m_value[param1] = param2;
                        if(_loc3_ || Boolean(param1))
                        {
                           OnValueChanged();
                           if(_loc3_)
                           {
                              addr0082:
                              §§push(true);
                              if(!_loc4_)
                              {
                                 §§goto(addr0089);
                              }
                              break;
                           }
                        }
                        addr008a:
                        §§push(false);
                        break;
                     }
                     §§goto(addr0082);
                  }
                  §§goto(addr008a);
               }
               addr0089:
               return §§pop();
            }
            §§goto(addr008a);
         }
         return §§pop();
      }
      
      public function InsertValueAt(param1:int, param2:Object) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_ || Boolean(param1))
         {
            this.m_value.splice(param1,0,param2);
            if(_loc4_)
            {
               OnValueChanged();
            }
         }
      }
      
      public function DeleteValueAt(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               this.m_value.splice(param1,1);
               if(_loc2_)
               {
                  break;
               }
            }
            OnValueChanged();
            break;
         }
      }
      
      protected function ConvertToString(param1:Object) : String
      {
         throw "Abstract function called";
      }
      
      protected function ConvertFromString(param1:String) : Object
      {
         throw "Abstract function called";
      }
      
      protected function Equals(param1:Object, param2:Object) : Boolean
      {
         throw "Abstract function called";
      }
   }
}

