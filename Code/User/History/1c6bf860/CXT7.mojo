  # GPU kernel performing parallel vector addition.
  
  fn vector_add(
      result: LayoutTensor[float_dtype, layout, MutAnyOrigin],
      a: LayoutTensor[float_dtype, layout, MutAnyOrigin],
      b: LayoutTensor[float_dtype, layout, MutAnyOrigin],
  ):
  
      i = Int(global_idx.x)
      if i < size:
          result[i] = a[i] + b[i]