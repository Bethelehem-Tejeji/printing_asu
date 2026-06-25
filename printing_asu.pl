drawSymbol(Symbol, 0).
drawSymbol(Symbol, N) :- N > 0, write(Symbol), N1 is N - 1, drawSymbol(Symbol, N1).


drawHorizontalLine(Symbol, 0) :- nl.
drawHorizontalLine(Symbol, N) :- drawSymbol(Symbol, N).


drawVerticalLinesWithSpace(Symbol, 0, Width).
drawVerticalLinesWithSpace(Symbol, Height, Width) :- 
  Height > 0,
  write(Symbol),
  SpaceCount is Width - 2,
  drawSymbol(' ', SpaceCount),
  write(Symbol),
  nl,
  Height1 is Height - 1,
  drawVerticalLinesWithSpace(Symbol, Height1, Width).


/*-------------------------------------------------------------------------------------------------*/
/* draw A */
drawA(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
  ColumnNumber >= TextWidth.

/* 
 * Covers the left-most and the right-most columns that only have stars 
 */
drawA(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
  (
    (ColumnNumber >= 0, ColumnNumber < FontSize);
    (ColumnNumber >= FontSize * 2, ColumnNumber < TextWidth )
  ),
  drawSymbol('*', FontSize),
  NextColumn is ColumnNumber + FontSize,
  drawA(TextWidth, TextHeight, FontSize, CurrentLine, NextColumn).


/* 
 * Covers the middle segment
 * Will have either stars or spaces 
 */
drawA(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
  (ColumnNumber >= FontSize, ColumnNumber < FontSize * 2),
  (
    (CurrentLine >= 0, CurrentLine < FontSize);
    (CurrentLine >= FontSize * 2 , CurrentLine < FontSize * 3)
  ),
  drawSymbol('*', FontSize),
  NextColumn is ColumnNumber + FontSize,
  drawA(TextWidth, TextHeight, FontSize, CurrentLine, NextColumn).


drawA(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
  (ColumnNumber >= FontSize, ColumnNumber < FontSize * 2),
  (
    (CurrentLine >= FontSize, CurrentLine < 2 * FontSize);
    (CurrentLine >= FontSize * 3, CurrentLine < TextHeight)
  ),
  drawSymbol(' ', FontSize),
  NextColumn is ColumnNumber + FontSize,
  drawA(TextWidth, TextHeight, FontSize, CurrentLine, NextColumn).
/* draw A */
/*-------------------------------------------------------------------------------------------------*/


/*-------------------------------------------------------------------------------------------------*/
/* draw S */

/* stop when all 3 font-width columns are done */
drawS(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
    ColumnNumber >= TextWidth.

/* top, middle, and bottom horizontal parts of S */
drawS(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
    ColumnNumber < TextWidth,
    (
      (CurrentLine >= 0, CurrentLine < FontSize);
      (CurrentLine >= FontSize * 2, CurrentLine < FontSize * 3);
      (CurrentLine >= FontSize * 4, CurrentLine < TextHeight)
    ),
    drawSymbol('*', FontSize),
    NextColumn is ColumnNumber + FontSize, 
    drawS(TextWidth, TextHeight, FontSize, CurrentLine, NextColumn).

/* upper-left vertical part of S */
drawS(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
    (CurrentLine >= FontSize, CurrentLine < FontSize * 2),
    (
      (ColumnNumber >= 0, ColumnNumber < FontSize)
    ),
    drawSymbol('*', FontSize),
    NextColumn is ColumnNumber + FontSize, 
    drawS(TextWidth, TextHeight, FontSize, CurrentLine, NextColumn).

/* spaces in upper-right side of S */
drawS(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :- 
    (CurrentLine >= FontSize, CurrentLine < FontSize * 2),
    (
      (ColumnNumber >= FontSize, ColumnNumber < TextWidth)
    ),
    drawSymbol(' ', FontSize),
    NextColumn is ColumnNumber + FontSize, 
    drawS(TextWidth, TextHeight, FontSize, CurrentLine, NextColumn).

/* lower-right vertical part of S */
drawS(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
    (CurrentLine >= FontSize * 3, CurrentLine < FontSize * 4),
    (
      (ColumnNumber >= FontSize * 2, ColumnNumber < TextWidth)
    ),
    drawSymbol('*', FontSize),
    NextColumn is ColumnNumber + FontSize, 
    drawS(TextWidth, TextHeight, FontSize, CurrentLine, NextColumn).
/* spaces in lower-left side of S */
drawS(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
    (CurrentLine >= FontSize * 3, CurrentLine < FontSize * 4),
    (
      (ColumnNumber >= 0, ColumnNumber < FontSize * 2)
    ),
    drawSymbol(' ', FontSize),
    NextColumn is ColumnNumber + FontSize, 
    drawS(TextWidth, TextHeight, FontSize, CurrentLine, NextColumn).

/* draw S */
/*-------------------------------------------------------------------------------------------------*/


/*-------------------------------------------------------------------------------------------------*/
/* draw U */

/* stop when all 3 font-width columns are done */
drawU(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
    ColumnNumber >= TextWidth.

/* bottom horizontal part of U */
drawU(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
    ColumnNumber < TextWidth,
    (CurrentLine >= FontSize * 4, CurrentLine < TextHeight),
    drawSymbol('*', FontSize),
    NextColumn is ColumnNumber + FontSize, 
    drawU(TextWidth, TextHeight, FontSize, CurrentLine, NextColumn).

/* left and right vertical parts of U */
drawU(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
    (CurrentLine >= 0, CurrentLine < FontSize * 4),
    (
      (ColumnNumber >= 0, ColumnNumber < FontSize);
      (ColumnNumber >= FontSize * 2, ColumnNumber < TextWidth)
    ),
    drawSymbol('*', FontSize),
    NextColumn is ColumnNumber + FontSize,
    drawU(TextWidth, TextHeight, FontSize, CurrentLine, NextColumn).

/* middle space of U */
drawU(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber) :-
    (CurrentLine >= 0, CurrentLine < FontSize * 4),
    (ColumnNumber >= FontSize, ColumnNumber < FontSize * 2),
    drawSymbol(' ', FontSize),
    NextColumn is ColumnNumber + FontSize,
    drawU(TextWidth, TextHeight, FontSize, CurrentLine, NextColumn).

/* draw U */
/*-------------------------------------------------------------------------------------------------*/


/* draw the text with appropriate spacing*/
draw(LeftRightMargin, SpaceBetweenCharacters, FontSize, CurrentLine, TextWidth, TextHeight) :-
  CurrentLine >= TextHeight.
draw(LeftRightMargin, SpaceBetweenCharacters, FontSize, CurrentLine, TextWidth, TextHeight) :-
  CurrentLine < TextHeight,
  ColumnNumber is 0,
  write('|'), drawSymbol(' ', LeftRightMargin),
  drawA(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber),
  /*---------------------------------------------*/
  /** CALL YOUR RULES HERE **/
  
  /* space between A and S */
  drawSymbol(' ', SpaceBetweenCharacters),

  /* draw S */
  drawS(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber),

  /* spaces between S and U */
  drawSymbol(' ', SpaceBetweenCharacters),

  /* draw U */
  drawU(TextWidth, TextHeight, FontSize, CurrentLine, ColumnNumber),

  /*---------------------------------------------*/
  drawSymbol(' ', LeftRightMargin),
  write('|'),
  nl,
  NextLine is CurrentLine + 1,
  draw(LeftRightMargin, SpaceBetweenCharacters, FontSize, NextLine, TextWidth, TextHeight).



/* this will be initiating the variables and will be called from asu() */
drawVerticalLinesWithCharacters(LeftRightMargin, BottomTopMargin, SpaceBetweenCharacters, FontSize) :-
  CurrentLine is 0,
  TextWidth is FontSize * 3,
  TextHeight is FontSize * 5,
  draw(LeftRightMargin, SpaceBetweenCharacters, FontSize, CurrentLine, TextWidth, TextHeight).

/* valid boundary cases */
validInput(LeftRightMargin, BottomTopMargin, SpaceBetweenCharacters, FontSize) :-
  integer(LeftRightMargin),
  integer(BottomTopMargin),
  integer(SpaceBetweenCharacters),
  integer(FontSize),
  LeftRightMargin >= 0,
  BottomTopMargin >= 0,
  SpaceBetweenCharacters >= 0,
  FontSize > 0.


/* this will be used from the console */
asu(LeftRightMargin, BottomTopMargin, SpaceBetweenCharacters, FontSize) :-
  validInput(LeftRightMargin, BottomTopMargin, SpaceBetweenCharacters, FontSize),
  
  /* verify that the variables are integers */
  integer(LeftRightMargin), integer(BottomTopMargin), integer(SpaceBetweenCharacters), integer(FontSize),

  /* calculate the height and width */
  Width is (LeftRightMargin * 2 + SpaceBetweenCharacters * 2 + FontSize * 3 * 3 + 2),
  Height is (BottomTopMargin * 2 + FontSize * 5),

  /* top horizontal line of the box */
  drawHorizontalLine('-', Width),
  nl,

  /* the empty space in the top */
  drawVerticalLinesWithSpace('|', BottomTopMargin, Width),

  /* the actual text */
  drawVerticalLinesWithCharacters(LeftRightMargin, BottomTopMargin, SpaceBetweenCharacters, FontSize),

  /* the empty space in the bottom */
  drawVerticalLinesWithSpace('|', BottomTopMargin, Width),

  /* bottom horizontal line of the box */
  drawHorizontalLine('-', Width).