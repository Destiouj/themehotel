package FGKit.Properties
{
   public class StringProperty extends Property
   {
      
      private var m_value:String;
      
      public function StringProperty()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               this.m_value = "";
            }
         }
      }
      
      public static function Create(param1:String, param2:String) : StringProperty
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc3_:StringProperty = new StringProperty();
         while(true)
         {
            if(!(_loc5_ && Boolean(param1)))
            {
               _loc3_.SetName(param1);
               if(!_loc4_)
               {
                  break;
               }
            }
            _loc3_.SetValue(param2);
            break;
         }
         return _loc3_;
      }
      
      override public function GetStringValue() : String
      {
         return this.m_value;
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return true;
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc3_)
         {
            if(this.m_value != param1)
            {
               while(true)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this.m_value = param1;
                     if(_loc2_ && Boolean(param1))
                     {
                        break;
                     }
                  }
                  OnValueChanged();
                  break;
               }
            }
         }
         return true;
      }
      
      public function GetValue() : String
      {
         return this.m_value;
      }
      
      public function SetValue(param1:String) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               if(this.m_value == param1)
               {
                  break;
               }
               if(_loc3_)
               {
                  this.m_value = param1;
                  if(!(_loc3_ || _loc2_))
                  {
                     break;
                  }
               }
            }
            OnValueChanged();
            break;
         }
      }
   }
}

