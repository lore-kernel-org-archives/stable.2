Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798555437;
	b=a1TKBjju1HswxTakrknguKVdi/CsjdTAC10PkhGe6aeMBGT4BqfQ+Lh7Woi1/cBlGDIV
	 iDTB54EBG1LQArTbyFJu9O1C4a6MZQINxnfDvqKwMDaESa1oHFlGAo+VgLyvNLlBlqbbd
	 9NQ6gzFp30tcwW9A4Sne8TRNnWlsKX2O7oZhcq/HbOrGUcql9rlYaxafjmOoOGQBuxp+8
	 umXU3lMXPOsgAM/DVmSn9SnubpVxEAA5ehshi+oTxhSeYAxtw3q9h3rpw0VsXonmPLKH+
	 KDaEXYL/bXFsxurp5slLxkCyBgsMzkCAF7ZPgaeDVrqkMx0WNoPlKQQZTCgnf3gYrCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555437;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XVgkb9EBWFGLzRX9FRpoSZNzqluE3qQTN0bgNBVJrYI=;
	b=xpox5h3I6lF2U4DywqM3OvjGTt4ogeyhfez7boDgz5Dz9+e5usqKIi5Gks3BxUtWi79k
	 saoP6W1maDrT1ht3zoAwMu6kJJmelJ3Hbe0loEYb5qP8e5KVqfMhQe3M2zXs2Pg+WmXbc
	 FEnynMChs6amZpAFU58s99+p/V62yToZ+e3+Rpr4Nx6bO0ruBTODMOlbisewfS5uIijMo
	 aESIFYam3f7nuoLAqWZ7eF1y1JfqZbyjuXLhxykUV1bXP/9NTJdHxsXFBl6w6XCgBFLVm
	 VhQdElczWjoJtn0pBgUHFDlBvMeothhTDPz9cyYT57kY3AOtlSVVF0X6A4Cw21y4dOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROtW6HIb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6F0606A68F;
	Tue, 29 Dec 2026 14:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROtW6HIb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798555437;
	b=rLnOyaeif426BTOlwUKJXXOpw+fqDDds3ip+kyGR0K5TQbnhc4bGuxAfPWF12qO9oWE4
	 SvIJLysDO3AjpU5aYcRewZwJyKdO8sThR92p9QKFH7HqaVZRA/4wgX2u4KEwulHWdwA+V
	 xWSc2pHnT2pLGK9X4odSHHENRl29PWdGC9Efzh2+Rf0TiPTY+FCmNkH7WP256cuJFlJ0l
	 OziHwcZMrtE6DLsnsQWksXbCPANKHD3hNw7gfVyGfiquKAlpGjg/GrcrKvRWp76Vgd6F1
	 ggaCuTAaPUBDzLRC8ToeY2CdVjZlPLI2ECglxESOPe9ykIvsKC1Hl4zBBhGVKgfD1Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798555437;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XVgkb9EBWFGLzRX9FRpoSZNzqluE3qQTN0bgNBVJrYI=;
	b=RBW5n8SohTzFkg+TXzkxcwwRtr1jBWllw0cUAY/vnDKfWqXG6eI6IjgcZQlmXDJXA9FC
	 USFqJlKINJlXXUgu3TzXLgAKkaWxLofqUy53f2VnWGGYrqD00IoY4c5dBtP4poo8kJCyd
	 pWXeBxfIdR26nKWYlpwuhNfAssJ+3FH80cgVwXN163LNLvrJqDS+R4UzsFWKEK+YzFWHH
	 AaxWGLDL56HvF9LXNn79guiuGJFQXUy5WY0je5W4TLkneYzBXAAic7PM7zBc+MIYbaY81
	 FasfBDXBekj2p+kY4A6oRqAl4+WMXnn4ntRsYKDtYFRV/narppwwR2OQCvaTT3UgttQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1FDAC1F000DE;
	Tue, 29 Dec 2026 14:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555437;
	bh=XVgkb9EBWFGLzRX9FRpoSZNzqluE3qQTN0bgNBVJrYI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ROtW6HIbOZ4CGhCn1OIT440i/V9JCf+QfTHpmrEEcWOT5s7Ph2fD0TrxEDhk89Dfz
	 jIhTjAvm+NECmPYQUA+s2Hra+WdScZV+JSRI+uSHCPZoOMZ6QndHTm80g4X2t6hB+r
	 9bfnoHnwqQKPQpz7xvvttDxAygz1wrwxs+/hyj64ifk2mzWyLPJzY3n5ULo3lSPjmV
	 znLMho7+yVWjRtdKUR/c7AKCVXwyR35dloM5r0DiJwY08FH/+6TJiz+hqa/di0v4pN
	 wtvSeqvd1sngeAlQMuDRsiMj5QAgfeG9Iv/Oc7t52JoN2eZcWdDyu8ix7U9E4aD6ht
	 +e7oM9CId6uwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A6119586FE;
	Tue, 29 Dec 2026 14:43:56 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Tue, 29 Dec 2026 14:43:54 +0000
Subject: [PATCH net v2 2/3] gre: set SKB_GSO_GRE_CSUM when completing GRO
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
Message-Id: <20261229-gre-gro-csum-v2-2-5ce71096ac65@jamessawyer.co.uk>
References: <20261229-gre-gro-csum-v2-0-5ce71096ac65@jamessawyer.co.uk>
In-Reply-To: <20261229-gre-gro-csum-v2-0-5ce71096ac65@jamessawyer.co.uk>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 Alice Mikityanska <alice.kernel@fastmail.im>
Cc: Alexander Duyck <alexanderduyck@fb.com>, 
 Brad Fitzpatrick <bradfitz@tailscale.com>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798555435; l=2338;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=8G41dUtWFK2UOMhf2byqkdVJl3F0Xp5up0rnIu+6Q0k=;
 b=kZtG4odwBURIEqRMKSl6YgRCnn3WlURoDr9f7kcyoeiuxHyXSUddHk/ANUMwqOzdKEoCCsCdq
 bbKIwReyKUfACguMk5zsCVBXTNSDSgMQD5MlQDdeknVenJZJWNKzqe2
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

GRO merges GRE packets that carry a checksum, but gre_gro_complete()
marks the result as SKB_GSO_GRE even then. If the packet is forwarded
and segmented again, gre_gso_segment() takes need_csum from
SKB_GSO_GRE_CSUM and leaves the GRE checksum of the first packet on
every segment.

That value stays correct for segments of the same length. The inner IP
and TCP or UDP checksums cancel out their own data, so what is left
depends on the length. A shorter segment, normally the last one of a
train, gets a wrong checksum, and a receiver that checks it drops the
packet.

Before commit 2e598af7135d ("gre: Use GSO flags to determine csum need
instead of GRE flags") the segmentation code looked at the flag in the
GRE header, so it did not depend on GRO setting the GSO type.

Set SKB_GSO_GRE_CSUM if the GRE header has a checksum, as
gre_handle_offloads() does for locally built packets.

Tested in a VM that routes trains of 15 full packets and a short one.
In every test where GRO merged them, 38 to 40 of the 40 short packets
left with a wrong GRE checksum, and a GRE device with icsum dropped
them. With this patch all 640 packets of each test are correct. This
was the same for inner TCP and UDP, for GRE over IPv4 and IPv6, and
with rx-gro-list. A TCP transfer of 3 MB through such a tunnel had 22
to 47 retransmits before and none after.

This issue was found and the fix written with AI assistance (Claude).

Fixes: 2e598af7135d ("gre: Use GSO flags to determine csum need instead of GRE flags")
Cc: stable@vger.kernel.org # 6.1+
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 net/ipv4/gre_offload.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
index ef8c49145d80..b5dbde09fd1e 100644
--- a/net/ipv4/gre_offload.c
+++ b/net/ipv4/gre_offload.c
@@ -247,7 +247,11 @@ static int gre_gro_complete(struct sk_buff *skb, int nhoff)
 	__be16 type;
 
 	skb->encapsulation = 1;
-	skb_shinfo(skb)->gso_type |= SKB_GSO_GRE;
+	/* gre_gso_segment() only updates the GRE checksum of the segments
+	 * if SKB_GSO_GRE_CSUM is set.
+	 */
+	skb_shinfo(skb)->gso_type |= (greh->flags & GRE_CSUM) ?
+				     SKB_GSO_GRE_CSUM : SKB_GSO_GRE;
 
 	type = greh->protocol;
 	if (greh->flags & GRE_KEY)

-- 
2.98.0


