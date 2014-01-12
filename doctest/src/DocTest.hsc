#include <bindings.dsl.h>
#include <DocTest.h>

module DocTest where
#strict_import
import Foreign.C
import Foreign.Marshal
import Foreign.Storable

#starttype union_example
#field x , CInt
#field y.a , CChar
#field y.b , CShort
#stoptype

bla = with (C'union_example 0 0 0) $ \ptr -> do
	poke (p'union_example'y'a ptr) 1
	poke (p'union_example'y'b ptr) 1
	peek ptr
  >>= (putStrLn . show)
