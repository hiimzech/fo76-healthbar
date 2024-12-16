package HUDMenu_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.QuestAvailableHeader_330")]
   public dynamic class QuestAvailableHeader_330 extends MovieClip
   {
       
      
      public var QuestAvailable_mc:MovieClip;
      
      public var TrackedText_mc:MovieClip;
      
      public function QuestAvailableHeader_330()
      {
         super();
         addFrameScript(0,this.frame1,27,this.frame28);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame28() : *
      {
         stop();
      }
   }
}
