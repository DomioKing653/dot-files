# Using low level warp GPU instructions ergonomically
  
  @parameter
  for i in range(K):
      var reduced = top_k_sram[tid]
      alias limit = log2_floor(WARP_SIZE)
  
      @parameter
      for j in reversed(range(limit)):
          alias offset = 1 << j
          var shuffled = TopKElement(
              warp.shuffle_down(reduced.idx, offset),
              warp.shuffle_down(reduced.val, offset),
          )
          reduced = max(reduced, shuffled)
  
      barrier()
  # GPU kernel performing parallel vector addition.
  
fn vector_add(
    result: LayoutTensor[float_dtype, layout, MutAnyOrigin],
    a: LayoutTensor[float_dtype, layout, MutAnyOrigin],
    b: LayoutTensor[float_dtype, layout, MutAnyOrigin],
):
  
    i = Int(global_idx.x)
    if i < size:
        result[i] = a[i] + b[i]