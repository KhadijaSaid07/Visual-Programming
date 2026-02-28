USE QuickMindChallenge;
GO

CREATE TABLE Responses (
    ResponseID INT PRIMARY KEY IDENTITY(1,1),
    SessionID INT NOT NULL,
    WordDisplayed NVARCHAR(20),
    ColorDisplayed NVARCHAR(20),
    AnswerGiven NVARCHAR(20),
    IsCorrect BIT,
    ReactionTime FLOAT,
    ResponseOrder INT
);
GO

ALTER TABLE Responses
ADD CONSTRAINT FK_Responses_GameSessions
FOREIGN KEY (SessionID)
REFERENCES GameSessions(SessionID)
ON DELETE CASCADE
ON UPDATE CASCADE;
GO