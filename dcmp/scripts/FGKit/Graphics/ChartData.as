package FGKit.Graphics
{
   import FGKit.FixedArray;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class ChartData
   {
      
      private var m_graphs:Dictionary;
      
      public function ChartData()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc1_)
            {
               this.m_graphs = new Dictionary();
               if(_loc1_)
               {
                  break;
               }
            }
            super();
            break;
         }
      }
      
      public function AddGraph(param1:String, param2:int, param3:int, param4:Number = 1) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         if(_loc6_)
         {
            if(this.m_graphs[param1] != null)
            {
               if(!(_loc5_ && Boolean(param1)))
               {
                  §§goto(addr0045);
               }
            }
            else
            {
               this.m_graphs[param1] = {
                  "color":param2,
                  "scaleY":param4,
                  "points":new FixedArray(param3)
               };
            }
            return;
         }
         addr0045:
         throw new IllegalOperationError();
      }
      
      public function AddPoint(param1:String, param2:Point) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:FixedArray = this.m_graphs[param1].points;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc5_)
               {
                  if(_loc3_.GetSize() != _loc3_.GetMaxSize())
                  {
                     break;
                  }
                  if(_loc4_)
                  {
                     break loop0;
                  }
               }
               _loc3_.Shift();
               if(_loc5_ || Boolean(param2))
               {
                  break;
               }
               break loop0;
            }
            _loc3_.Push(param2);
            break;
         }
      }
      
      public function GetGraphs() : Dictionary
      {
         return this.m_graphs;
      }
      
      public function GetMinX(param1:String) : Number
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:FixedArray = this.m_graphs[param1].points;
         while(true)
         {
            if(_loc4_)
            {
               if(_loc2_.GetSize() <= 0)
               {
                  §§push(Number.NaN);
                  break;
               }
            }
            §§push(Number(_loc2_.GetAt(0).x));
            if(_loc4_)
            {
            }
            break;
         }
         return §§pop();
      }
      
      public function GetMaxY(param1:String, param2:int, param3:int) : Number
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc7_:Point = null;
         var _loc4_:Number = Number.NaN;
         var _loc5_:FixedArray = this.m_graphs[param1].points;
         var _loc6_:int = 0;
         loop0:
         while(_loc6_ < _loc5_.GetSize())
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  _loc7_ = _loc5_.GetAt(_loc6_) as Point;
                  §§push(_loc7_.x >= param2);
                  if(_loc8_ || Boolean(this))
                  {
                     var _temp_4:* = §§pop();
                     loop3:
                     while(true)
                     {
                        §§push(_temp_4);
                        §§push(_temp_4);
                        if(_loc8_ || Boolean(param1))
                        {
                           while(true)
                           {
                              if(§§pop())
                              {
                                 §§pop();
                                 if(_loc9_ && Boolean(this))
                                 {
                                    break;
                                 }
                                 §§push(_loc7_.x <= param3);
                              }
                              var _temp_7:* = §§pop();
                              §§push(_temp_7);
                              §§push(_temp_7);
                              if(_loc8_)
                              {
                                 if(§§pop())
                                 {
                                    §§pop();
                                    if(!_loc9_)
                                    {
                                       break;
                                    }
                                    break loop1;
                                 }
                                 break loop3;
                              }
                           }
                           §§push(isNaN(_loc4_));
                           if(!_loc8_)
                           {
                              break;
                           }
                           var _temp_8:* = §§pop();
                           §§push(_temp_8);
                           §§push(_temp_8);
                        }
                        if(!§§pop())
                        {
                           §§pop();
                           if(_loc8_)
                           {
                              §§push(_loc7_.y > _loc4_);
                              break;
                           }
                           break loop2;
                        }
                        break;
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc8_ || Boolean(param2))
                     {
                        break loop1;
                     }
                  }
                  break;
               }
               _loc6_++;
               continue loop0;
            }
            _loc4_ = _loc7_.y;
            if(!(_loc9_ && Boolean(this)))
            {
               break loop2;
            }
         }
         return _loc4_;
      }
   }
}

