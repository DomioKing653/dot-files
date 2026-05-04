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
