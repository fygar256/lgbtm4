import Data.Char      (chr, ord)
import Data.Bits      ((.&.))
import Data.Array.IO  (IOArray, newArray, readArray, writeArray)
import Data.IORef     (IORef, newIORef, readIORef, modifyIORef')
import Control.Monad  (when)

type Tape = IOArray Int Int

whileM_ :: Monad m => m Bool -> m a -> m ()
whileM_ cond action = do
  c <- cond
  when c $ action >> whileM_ cond action

main :: IO ()
main = do
  tape   <- newArray (0, 29999) 0 :: IO Tape
  ptrRef <- newIORef 0

