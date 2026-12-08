Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752128;
	b=3c/NMlBbW1MLEVrKDCGEfco9ASfLv+esUyk2jjU4BMbRLaym2wcP8Pq/CBv2R96/8Xrk
	 j3dZTITVapk+I9/8rH/ic7y4+uTfE9WoWqeVB22H+FhkNgFJSbbQMauCJNmcIPHE0K4vq
	 QUslc45eCB33H9TIZcci4hAek2NituGoYmK1MvvEFQTj6vHIrsCwNaOpWZTy4Zdx7/uZA
	 i773wGaviHk9McdBrGIAp1OWw35Lv8YMZu+gFjwBTVRmfAhuT1DptSWe1940nY+zWTtGd
	 mFA1YHc06yYbpLyvKzxA9rEvHGtF3W339wJ8/Sj92g0sSDKQGn66KE9lJG3/980j/zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oJHlG9G2BlxOQsWoL1Iwkbwstb1w7t0tG5eEzw8d+9Y=;
	b=GGbOjVYYiSFimJyt+l12C6OBrYZfw+hwhXXSCnbA3I+FuBLF4SbX8f0WcbFKzTpTkcMe
	 0dM/8T95EUbfGNwj1b1w4DVO8D2kNmv+1VqpoWIuIQe+XAa0kp7GvxDBTlkNh/KybP6f4
	 HAqj+gklFwUKAQm/Adf76ybRvbvuqP3UCgMYQibneXxpxRMeXx/adzJ8wz6zmU+pORi+u
	 F50ft5jvBISVdDE0TaPzF3kljY1Q9Ac7OC7OzMy7v//8jfNyJ1mrlnznLnggrUCKkrULv
	 RdDtPMNjFJY2ecV04Fzn6YOqptDLav9vJWsAglg/dbkkQrB80IivPWJ707jT/ZjArQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+QWqlhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38EE606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+QWqlhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7E8A1F0092B;
	Tue,  8 Dec 2026 17:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752127;
	bh=oJHlG9G2BlxOQsWoL1Iwkbwstb1w7t0tG5eEzw8d+9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k+QWqlheAnBWnuPZ7qo7yIL6avlPvUJId7S/kPJYFQGbWiQqoGyaR3ku1EG3TxOBR
	 ueaDZrw6HQsjhmFL8IFN85z8Bbc1C4Tuwd0hhXKRBgrKWwcdL2YBR+DrV6ehBn0eKl
	 PLf/rgRyBCfH0pOL48VO65azonV05XiLucwp0ZQK/sahNRQANzZJ47fHxc7fuyIQRA
	 v7wqcVyqMt1mn1tML6EjESVB3JGFhFUaMddFDqRSN6RCrLeF9mKkWKHxRwHpkw3GhD
	 qUf6QH4AM+A8NjJjixfEEywihC0I3CmLGHQENog7NyQdTtCMDMDqR3sVWjGnq6rXpJ
	 yNr91Jr/MSXcg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Michal Luczaj <mhal@rbox.co>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] net: splice: Drop unused @pipe
Date: Tue,  8 Dec 2026 12:48:44 -0500
Message-ID: <20261208174829.3242454-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120755-uniquely-gauging-a0ef@gregkh>
References: <2026120755-uniquely-gauging-a0ef@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Michal Luczaj <mhal@rbox.co>

[ Upstream commit 1024f1207161bd1c9e3460d4ca94ab8f4f48519a ]

Since commit 41c73a0d44c9 ("net: speedup skb_splice_bits()"),
__splice_segment() and spd_fill_page() do not use the @pipe argument. Drop
it.

While adapting the callers, move one line to enforce reverse xmas tree
order.

No functional change intended.

Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Michal Luczaj <mhal@rbox.co>
Link: https://patch.msgid.link/20250702-splice-drop-unused-v3-1-55f68b60d2b7@rbox.co
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: ee511454c59b ("net: skbuff: limit folio refcount when splicing from sockets")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8458711360b77..54ce8392328be 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -3128,10 +3128,8 @@ static bool spd_can_coalesce(const struct splice_pipe_desc *spd,
 /*
  * Fill page/offset/length into spd, if it can hold more pages.
  */
-static bool spd_fill_page(struct splice_pipe_desc *spd,
-			  struct pipe_inode_info *pipe, struct page *page,
-			  unsigned int *len, unsigned int offset,
-			  bool linear,
+static bool spd_fill_page(struct splice_pipe_desc *spd, struct page *page,
+			  unsigned int *len, unsigned int offset, bool linear,
 			  struct sock *sk)
 {
 	if (unlikely(spd->nr_pages == MAX_SKB_FRAGS))
@@ -3159,8 +3157,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 			     unsigned int plen, unsigned int *off,
 			     unsigned int *len,
 			     struct splice_pipe_desc *spd, bool linear,
-			     struct sock *sk,
-			     struct pipe_inode_info *pipe)
+			     struct sock *sk)
 {
 	if (!*len)
 		return true;
@@ -3179,8 +3176,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 	do {
 		unsigned int flen = min(*len, plen);
 
-		if (spd_fill_page(spd, pipe, page, &flen, poff,
-				  linear, sk))
+		if (spd_fill_page(spd, page, &flen, poff, linear, sk))
 			return true;
 		poff += flen;
 		plen -= flen;
@@ -3198,8 +3194,8 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			      unsigned int *offset, unsigned int *len,
 			      struct splice_pipe_desc *spd, struct sock *sk)
 {
-	int seg;
 	struct sk_buff *iter;
+	int seg;
 
 	/* map the linear part :
 	 * If skb->head_frag is set, this 'linear' part is backed by a
@@ -3211,7 +3207,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			     skb_headlen(skb),
 			     offset, len, spd,
 			     skb_head_is_locked(skb),
-			     sk, pipe))
+			     sk))
 		return true;
 
 	/*
@@ -3228,7 +3224,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 
 		if (__splice_segment(skb_frag_page(f),
 				     skb_frag_off(f), skb_frag_size(f),
-				     offset, len, spd, false, sk, pipe))
+				     offset, len, spd, false, sk))
 			return true;
 	}
 
-- 
2.53.0

