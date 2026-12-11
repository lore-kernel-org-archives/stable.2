Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008602;
	b=au7z63TQPGq6r7W+bUs8YOpSPIRN7UyVQunBgmX0pWVxqYJEdIw4qfNwO6PwToFi4f2T
	 axpmuCyyUABgeDn6ocEHXkgrh+JiJ7RmexuxbOVPZLBQdsT/wjvoVyIBNx8yHKMjuf/Dd
	 ptgWIFfw2cWHsHZQJAeinwUCtKDCW1XUigzKw1oKFep+rVJrKLs3VEsQAkKcPof1EmsUH
	 AkQxy05zAFISG/67yBIiTbfjMzPS7yKwdipYqox4bjeRvn2SmBhIvsj9cz6THmTfYV8Qo
	 k8fp2HCuEh7LsqBq4kBvLRztekVBS+kvhkRU0PLh9vM+ZySTjdgmJzLaavkOK43ZXOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008602;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=5xfoGrpWxaekwdc7bayS3QXrdgbkrOtaDRv0gNfjXds=;
	b=5sZ2uJjJNEPxhd3P9qBC/7r2jOiiGHMnblWWOyqOZZYqi5Q6I+1J33Zn3I6mDOAhk90y
	 ARMi+RjLdpQteQVkydekG25LNEWF+UNklWScVAdcDWmsX2D0sPioORZkHmHV6DVl6c/t9
	 oZCGGZi5xhVwynDj0yllS04BE93cRjycD7+MCP97QIfWV9QQJS0xMDjPtokKgS5YGn+XN
	 q5aCciqqzQ+6C2GU/p75zuriWqwvskafQaObeVZtZaXIJFyb3apVjlC+b+ZE6vjSx+sNT
	 NyAYPewfNeEd30kEcY/xMRjb2M1KXCLaNY4bfvlAtXE6dqHhlRgmsAHp15Lub/+aRQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5sMnxAa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A74606A31A;
	Fri, 11 Dec 2026 17:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5sMnxAa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D4DD1F01562;
	Fri, 11 Dec 2026 17:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008601;
	bh=5xfoGrpWxaekwdc7bayS3QXrdgbkrOtaDRv0gNfjXds=;
	h=From:Date:Subject:To:Cc;
	b=S5sMnxAaAb/sdBW72WDOJ9dkpnWoRDVH7+K0uiY/qJUXds+oGWITb2LnhDLXJuodh
	 nmL4u+smWYPCiZtWZSJO8IBiqa1Y23xAhTjT00fWjjizdG0ZuhELRjDD0U6E/sb52C
	 QD8u2wYxgKYrdHeAXj0NRE5whUg7c5WOxDKout918P21TYIl29sZnos8tjYo41VquZ
	 MzEMM+6SKGJQ0+mfC1ohoPaJR5qhNybylRbI6d/mtekDKRsOtyx3oGEOCJxjDHLmG2
	 PFj16UllzcY1gTzJPpu826zggK36chsi/4fgapLkmcoX4UbRbYqY2h1goDIvJRMq74
	 ha1NVH/Tsdx5Q==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Fri, 11 Dec 2026 17:03:17 +0000
Subject: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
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
Message-Id: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
X-B4-Tracking: v=1; b=H4sIANQsHGsC/y2NzQ6CMBCEX4Xs2ZLuBip48j0MB6xbqPzUtEA0h
 He3oMdvMvPNCoG95QCXZAXPiw3WjRHolIBu67FhYR+RgSQpJETRea773mlh7FuYDE1mqJRaGoi
 Tl+cYH7pb9eMw35+sp92xN1obJuc/x9+Ce++vlogqp1ylSIU6lygywZ0xM0kpy+LaDLXtU+0Gq
 LZt+wJcHe12twAAAA==
X-Change-ID: 20261211-krealloc-fix-f41f4f290c0f
To: kernel-team@meta.com
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>, stable@vger.kernel.org, 
 "Harry Yoo (Meta)" <harry@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@suse.com>, 
 Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0

From: Sang-Heon Jeon <ekffu200098@gmail.com>

If SLAB_STORE_USER is enabled, the requested size is tracked and
kzalloc() zeroes only the requested size.

But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
the requested size up to ksize(p), which might be non-zero even if
__GFP_ZERO is set.

So copy only the requested size instead, like krealloc() already does.

Cc: stable@vger.kernel.org
Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
[ harry: use page_size() instead of ksize() for large kmalloc. ]
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
Changes in v2:
- use page_size() instead of ksize() for large kmalloc.
- Link to v1: https://patch.msgid.link/20261201165256.1286791-4-ekffu200098@gmail.com

To: Vlastimil Babka <vbabka@kernel.org>
To: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Hao Li <hao.li@linux.dev>
To: Christoph Lameter <cl@gentwo.org>
To: David Rientjes <rientjes@google.com>
To: Roman Gushchin <roman.gushchin@linux.dev>
To: Michal Hocko <mhocko@suse.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: kernel-team@meta.com
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/slub.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index d4a5985e8356..e27a3f00a295 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7249,10 +7249,19 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
 		if (!n)
 			return NULL;
 
-		if (p) {
+		if (!ZERO_OR_NULL_PTR(p)) {
+			struct page *page = virt_to_page(p);
+			struct slab *slab = virt_to_slab(p);
+			size_t old_size;
+
+			if (!slab)
+				old_size = page_size(page);
+			else
+				old_size = get_orig_size(slab->slab_cache, (void *)p);
+
 			/* We already know that `p` is not a vmalloc address. */
 			kasan_disable_current();
-			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
+			memcpy(n, kasan_reset_tag(p), min(size, old_size));
 			kasan_enable_current();
 
 			kfree(p);

---
base-commit: 4eee01b1742414277e0b4ff1049f2402bdddfd54
change-id: 20261211-krealloc-fix-f41f4f290c0f

Best regards,
--  
Cheers,
Harry / Hyeonggon

