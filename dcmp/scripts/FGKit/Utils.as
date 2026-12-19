package FGKit
{
   import Box2D.Common.Math.b2XForm;
   import Box2D.Dynamics.b2Body;
   import FGKit.Graphics.BitmapAtlas;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.errors.IllegalOperationError;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.LocalConnection;
   import flash.system.Capabilities;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getQualifiedSuperclassName;
   import flash.xml.XMLDocument;
   
   public class Utils
   {
      
      private static var m_emptyBitmapData:BitmapData;
      
      private static var m_digitMultiplers:Array;
      
      private static var s_tempPoint:Point;
      
      private static var s_gvbMatrix:Matrix;
      
      public static var PhysicsScale:Number = 0.1;
      
      public static var ZeroPoint:Point;
      
      private static const monthNames:Array;
      
      private static const shortMonthNames:Array;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      while(true)
      {
         if(!_loc1_)
         {
            m_digitMultiplers = [1,10,100,1000,10000,100000,1000000];
            s_tempPoint = new Point();
            s_gvbMatrix = new Matrix();
            if(_loc2_)
            {
               PhysicsScale = 0.1;
               if(!(_loc2_ || _loc1_))
               {
                  break;
               }
            }
            ZeroPoint = new Point(0,0);
            monthNames = ["January","February","March","April","May","June","July","August","September","October","November","December"];
            if(!_loc2_)
            {
               break;
            }
         }
         shortMonthNames = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
         break;
      }
      
      public function Utils()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      public static function Clone(param1:Object) : Object
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            if(param1.clone != null)
            {
               if(!(_loc3_ && Boolean(Utils)))
               {
                  return param1.clone();
               }
            }
         }
         throw new IllegalOperationError();
      }
      
      public static function GetClass(param1:Object) : Class
      {
         return param1.constructor;
      }
      
      public static function GetSuperClass(param1:Class) : Class
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:String = getQualifiedSuperclassName(param1 as Object);
         if(_loc3_)
         {
            if(_loc2_ != null)
            {
               if(!_loc4_)
               {
                  return getDefinitionByName(_loc2_) as Class;
               }
            }
         }
         return null;
      }
      
      public static function Xor(param1:Boolean, param2:Boolean) : Boolean
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc4_)
                        {
                           §§push(param1);
                           if(!_loc3_)
                           {
                              var _temp_2:* = Boolean(§§pop());
                              §§push(_temp_2);
                              §§push(_temp_2);
                              if(_loc3_)
                              {
                                 break loop3;
                              }
                              if(§§pop())
                              {
                                 §§pop();
                                 if(!(_loc4_ || _loc3_))
                                 {
                                    break loop0;
                                 }
                                 §§push(param2);
                              }
                              §§push(!§§pop());
                              if(!(_loc4_ || _loc3_))
                              {
                                 break;
                              }
                           }
                           var _temp_5:* = §§pop();
                           §§push(_temp_5);
                           §§push(_temp_5);
                           if(_loc3_ && param1)
                           {
                              break loop3;
                           }
                           if(!§§pop())
                           {
                              break loop2;
                           }
                           if(!_loc4_)
                           {
                              break loop1;
                           }
                           §§pop();
                           if(!(_loc4_ || _loc3_))
                           {
                              break loop0;
                           }
                        }
                        §§push(param1);
                        break;
                     }
                     var _temp_8:* = §§pop();
                     §§push(_temp_8);
                     §§push(_temp_8);
                     break;
                  }
                  if(!§§pop())
                  {
                     §§pop();
                     break loop0;
                  }
                  break;
               }
               §§goto(addr009d);
            }
            §§push(Boolean(§§pop()));
            break loop2;
         }
         §§push(param2);
         if(_loc4_)
         {
            break loop1;
         }
         addr009d:
         return §§pop();
      }
      
      public static function StringToBoolean(param1:String) : Boolean
      {
         return param1 == "true";
      }
      
      public static function BooleanToSting(param1:Boolean) : String
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || Boolean(Utils))
            {
               if(!param1)
               {
                  §§push("false");
                  break;
               }
            }
            return "true";
         }
         return §§pop();
      }
      
      public static function StringToDictionary(param1:String) : Dictionary
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc3_:* = null;
         var _loc4_:Array = null;
         var _loc2_:Dictionary = new Dictionary();
         var _loc5_:int = 0;
         var _loc6_:* = param1.split(";");
         for each(_loc5_ in _loc6_)
         {
            §§push(_loc5_);
            if(_loc8_ || Boolean(_loc3_))
            {
               _loc3_ = §§pop();
               §§push(_loc3_);
            }
            _loc4_ = §§pop().split("=");
            if(_loc4_.length == 2)
            {
               if(!_loc7_)
               {
                  _loc2_[_loc4_[0]] = _loc4_[1];
               }
            }
         }
         return _loc2_;
      }
      
      public static function DictionaryToString(param1:Dictionary) : String
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc3_:* = null;
         var _loc2_:* = "";
         var _loc4_:* = 0;
         var _loc5_:* = param1;
         loop0:
         for(_loc4_ in _loc5_)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     §§push(_loc4_);
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        _loc3_ = §§pop();
                        while(true)
                        {
                           if(_loc6_ || Boolean(Utils))
                           {
                              §§push(_loc2_);
                              if(!_loc6_)
                              {
                                 break;
                              }
                              §§push("");
                              if(!(_loc6_ || Boolean(_loc3_)))
                              {
                                 break loop3;
                              }
                              if(§§pop() == §§pop())
                              {
                                 break loop2;
                              }
                              if(_loc7_ && Boolean(Utils))
                              {
                                 break loop2;
                              }
                           }
                           §§push(_loc2_);
                           if(!_loc7_)
                           {
                              break;
                           }
                           break loop1;
                        }
                     }
                     §§push(§§pop() + ";");
                     if(!_loc7_)
                     {
                        _loc2_ = §§pop();
                        if(_loc6_ || Boolean(_loc2_))
                        {
                           break loop2;
                        }
                        continue loop0;
                     }
                     §§goto(addr00d7);
                  }
                  §§goto(addr00d6);
               }
               §§push(_loc2_);
               if(!(_loc7_ && Boolean(param1)))
               {
                  §§push(_loc3_ + "=");
                  if(!(_loc7_ && Boolean(_loc2_)))
                  {
                     break loop3;
                  }
                  addr00d7:
                  addr00d6:
                  §§push(§§pop() + §§pop());
               }
               break;
            }
            _loc2_ = §§pop();
         }
         return _loc2_;
      }
      
      public static function StringToPoint(param1:String) : Point
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:Array = param1.split(" ");
         if(!_loc5_)
         {
            if(_loc2_.length != 2)
            {
               if(_loc6_)
               {
                  return null;
               }
            }
         }
         var _loc3_:Number = Number(_loc2_[0]);
         var _loc4_:Number = Number(_loc2_[1]);
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  if(!_loc5_)
                  {
                     loop3:
                     while(true)
                     {
                        loop4:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(isNaN(_loc3_));
                              if(_loc6_ || Boolean(Utils))
                              {
                                 var _temp_5:* = §§pop();
                                 §§push(_temp_5);
                                 §§push(_temp_5);
                                 if(_loc5_ && Boolean(_loc2_))
                                 {
                                    break;
                                 }
                                 if(§§pop())
                                 {
                                    §§pop();
                                    if(!(_loc6_ || Boolean(_loc3_)))
                                    {
                                       break loop0;
                                    }
                                    §§push(_loc2_[0] == "NaN");
                                    if(_loc6_ || Boolean(param1))
                                    {
                                       §§push(!§§pop());
                                    }
                                 }
                                 var _temp_9:* = §§pop();
                                 §§push(_temp_9);
                                 §§push(_temp_9);
                                 if(!_loc6_)
                                 {
                                    break;
                                 }
                                 if(§§pop())
                                 {
                                    break loop1;
                                 }
                                 if(!_loc6_)
                                 {
                                    break loop4;
                                 }
                                 §§pop();
                                 if(!_loc6_)
                                 {
                                    break loop3;
                                 }
                                 §§push(isNaN(_loc4_));
                              }
                              var _temp_10:* = §§pop();
                              §§push(_temp_10);
                              §§push(_temp_10);
                              break;
                           }
                           if(§§pop())
                           {
                              if(_loc6_)
                              {
                                 break;
                              }
                              break loop2;
                           }
                           break loop1;
                        }
                        §§pop();
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           break;
                        }
                        break loop0;
                     }
                  }
                  break loop3;
               }
               §§push(!§§pop());
               break;
            }
            if(§§pop())
            {
               if(!(_loc5_ && Boolean(Utils)))
               {
                  break;
               }
            }
            return new Point(_loc3_,_loc4_);
         }
         return null;
      }
      
      public static function RectToString(param1:Rectangle) : String
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            §§push(param1.left.toString() + " ");
            if(!(_loc3_ && Boolean(_loc3_)))
            {
               §§push(§§pop() + param1.top.toString());
               if(!_loc2_)
               {
                  break;
               }
            }
            while(true)
            {
               §§push(" ");
               if(!(_loc3_ && Boolean(_loc3_)))
               {
                  §§push(§§pop() + §§pop());
                  if(!(_loc3_ && _loc2_))
                  {
                     break loop0;
                  }
                  addr007e:
                  §§push(" ");
               }
               §§push(§§pop() + §§pop());
               if(_loc2_)
               {
                  §§push(§§pop() + param1.bottom.toString());
               }
               break;
            }
            §§goto(addr0090);
         }
         §§push(§§pop() + param1.right.toString());
         if(!_loc3_)
         {
            §§goto(addr007e);
         }
         addr0090:
         return §§pop();
      }
      
      public static function StringToRect(param1:String, param2:Rectangle) : Boolean
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc3_:Array = param1.split(" ");
         if(!(_loc9_ && Boolean(param1)))
         {
            if(_loc3_.length != 4)
            {
               if(_loc8_ || Boolean(param1))
               {
                  §§goto(addr0043);
               }
            }
            var _loc4_:Number = Number(_loc3_[0]);
            var _loc5_:Number = Number(_loc3_[1]);
            var _loc6_:Number = Number(_loc3_[2]);
            var _loc7_:Number = Number(_loc3_[3]);
            loop0:
            while(true)
            {
               if(_loc8_)
               {
                  var _temp_3:* = isNaN(_loc4_);
                  loop1:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_temp_3);
                        §§push(_temp_3);
                        if(_loc8_)
                        {
                           if(!§§pop())
                           {
                              if(_loc9_)
                              {
                                 break;
                              }
                              §§pop();
                              §§push(isNaN(_loc5_));
                           }
                           var _temp_7:* = §§pop();
                           §§push(_temp_7);
                           §§push(_temp_7);
                           if(!_loc8_)
                           {
                              break loop1;
                           }
                        }
                        if(!§§pop())
                        {
                           §§pop();
                           if(_loc9_)
                           {
                              break loop0;
                           }
                           §§push(isNaN(_loc6_));
                        }
                        var _temp_8:* = §§pop();
                        §§push(_temp_8);
                        §§push(_temp_8);
                        break loop1;
                     }
                     §§pop();
                     if(_loc8_ || Boolean(_loc3_))
                     {
                        §§goto(addr00d9);
                        §§push(isNaN(_loc7_));
                     }
                     §§goto(addr0101);
                  }
                  while(true)
                  {
                     if(!§§pop())
                     {
                        if(!_loc9_)
                        {
                           break loop2;
                        }
                        §§goto(addr00ec);
                     }
                     addr00d9:
                     if(!§§pop())
                     {
                        param2.left = _loc4_;
                        break;
                     }
                     §§push(false);
                     if(_loc9_ && Boolean(_loc3_))
                     {
                        §§goto(addr013c);
                     }
                     addr00ec:
                     return §§pop();
                  }
                  addr0101:
                  param2.top = _loc5_;
                  if(!(_loc8_ || Boolean(Utils)))
                  {
                     break;
                  }
                  param2.right = _loc6_;
                  if(_loc9_ && Boolean(Utils))
                  {
                     break;
                  }
               }
               param2.bottom = _loc7_;
               break;
            }
            addr013c:
            return §§pop();
         }
         addr0043:
         return false;
      }
      
      public static function PointToString(param1:Point) : String
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         §§push(param1.x + " ");
         if(_loc3_)
         {
            return §§pop() + param1.y;
         }
      }
      
      public static function PointArrayToString(param1:Array) : String
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc3_:Point = null;
         var _loc2_:* = "";
         loop0:
         for each(_loc3_ in param1)
         {
            if(_loc6_ || Boolean(_loc2_))
            {
               loop1:
               while(true)
               {
                  §§push(_loc2_);
                  if(!_loc7_)
                  {
                     while(true)
                     {
                        if(§§pop() != "")
                        {
                           if(!(_loc6_ || Boolean(_loc2_)))
                           {
                              continue loop0;
                           }
                           §§push(_loc2_);
                           if(_loc7_ && Boolean(_loc2_))
                           {
                              break;
                           }
                           _loc2_ = §§pop() + ",";
                           if(!(_loc6_ || Boolean(_loc3_)))
                           {
                              continue loop0;
                           }
                        }
                        §§push(_loc2_);
                        if(!_loc7_)
                        {
                           break;
                        }
                        break loop1;
                     }
                  }
                  §§push(§§pop() + PointToString(_loc3_));
                  break;
               }
               _loc2_ = §§pop();
            }
         }
         return _loc2_;
      }
      
      public static function NumberArrayToString(param1:Array) : String
      {
         return param1.join(",");
      }
      
      public static function StringArrayToString(param1:Array) : String
      {
         return param1.join(",");
      }
      
      public static function StringToPointArray(param1:String) : Array
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1.split(","))
         {
            if(!_loc7_)
            {
               _loc2_.push(Utils.StringToPoint(_loc3_));
            }
         }
         return _loc2_;
      }
      
      public static function StringToNumberArray(param1:String) : Array
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1.split(","))
         {
            if(!(_loc7_ && Boolean(Utils)))
            {
               _loc2_.push(new Number(_loc3_));
            }
         }
         return _loc2_;
      }
      
      public static function StringToStringArray(param1:String) : Array
      {
         return param1.split(",");
      }
      
      public static function Deg2Rad(param1:Number) : Number
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         §§push(param1);
         if(_loc3_ || _loc3_)
         {
            §§push(§§pop() * Math.PI);
            if(!_loc2_)
            {
               return §§pop() / 180;
            }
         }
      }
      
      public static function Rad2Deg(param1:Number) : Number
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(param1);
         if(!_loc3_)
         {
            §§push(§§pop() * 180);
            if(_loc2_ || Boolean(_loc3_))
            {
               return §§pop() / Math.PI;
            }
         }
      }
      
      public static function GetShortClassName(param1:Object) : String
      {
         var _loc2_:String = getQualifiedClassName(param1);
         return _loc2_.slice(_loc2_.lastIndexOf("::") + 2);
      }
      
      public static function ExtractFileName(param1:String) : String
      {
         var _loc2_:int = param1.replace(/\\/g,"/").lastIndexOf("/");
         return param1.substr(_loc2_ + 1);
      }
      
      public static function BuildTransformMatrix(param1:Point, param2:Number, param3:Point, param4:Matrix) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         param4.identity();
         loop0:
         while(true)
         {
            §§push(param3.x == 1);
            if(!(_loc6_ && Boolean(Utils)))
            {
               §§push(!§§pop());
               if(_loc6_ && Boolean(param1))
               {
                  break;
               }
            }
            var _temp_3:* = §§pop();
            §§push(_temp_3);
            if(!_temp_3)
            {
               while(true)
               {
                  if(!(_loc6_ && Boolean(param3)))
                  {
                     §§pop();
                     if(_loc6_)
                     {
                        break;
                     }
                     §§push(param3.y == 1);
                     if(_loc6_)
                     {
                        break loop0;
                     }
                  }
                  §§push(!§§pop());
                  break loop0;
               }
               §§goto(addr0075);
            }
            break;
         }
         if(§§pop())
         {
            addr0075:
            param4.scale(param3.x,param3.y);
            §§goto(addr0081);
         }
         addr0081:
         while(true)
         {
            if(param2 != 0)
            {
               if(_loc5_)
               {
                  param4.rotate(param2);
                  if(!(_loc5_ || Boolean(Utils)))
                  {
                     break;
                  }
               }
            }
            param4.translate(param1.x,param1.y);
            break;
         }
      }
      
      public static function MatrixTob2Matrix(param1:Matrix, param2:b2XForm) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(param2.position);
         if(!(_loc4_ && Boolean(param2)))
         {
            §§pop().x = param1.tx;
            §§push(param2.position);
         }
         §§pop().y = param1.ty;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  if(!(_loc4_ && Boolean(Utils)))
                  {
                     §§push(param2.R);
                     if(_loc4_)
                     {
                        break;
                     }
                     while(true)
                     {
                        §§push(§§pop().col1);
                        if(_loc3_ || Boolean(param1))
                        {
                           §§pop().x = param1.a;
                           if(_loc4_)
                           {
                              break loop0;
                           }
                           §§push(param2.R);
                           if(_loc4_ && _loc3_)
                           {
                              break;
                           }
                           §§push(§§pop().col1);
                        }
                        §§pop().y = param1.b;
                        if(_loc3_ || _loc3_)
                        {
                           §§push(param2.R);
                           if(_loc3_ || Boolean(Utils))
                           {
                              break;
                           }
                           break loop2;
                        }
                     }
                     §§push(§§pop().col2);
                     if(!_loc3_)
                     {
                        break loop1;
                     }
                     §§pop().x = param1.c;
                     if(!(_loc3_ || Boolean(Utils)))
                     {
                        break loop0;
                     }
                  }
                  §§push(param2.R);
                  break;
               }
               §§push(§§pop().col2);
               break;
            }
            §§pop().y = param1.d;
            break;
         }
      }
      
      public static function Dot(param1:Point, param2:Point) : Number
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         §§push(param1.x * param2.x);
         if(!_loc4_)
         {
            return §§pop() + param1.y * param2.y;
         }
      }
      
      public static function Project(param1:Point, param2:Point, param3:Point) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         while(true)
         {
            if(!(_loc6_ && Boolean(Utils)))
            {
               param3.x = param2.x;
               if(!(_loc5_ || Boolean(param1)))
               {
                  break;
               }
            }
            param3.y = param2.y;
            if(!(_loc6_ && Boolean(param2)))
            {
               break;
            }
            §§goto(addr005e);
         }
         param3.normalize(1);
         addr005e:
         §§push(Dot(param1,param3));
         if(!_loc6_)
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         if(_loc5_)
         {
            param3.normalize(_loc4_);
         }
      }
      
      public static function AdvanceNumber(param1:Number, param2:Number, param3:Number) : Number
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         loop0:
         while(true)
         {
            if(_loc4_ || Boolean(param2))
            {
               loop1:
               while(true)
               {
                  loop2:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(param2);
                        if(!(_loc5_ && Boolean(Utils)))
                        {
                           §§push(param1);
                           if(!(_loc5_ && Boolean(param3)))
                           {
                              §§push(param3);
                              if(!(_loc5_ && Boolean(Utils)))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc5_ && Boolean(param1))
                                 {
                                    break;
                                 }
                                 if(§§pop() > §§pop())
                                 {
                                    if(_loc4_ || Boolean(param2))
                                    {
                                       §§push(param1);
                                       if(_loc4_)
                                       {
                                          addr0085:
                                          §§push(param3);
                                          if(!_loc5_)
                                          {
                                             return §§pop() + §§pop();
                                          }
                                          break loop2;
                                       }
                                       break loop0;
                                    }
                                    break loop1;
                                 }
                                 §§push(param2);
                                 §§push(param1);
                                 if(_loc5_)
                                 {
                                    break loop2;
                                 }
                                 §§push(param3);
                              }
                              §§push(§§pop() - §§pop());
                              if(_loc4_ || Boolean(Utils))
                              {
                                 break loop2;
                              }
                              break;
                           }
                           break loop2;
                        }
                        §§goto(addr0085);
                     }
                     return §§pop() - §§pop();
                  }
                  if(§§pop() < §§pop())
                  {
                     if(_loc4_)
                     {
                        §§push(param1);
                        return param3;
                     }
                  }
                  break;
               }
            }
            break loop1;
         }
         return §§pop();
      }
      
      public static function AdvanceAngle(param1:Number, param2:Number, param3:Number) : Number
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(Utils);
         §§push(param2);
         if(_loc6_)
         {
            §§push(§§pop() - param1);
         }
         §§push(§§pop().NormalizeAngle(§§pop()));
         if(!_loc5_)
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         §§push(_loc4_);
         if(_loc6_ || Boolean(Utils))
         {
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  §§push(param3);
                  if(!_loc5_)
                  {
                     loop2:
                     while(true)
                     {
                        while(true)
                        {
                           if(§§pop() > §§pop())
                           {
                              if(!(_loc6_ || Boolean(Utils)))
                              {
                                 break;
                              }
                              §§push(param1);
                              if(!_loc6_)
                              {
                                 break loop1;
                              }
                              §§push(param3);
                              if(!_loc6_)
                              {
                                 break loop2;
                              }
                              §§push(§§pop() + §§pop());
                              if(!(_loc5_ && Boolean(Utils)))
                              {
                                 return §§pop();
                              }
                           }
                           else
                           {
                              §§push(_loc4_);
                           }
                           §§push(param3);
                           if(_loc6_ || Boolean(param2))
                           {
                              break loop2;
                           }
                        }
                        §§push(param2);
                        break loop0;
                     }
                     §§push(-§§pop());
                     if(_loc6_)
                     {
                        if(§§pop() >= §§pop())
                        {
                           break loop3;
                        }
                        if(_loc5_)
                        {
                           break loop3;
                        }
                        §§push(param1);
                        if(!_loc6_)
                        {
                           break loop0;
                        }
                        §§push(param3);
                     }
                  }
                  §§push(§§pop() - §§pop());
                  if(_loc6_ || Boolean(param2))
                  {
                     break;
                  }
                  break loop0;
               }
            }
            return §§pop();
         }
         return §§pop();
      }
      
      public static function AdvancePoint(param1:Point, param2:Point, param3:Number) : Boolean
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         if(_loc5_)
         {
            s_tempPoint.x = param2.x - param1.x;
            if(!_loc6_)
            {
               s_tempPoint.y = param2.y - param1.y;
            }
         }
         loop0:
         while(true)
         {
            while(true)
            {
               var _loc4_:Number = s_tempPoint.length;
               if(_loc4_ <= param3)
               {
                  if(!(_loc6_ && Boolean(param3)))
                  {
                     param1.x = param2.x;
                     if(_loc6_ && Boolean(Utils))
                     {
                        break loop0;
                     }
                     param1.y = param2.y;
                     if(!(_loc5_ || Boolean(Utils)))
                     {
                        break;
                     }
                     §§push(true);
                     if(_loc5_ || Boolean(param2))
                     {
                        return §§pop();
                     }
                     §§goto(addr00d5);
                  }
               }
               param1.x += s_tempPoint.x * param3 / _loc4_;
               if(_loc5_)
               {
                  break;
               }
               break loop0;
            }
            param1.y += s_tempPoint.y * param3 / _loc4_;
            break;
         }
         addr00d5:
         return false;
      }
      
      public static function ArrayRemove(param1:Array, param2:Object) : Boolean
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:int = param1.indexOf(param2);
         while(true)
         {
            if(!(_loc4_ && Boolean(_loc3_)))
            {
               if(_loc3_ >= 0)
               {
                  if(_loc5_)
                  {
                     param1.splice(_loc3_,1);
                     if(_loc4_)
                     {
                        addr006e:
                        §§push(false);
                        break;
                     }
                  }
                  §§push(true);
                  if(_loc5_ || Boolean(param1))
                  {
                     return §§pop();
                  }
                  break;
               }
            }
            §§goto(addr006e);
         }
         return §§pop();
      }
      
      public static function IsInt(param1:Number, param2:Number) : Boolean
      {
         return Math.abs(param1 - Math.round(param1)) < param2;
      }
      
      public static function UnionRects(param1:Rectangle, param2:Rectangle, param3:Rectangle) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         if(_loc4_)
         {
            param3.left = Math.min(param1.x,param2.x);
            if(!(_loc5_ && Boolean(param1)))
            {
               param3.top = Math.min(param1.y,param2.y);
               if(!(_loc5_ && Boolean(param2)))
               {
                  param3.right = Math.max(param1.right,param2.right);
                  if(!(_loc5_ && Boolean(param2)))
                  {
                     param3.bottom = Math.max(param1.bottom,param2.bottom);
                  }
               }
            }
         }
      }
      
      public static function Sqr(param1:Number) : Number
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(param1);
         if(!_loc3_)
         {
            return §§pop() * param1;
         }
      }
      
      public static function Cube(param1:Number) : Number
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(param1);
         if(!_loc3_)
         {
            while(true)
            {
               §§push(param1);
               if(_loc2_ || Boolean(Utils))
               {
                  §§push(§§pop() * §§pop());
                  if(_loc3_)
                  {
                     break;
                  }
                  §§push(param1);
               }
               return §§pop() * §§pop();
            }
         }
         return §§pop();
      }
      
      public static function Clamp(param1:Number, param2:Number, param3:Number) : Number
      {
         return Math.max(param2,Math.min(param1,param3));
      }
      
      public static function InterpolatePoint(param1:Point, param2:Point, param3:Number, param4:Point) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         while(true)
         {
            if(_loc6_ || Boolean(param2))
            {
               param4.x = param1.x * (1 - param3) + param2.x * param3;
               if(!(_loc6_ || Boolean(param2)))
               {
                  break;
               }
            }
            param4.y = param1.y * (1 - param3) + param2.y * param3;
            break;
         }
      }
      
      public static function NormalizeAngle(param1:Number) : Number
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop4:
            while(true)
            {
               loop5:
               while(true)
               {
                  §§push(param1);
                  if(_loc3_ || _loc2_)
                  {
                     if(§§pop() <= Math.PI)
                     {
                        if(_loc2_ && Boolean(param1))
                        {
                        }
                        while(true)
                        {
                           §§push(param1);
                           if(!_loc3_)
                           {
                              break loop4;
                           }
                           while(true)
                           {
                              §§push(-Math.PI);
                              addr00cf:
                              while(true)
                              {
                                 if(§§pop() >= §§pop())
                                 {
                                    break loop5;
                                 }
                                 §§push(param1);
                                 §§push(2);
                                 break loop0;
                              }
                           }
                           §§push(Number(§§pop()));
                           if(!_loc3_)
                           {
                              break loop4;
                           }
                           param1 = §§pop();
                           if(!(_loc3_ || _loc2_))
                           {
                              break loop5;
                           }
                        }
                        break;
                     }
                     §§push(param1);
                     if(!(_loc2_ && _loc3_))
                     {
                        §§push(2);
                        if(!(_loc3_ || _loc2_))
                        {
                           break loop0;
                        }
                        §§push(§§pop() * Math.PI);
                        if(!_loc2_)
                        {
                           §§push(§§pop() - §§pop());
                        }
                        else
                        {
                           addr0094:
                           §§push(§§pop() + §§pop());
                           if(!(_loc2_ && _loc2_))
                           {
                              §§goto(addr00a2);
                           }
                           §§goto(addr00c9);
                        }
                     }
                     param1 = §§pop();
                     if(!_loc3_)
                     {
                        break;
                     }
                     continue loop0;
                     §§goto(addr0094);
                  }
                  §§goto(addr00a8);
               }
               return param1;
            }
            return §§pop();
         }
         §§push(§§pop() * Math.PI);
         if(_loc3_ || _loc2_)
         {
            §§goto(addr0094);
         }
         §§goto(addr00cf);
      }
      
      public static function ExpandString(param1:Number, param2:int, param3:int) : String
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc4_:* = param1.toString();
         var _loc5_:* = _loc4_.indexOf(".");
         §§push(_loc5_);
         if(_loc8_)
         {
            while(true)
            {
               if(§§pop() == -1)
               {
                  if(!_loc7_)
                  {
                     §§push(_loc4_.length);
                     if(!_loc8_)
                     {
                        break;
                     }
                     _loc5_ = §§pop();
                  }
               }
               §§push(_loc5_);
               if(_loc8_ || Boolean(param3))
               {
                  §§push(int(§§pop()));
               }
               break;
            }
         }
         var _loc6_:* = §§pop();
         loop0:
         do
         {
            while(true)
            {
               if(_loc6_ >= param2)
               {
                  if(!_loc7_)
                  {
                     break loop0;
                  }
               }
               else
               {
                  §§push(" " + _loc4_);
                  if(!(_loc7_ && Boolean(param1)))
                  {
                     §§push(§§pop());
                     if(_loc7_)
                     {
                        break;
                     }
                     _loc4_ = §§pop();
                     if(!(_loc7_ && Boolean(param3)))
                     {
                        continue loop0;
                     }
                  }
                  else
                  {
                     §§goto(addr00c8);
                  }
               }
               §§goto(addr00fd);
            }
            _loc6_++;
         }
         while(_loc8_ || Boolean(param2));
         addr00b7:
         while(true)
         {
            §§push(_loc4_);
            if(!(_loc7_ && Boolean(param2)))
            {
               if(§§pop().length < param3)
               {
                  §§push(_loc4_);
                  if(_loc7_)
                  {
                     break loop3;
                  }
                  _loc4_ = §§pop() + " ";
                  if(!(_loc7_ && Boolean(param2)))
                  {
                     continue;
                  }
               }
               addr00fd:
               §§push(_loc4_);
            }
            break loop3;
         }
         §§goto(addr00b7);
      }
      
      public static function Round(param1:Number, param2:int) : Number
      {
         var _loc3_:Number = Number(m_digitMultiplers[param2]);
         return Math.round(param1 * _loc3_) / _loc3_;
      }
      
      public static function GetBlue(param1:int) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(param1);
         if(_loc2_)
         {
            return §§pop() & 0xFF;
         }
      }
      
      public static function GetGreen(param1:int) : int
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(param1);
               if(_loc3_ || Boolean(param1))
               {
                  §§push(8);
                  if(!(_loc3_ || _loc3_))
                  {
                     break;
                  }
                  §§push(§§pop() >> §§pop());
                  if(_loc2_ && Boolean(param1))
                  {
                     break loop0;
                  }
               }
               §§push(255);
               break;
            }
            return §§pop() & §§pop();
         }
         return §§pop();
      }
      
      public static function GetRed(param1:int) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(param1);
               if(_loc2_)
               {
                  §§push(16);
                  if(!_loc2_)
                  {
                     break;
                  }
                  §§push(§§pop() >> §§pop());
                  if(_loc3_)
                  {
                     break loop0;
                  }
               }
               §§push(255);
               break;
            }
            return §§pop() & §§pop();
         }
         return §§pop();
      }
      
      public static function GetAlpha(param1:int) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(param1);
               if(!(_loc3_ && _loc2_))
               {
                  §§push(24);
                  if(!(_loc2_ || Boolean(_loc3_)))
                  {
                     break;
                  }
                  §§push(§§pop() >> §§pop());
                  if(_loc3_)
                  {
                     break loop0;
                  }
               }
               §§push(255);
               break;
            }
            return §§pop() & §§pop();
         }
         return §§pop();
      }
      
      public static function GetRGB(param1:int) : int
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         §§push(param1);
         if(!_loc2_)
         {
            return §§pop() & 0xFFFFFF;
         }
      }
      
      public static function ReverseArray(param1:Array) : Array
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc2_:Array = [];
         var _loc3_:* = int(param1.length - 1);
         loop0:
         do
         {
            §§push(_loc3_);
            do
            {
               if(§§pop() < 0)
               {
                  break loop0;
               }
               _loc2_.push(param1[_loc3_]);
               if(_loc4_)
               {
                  break loop0;
               }
               §§push(_loc3_);
               if(_loc4_)
               {
                  break;
               }
               §§push(§§pop() - 1);
            }
            while(_loc4_);
            _loc3_ = §§pop();
         }
         while(_loc5_ || Boolean(_loc2_));
         return _loc2_;
      }
      
      public static function TransformAABB(param1:Rectangle, param2:Matrix, param3:Rectangle) : void
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc4_:Point = null;
         var _loc5_:Point = null;
         var _loc6_:Point = null;
         var _loc7_:Point = null;
         while(true)
         {
            §§push(param2.a == 1);
            if(!(_loc8_ && Boolean(Utils)))
            {
               var _temp_3:* = §§pop();
               §§push(_temp_3);
               §§push(_temp_3);
               if(!_loc8_)
               {
                  if(§§pop())
                  {
                     §§pop();
                     §§push(param2.b == 0);
                  }
                  var _temp_4:* = §§pop();
                  §§push(_temp_4);
                  §§push(_temp_4);
                  if(!_loc9_)
                  {
                     break;
                  }
               }
               if(§§pop())
               {
                  §§pop();
                  §§push(param2.c == 0);
               }
            }
            var _temp_5:* = §§pop();
            §§push(_temp_5);
            §§push(_temp_5);
            break;
         }
         loop1:
         while(true)
         {
            if(§§pop())
            {
               if(!_loc8_)
               {
                  §§pop();
                  if(!(_loc9_ || Boolean(param3)))
                  {
                     break;
                  }
                  §§push(param2.d == 1);
               }
            }
            if(§§pop())
            {
               while(true)
               {
                  if(!(_loc8_ && Boolean(Utils)))
                  {
                     param3.left = param1.left + param2.tx;
                     if(!_loc9_)
                     {
                        break;
                     }
                  }
                  param3.right = param1.right + param2.tx;
                  break loop1;
               }
               addr00dd:
            }
            else
            {
               _loc4_ = param2.transformPoint(param1.topLeft);
               _loc5_ = param2.transformPoint(new Point(param1.right,param1.top));
               _loc6_ = param2.transformPoint(new Point(param1.left,param1.bottom));
               _loc7_ = param2.transformPoint(param1.bottomRight);
               if(_loc9_)
               {
                  param3.left = Math.min(_loc4_.x,_loc5_.x,_loc6_.x,_loc7_.x);
                  while(true)
                  {
                     if(!(_loc8_ && Boolean(Utils)))
                     {
                        param3.right = Math.max(_loc4_.x,_loc5_.x,_loc6_.x,_loc7_.x);
                        if(_loc8_)
                        {
                           break;
                        }
                        param3.top = Math.min(_loc4_.y,_loc5_.y,_loc6_.y,_loc7_.y);
                        if(!_loc9_)
                        {
                           break;
                        }
                     }
                     param3.bottom = Math.max(_loc4_.y,_loc5_.y,_loc6_.y,_loc7_.y);
                     break;
                  }
               }
            }
            return;
         }
         param3.top = param1.top + param2.ty;
         param3.bottom = param1.bottom + param2.ty;
         §§goto(addr00dd);
      }
      
      public static function Random(param1:Number, param2:Number) : Number
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(Math.random() * (param2 - param1));
         if(_loc4_ || Boolean(param2))
         {
            return §§pop() + param1;
         }
      }
      
      public static function RandomInt(param1:int, param2:int) : int
      {
         return int(Math.random() * (param2 - param1 + 0.999)) + param1;
      }
      
      public static function Lerp(param1:Number, param2:Number, param3:Number) : Number
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         §§push(param1);
         if(!(_loc4_ && Boolean(param3)))
         {
            loop0:
            while(true)
            {
               while(true)
               {
                  §§push(param2);
                  if(!(_loc4_ && Boolean(Utils)))
                  {
                     §§push(param1);
                     if(!_loc5_)
                     {
                        break;
                     }
                     §§push(§§pop() - §§pop());
                     if(_loc4_ && Boolean(param2))
                     {
                        break loop0;
                     }
                  }
                  §§push(param3);
                  break;
               }
               return §§pop() * §§pop();
            }
         }
         return §§pop();
      }
      
      public static function DegToRad(param1:Number) : Number
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(param1);
         if(_loc2_ || Boolean(param1))
         {
            §§push(§§pop() * Math.PI);
            if(_loc2_ || Boolean(Utils))
            {
               return §§pop() / 180;
            }
         }
      }
      
      public static function Distance(param1:Point, param2:Point) : Number
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(param1.x - param2.x);
         if(!_loc5_)
         {
            §§push(Number(§§pop()));
         }
         var _loc3_:* = §§pop();
         §§push(param1.y - param2.y);
         if(!(_loc5_ && Boolean(param2)))
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         return Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_);
      }
      
      public static function DistanceSq(param1:Point, param2:Point) : Number
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         §§push(param1.x - param2.x);
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc3_:* = §§pop();
         §§push(param1.y - param2.y);
         if(_loc5_)
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(_loc3_);
               if(!(_loc6_ && Boolean(param2)))
               {
                  §§push(_loc3_);
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§push(§§pop() * §§pop());
                  if(!_loc5_)
                  {
                     break loop0;
                  }
               }
               §§push(_loc4_);
               if(!_loc6_)
               {
                  break;
               }
               addr007e:
               §§push(§§pop() + §§pop());
               break loop0;
            }
            §§goto(addr007e);
         }
         return §§pop();
      }
      
      public static function IsLocalRun() : Boolean
      {
         return new LocalConnection().domain == "localhost";
      }
      
      public static function CheckDomains(param1:Array) : Boolean
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc2_:* = new LocalConnection().domain;
         var _loc3_:* = _loc2_.lastIndexOf(".");
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(_loc5_ || Boolean(Utils))
               {
                  loop2:
                  while(true)
                  {
                     loop3:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc3_);
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              §§push(-1);
                              if(!(_loc5_ || Boolean(param1)))
                              {
                                 break;
                              }
                              if(§§pop() == §§pop())
                              {
                                 break loop0;
                              }
                              if(!_loc5_)
                              {
                                 break loop3;
                              }
                              §§push(_loc2_);
                              if(_loc4_)
                              {
                                 break loop1;
                              }
                              §§push(int(§§pop().lastIndexOf(".",_loc3_ - 1)));
                              if(!(_loc5_ || Boolean(Utils)))
                              {
                                 break loop2;
                              }
                           }
                           _loc3_ = §§pop();
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              break loop3;
                           }
                        }
                        §§goto(addr009e);
                     }
                     §§push(_loc3_);
                     break;
                  }
                  addr009e:
                  if(§§pop() == -1)
                  {
                     break loop0;
                  }
                  if(!(_loc5_ || Boolean(param1)))
                  {
                     break loop0;
                  }
               }
               §§push(_loc2_);
               if(!_loc4_)
               {
                  break;
               }
               addr00cd:
               _loc2_ = §§pop();
               break loop0;
            }
            §§goto(addr00cd);
         }
         §§push(param1.indexOf(_loc2_) == -1);
         if(_loc5_)
         {
            return !§§pop();
         }
      }
      
      public static function SecondsToTimeString(param1:int) : String
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         §§push(param1);
         if(_loc6_)
         {
            §§push(int(§§pop() / 60));
         }
         var _loc2_:* = §§pop();
         §§push(param1);
         if(_loc6_ || Boolean(_loc3_))
         {
            §§push(int(§§pop() % 60));
         }
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc6_)
               {
                  §§push(_loc3_);
                  if(_loc5_)
                  {
                     break;
                  }
                  if(§§pop() < 10)
                  {
                     §§push("0" + _loc3_.toString());
                     if(_loc6_)
                     {
                        break loop0;
                     }
                     §§goto(addr008b);
                  }
               }
               §§push(_loc3_);
               break;
            }
            §§push(§§pop().toString());
            if(_loc5_ && Boolean(Utils))
            {
            }
            break;
         }
         addr008b:
         var _loc4_:String = §§pop();
         §§push(_loc2_.toString() + ":");
         if(!_loc5_)
         {
            return §§pop() + _loc4_;
         }
      }
      
      public static function GetEngineVersion() : String
      {
         return "0.9";
      }
      
      public static function IsAir() : Boolean
      {
         return Capabilities.playerType == "Desktop";
      }
      
      public static function IsADL() : Boolean
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && Boolean(Utils)))
            {
               §§push(Capabilities.playerType == "Desktop");
               if(!_loc1_)
               {
                  var _temp_3:* = §§pop();
                  §§push(_temp_3);
                  if(!_temp_3)
                  {
                     break;
                  }
                  if(_loc1_)
                  {
                     break;
                  }
               }
               §§pop();
            }
            return Capabilities.isDebugger;
         }
         return §§pop();
      }
      
      public static function GetCatmullRomNumber(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Number
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         §§push(0.5);
         if(_loc7_)
         {
            §§push(2 * param2);
            if(!_loc6_)
            {
               loop0:
               while(true)
               {
                  loop1:
                  while(true)
                  {
                     loop2:
                     while(true)
                     {
                        §§push(param1);
                        if(_loc7_ || Boolean(param3))
                        {
                           §§push((-§§pop() + param3) * param5);
                           if(!(_loc7_ || Boolean(param2)))
                           {
                              break;
                           }
                           §§push(§§pop() + §§pop());
                           if(!(_loc7_ || Boolean(Utils)))
                           {
                              break loop1;
                           }
                           §§push(2 * param1);
                           if(!(_loc7_ || Boolean(param2)))
                           {
                              break loop0;
                           }
                        }
                        loop3:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(5);
                              if(!_loc6_)
                              {
                                 §§push(param2);
                                 if(!(_loc7_ || Boolean(param1)))
                                 {
                                    break;
                                 }
                                 §§push(§§pop() - §§pop() * §§pop());
                                 if(_loc6_ && Boolean(param2))
                                 {
                                    break loop2;
                                 }
                                 §§push(4);
                                 if(_loc6_)
                                 {
                                    break loop3;
                                 }
                              }
                              §§push(param3);
                              if(_loc7_ || Boolean(Utils))
                              {
                                 while(true)
                                 {
                                    §§push(§§pop() * §§pop());
                                    if(_loc7_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!_loc7_)
                                       {
                                          break;
                                       }
                                       §§push((§§pop() - param4) * param5);
                                       §§push(param5);
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(_loc7_ || Boolean(param1))
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(_loc6_)
                                       {
                                          break loop1;
                                       }
                                       §§push(param1);
                                    }
                                    §§push(-§§pop());
                                    break loop2;
                                 }
                                 §§goto(addr0113);
                              }
                              §§goto(addr010b);
                           }
                           addr00fa:
                           while(true)
                           {
                              §§push(§§pop() * §§pop());
                              if(_loc7_)
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc7_)
                                 {
                                    §§push(3);
                                    break loop3;
                                 }
                                 §§goto(addr014f);
                              }
                              §§goto(addr0115);
                           }
                           §§goto(addr014b);
                        }
                        addr010b:
                        while(true)
                        {
                           §§push(§§pop() * param3);
                           if(!_loc6_)
                           {
                              addr0113:
                              addr0115:
                              §§push(§§pop() - §§pop() + param4);
                              if(_loc7_ || Boolean(Utils))
                              {
                                 §§push(§§pop() * param5);
                                 if(_loc6_ && Boolean(param3))
                                 {
                                    break loop0;
                                 }
                              }
                              §§push(param5);
                              if(_loc6_)
                              {
                                 break;
                              }
                           }
                           addr014b:
                           §§push(§§pop() * §§pop());
                           break loop0;
                        }
                        §§goto(addr014e);
                     }
                     §§push(3);
                     if(_loc6_ && Boolean(param1))
                     {
                        break loop3;
                     }
                     §§push(param2);
                     if(_loc7_)
                     {
                        §§goto(addr00fa);
                     }
                     §§goto(addr010b);
                  }
               }
               addr014e:
               addr014f:
               return §§pop() + §§pop() * param5;
            }
            break loop1;
         }
      }
      
      public static function GetCatmullRomNumberSlide(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Number
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         §§push(0.5);
         if(_loc6_ || Boolean(param3))
         {
            §§push(param1);
            if(_loc6_)
            {
               loop0:
               while(true)
               {
                  loop1:
                  while(true)
                  {
                     loop2:
                     while(true)
                     {
                        loop4:
                        while(true)
                        {
                           loop5:
                           while(true)
                           {
                              loop6:
                              while(true)
                              {
                                 loop7:
                                 while(true)
                                 {
                                    loop8:
                                    while(true)
                                    {
                                       while(true)
                                       {
                                          §§push(-§§pop());
                                          if(!(_loc7_ && Boolean(Utils)))
                                          {
                                             §§push(param3);
                                             if(!_loc6_)
                                             {
                                                break;
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(!_loc7_)
                                             {
                                                §§push(2);
                                                if(!_loc6_)
                                                {
                                                   break loop8;
                                                }
                                                var _temp_10:* = §§pop();
                                                while(true)
                                                {
                                                   §§push(_temp_10);
                                                   §§push(_temp_10 * param1);
                                                   if(_loc6_ || Boolean(param1))
                                                   {
                                                      §§push(5);
                                                      if(!(_loc6_ || Boolean(param2)))
                                                      {
                                                         break loop7;
                                                      }
                                                      §§push(param2);
                                                      if(_loc7_ && Boolean(Utils))
                                                      {
                                                         break loop6;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      if(!(_loc6_ || Boolean(Utils)))
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§pop() - §§pop());
                                                      §§push(4);
                                                      if(_loc7_ && Boolean(Utils))
                                                      {
                                                         break loop7;
                                                      }
                                                      §§push(param3);
                                                      if(_loc7_ && Boolean(param2))
                                                      {
                                                         break loop6;
                                                      }
                                                      §§push(§§pop() * §§pop());
                                                      if(_loc7_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§pop() + §§pop());
                                                   }
                                                   §§push(param4);
                                                   if(_loc6_ || Boolean(param2))
                                                   {
                                                      break;
                                                   }
                                                   break loop5;
                                                }
                                                §§push(§§pop() * (§§pop() - §§pop()));
                                                if(!_loc6_)
                                                {
                                                   break loop4;
                                                }
                                                §§push(param5);
                                                if(!(_loc6_ || Boolean(param1)))
                                                {
                                                   break loop2;
                                                }
                                                §§push(§§pop() * §§pop());
                                                if(!(_loc6_ || Boolean(param3)))
                                                {
                                                   break loop1;
                                                }
                                                §§push(§§pop() + §§pop());
                                                if(_loc7_)
                                                {
                                                   break loop0;
                                                }
                                             }
                                          }
                                          §§push(3);
                                          break loop8;
                                       }
                                       §§goto(addr0191);
                                    }
                                    §§push(-param1);
                                    if(!(_loc7_ && Boolean(Utils)))
                                    {
                                       §§push(3);
                                       if(!_loc6_)
                                       {
                                          break;
                                       }
                                       §§push(param2);
                                       if(_loc6_)
                                       {
                                          break loop6;
                                       }
                                       §§goto(addr0144);
                                    }
                                    §§goto(addr0157);
                                 }
                                 §§goto(addr0143);
                              }
                              §§push(§§pop() * §§pop());
                              if(_loc6_ || Boolean(Utils))
                              {
                                 break;
                              }
                              §§goto(addr0156);
                           }
                           addr0157:
                           §§push(§§pop() + §§pop());
                           if(!(_loc7_ && Boolean(Utils)))
                           {
                              addr0156:
                              addr0143:
                              addr0144:
                              §§push(3 * param3);
                              if(_loc6_ || Boolean(Utils))
                              {
                                 §§push(§§pop() - §§pop());
                                 §§push(param4);
                              }
                              §§push(§§pop() + §§pop());
                           }
                           §§push(§§pop() * §§pop());
                           if(_loc6_ || Boolean(param1))
                           {
                              break loop1;
                           }
                           break;
                        }
                        §§goto(addr0194);
                     }
                     §§push(§§pop() * §§pop());
                     if(_loc7_ && Boolean(param2))
                     {
                        break loop4;
                     }
                     addr0191:
                     §§goto(addr0193);
                     §§push(param5);
                  }
                  while(true)
                  {
                     §§push(param5);
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        break loop2;
                     }
                     addr0193:
                     §§push(§§pop() * §§pop());
                     break;
                  }
                  addr0194:
                  return §§pop() + §§pop();
               }
            }
            break loop0;
         }
         return §§pop();
      }
      
      public static function GetCatmullRomPoint(param1:Point, param2:Point, param3:Point, param4:Point, param5:Number, param6:Point) : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc7_ && Boolean(Utils)))
            {
               param6.x = GetCatmullRomNumber(param1.x,param2.x,param3.x,param4.x,param5);
               if(_loc7_)
               {
                  break;
               }
            }
            param6.y = GetCatmullRomNumber(param1.y,param2.y,param3.y,param4.y,param5);
            break;
         }
      }
      
      public static function GetCatmullRomPointSlide(param1:Point, param2:Point, param3:Point, param4:Point, param5:Number, param6:Point) : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         while(true)
         {
            if(!(_loc8_ && Boolean(param1)))
            {
               param6.x = GetCatmullRomNumberSlide(param1.x,param2.x,param3.x,param4.x,param5);
               if(_loc8_)
               {
                  break;
               }
            }
            param6.y = GetCatmullRomNumberSlide(param1.y,param2.y,param3.y,param4.y,param5);
            if(!(_loc8_ && Boolean(param3)))
            {
               break;
            }
            §§goto(addr008e);
         }
         param6.normalize(1);
         addr008e:
      }
      
      public static function NormalizePointIndex(param1:int, param2:int, param3:Boolean) : int
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  loop3:
                  while(true)
                  {
                     loop4:
                     while(true)
                     {
                        §§push(param1);
                        if(_loc5_)
                        {
                           loop5:
                           while(true)
                           {
                              loop6:
                              while(true)
                              {
                                 while(true)
                                 {
                                    §§push(0);
                                    if(!(_loc4_ && Boolean(param1)))
                                    {
                                       if(§§pop() >= §§pop())
                                       {
                                          break;
                                       }
                                       §§push(param3);
                                       if(_loc4_ && Boolean(param1))
                                       {
                                          break loop6;
                                       }
                                       if(!§§pop())
                                       {
                                          §§push(0);
                                          break loop5;
                                       }
                                       §§push(param1);
                                       if(!(_loc5_ || Boolean(param1)))
                                       {
                                          break loop4;
                                       }
                                       §§push(param2);
                                       if(!_loc5_)
                                       {
                                          break loop2;
                                       }
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(!_loc4_)
                                    {
                                       §§push(int(§§pop()));
                                       if(_loc4_ && Boolean(param1))
                                       {
                                       }
                                       break loop5;
                                    }
                                    break loop3;
                                 }
                                 §§goto(addr0082);
                              }
                              if(§§pop())
                              {
                                 §§push(param1);
                              }
                              else
                              {
                                 §§goto(addr00b9);
                                 §§push(param2);
                              }
                           }
                           param1 = int(§§pop());
                           addr0082:
                           §§push(param1);
                           if(!(_loc4_ && Boolean(Utils)))
                           {
                              §§push(param2);
                              if(_loc5_ || Boolean(Utils))
                              {
                                 if(§§pop() > §§pop() - 1)
                                 {
                                    §§push(param3);
                                    break loop6;
                                 }
                                 break loop1;
                              }
                              break loop2;
                           }
                           addr00b9:
                           §§push(§§pop() - 1);
                           break loop0;
                        }
                        §§push(param2);
                        break loop2;
                     }
                     §§goto(addr00c9);
                  }
                  §§push(int(§§pop()));
                  break loop4;
               }
               §§push(§§pop() - §§pop());
               if(_loc5_)
               {
                  break loop3;
               }
               break loop0;
            }
            §§goto(addr00e7);
         }
         §§push(int(§§pop()));
         if(_loc5_ || Boolean(param2))
         {
            addr00c9:
            §§push(int(§§pop()));
            if(_loc5_ || Boolean(param1))
            {
               param1 = §§pop();
               break loop1;
            }
         }
         addr00e7:
         return §§pop();
      }
      
      public static function GetCatmullRomPointInArray(param1:Array, param2:int, param3:Number, param4:Point, param5:Boolean) : void
      {
         var _loc6_:Point = param1[NormalizePointIndex(param2 - 1,param1.length,param5)];
         var _loc7_:Point = param1[NormalizePointIndex(param2,param1.length,param5)];
         var _loc8_:Point = param1[NormalizePointIndex(param2 + 1,param1.length,param5)];
         var _loc9_:Point = param1[NormalizePointIndex(param2 + 1,param1.length,param5)];
         return GetCatmullRomPoint(_loc6_,_loc7_,_loc8_,_loc9_,param3,param4);
      }
      
      public static function FormatString(param1:String, ... rest) : String
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:int = 0;
         loop0:
         while(_loc3_ < rest.length)
         {
            while(true)
            {
               §§push(param1);
               if(_loc5_ || Boolean(_loc3_))
               {
                  §§push("{" + _loc3_);
                  if(_loc5_)
                  {
                     §§push(§§pop() + "}");
                  }
                  §§push(§§pop().replace(§§pop(),rest[_loc3_]));
                  if(!_loc5_)
                  {
                     break;
                  }
               }
               param1 = §§pop();
               if(_loc4_)
               {
                  break loop0;
               }
               _loc3_++;
               if(_loc4_)
               {
                  break loop0;
               }
               continue loop0;
            }
            return §§pop();
         }
         §§goto(addr007b);
         §§push(param1);
      }
      
      public static function ProjectPointToLine(param1:Point, param2:Point, param3:Point) : Point
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc4_:Point = new Point(param3.x - param2.x,param3.y - param2.y);
         var _loc5_:int = _loc4_.length;
         if(_loc9_ || Boolean(param2))
         {
            _loc4_.normalize(1);
         }
         var _loc6_:Point = new Point(param1.x - param2.x,param1.y - param2.y);
         §§push(Dot(_loc4_,_loc6_));
         if(!_loc8_)
         {
            §§push(Number(§§pop()));
         }
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  var _loc7_:* = §§pop();
                  §§push(_loc7_);
                  if(_loc9_ || Boolean(param2))
                  {
                     §§push(0);
                     if(!_loc9_)
                     {
                        break;
                     }
                     §§push(§§pop() < §§pop());
                     if(_loc9_)
                     {
                        var _temp_7:* = §§pop();
                        §§push(_temp_7);
                        if(_temp_7)
                        {
                           break loop1;
                        }
                        if(!(_loc9_ || Boolean(Utils)))
                        {
                           break loop1;
                        }
                     }
                     §§pop();
                     if(!(_loc9_ || Boolean(param1)))
                     {
                        break loop0;
                     }
                     §§push(_loc7_);
                  }
                  §§push(_loc5_);
                  break;
               }
               §§push(§§pop() > §§pop());
               break;
            }
            if(§§pop())
            {
               return null;
            }
            _loc4_.x *= _loc7_;
            break;
         }
         _loc4_.y *= _loc7_;
         while(true)
         {
            if(!_loc8_)
            {
               _loc4_.x += param2.x;
               if(_loc8_ && Boolean(param3))
               {
                  break;
               }
            }
            _loc4_.y += param2.y;
            break;
         }
         return _loc4_;
      }
      
      public static function FindNearestLineSegment(param1:Array, param2:Point, param3:Number, param4:Boolean) : int
      {
         var _temp_1:* = true;
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = _temp_1;
         var _loc9_:Point = null;
         var _loc10_:Point = null;
         var _loc11_:Point = null;
         var _loc12_:* = NaN;
         var _loc5_:* = -1;
         var _loc6_:* = Number.MAX_VALUE;
         while(true)
         {
            if(_loc14_)
            {
               if(!param4)
               {
                  §§push(param1);
                  break;
               }
            }
            §§push(param1);
            if(_loc13_)
            {
               break;
            }
            §§push(int(§§pop().length));
            if(_loc13_ && Boolean(param3))
            {
            }
            var _loc7_:int = §§pop();
            var _loc8_:int = 0;
            loop0:
            while(true)
            {
               §§push(_loc8_);
               if(_loc13_ && Boolean(param2))
               {
                  break;
               }
               if(§§pop() >= _loc7_)
               {
                  while(true)
                  {
                     if(_loc14_)
                     {
                        if(_loc6_ >= param3)
                        {
                           §§push(-1);
                           break;
                        }
                     }
                     §§push(_loc5_);
                     if(_loc14_)
                     {
                        break loop0;
                     }
                     break;
                  }
                  §§goto(addr01c8);
               }
               _loc9_ = param1[_loc8_];
               while(true)
               {
                  if(_loc14_)
                  {
                     if(_loc8_ != param1.length - 1)
                     {
                        §§push(param1);
                        break;
                     }
                  }
                  §§push(param1);
                  if(!(_loc14_ || Boolean(param3)))
                  {
                     break;
                  }
                  §§push(0);
                  _loc10_ = _loc14_ || Boolean(param3) ? §§pop()[§§pop()] : §§pop()[§§pop() + 1];
                  _loc11_ = ProjectPointToLine(param2,_loc9_,_loc10_);
                  if(_loc11_ != null)
                  {
                     loop4:
                     while(true)
                     {
                        if(!(_loc13_ && Boolean(param1)))
                        {
                           §§push(new Point(param2.x - _loc11_.x,param2.y - _loc11_.y).length);
                           if(_loc14_ || Boolean(Utils))
                           {
                              var _temp_9:* = §§pop();
                              while(true)
                              {
                                 §§push(_temp_9);
                                 §§push(_temp_9);
                                 if(!(_loc13_ && Boolean(param3)))
                                 {
                                    _loc12_ = §§pop();
                                    if(!_loc14_)
                                    {
                                       break;
                                    }
                                    §§push(_loc6_);
                                 }
                                 if(§§pop() >= §§pop())
                                 {
                                    break loop4;
                                 }
                                 if(_loc13_ && Boolean(param3))
                                 {
                                    continue loop0;
                                 }
                                 §§push(_loc12_);
                                 if(_loc14_ || Boolean(param3))
                                 {
                                    break;
                                 }
                              }
                           }
                           _loc6_ = §§pop();
                           if(!(_loc14_ || Boolean(param1)))
                           {
                              break;
                           }
                        }
                        §§push(_loc8_);
                        if(!_loc13_)
                        {
                           §§push(int(§§pop()));
                        }
                        _loc5_ = §§pop();
                        if(_loc14_)
                        {
                           break;
                        }
                        continue loop0;
                     }
                  }
                  _loc8_++;
                  continue loop0;
               }
               §§goto(addr00b6);
            }
            §§push(int(§§pop()));
            if(_loc13_ && Boolean(param3))
            {
            }
            addr01c8:
            return §§pop();
         }
         §§push(int(§§pop().length - 1));
         if(!_loc13_)
         {
            §§goto(addr0064);
         }
         §§goto(addr0065);
      }
      
      public static function FindNearestPoint(param1:Array, param2:Point, param3:Number) : int
      {
         §§push(false);
         var _loc11_:Boolean = true;
         var _loc12_:* = §§pop();
         var _loc7_:Point = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:* = NaN;
         var _loc4_:* = -1;
         var _loc5_:Number = Number.MAX_VALUE;
         var _loc6_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc6_);
            if(_loc12_)
            {
               break;
            }
            if(§§pop() >= param1.length)
            {
               while(true)
               {
                  if(_loc11_ || Boolean(param1))
                  {
                     §§push(_loc5_);
                     §§push(param3);
                     if(_loc11_ || Boolean(param3))
                     {
                        §§push(§§pop() * param3);
                     }
                     if(§§pop() >= §§pop())
                     {
                        §§push(-1);
                        break;
                     }
                  }
                  §§push(_loc4_);
                  if(_loc11_ || Boolean(Utils))
                  {
                     break loop0;
                  }
                  break;
               }
               §§goto(addr0122);
            }
            _loc7_ = param1[_loc6_];
            if(_loc11_ || Boolean(param2))
            {
               _loc8_ = param2.x - _loc7_.x;
               if(!_loc11_)
               {
                  continue;
               }
            }
            _loc9_ = param2.y - _loc7_.y;
            while(true)
            {
               §§push(_loc8_);
               §§push(_loc8_);
               if(_loc11_ || Boolean(param3))
               {
                  §§push(§§pop() * §§pop());
                  §§push(_loc9_);
                  if(_loc12_ && Boolean(Utils))
                  {
                     break;
                  }
               }
               §§push(§§pop() * _loc9_);
               if(!_loc11_)
               {
                  break;
               }
               var _temp_7:* = §§pop() + §§pop();
               §§push(_temp_7);
               §§push(_temp_7);
               if(_loc11_)
               {
                  break;
               }
               if(§§pop() < §§pop())
               {
                  _loc5_ = _loc10_;
                  §§push(_loc6_);
                  if(_loc11_)
                  {
                     §§push(int(§§pop()));
                  }
                  _loc4_ = §§pop();
               }
               continue loop0;
            }
            _loc10_ = §§pop();
            §§goto(addr00b0);
            _loc6_++;
         }
         §§push(int(§§pop()));
         if(_loc12_)
         {
         }
         addr0122:
         return §§pop();
      }
      
      public static function CloneArray(param1:Array) : Array
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc3_:Object = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1)
         {
            if(!_loc7_)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public static function CloneArrayDeep(param1:Array) : Array
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc3_:Object = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1)
         {
            if(!(_loc7_ && Boolean(param1)))
            {
               _loc2_.push(Clone(_loc3_));
            }
         }
         return _loc2_;
      }
      
      public static function GetContourPointNormal(param1:Array, param2:int) : Point
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc8_)
               {
                  §§push(param2);
                  if(_loc8_ && Boolean(param1))
                  {
                     break loop0;
                  }
                  if(§§pop() <= 0)
                  {
                     §§push(param1.length - 1);
                     break;
                  }
               }
               §§push(param2);
               if(_loc9_)
               {
                  §§push(§§pop() - 1);
                  if(!(_loc8_ && Boolean(param2)))
                  {
                     §§push(int(§§pop()));
                     if(_loc8_)
                     {
                     }
                     break loop0;
                  }
                  break;
               }
               break loop0;
            }
            §§push(int(§§pop()));
            if(_loc9_)
            {
               break;
            }
            §§goto(addr005f);
         }
         addr005f:
         var _loc3_:int = §§pop();
         loop2:
         while(true)
         {
            while(true)
            {
               if(_loc9_ || Boolean(_loc3_))
               {
                  §§push(param2);
                  if(_loc8_)
                  {
                     break;
                  }
                  if(§§pop() >= param1.length - 1)
                  {
                     §§push(0);
                     if(!_loc8_)
                     {
                        break loop2;
                     }
                     break;
                  }
               }
               §§push(param2);
               if(!_loc8_)
               {
                  §§push(int(§§pop() + 1));
                  if(_loc9_ || Boolean(param2))
                  {
                     break loop2;
                  }
                  break;
               }
               break loop2;
            }
            var _loc4_:* = §§pop();
            var _loc5_:Point = new Point(param1[param2].y - param1[_loc3_].y,param1[_loc3_].x - param1[param2].x);
            var _loc6_:Point = new Point(param1[_loc4_].y - param1[param2].y,param1[param2].x - param1[_loc4_].x);
            if(_loc9_)
            {
               _loc5_.normalize(1);
               if(_loc9_ || Boolean(param2))
               {
                  _loc6_.normalize(1);
               }
            }
            var _loc7_:Point = _loc5_.add(_loc6_);
            _loc7_.normalize(1);
            return _loc7_;
         }
         §§push(int(§§pop()));
         break loop3;
      }
      
      public static function IsContourClockwise(param1:Array) : Boolean
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc4_:* = 0;
         var _loc2_:* = 0;
         var _loc3_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc3_);
            while(true)
            {
               §§push(param1);
               while(true)
               {
                  if(§§pop() >= §§pop().length)
                  {
                     break loop0;
                  }
                  §§push(_loc3_);
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§push(param1);
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop() < §§pop().length - 1);
                     if(_loc6_ && Boolean(_loc2_))
                     {
                        §§goto(addr014e);
                     }
                     continue loop3;
                  }
               }
            }
            _loc4_ = §§pop();
            if(_loc6_)
            {
               continue;
            }
            §§push(_loc2_);
            if(!_loc6_)
            {
               while(true)
               {
                  §§push(param1[_loc4_].x - param1[_loc3_].x);
                  if(!_loc6_)
                  {
                     §§push(§§pop() * (param1[_loc3_].y + param1[_loc4_].y));
                     if(_loc6_ && Boolean(_loc3_))
                     {
                        break;
                     }
                  }
                  §§push(§§pop() / 2);
                  break;
               }
               §§push(§§pop() + §§pop());
               if(!(_loc6_ && Boolean(_loc2_)))
               {
                  break loop3;
               }
               _loc2_ = §§pop();
               if(_loc6_ && Boolean(_loc2_))
               {
                  break;
               }
               _loc3_++;
               if(!(_loc5_ || Boolean(Utils)))
               {
                  break;
               }
               continue;
            }
            addr014e:
            return §§pop();
            §§push(§§pop() < 0);
         }
         §§goto(addr014b);
         §§push(_loc2_);
      }
      
      public static function GetSegmentAndContourIntersectionPoint(param1:Array, param2:Point, param3:Point) : Point
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc5_:* = 0;
         var _loc6_:Point = null;
         var _loc4_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc4_);
            loop1:
            while(true)
            {
               §§push(param1);
               while(true)
               {
                  if(§§pop() >= §§pop().length)
                  {
                     break loop0;
                  }
                  §§push(_loc4_);
                  if(_loc7_ && Boolean(param1))
                  {
                     break;
                  }
                  §§push(param1);
                  if(!_loc7_)
                  {
                     if(§§pop() < §§pop().length - 1)
                     {
                        if(_loc7_ && Boolean(Utils))
                        {
                           break loop0;
                        }
                        §§push(_loc4_);
                        if(!(_loc7_ && Boolean(param1)))
                        {
                           break;
                        }
                     }
                     else
                     {
                        §§push(0);
                        if(!(_loc7_ && Boolean(param2)))
                        {
                           addr008f:
                           §§push(int(§§pop()));
                           if(_loc8_ || Boolean(param1))
                           {
                              break loop1;
                           }
                        }
                     }
                     continue loop1;
                  }
               }
               §§push(int(§§pop() + 1));
               if(_loc7_)
               {
                  break;
               }
               §§goto(addr008f);
            }
            _loc5_ = §§pop();
            if(_loc7_ && Boolean(param3))
            {
               break;
            }
            _loc6_ = GetSegmentsIntersectionPoint(param1[_loc4_],param1[_loc5_],param2,param3);
            if(_loc6_ != null)
            {
               if(!(_loc7_ && Boolean(param3)))
               {
                  return _loc6_;
               }
            }
            _loc4_++;
         }
         return null;
      }
      
      public static function GetSegmentsIntersectionPoint(param1:Point, param2:Point, param3:Point, param4:Point) : Point
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         loop0:
         while(true)
         {
            §§push(param1.x - param2.x);
            if(_loc8_ || Boolean(Utils))
            {
               while(true)
               {
                  §§push(param4.y - param3.y);
                  if(_loc8_ || Boolean(Utils))
                  {
                     §§push(§§pop() * §§pop());
                     if(!_loc8_)
                     {
                        break;
                     }
                     §§push(param1.y - param2.y);
                     if(_loc9_ && Boolean(param2))
                     {
                        break loop0;
                     }
                     §§push(§§pop() * (param4.x - param3.x));
                     if(_loc9_)
                     {
                        break loop0;
                     }
                  }
                  §§push(§§pop() - §§pop());
                  if(_loc8_ || Boolean(param3))
                  {
                     §§push(Number(§§pop()));
                  }
                  break;
               }
            }
            var _temp_5:* = §§pop();
            §§push(_temp_5);
            §§push(_temp_5);
            break;
         }
         var _loc5_:* = §§pop();
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               while(true)
               {
                  if(_loc8_ || Boolean(param1))
                  {
                     if(§§pop() == 0)
                     {
                        if(!(_loc9_ && Boolean(Utils)))
                        {
                           return null;
                        }
                     }
                     §§push(param1.x - param3.x);
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§push(param4.y - param3.y);
                        if(!(_loc8_ || Boolean(Utils)))
                        {
                           break;
                        }
                        §§push(§§pop() * §§pop());
                        if(!(_loc8_ || Boolean(param3)))
                        {
                           break loop2;
                        }
                        §§push(param1.y - param3.y);
                        if(_loc9_)
                        {
                           break loop3;
                        }
                        §§push(§§pop() * (param4.x - param3.x));
                        if(!(_loc8_ || Boolean(param1)))
                        {
                           break loop3;
                        }
                        §§push(§§pop() - §§pop());
                        if(!_loc8_)
                        {
                           break loop2;
                        }
                     }
                  }
                  §§push(_loc5_);
                  if(_loc8_)
                  {
                     break loop3;
                  }
                  break;
               }
               §§goto(addr011f);
            }
            §§push(§§pop() / §§pop());
            if(_loc8_ || Boolean(Utils))
            {
               §§push(Number(§§pop()));
            }
            break;
         }
         var _temp_7:* = §§pop();
         addr011f:
         while(true)
         {
            var _loc6_:* = §§pop();
            §§push(_loc6_);
            if(!(_loc9_ && Boolean(param2)))
            {
               loop5:
               while(true)
               {
                  while(true)
                  {
                     §§push(0);
                     if(_loc8_)
                     {
                        §§push(§§pop() < §§pop());
                        if(!(_loc8_ || Boolean(param3)))
                        {
                           break;
                        }
                        var _temp_13:* = §§pop();
                        §§push(_temp_13);
                        if(_temp_13)
                        {
                           break;
                        }
                        if(_loc9_)
                        {
                           break;
                        }
                        §§pop();
                        if(!(_loc8_ || Boolean(param2)))
                        {
                           break loop5;
                        }
                        §§push(_loc6_);
                        §§push(1);
                     }
                     §§push(§§pop() > §§pop());
                     break;
                  }
                  if(§§pop())
                  {
                     if(_loc8_)
                     {
                        return null;
                     }
                  }
                  break;
               }
               §§push(param1.x - param2.x);
               §§push(param1.y - param3.y);
               if(_loc8_ || Boolean(param2))
               {
                  §§push(§§pop() * §§pop());
                  §§push(param1.y - param2.y);
                  if(!(_loc8_ || Boolean(param1)))
                  {
                     break;
                  }
                  §§push(§§pop() * (param1.x - param3.x));
                  if(!(_loc8_ || Boolean(param3)))
                  {
                     break;
                  }
               }
            }
            §§push(_loc5_);
            if(!_loc9_)
            {
               §§push(§§pop() / §§pop());
               if(_loc8_ || Boolean(param1))
               {
                  §§push(Number(§§pop()));
               }
               var _temp_16:* = §§pop();
               §§push(_temp_16);
               §§push(_temp_16);
            }
            break;
         }
         var _loc7_:* = §§pop();
         loop7:
         while(true)
         {
            loop8:
            while(true)
            {
               while(true)
               {
                  if(!(_loc9_ && Boolean(param1)))
                  {
                     §§push(0);
                     if(!(_loc8_ || Boolean(Utils)))
                     {
                        break;
                     }
                     §§push(§§pop() < §§pop());
                     if(_loc9_)
                     {
                        break loop8;
                     }
                     var _temp_20:* = §§pop();
                     §§push(_temp_20);
                     if(_temp_20)
                     {
                        break loop8;
                     }
                     if(_loc9_)
                     {
                        break loop8;
                     }
                     §§pop();
                     if(_loc9_ && Boolean(param2))
                     {
                        break loop7;
                     }
                     §§push(_loc7_);
                  }
                  §§push(1);
                  break;
               }
               §§push(§§pop() > §§pop());
               break;
            }
            if(§§pop())
            {
               if(_loc8_ || Boolean(param3))
               {
                  return null;
               }
            }
            break;
         }
         return new Point(param1.x + _loc6_ * (param2.x - param1.x),param1.y + _loc6_ * (param2.y - param1.y));
      }
      
      public static function GetSpaces(param1:int) : String
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc2_:String = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1)
         {
            §§push(_loc2_);
            if(!(_loc5_ || Boolean(param1)))
            {
               return §§pop();
            }
            _loc2_ = §§pop() + "\t";
            if(!_loc4_)
            {
               _loc3_++;
               if(_loc4_)
               {
                  break;
               }
            }
         }
         §§goto(addr0061);
         §§push(_loc2_);
      }
      
      private static function _FormatXml(param1:XML, param2:int) : String
      {
         §§push(false);
         var _loc10_:Boolean = true;
         var _loc11_:* = §§pop();
         var _loc5_:XML = null;
         var _loc6_:Object = null;
         var _loc7_:XML = null;
         var _loc3_:* = "";
         if(!(_loc11_ && Boolean(_loc3_)))
         {
            §§push(_loc3_);
            if(!(_loc11_ && Boolean(_loc3_)))
            {
               §§push(GetSpaces(param2) + "<");
               if(!(_loc11_ && Boolean(Utils)))
               {
                  §§push(§§pop() + param1.name());
               }
               §§push(§§pop() + §§pop());
            }
            _loc3_ = §§pop();
         }
         var _loc4_:Array = [];
         var _loc8_:* = 0;
         var _loc9_:* = param1.attributes();
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc9_,_loc8_));
            if(!(_loc10_ || Boolean(Utils)))
            {
               break;
            }
            if(§§pop())
            {
               _loc5_ = §§nextvalue(_loc8_,_loc9_);
               if(!_loc11_)
               {
                  _loc4_.push({
                     "name":_loc5_.name(),
                     "value":_loc5_.toXMLString()
                  });
               }
               continue;
            }
            loop3:
            while(true)
            {
               if(!_loc11_)
               {
                  loop4:
                  while(true)
                  {
                     loop5:
                     while(true)
                     {
                        loop8:
                        while(true)
                        {
                           loop9:
                           while(true)
                           {
                              if(!_loc11_)
                              {
                                 while(true)
                                 {
                                    loop11:
                                    while(true)
                                    {
                                       if(_loc10_ || Boolean(param2))
                                       {
                                          _loc4_.sortOn("name");
                                          if(!(_loc11_ && Boolean(param2)))
                                          {
                                             loop12:
                                             while(true)
                                             {
                                                §§push(0);
                                                if(_loc10_ || Boolean(Utils))
                                                {
                                                   _loc8_ = §§pop();
                                                   if(!_loc10_)
                                                   {
                                                      break;
                                                   }
                                                   _loc9_ = _loc4_;
                                                   while(true)
                                                   {
                                                      §§push(§§hasnext(_loc9_,_loc8_));
                                                      if(!(_loc11_ && Boolean(_loc3_)))
                                                      {
                                                         break loop0;
                                                      }
                                                      addr0242:
                                                      if(!§§pop())
                                                      {
                                                         break loop3;
                                                      }
                                                      addr0186:
                                                      addr0186:
                                                      addr023f:
                                                      _loc7_ = §§nextvalue(_loc8_,_loc9_);
                                                      if(_loc10_ || Boolean(param2))
                                                      {
                                                         §§push(_loc3_);
                                                         if(!(_loc11_ && Boolean(param2)))
                                                         {
                                                            §§push(§§pop() + _FormatXml(_loc7_,param2 + 1));
                                                         }
                                                         _loc3_ = §§pop();
                                                      }
                                                      while(true)
                                                      {
                                                         §§goto(addr0242);
                                                      }
                                                      if(!(_loc10_ || Boolean(_loc3_)))
                                                      {
                                                         break loop12;
                                                      }
                                                      while(true)
                                                      {
                                                         if(_loc10_)
                                                         {
                                                            if(param1.children().length() != 0)
                                                            {
                                                               §§push(_loc3_ + ">\n");
                                                               if(_loc10_ || Boolean(Utils))
                                                               {
                                                                  break;
                                                               }
                                                               break loop9;
                                                            }
                                                         }
                                                         §§push(_loc3_ + " />\n");
                                                         if(!_loc10_)
                                                         {
                                                            break;
                                                         }
                                                         _loc3_ = §§pop();
                                                         if(_loc10_ || Boolean(param1))
                                                         {
                                                            break loop11;
                                                         }
                                                         addr01e9:
                                                         §§push(0);
                                                      }
                                                      _loc3_ = §§pop();
                                                      if(_loc11_)
                                                      {
                                                         break loop8;
                                                      }
                                                      §§goto(addr01e9);
                                                   }
                                                   if(_loc11_ && Boolean(Utils))
                                                   {
                                                      break loop3;
                                                   }
                                                   §§goto(addr0186);
                                                }
                                                _loc8_ = §§pop();
                                                if(!(_loc10_ || Boolean(param2)))
                                                {
                                                   break;
                                                }
                                                _loc9_ = param1.children();
                                                §§goto(addr023f);
                                             }
                                             addr0248:
                                             §§push(_loc3_);
                                             if(!_loc11_)
                                             {
                                                break loop5;
                                             }
                                             break loop4;
                                          }
                                       }
                                       break;
                                    }
                                    §§push(_loc3_);
                                    if(!_loc11_)
                                    {
                                       break;
                                    }
                                    break loop5;
                                 }
                                 return §§pop();
                              }
                              §§goto(addr0248);
                           }
                           §§goto(addr02ad);
                        }
                        §§goto(addr026d);
                     }
                     §§push(§§pop() + param1.text());
                     if(_loc10_)
                     {
                        break;
                     }
                     §§goto(addr02b0);
                  }
                  _loc3_ = §§pop();
                  while(true)
                  {
                     if(_loc10_ || Boolean(param2))
                     {
                        addr026d:
                        §§push(_loc3_);
                        if(_loc11_)
                        {
                           break;
                        }
                        while(true)
                        {
                           §§push(GetSpaces(param2) + "</");
                           if(_loc10_ || Boolean(Utils))
                           {
                              §§push(§§pop() + param1.name());
                              if(!_loc10_)
                              {
                                 break;
                              }
                           }
                           §§push(§§pop() + ">\n");
                           break;
                        }
                        _loc3_ = §§pop() + §§pop();
                     }
                     §§push(_loc3_);
                     break;
                  }
                  addr02b0:
                  return §§pop();
               }
               §§goto(addr0186);
            }
            §§goto(addr0248);
         }
         if(§§pop())
         {
            _loc6_ = §§nextvalue(_loc8_,_loc9_);
            if(_loc10_)
            {
               §§push(_loc3_);
               if(!_loc11_)
               {
                  §§push(" " + _loc6_.name);
                  if(!_loc11_)
                  {
                     §§push(§§pop() + "=\"");
                     if(_loc10_)
                     {
                        while(true)
                        {
                           while(true)
                           {
                              addr0160:
                              addr0162:
                              §§push(§§pop() + _loc6_.value);
                              if(_loc10_)
                              {
                                 addr014f:
                                 §§push(§§pop() + "\"");
                              }
                              _loc3_ = §§pop() + §§pop();
                              §§goto(addr0163);
                           }
                           §§goto(addr0242);
                        }
                        §§goto(addr0178);
                     }
                     §§goto(addr014f);
                  }
                  §§goto(addr0160);
               }
               §§goto(addr0162);
            }
            §§goto(addr0163);
         }
         break loop14;
      }
      
      public static function FormatXml(param1:XMLDocument) : String
      {
         var _loc2_:XML = new XML(param1);
         return _FormatXml(_loc2_,0);
      }
      
      public static function Concat(param1:Matrix, param2:Matrix) : Matrix
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:Matrix = param1.clone();
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            _loc3_.concat(param2);
         }
         return _loc3_;
      }
      
      public static function GetEmptyBitmapData() : BitmapData
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && _loc2_))
            {
               if(m_emptyBitmapData != null)
               {
                  break;
               }
               if(_loc1_ && _loc2_)
               {
                  break;
               }
            }
            m_emptyBitmapData = new BitmapData(1,1,true,0);
            break;
         }
         return m_emptyBitmapData;
      }
      
      public static function RenderMCToAtlas(param1:DisplayObject, param2:Point, param3:Point, param4:BitmapAtlas) : Object
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc5_:BitmapData = RenderMCToBitmapDataSimple(param1,param2,param3);
         if(_loc5_ == null)
         {
            if(!_loc9_)
            {
               return param4.GetEmptyBitmap();
            }
         }
         while(true)
         {
            var _loc6_:Rectangle = _loc5_.getColorBoundsRect(4278190080,0,false);
            §§push(_loc6_.width == 0);
            if(!(_loc9_ && Boolean(param2)))
            {
               var _temp_4:* = §§pop();
               §§push(_temp_4);
               if(_temp_4)
               {
                  break;
               }
               if(_loc9_)
               {
                  break;
               }
            }
            §§pop();
            §§push(_loc6_.height == 0);
            break;
         }
         if(§§pop())
         {
            param2.x = 0;
            param2.y = 0;
            return param4.GetEmptyBitmap();
         }
         param2.x -= _loc6_.x;
         if(_loc8_ || Boolean(param2))
         {
            param2.y -= _loc6_.y;
         }
         var _loc7_:Object = param4.AllocateBitmap(_loc6_.width,_loc6_.height);
         (_loc7_.bitmap as BitmapData).copyPixels(_loc5_,_loc6_,_loc7_.rect.topLeft);
         if(_loc8_ || Boolean(Utils))
         {
            _loc5_.dispose();
         }
         return _loc7_;
      }
      
      public static function RenderMCToBitmapData(param1:DisplayObject, param2:Point, param3:Point) : BitmapData
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc6_:BitmapData = null;
         var _loc4_:BitmapData = RenderMCToBitmapDataSimple(param1,param2,param3);
         if(_loc4_ == null)
         {
            if(!_loc8_)
            {
               return GetEmptyBitmapData();
            }
         }
         var _loc5_:Rectangle = _loc4_.getColorBoundsRect(4278190080,0,false);
         §§push(_loc5_.width == 0);
         if(_loc7_)
         {
            var _temp_3:* = §§pop();
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  §§push(_temp_3);
                  §§push(_temp_3);
                  if(!(_loc8_ && Boolean(param3)))
                  {
                     while(true)
                     {
                        if(!§§pop())
                        {
                           if(_loc7_ || Boolean(param3))
                           {
                              §§pop();
                              if(_loc8_)
                              {
                                 break loop1;
                              }
                              §§push(_loc5_.height == 0);
                              if(_loc8_)
                              {
                                 break;
                              }
                           }
                        }
                        if(§§pop())
                        {
                           param2.x = 0;
                           if(!_loc8_)
                           {
                              param2.y = 0;
                              return GetEmptyBitmapData();
                           }
                        }
                        §§push(_loc5_.width < _loc4_.width);
                        if(_loc7_)
                        {
                           break;
                        }
                        break loop0;
                     }
                     var _temp_6:* = §§pop();
                  }
                  if(!§§pop())
                  {
                     if(!(_loc8_ && Boolean(Utils)))
                     {
                        break loop0;
                     }
                  }
               }
            }
            §§pop();
            break loop1;
         }
         if(§§pop())
         {
            _loc6_ = new BitmapData(_loc5_.width,_loc5_.height,true,0);
            _loc6_.copyPixels(_loc4_,_loc5_,new Point(0,0));
            while(true)
            {
               if(!_loc8_)
               {
                  param2.x -= _loc5_.x;
                  if(_loc8_)
                  {
                     break;
                  }
                  param2.y -= _loc5_.y;
                  if(!_loc7_)
                  {
                     break;
                  }
               }
               _loc4_.dispose();
               if(_loc7_ || Boolean(Utils))
               {
                  break;
               }
            }
            return _loc6_;
         }
         return _loc4_;
      }
      
      public static function RenderMCToBitmapDataSimple(param1:DisplayObject, param2:Point, param3:Point) : BitmapData
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc4_:Rectangle = param1.getBounds(null);
         while(true)
         {
            if(param3 != null)
            {
               if(param3.x > 0)
               {
                  _loc4_.width *= param3.x;
                  _loc4_.x *= param3.x;
               }
               else
               {
                  _loc4_.x = (_loc4_.x + _loc4_.width) * param3.x;
                  _loc4_.width *= -param3.x;
               }
               _loc4_.height *= param3.y;
               _loc4_.y *= param3.y;
               s_gvbMatrix.a = param3.x;
               s_gvbMatrix.d = param3.y;
               if(_loc8_ || Boolean(param2))
               {
                  break;
               }
            }
            else
            {
               s_gvbMatrix.a = 1;
            }
            s_gvbMatrix.d = 1;
            break;
         }
         s_gvbMatrix.tx = -Math.floor(_loc4_.left);
         if(!(_loc9_ && Boolean(param1)))
         {
            s_gvbMatrix.ty = -Math.floor(_loc4_.top);
         }
         var _loc5_:int = Math.ceil(_loc4_.right) + s_gvbMatrix.tx;
         var _loc6_:int = Math.ceil(_loc4_.bottom) + s_gvbMatrix.ty;
         if(_loc8_)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc5_);
                     if(!_loc9_)
                     {
                        §§push(0);
                        if(_loc9_)
                        {
                           break;
                        }
                        §§push(§§pop() == §§pop());
                        if(!(_loc9_ && Boolean(param2)))
                        {
                           var _temp_8:* = §§pop();
                           §§push(_temp_8);
                           if(_temp_8)
                           {
                              break loop2;
                           }
                           if(!(_loc8_ || Boolean(param1)))
                           {
                              break loop2;
                           }
                        }
                        §§pop();
                        if(!(_loc8_ || Boolean(param3)))
                        {
                           break loop1;
                        }
                        §§push(_loc6_);
                     }
                     §§push(0);
                     break;
                  }
                  §§push(§§pop() == §§pop());
                  break;
               }
               if(§§pop())
               {
                  if(_loc8_ || Boolean(param2))
                  {
                     break;
                  }
               }
               §§goto(addr01a0);
            }
            param2.x = 0;
            if(_loc8_ || Boolean(param2))
            {
               param2.y = 0;
               if(!(_loc8_ || Boolean(Utils)))
               {
                  addr01a0:
                  var _loc7_:BitmapData = new BitmapData(_loc5_,_loc6_,true,0);
                  _loc7_.draw(param1,s_gvbMatrix,null,null,null,true);
                  if(!_loc9_)
                  {
                     param2.x = s_gvbMatrix.tx;
                     if(_loc8_)
                     {
                        param2.y = s_gvbMatrix.ty;
                     }
                  }
                  return _loc7_;
               }
            }
         }
         return null;
      }
      
      public static function BuildParabola(param1:Point, param2:Point, param3:Point) : Array
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         if(_loc10_)
         {
            if(param2.x == param1.x)
            {
               if(!_loc9_)
               {
                  return null;
               }
            }
         }
         §§push(param3.y - (param3.x * (param2.y - param1.y) + param2.x * param1.y - param1.x * param2.y) / (param2.x - param1.x));
         if(!_loc9_)
         {
            §§push(Number(§§pop()));
         }
         var _loc4_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               §§push(param3.x * (param3.x - param1.x - param2.x));
               if(_loc10_)
               {
                  §§push(param1.x * param2.x);
                  if(!(_loc10_ || Boolean(Utils)))
                  {
                     break;
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc9_ && Boolean(Utils))
                  {
                     break loop0;
                  }
               }
               §§push(Number(§§pop()));
               break loop0;
            }
            var _loc5_:* = §§pop();
            if(_loc10_ || Boolean(param2))
            {
               if(§§pop() == 0)
               {
                  if(!_loc9_)
                  {
                     return null;
                  }
               }
               §§push(_loc4_);
               if(_loc10_ || Boolean(param2))
               {
                  §§push(§§pop() / _loc5_);
                  if(!_loc9_)
                  {
                     §§push(Number(§§pop()));
                  }
               }
            }
            var _loc6_:* = §§pop();
            loop2:
            while(true)
            {
               §§push(param2.y - param1.y);
               if(_loc10_)
               {
                  while(true)
                  {
                     §§push(param2.x - param1.x);
                     if(_loc10_)
                     {
                        §§push(§§pop() / §§pop());
                        if(!(_loc10_ || Boolean(param1)))
                        {
                           break loop2;
                        }
                        §§push(_loc6_);
                        if(_loc9_ && Boolean(param3))
                        {
                           break;
                        }
                     }
                     §§push(§§pop() * (param1.x + param2.x));
                     break;
                  }
                  §§push(§§pop() - §§pop());
                  if(_loc9_)
                  {
                     break;
                  }
               }
               §§push(Number(§§pop()));
               break;
            }
            var _loc7_:* = §§pop();
            loop4:
            while(true)
            {
               loop5:
               while(true)
               {
                  while(true)
                  {
                     §§push(param2.x * param1.y);
                     if(_loc10_ || Boolean(param1))
                     {
                        §§push(param1.x * param2.y);
                        if(_loc9_)
                        {
                           break;
                        }
                        §§push(§§pop() - §§pop());
                        if(!_loc10_)
                        {
                           break loop4;
                        }
                        §§push(param2.x - param1.x);
                        if(!_loc10_)
                        {
                           break loop5;
                        }
                        §§push(§§pop() / §§pop());
                        if(_loc9_ && Boolean(Utils))
                        {
                           break loop4;
                        }
                     }
                     §§push(_loc6_);
                     if(_loc10_)
                     {
                        §§push(§§pop() * param1.x);
                        if(_loc10_ || Boolean(param3))
                        {
                           break loop5;
                        }
                        break;
                     }
                     break loop5;
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc10_)
                  {
                     break loop4;
                  }
                  §§goto(addr01a2);
               }
               §§push(§§pop() * param2.x);
               break loop6;
            }
            addr01a2:
            var _loc8_:Number = §§pop();
            return [_loc6_,_loc7_,_loc8_];
         }
         var _temp_2:* = §§pop();
         §§push(_temp_2);
         §§push(_temp_2);
         break loop1;
      }
      
      public static function GetPolygonBounds(param1:Array, param2:Rectangle) : void
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc3_:Point = null;
         while(true)
         {
            if(!_loc6_)
            {
               if(param1.length <= 0)
               {
                  param2.x = 0;
                  if(!_loc6_)
                  {
                     param2.y = 0;
                     if(!_loc7_)
                     {
                        break;
                     }
                     param2.width = 0;
                     if(!(_loc7_ || Boolean(param2)))
                     {
                        break;
                     }
                  }
                  param2.height = 0;
                  break;
               }
               while(true)
               {
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     param2.x = param1[0].x;
                     if(!(_loc7_ || Boolean(Utils)))
                     {
                        break;
                     }
                     param2.y = param1[0].y;
                     if(_loc7_ || Boolean(param1))
                     {
                        param2.width = 0;
                        if(_loc6_)
                        {
                           break;
                        }
                     }
                  }
                  param2.height = 0;
                  break;
               }
            }
            for each(_loc3_ in param1)
            {
               if(!_loc6_)
               {
                  param2.x = Math.min(param2.x,_loc3_.x);
                  if(_loc6_)
                  {
                     continue;
                  }
                  param2.y = Math.min(param2.y,_loc3_.y);
                  if(!(_loc7_ || Boolean(param1)))
                  {
                     continue;
                  }
                  param2.right = Math.max(param2.right,_loc3_.x);
                  if(!_loc7_)
                  {
                     continue;
                  }
               }
               param2.bottom = Math.max(param2.bottom,_loc3_.y);
            }
            if(_loc6_)
            {
            }
            break;
         }
      }
      
      public static function Getb2BodyTransform(param1:b2Body) : Matrix
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Matrix = new Matrix();
         if(_loc4_ || Boolean(Utils))
         {
            _loc2_.rotate(param1.GetAngle());
            if(!(_loc3_ && Boolean(Utils)))
            {
               _loc2_.translate(param1.GetPosition().x / Utils.PhysicsScale,param1.GetPosition().y / Utils.PhysicsScale);
            }
         }
         return _loc2_;
      }
      
      public static function RotateVector(param1:Point, param2:Number, param3:Point) : void
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc4_:Number = Math.sin(param2);
         var _loc5_:Number = Math.cos(param2);
         while(true)
         {
            if(!(_loc6_ && Boolean(Utils)))
            {
               param3.x = param1.x * _loc5_ - param1.y * _loc4_;
               if(_loc6_ && Boolean(Utils))
               {
                  break;
               }
            }
            param3.y = param1.x * _loc4_ + param1.y * _loc5_;
            break;
         }
      }
      
      public static function ReverseString(param1:String) : String
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc2_:* = "";
         var _loc3_:* = int(param1.length - 1);
         loop0:
         while(true)
         {
            §§push(_loc3_);
            loop1:
            while(true)
            {
               if(§§pop() < 0)
               {
                  break loop0;
               }
               addr0096:
               while(true)
               {
                  §§push(_loc2_);
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop() + param1.charAt(_loc3_));
                     if(_loc4_ && Boolean(_loc2_))
                     {
                        break;
                     }
                  }
                  _loc2_ = §§pop();
                  if(!_loc4_)
                  {
                     §§push(_loc3_);
                     if(!(_loc4_ && Boolean(Utils)))
                     {
                        §§push(§§pop() - 1);
                        if(_loc4_ && Boolean(_loc3_))
                        {
                           continue loop1;
                        }
                     }
                     _loc3_ = §§pop();
                     if(!_loc4_)
                     {
                        break loop1;
                     }
                     break loop0;
                  }
                  break loop1;
               }
               return §§pop();
            }
         }
         §§goto(addr0096);
         §§push(_loc2_);
      }
      
      public static function ExtractScale(param1:Matrix) : Point
      {
         return new Point(Math.sqrt(param1.a * param1.a + param1.b * param1.b),Math.sqrt(param1.c * param1.c + param1.d * param1.d));
      }
      
      public static function PreScaleMatrix(param1:Number, param2:Number, param3:Matrix) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            if(_loc4_)
            {
               param3.a *= param1;
               if(!_loc4_)
               {
                  break;
               }
               param3.b *= param1;
               if(!(_loc4_ || Boolean(Utils)))
               {
                  break;
               }
            }
            param3.c *= param2;
            if(!_loc5_)
            {
               break;
            }
            §§goto(addr006f);
         }
         param3.d *= param2;
         addr006f:
      }
      
      public static function PreTranslateMatrix(param1:Number, param2:Number, param3:Matrix) : void
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         if(_loc4_ || Boolean(param3))
         {
            param3.tx += param1 * param3.a + param2 * param3.c;
            if(_loc4_ || Boolean(param2))
            {
               param3.ty += param1 * param3.b + param2 * param3.d;
            }
         }
      }
      
      public static function CloneMatrixInplace(param1:Matrix, param2:Matrix) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(!_loc4_)
            {
               param2.a = param1.a;
               param2.b = param1.b;
               param2.c = param1.c;
               param2.d = param1.d;
               if(_loc4_)
               {
                  break;
               }
            }
            param2.tx = param1.tx;
            break;
         }
         param2.ty = param1.ty;
      }
      
      public static function GetMonthName(param1:int) : String
      {
         return monthNames[param1];
      }
      
      public static function GetDaysInMonth(param1:int, param2:int) : int
      {
         return new Date(param2,param1 + 1,0).getDate();
      }
      
      public static function DeepStop(param1:MovieClip) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:MovieClip = null;
         if(_loc5_)
         {
            param1.stop();
         }
         var _loc2_:int = 0;
         loop0:
         while(_loc2_ < param1.numChildren)
         {
            _loc3_ = param1.getChildAt(_loc2_) as MovieClip;
            while(true)
            {
               if(_loc5_ || Boolean(_loc2_))
               {
                  if(_loc3_ == null)
                  {
                     break;
                  }
                  if(_loc4_)
                  {
                     continue loop0;
                  }
               }
               DeepStop(_loc3_);
               if(_loc5_ || Boolean(Utils))
               {
                  break;
               }
               continue loop0;
            }
            _loc2_++;
         }
      }
      
      public static function FormatDate(param1:Date) : String
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            §§push(param1.date + " ");
            if(_loc2_ || Boolean(_loc3_))
            {
               §§push(§§pop() + shortMonthNames[param1.month]);
               if(!(_loc3_ && Boolean(Utils)))
               {
                  §§push(§§pop() + " ");
                  if(_loc3_)
                  {
                     break;
                  }
               }
            }
            return §§pop() + param1.fullYear;
         }
         return §§pop();
      }
      
      public static function GetAbsolutePosition(param1:DisplayObject) : Point
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         var _loc2_:Point = new Point();
         var _loc3_:DisplayObject = param1;
         while(_loc3_ != null)
         {
            _loc2_.x += _loc3_.x;
            if(!(_loc4_ || Boolean(Utils)))
            {
               break;
            }
            _loc2_.y += _loc3_.y;
            if(!(_loc4_ || Boolean(_loc3_)))
            {
               break;
            }
            _loc3_ = _loc3_.parent;
         }
         return _loc2_;
      }
   }
}

