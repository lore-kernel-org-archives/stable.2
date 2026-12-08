Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752377;
	b=yAkLHdeMnB9DjSFLslLav/vq+LWjgVTdZPGlU7vuVuYj8LpOqwxGhaAm/BLd1oaBIw25
	 lETWDczYzHebmcCaltFjiCiwUUQcD9CWvyaeS8uUNF2xDkJP2k0S2QPOgmtWOd85i2yO4
	 wermWbKZPgu8cn1TpaW1v7/OqtoUioz7HI6vxj3+MjtIGV10jRnmT6B0bA04hZygnYd8K
	 gqNOHfO9FCCPWPUpTj0i58YwNuaLfokZZoBlxPNh5Hnz6BJyj8RgUDWSFz1kejWVb6ROO
	 k10ye+krT1ShFycJPymy1IJcCfq01hN3SOgPAMPdwVVRBp58stbu95JO0yQcDvtUkbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sTa+Tv7FJtNE2Slz3ITqAw9oUhsZ/5cPrppdBZqlqnQ=;
	b=umS3Ew9cKpDbHHGgLo2zBIppTSvazCbZEiiIaPbVELnDKG56qBfOSJiZ37huJe4g1DK2
	 wivpJ/RYnQrKogdXPSwPnDQojMOQ1eRB2l9KBoSRBx2Q2BZW/bTQZnUn1fGlVCXO0+l2m
	 Ik8cL4kH+2cG1LToTiOAm0O3idtpztJfKJ5eDibE35KR8gphWSWRpQRpMJEo1bidjH5qx
	 IxjXdja+T0sUXHBvyRByRnNnQx3syCSPw6Dti2OY7Z5MAHMX+IXV8Cko4yjQjp0bpK3A8
	 utSdAsGfvEt6oaAADl9EgAO6WYBzwcrMSzO0GH2Wt54upJo0zAzhJqGakZmEO2tV0Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M+l/hfpw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCB2606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+l/hfpw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DA61F00A04;
	Tue,  8 Dec 2026 17:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752376;
	bh=sTa+Tv7FJtNE2Slz3ITqAw9oUhsZ/5cPrppdBZqlqnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M+l/hfpw9kWnNTzP83DhJo6d2zfi5LWRyz7EFNRTMGGjlN1Fwd2C4u3KVAK5lOM55
	 YLMdbALQ/y4APe3xdxysgKNs6PTDgE9oCPYQSYxDvTuaiLIKUoC4VZS8Qh/fsS5Ewj
	 yaNIRFYtBsFfWh5w4/KNK72p9xE08oAXJLUW4rDWTpYwhxaOAzUf8J5gTgSwFwvuhx
	 4DWX0LBFmcvdSgQIW02NBtSjHo+KQUzTR/IG1F6o6dEoDx48ZR2luiU/EDl7Y9yhJ6
	 XMZARviBnUiZ1Qoy3gVWze8DGXxxU+ZEImpM4o9YqXbbDGzpLOHKlGqAiWZ+CQD6V9
	 9roq6yLW9kBZw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Michal Luczaj <mhal@rbox.co>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] net: splice: Drop unused @pipe
Date: Tue,  8 Dec 2026 12:52:53 -0500
Message-ID: <20261208175236.3247733-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120756-degree-immovable-48c7@gregkh>
References: <2026120756-degree-immovable-48c7@gregkh>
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
index 457485cdaff07..6711f0e423efc 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2925,10 +2925,8 @@ static bool spd_can_coalesce(const struct splice_pipe_desc *spd,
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
@@ -2956,8 +2954,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 			     unsigned int plen, unsigned int *off,
 			     unsigned int *len,
 			     struct splice_pipe_desc *spd, bool linear,
-			     struct sock *sk,
-			     struct pipe_inode_info *pipe)
+			     struct sock *sk)
 {
 	if (!*len)
 		return true;
@@ -2976,8 +2973,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 	do {
 		unsigned int flen = min(*len, plen);
 
-		if (spd_fill_page(spd, pipe, page, &flen, poff,
-				  linear, sk))
+		if (spd_fill_page(spd, page, &flen, poff, linear, sk))
 			return true;
 		poff += flen;
 		plen -= flen;
@@ -2995,8 +2991,8 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			      unsigned int *offset, unsigned int *len,
 			      struct splice_pipe_desc *spd, struct sock *sk)
 {
-	int seg;
 	struct sk_buff *iter;
+	int seg;
 
 	/* map the linear part :
 	 * If skb->head_frag is set, this 'linear' part is backed by a
@@ -3008,7 +3004,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			     skb_headlen(skb),
 			     offset, len, spd,
 			     skb_head_is_locked(skb),
-			     sk, pipe))
+			     sk))
 		return true;
 
 	/*
@@ -3019,7 +3015,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 
 		if (__splice_segment(skb_frag_page(f),
 				     skb_frag_off(f), skb_frag_size(f),
-				     offset, len, spd, false, sk, pipe))
+				     offset, len, spd, false, sk))
 			return true;
 	}
 
-- 
2.53.0

