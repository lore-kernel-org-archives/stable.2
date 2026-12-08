Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752605;
	b=J5fh8uQzDYJv4PHc9PY1U72OMv6TMRTxp5dR1p8yJ8deXoByWH1r4Y9ECt9MzG5gEAU7
	 GY+RNpa6E3BFxDMBWGW671qRN3COJLPWeMSFtkmLKPDreH/Dcm85NGNfLgj/ZRZFWgjTP
	 R3OnEyLtUdISgu9c/RhvbI9nKwJvCFh0Dj+V1plz6zfGM9Jy6ovGrZ43DOMHTcePLP0IX
	 TmKpM+Q3DrFVHQjzQ1VhmXN8R8hDTxGe16Sx6ODcawf0wCBq0JSi0/0RT167v380iSd4z
	 a0ShWiA5bB/5ArzIvUS1O8GU4Ttt5gu6cdprl1Rv9Hbqn2hOfeJ0v7OMB4cDlAue5yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zMJPYC4oiJQa2tcexjPM9NxGH0mtxz+jMplW01s7SEk=;
	b=28tZskqC9oS+xLotDWp16rQD3Ko6IpinjG0wOoW5UlcTUksA/AoqzyGlT4cYB+bu2W3C
	 qrO2w/+qT6XSYAFrPa7w0hNpOMVOTJPSmGY7A+dEmVgwroUow6IQxMVnvsek5mouuz6Od
	 xTcIzgevKAZXCWceyPE04i1yTYu/SGhz2Oc/ilUcRsJcRlnBlb+h6QqXmFCuLGbl+iyJL
	 LmD/sHI14eFSjPCAOgBESKC/aQo3WTHHAzaxGrmgXYei9w0PnoLL7HLD8mwvyfNcBwJaA
	 adnmMAZA/P1jRscebzuCzXwpJxl+WrPdzaLGPsDwj2ONKwtOd6ueybLU2WIP5+5shtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvyORFHH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53830606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvyORFHH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5B21F0092B;
	Tue,  8 Dec 2026 17:56:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752604;
	bh=zMJPYC4oiJQa2tcexjPM9NxGH0mtxz+jMplW01s7SEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HvyORFHH5mUN16yt4MMlGovp6BICAmIldKzgrksmIX+EODhoKJPfcETDGduk0XVxU
	 7CX7HAQDFyzzXV8ry7b6+34MJGpkqKWWC579Z3aAKYWuVh5ugvr2MYChRW5tnBsPvs
	 wiN6wxpB/tIlNgiaen1RlzUrS7lpniNFsLDilNu52hhdUccThR+c27CLf0pQ1iVvmk
	 pbEitWn78xS5Ea7alRyemhMmy3Q5WozeuE2mQ/M6gBu+mTTBUeP6f6WLwo4aEHr4Q6
	 BpKjNW7R0S5RwH30hWrMr00Lhei/za+J22JikPMWmPALjMnNMqx2KmhnKk8PfYFoHk
	 nFMAnFgq7EJjQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Michal Luczaj <mhal@rbox.co>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] net: splice: Drop unused @pipe
Date: Tue,  8 Dec 2026 12:56:41 -0500
Message-ID: <20261208175626.3255822-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120756-broiling-eternal-64c2@gregkh>
References: <2026120756-broiling-eternal-64c2@gregkh>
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
index 423b329161df2..a0aa652a7a7cb 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2658,10 +2658,8 @@ static bool spd_can_coalesce(const struct splice_pipe_desc *spd,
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
@@ -2689,8 +2687,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 			     unsigned int plen, unsigned int *off,
 			     unsigned int *len,
 			     struct splice_pipe_desc *spd, bool linear,
-			     struct sock *sk,
-			     struct pipe_inode_info *pipe)
+			     struct sock *sk)
 {
 	if (!*len)
 		return true;
@@ -2709,8 +2706,7 @@ static bool __splice_segment(struct page *page, unsigned int poff,
 	do {
 		unsigned int flen = min(*len, plen);
 
-		if (spd_fill_page(spd, pipe, page, &flen, poff,
-				  linear, sk))
+		if (spd_fill_page(spd, page, &flen, poff, linear, sk))
 			return true;
 		poff += flen;
 		plen -= flen;
@@ -2728,8 +2724,8 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			      unsigned int *offset, unsigned int *len,
 			      struct splice_pipe_desc *spd, struct sock *sk)
 {
-	int seg;
 	struct sk_buff *iter;
+	int seg;
 
 	/* map the linear part :
 	 * If skb->head_frag is set, this 'linear' part is backed by a
@@ -2741,7 +2737,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 			     skb_headlen(skb),
 			     offset, len, spd,
 			     skb_head_is_locked(skb),
-			     sk, pipe))
+			     sk))
 		return true;
 
 	/*
@@ -2752,7 +2748,7 @@ static bool __skb_splice_bits(struct sk_buff *skb, struct pipe_inode_info *pipe,
 
 		if (__splice_segment(skb_frag_page(f),
 				     skb_frag_off(f), skb_frag_size(f),
-				     offset, len, spd, false, sk, pipe))
+				     offset, len, spd, false, sk))
 			return true;
 	}
 
-- 
2.53.0

