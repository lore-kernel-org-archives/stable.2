Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591198;
	b=wMWc4YSGrZWC4fYixaPutBo6J2afjq8QjQET+ClNDykv9xOfU2snaPsVJ3sj/CS62fYU
	 h/Y7YCEVfnv/mg+IZG+8wIHLlPToUGCCq488B1+y9jM9+LGKLaECIFAFaI/CvoCEribeH
	 b0HlRgy3s7HEENhsbNw0r8vZBCDSSWWmvEeprT2CNY4yVykb5YxBnBCp2AAO6Pl9XKZ3O
	 CXkgRwmYqP4hThMB5F1JGTt6S0t/Zwh2DYZoIc5W8h6FztaHCnlj+rHfHTK8/+whX/eud
	 TCT4be+cEKoTBRHAB4atLxQIKUmgU02VFkvzmwEd0m+51oYW3Ck89CifnQZaZ3das5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591198;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GK5q9KDZqGPcnrwrYyrpZ0Tf/MyPhn/851SGUeZRQQY=;
	b=SX2BBAzmbnD7uaWCOJQIjzoh4qd/+iElZgCHeQmr0c/MwjTWzwYvpcTjOSSNKll+JKnv
	 TZgHULFH8NmIXRpKC3Z5GP7vwlseg/DOpgQWZ5Dhtgda4AKFpJQzdewo6iCwz0+uuyQ8G
	 TSZav7roZTSMdVLfPUZVB+ZbjcB3CGvsg2L4jdGe/QimURAz7cN/FpWE4hCgjx3e3/aIa
	 piD1OQckx9xM81GiwIO4IZKx0Vi+QlavXoJHmCO4ApWxTKdt69jFcVeHTWXhZ9O8MPoqO
	 EyLajgT8czAZKa1cRhiUYBaBDyjpil4GffeUPxqM93qry7Dertyj7tETiKhwOIL865Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiYpijtC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115BD606A32D;
	Fri, 18 Dec 2026 10:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiYpijtC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009A41F000D9;
	Fri, 18 Dec 2026 10:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591197;
	bh=GK5q9KDZqGPcnrwrYyrpZ0Tf/MyPhn/851SGUeZRQQY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NiYpijtC7HvuTdOi2BNRlMBsu91D5yHDRDJhX3gT1+GrP7fqXG1qWxb8DxzjGFB/H
	 KeFYesrE88UqvkB7ArpT7M9hyXAAYn4BfhgUYH73nFPcyFLTPEEI1klpG5LjNNcIsC
	 toU9MygQXKyv1AXLSlmS7Y7odbfLbOPnZcyDxR9/MtbWrNgFYtigffZ2L+4c/BwC98
	 7dW7ubtSANZbQ2WJOW4sCHa4TRsL/vS2/Nxqs/+RH3aUTY2JKbde2HBLOQv/gtoCGa
	 C3nM9blDNh3H0QFi18t9+EEhJILsimkCROei++0+9qBb1ER3bKpF+6q0yCC+jP7589
	 z+yUzzNGpJ6Ow==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] tee: avoid phys_addr_t truncation in static
 protected memory pool
From: Sumit Garg <sumit.garg@kernel.org>
To: Jingyi Sun <1045704958@qq.com>
Cc: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <tencent_808420E165D0F45BE84E71DD3D75EF2BA209@qq.com>
References: <20261206113813.9768-1-1045704958@qq.com>
 <tencent_808420E165D0F45BE84E71DD3D75EF2BA209@qq.com>
Date: Fri, 18 Dec 2026 16:23:06 +0530
Message-Id: <179759118652.13118.15839115083325888568.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2167; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=NQLSf/AbLrMRJ6PS34Z/9xeVrn8AxA/KO++qPFgoG8w=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVBaZ5z7y3sendh9TSmSLPV/8M3ZGy4t+T2W9kNZXvO
 sus3LghrqOUhUGMi0FWTJEl9eu3aduE/tWGWp3ggZnDygQyhIGLUwAm4nuB4X+F6TKjBBVpztTl
 vzbJennuKFDv+PP26MqKiLsqaYsTt9sx/A9LlQ49J3wr7BzzPnfOinKGhBNtBy7/tl5Z6pjeGHb
 rHQ8A
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> tee_protmem_static_pool_alloc() takes a phys_addr_t base address and
> registers the pool via gen_pool_add(), then protmem_pool_op_static_alloc()
> and protmem_pool_op_static_free() pass physical addresses directly through
> gen_pool_alloc() and gen_pool_free().
> 
> However, gen_pool tracks addresses as unsigned long (32-bit on 32-bit
> kernels) and uses 0 to signal allocation failure. On 32-bit architectures
> with a 64-bit phys_addr_t (such as ARM with LPAE), a pool located at or
> above 4 GiB has its upper 32 bits silently truncated:
> - if the low 32 bits are zero (e.g. 0x100000000), gen_pool_alloc() returns
>   0 and allocation fails with -ENOMEM;
> - otherwise, phys_to_page(pa) maps an unrelated low-memory page and
>   *offs = pa - stp->pa_base underflows.
> 
> This was verified on QEMU ARM32 (virt, cortex-a15, ARM_LPAE, 6G) with
> "mem=1G@0x40000000 mem=512M@0x140000000": allocating from a pool at
> 0x140000000 returned 0x40000000 instead.
> 
> Register the pool with gen_pool_add_virt() using PAGE_SIZE as a non-zero
> synthetic virtual base (matching tee_shm_pool.c), recover the full 64-bit
> physical address with gen_pool_virt_to_phys(), and convert back to the
> synthetic address on free. Also reject zero-sized or overflowing ranges.
> 
> Fixes: c924c65f52c3 ("tee: implement protected DMA-heap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
>
> diff --git a/drivers/tee/tee_heap.c b/drivers/tee/tee_heap.c
> index 007c00156520..db8fb2b69cac 100644
> --- a/drivers/tee/tee_heap.c
> +++ b/drivers/tee/tee_heap.c
> @@ -399,19 +399,21 @@ static int protmem_pool_op_static_alloc(struct tee_protmem_pool *pool,
>  					size_t *offs)
>  {
>  	struct tee_protmem_static_pool *stp = to_protmem_static_pool(pool);
> +	unsigned long va;

The only caller of tee_protmem_static_pool_alloc() is static_protmem_pool_init()
which passes res.result.start, an unsigned long coming from a 32-bit SMC register. So
how can the static pool be at or above 4 GiB on a 32-bit kernel? I suppose your QEMU
test used a modified caller.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
