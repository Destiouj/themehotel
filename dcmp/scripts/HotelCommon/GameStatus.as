package HotelCommon
{
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import flash.xml.XMLDocument;
   import flash.xml.XMLNode;
   import flash.xml.XMLNodeType;
   
   public class GameStatus
   {
      
      private static var m_instance:GameStatus;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(_loc1_ || Boolean(GameStatus))
      {
         m_instance = new GameStatus();
      }
      
      public var money:Number = 40000;
      
      public var date:Date;
      
      public var winDate:Date = null;
      
      public var day:int = 1;
      
      public var dayTimer:Number = 0;
      
      public var reputation:Number = 500;
      
      public var cfeedbacks:Array;
      
      public var leftBorderPos:Number = 0;
      
      public var rightBorderPos:Number = 0;
      
      public var stars:int = 0;
      
      public var timeSinceStarsIncreased:Number = 0;
      
      public var timeStarCriteriaMet:Number = 0;
      
      public var hotelName:String = "Mega Hotel";
      
      public var curMonthCosts:Dictionary;
      
      public var curMonthIncomes:Dictionary;
      
      public var prevMonthCosts:Dictionary = null;
      
      public var prevMonthIncomes:Dictionary = null;
      
      public var loanSize:Number = 0;
      
      public var borrowedMoney:Number = 0;
      
      public var curMonthLoanPayment:Number = 0;
      
      public var prevMonthLoanPayment:Number = 0;
      
      public var shownTutorials:Array;
      
      public function GameStatus()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         this.date = new Date(2001,0,1);
         this.cfeedbacks = [];
         if(!(_loc2_ && Boolean(this)))
         {
            this.curMonthCosts = new Dictionary();
            this.curMonthIncomes = new Dictionary();
            this.shownTutorials = [];
         }
         super();
      }
      
      private function GetNodeText(param1:XMLNode) : String
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               if(!param1.hasChildNodes())
               {
                  §§push("");
                  break;
               }
            }
            return param1.firstChild.nodeValue;
         }
         return §§pop();
      }
      
      private function SerializeValue(param1:String, param2:*) : XMLNode
      {
         var _temp_1:* = true;
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = _temp_1;
         var _loc4_:int = 0;
         var _loc5_:XMLNode = null;
         var _loc6_:String = null;
         var _loc7_:XMLNode = null;
         var _loc3_:XMLNode = new XMLNode(XMLNodeType.ELEMENT_NODE,param1);
         loop2:
         while(true)
         {
            loop3:
            while(true)
            {
               if(!_loc10_)
               {
                  loop4:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(param2 is Date);
                        if(_loc11_)
                        {
                           if(§§pop())
                           {
                              if(!_loc10_)
                              {
                                 _loc3_.appendChild(new XMLNode(XMLNodeType.TEXT_NODE,param2.valueOf()));
                                 if(_loc11_)
                                 {
                                    break loop2;
                                 }
                                 break loop4;
                              }
                              break;
                           }
                           §§push(param2 is Array);
                        }
                        if(§§pop())
                        {
                           if(!(_loc10_ && Boolean(_loc3_)))
                           {
                              break;
                           }
                           break loop4;
                        }
                        if(param2 is Dictionary)
                        {
                           if(_loc11_ || Boolean(this))
                           {
                              §§push(0);
                              break loop3;
                           }
                        }
                        else
                        {
                           _loc3_.appendChild(new XMLNode(XMLNodeType.TEXT_NODE,param2));
                           if(!(_loc10_ && Boolean(_loc3_)))
                           {
                              break loop2;
                           }
                        }
                        §§goto(addr01bc);
                     }
                     _loc4_ = 0;
                     break;
                  }
               }
               break loop4;
            }
            var _loc8_:* = §§pop();
            if(!(_loc10_ && Boolean(_loc3_)))
            {
               var _loc9_:* = param2;
               loop6:
               while(true)
               {
                  if(!(_loc10_ && Boolean(_loc3_)))
                  {
                     while(true)
                     {
                        for(_loc6_ in _loc9_)
                        {
                        }
                        break loop6;
                     }
                     break;
                     addr016b:
                  }
                  _loc7_ = this.SerializeValue("item",param2[_loc6_]);
                  _loc7_.attributes["key"] = _loc6_;
                  if(!_loc10_)
                  {
                     _loc3_.appendChild(_loc7_);
                  }
                  §§goto(addr016b);
               }
            }
            if(_loc10_)
            {
            }
            break;
         }
         _loc3_.attributes["type"] = getQualifiedClassName(param2);
         addr01bc:
         return _loc3_;
      }
      
      private function SerializeField(param1:String) : XMLNode
      {
         return this.SerializeValue(param1,this[param1]);
      }
      
      private function DeserializeValue(param1:XMLNode) : *
      {
         §§push(false);
         var _loc9_:Boolean = true;
         var _loc10_:* = §§pop();
         var _loc2_:Date = null;
         var _loc3_:Array = null;
         var _loc4_:XMLNode = null;
         var _loc5_:Dictionary = null;
         var _loc6_:XMLNode = null;
         loop2:
         while(true)
         {
            if(_loc9_)
            {
               if(param1.attributes["type"] == getQualifiedClassName(null))
               {
                  if(_loc9_)
                  {
                     return null;
                  }
               }
               while(true)
               {
                  if(param1.attributes["type"] == getQualifiedClassName(Date))
                  {
                     if(_loc10_)
                     {
                        break;
                     }
                     _loc2_ = new Date();
                     if(!_loc10_)
                     {
                        _loc2_.setTime(Number(this.GetNodeText(param1)));
                        if(!(_loc10_ && Boolean(_loc2_)))
                        {
                           return _loc2_;
                        }
                     }
                  }
                  if(param1.attributes["type"] == getQualifiedClassName(Array))
                  {
                     break;
                  }
                  break loop2;
               }
            }
            _loc3_ = [];
            for each(_loc4_ in param1.childNodes)
            {
               if(_loc4_.nodeType == XMLNodeType.ELEMENT_NODE)
               {
                  if(_loc9_ || Boolean(param1))
                  {
                     _loc3_.push(this.DeserializeValue(_loc4_));
                  }
               }
            }
            if(!_loc10_)
            {
               return _loc3_;
            }
            break;
         }
         if(param1.attributes["type"] != getQualifiedClassName(Dictionary))
         {
            if(param1.attributes["type"] == "void")
            {
               if(_loc9_ || Boolean(param1))
               {
                  §§goto(addr01d2);
               }
            }
            return new (getDefinitionByName(param1.attributes["type"]))(this.GetNodeText(param1));
         }
         if(!_loc10_)
         {
            _loc5_ = new Dictionary();
            if(!(_loc10_ && Boolean(param1)))
            {
               var _loc7_:int = 0;
               if(_loc9_)
               {
                  for each(_loc6_ in param1.childNodes)
                  {
                     if(_loc6_.nodeType == XMLNodeType.ELEMENT_NODE)
                     {
                        if(_loc9_)
                        {
                           _loc5_[_loc6_.attributes["key"]] = this.DeserializeValue(_loc6_);
                        }
                     }
                  }
               }
            }
            return _loc5_;
         }
         addr01d2:
         return null;
      }
      
      private function DeserializeField(param1:XMLNode, param2:String) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(!(_loc4_ && Boolean(param2)))
            {
               if(!(this as Object).hasOwnProperty(param2))
               {
                  break;
               }
               if(_loc3_ || Boolean(param2))
               {
                  this[param2] = this.DeserializeValue(param1);
               }
            }
            break;
         }
      }
      
      public function LoadFromXML(param1:String) : void
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         var _loc4_:XMLNode = null;
         var _loc2_:XMLDocument = new XMLDocument(param1);
         var _loc3_:XMLNode = _loc2_.firstChild;
         loop0:
         for each(_loc4_ in _loc3_.childNodes)
         {
            while(true)
            {
               §§push(_loc4_.nodeType == XMLNodeType.ELEMENT_NODE);
               if(_loc7_)
               {
                  var _temp_2:* = §§pop();
                  §§push(_temp_2);
                  if(!_temp_2)
                  {
                     break;
                  }
                  if(!_loc8_)
                  {
                     §§pop();
                     if(_loc8_ && Boolean(param1))
                     {
                        continue loop0;
                     }
                     §§push(_loc4_.nodeName == null);
                     if(!(_loc7_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                  }
               }
               §§push(!§§pop());
               break;
            }
            if(§§pop())
            {
               if(!(_loc8_ && Boolean(this)))
               {
                  this.DeserializeField(_loc4_,_loc4_.nodeName);
               }
            }
         }
      }
      
      public function SaveToXML() : String
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc1_:XMLDocument = new XMLDocument();
         var _loc2_:XMLNode = new XMLNode(XMLNodeType.ELEMENT_NODE,"gameStatus");
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop3:
               while(true)
               {
                  if(!_loc3_)
                  {
                     _loc1_.appendChild(_loc2_);
                     if(!(_loc4_ || Boolean(_loc2_)))
                     {
                        break;
                     }
                     _loc2_.attributes["version"] = "1";
                     _loc2_.appendChild(this.SerializeField("money"));
                     _loc2_.appendChild(this.SerializeField("date"));
                     if(_loc4_ || _loc3_)
                     {
                        _loc2_.appendChild(this.SerializeField("winDate"));
                        if(_loc3_)
                        {
                           break loop1;
                        }
                        _loc2_.appendChild(this.SerializeField("day"));
                        _loc2_.appendChild(this.SerializeField("dayTimer"));
                        if(!(_loc4_ || Boolean(_loc1_)))
                        {
                           break loop0;
                        }
                        _loc2_.appendChild(this.SerializeField("reputation"));
                     }
                  }
                  _loc2_.appendChild(this.SerializeField("leftBorderPos"));
                  _loc2_.appendChild(this.SerializeField("rightBorderPos"));
                  while(true)
                  {
                     if(_loc4_ || Boolean(_loc1_))
                     {
                        _loc2_.appendChild(this.SerializeField("stars"));
                        if(!(_loc4_ || Boolean(this)))
                        {
                           break loop0;
                        }
                        _loc2_.appendChild(this.SerializeField("timeSinceStarsIncreased"));
                        _loc2_.appendChild(this.SerializeField("timeStarCriteriaMet"));
                        if(!_loc4_)
                        {
                           break loop3;
                        }
                        _loc2_.appendChild(this.SerializeField("hotelName"));
                        if(!_loc3_)
                        {
                           _loc2_.appendChild(this.SerializeField("curMonthCosts"));
                           break loop1;
                        }
                     }
                     §§goto(addr01b1);
                  }
                  §§goto(addr01be);
               }
               §§goto(addr01e2);
            }
            _loc2_.appendChild(this.SerializeField("prevMonthCosts"));
            _loc2_.appendChild(this.SerializeField("curMonthIncomes"));
            break;
         }
         _loc2_.appendChild(this.SerializeField("prevMonthIncomes"));
         while(true)
         {
            if(!_loc3_)
            {
               _loc2_.appendChild(this.SerializeField("loanSize"));
               if(!(_loc4_ || Boolean(_loc2_)))
               {
                  break;
               }
               _loc2_.appendChild(this.SerializeField("borrowedMoney"));
               if(_loc4_ || _loc3_)
               {
                  addr01b1:
                  _loc2_.appendChild(this.SerializeField("curMonthLoanPayment"));
               }
            }
            _loc2_.appendChild(this.SerializeField("prevMonthLoanPayment"));
            _loc2_.appendChild(this.SerializeField("shownTutorials"));
            addr01be:
            break;
         }
         addr01e2:
         return _loc2_.toString();
      }
   }
}

