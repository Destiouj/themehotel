package FGKit
{
   import flash.errors.IllegalOperationError;
   
   public class FixedArray
   {
      
      private var m_array:Array;
      
      private var m_first:int = 0;
      
      private var m_size:int = 0;
      
      public function FixedArray(param1:int)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
            {
               super();
               if(!_loc3_)
               {
                  break;
               }
            }
            this.m_array = [];
            if(!_loc2_)
            {
               break;
            }
            §§goto(addr003c);
         }
         this.m_array.length = param1;
         addr003c:
      }
      
      private function PosToMem(param1:int) : int
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            if(_loc3_ || Boolean(this))
            {
               loop1:
               while(true)
               {
                  loop2:
                  while(true)
                  {
                     §§push(param1);
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(0);
                        if(_loc3_ || Boolean(this))
                        {
                           while(true)
                           {
                              §§push(§§pop() < §§pop());
                              if(!(_loc2_ && _loc3_))
                              {
                                 var _temp_7:* = §§pop();
                                 §§push(_temp_7);
                                 if(_temp_7)
                                 {
                                    break;
                                 }
                                 if(!(_loc3_ || _loc3_))
                                 {
                                    break;
                                 }
                              }
                              §§pop();
                              if(_loc2_)
                              {
                                 break loop2;
                              }
                              §§push(param1);
                              §§push(this.m_size);
                              if(_loc3_)
                              {
                                 §§push(§§pop() >= §§pop());
                                 break;
                              }
                           }
                           if(§§pop())
                           {
                              throw new IllegalOperationError();
                           }
                           §§push(param1);
                           §§push(this.m_first);
                        }
                        §§push(§§pop() + §§pop());
                        if(!_loc3_)
                        {
                           break loop1;
                        }
                        §§push(int(§§pop()));
                     }
                     param1 = §§pop();
                     break;
                  }
                  while(true)
                  {
                     §§push(param1);
                     §§push(this.m_array);
                     if(_loc3_ || Boolean(param1))
                     {
                        if(§§pop() < §§pop().length)
                        {
                           break;
                        }
                        §§push(param1);
                        if(_loc2_)
                        {
                           break loop0;
                        }
                        §§push(this.m_array);
                     }
                     §§push(§§pop() - §§pop().length);
                     break loop1;
                  }
               }
               §§push(int(§§pop()));
               if(!(_loc3_ || _loc2_))
               {
                  break;
               }
               param1 = §§pop();
            }
            return param1;
         }
         return §§pop();
      }
      
      public function Shift() : Object
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         if(!_loc4_)
         {
            if(this.m_size == 0)
            {
               if(!_loc4_)
               {
                  §§goto(addr002e);
               }
            }
            var _loc1_:Object = this.m_array[this.m_first];
            if(!(_loc4_ && Boolean(_loc3_)))
            {
               §§push(this);
               §§push(this.m_first + 1);
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  §§push(§§pop() % this.m_array.length);
               }
               §§pop().m_first = §§pop();
               if(_loc5_)
               {
                  var _loc2_:FixedArray = this;
                  §§push(_loc2_.m_size);
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop() - 1);
                  }
                  var _loc3_:* = §§pop();
                  if(_loc5_)
                  {
                     _loc2_.m_size = _loc3_;
                  }
               }
            }
            return _loc1_;
         }
         addr002e:
         throw new IllegalOperationError();
      }
      
      public function Push(param1:Object) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         if(_loc5_)
         {
            if(this.m_size >= this.m_array.length)
            {
               if(!_loc4_)
               {
                  throw new IllegalOperationError();
               }
            }
         }
         var _loc2_:FixedArray = this;
         §§push(_loc2_.m_size);
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(§§pop() + 1);
         }
         var _loc3_:* = §§pop();
         if(!_loc4_)
         {
            _loc2_.m_size = _loc3_;
         }
         if(!_loc4_)
         {
            this.m_array[this.PosToMem(this.m_size - 1)] = param1;
         }
      }
      
      public function SetAt(param1:int, param2:Object) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_)
         {
            this.m_array[this.PosToMem(param1)] = param2;
         }
      }
      
      public function GetAt(param1:int) : Object
      {
         return this.m_array[this.PosToMem(param1)];
      }
      
      public function GetSize() : int
      {
         return this.m_size;
      }
      
      public function GetMaxSize() : int
      {
         return this.m_array.length;
      }
      
      public function ToArray() : Array
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc1_:Array = [];
         if(_loc3_ || Boolean(this))
         {
            _loc1_.length = this.m_size;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.m_size)
         {
            _loc1_[_loc2_] = this.GetAt(_loc2_);
            if(_loc3_)
            {
               _loc2_++;
               if(!(_loc3_ || _loc3_))
               {
                  break;
               }
            }
         }
         return _loc1_;
      }
   }
}

