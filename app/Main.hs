module Main where
import Control.Monad (forever)
import System.Environment (getArgs)

main :: IO ()
main = do
  args <- getArgs
  if "--help" `elem` args
    then putStrLn "Usage: hyes [STRING]..."
    else forever . putStrLn $ if null args then "y" else unwords args