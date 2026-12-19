package FGKit.Properties
{
   public class BoolProperty extends Property
   {
      
      private var m_value:Boolean;
      
      public function BoolProperty()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_)
            {
               super();
               if(_loc1_ && _loc1_)
               {
                  break;
               }
            }
            this.m_value = false;
            break;
         }
      }
      
      public static function Create(param1:String, param2:Boolean) : BoolProperty
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:BoolProperty = new BoolProperty();
         if(_loc5_)
         {
            _loc3_.SetName(param1);
            if(_loc5_ || param2)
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
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§push(param1);
                  if(_loc2_ && Boolean(param1))
                  {
                     break;
                  }
                  §§push(§§pop() == "true");
                  if(!_loc3_)
                  {
                     break loop0;
                  }
                  var _temp_4:* = §§pop();
                  §§push(_temp_4);
                  if(_temp_4)
                  {
                     break loop0;
                  }
                  if(!(_loc3_ || _loc3_))
                  {
                     break loop0;
                  }
                  §§pop();
               }
               §§push(param1);
               break;
            }
            return §§pop() == "false";
         }
         return §§pop();
      }
      
      override public function SetStringValue(param1:String) : Boolean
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
               §§push(param1);
               if(!_loc2_)
               {
                  if(§§pop() == "true")
                  {
                     if(_loc3_ || _loc2_)
                     {
                        §§push(this.m_value);
                        if(!(_loc2_ && _loc2_))
                        {
                           while(true)
                           {
                              if(!§§pop())
                              {
                                 if(_loc2_ && Boolean(this))
                                 {
                                    break;
                                 }
                                 this.m_value = true;
                                 OnValueChanged();
                              }
                              §§push(true);
                              if(_loc3_)
                              {
                                 return §§pop();
                              }
                              break loop1;
                           }
                           addr00ab:
                           §§push(true);
                           if(_loc3_)
                           {
                              return §§pop();
                           }
                           break loop0;
                        }
                        break;
                     }
                     this.m_value = false;
                     OnValueChanged();
                     addr0093:
                     §§goto(addr00ab);
                  }
                  else
                  {
                     §§push(param1);
                  }
               }
               if(§§pop() == "false")
               {
                  §§push(this.m_value);
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     break;
                  }
                  break loop0;
               }
               §§push(false);
               break loop0;
            }
            if(§§pop())
            {
               §§goto(addr0093);
            }
            §§goto(addr00ab);
         }
         return §§pop();
      }
      
      public function GetValue() : Boolean
      {
         return this.m_value;
      }
      
      public function SetValue(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && param1))
         {
            if(this.m_value != param1)
            {
               if(_loc2_ || param1)
               {
                  this.m_value = param1;
                  if(!(_loc3_ && Boolean(_loc3_)))
                  {
                     OnValueChanged();
                  }
               }
            }
         }
      }
   }
}

