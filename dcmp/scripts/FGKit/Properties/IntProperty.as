package FGKit.Properties
{
   public class IntProperty extends Property
   {
      
      private var m_value:int;
      
      public function IntProperty()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               this.m_value = 0;
            }
         }
      }
      
      public static function Create(param1:String, param2:int) : IntProperty
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:IntProperty = new IntProperty();
         if(!_loc4_)
         {
            _loc3_.SetName(param1);
            if(!(_loc4_ && Boolean(param2)))
            {
               _loc3_.SetValue(param2);
            }
         }
         return _loc3_;
      }
      
      override public function GetStringValue() : String
      {
         return this.m_value.toString();
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return !isNaN(new Number(param1));
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc3_:* = 0;
         var _loc2_:Number = new Number(param1);
         if(!isNaN(_loc2_))
         {
            while(true)
            {
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  §§push(int(_loc2_));
                  if(!(_loc4_ || Boolean(_loc3_)))
                  {
                     break;
                  }
                  _loc3_ = §§pop();
               }
               §§push(this.m_value);
               break;
            }
            if(§§pop() != _loc3_)
            {
               if(!_loc5_)
               {
                  this.m_value = _loc3_;
                  OnValueChanged();
               }
            }
            §§push(true);
            if(_loc4_)
            {
               return §§pop();
            }
         }
         else
         {
            return false;
         }
         return §§pop();
      }
      
      public function GetValue() : int
      {
         return this.m_value;
      }
      
      public function SetValue(param1:int) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(this))
         {
            if(this.m_value != param1)
            {
               while(true)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     this.m_value = param1;
                     if(!(_loc2_ || Boolean(param1)))
                     {
                        break;
                     }
                  }
                  OnValueChanged();
                  break;
               }
            }
         }
      }
   }
}

