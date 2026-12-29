Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798555437;
	b=ri1ILNikXicpWfNiRhSFaTy/619CpRQBg5ZUSNtpwr+Q8SyLEYeuFKjnQiET87bIpMfE
	 DcnFVy7hBr2UpaGHzs/0jJh20S/odJb91if8A7IWz6/yCpIDM/RtlbxA/CqbbBirhIzKL
	 GzWlnLWvSPhdm1ixCsROD24LRNmS3YEhgyAtC/nGyI8pUyPBq83vLzyDBUD5o1zLrgWqY
	 JEN4eO36n8CEcDZLW+0DYC6/0ALNUsCupeoQKYUnpAdYOK3zKOrCbYu7dAqKxaQHhFshK
	 wj+NU4BMLiqdPXEg/GOTvxR+qSQ9HaOJmNzRq/pjWDPYt6hjmhzVNh+z5DRKBI3vFIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555437;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zJ3vDe4Mn8x9RARvL9L1dzkj8AqwMaLhwtQTCRFzGNc=;
	b=QKnadSsjleJyiYI0b1rt5fGiCu7cifzku8ysR6oD8tNEc2IjVKwPx0c9vfb+HXDylwTX
	 l7eQrPiELB3F1XiVEoFaCHmSAxIRmho5CGmtTwNGoNdRhdEuIBc6QGYZaxgRpPMluYxCB
	 L1jTJbdFQ9Ukbsjwi4XKoEJMOU7FhHrmq8GOOd7JXGnAKAIJjEchGyyl8Ltj1T0slck2p
	 DyG7HKa2cXvk8SxKcIFTf97SZwexsbGu14/GtH5SHAfbJrDXpDZ5alUp2Jrpgifm05T1d
	 YKcvwbwI3douxdT+KRkE6q1f9vk022URkOO85NHWT0LaOW7jQqnMgduizafCN4IeVCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0oYlwLT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87ACE606A686;
	Tue, 29 Dec 2026 14:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0oYlwLT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798555437;
	b=u9QculWU2LGuJNeK9bQArRviKTcAe4aGnx4YanzHttguwUmQ3NWiSodiDJuKM8dm0sLt
	 qMaZsPtvjAo59HaeXaIn2L3jLt9wWwAdE1yVy/JNoNKwLuuYGjEaEQOG26nvPqaOQbHcq
	 OdqN6B304cJnZkq+7lzgA/Y+9vTOPcGy1JxzoGBv/j8d7UtOKuAqtFB36vvWxqtnyYlcc
	 BydeR0xdH3T8L0FsQg01j/HcBjSE1K8V1gtzwSnElLYnQ+OuFP5ewEl7XHMEM2/YD14DZ
	 DQztSaTOO7DdkmMgp4dOAwVdgf0YEJot9fJlOw4Ob+SK8ncgnhDanrKKqxyYkQH8D8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798555437;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zJ3vDe4Mn8x9RARvL9L1dzkj8AqwMaLhwtQTCRFzGNc=;
	b=p8MCbuu215iSbi9KnQmpTg9b4efun0DLH2tY8K+eA9FSGNxP/zLUn7JJk/P1/L/Zygdb
	 QbOZWsPLOXnPsvJ37s4fg3ZXKRYFyY7qMoxVf8Mv+vqvLJnVktdNX3fYUr+F6+nlBZIrs
	 hV5kakSB2b+jo4lI+tl9Gtge5mEKm+M99OmnT7lD9HSLwTos0aKB2UxmpZ0SADrRALjET
	 yGnChw/u5EMBnmIzjklk+hfD/UBbePW0LyItxq49H7GGkAOw0WFZeu7exoxNZ0DWyaHXK
	 8SRd4Ftod4u/++5t6/yHG/ZzhLvIb/A9TG4XR1kFerxqZv2nRkhXPd26RDXeUyaENSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA5D91F000DD;
	Tue, 29 Dec 2026 14:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555437;
	bh=zJ3vDe4Mn8x9RARvL9L1dzkj8AqwMaLhwtQTCRFzGNc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J0oYlwLTA1X2ra1ihL9M+rLLtp6f/NvNqwYAMYwzPXZWIy1B8bAv1dH52tODyyf58
	 T6Cn3HRxs36dX1MuivJL0quNEIlkjmErenPwSeO6qRKcM8XhLkVf5suv5vK5SJosZV
	 v9XanDSjJSw1YF+L/eTHrmDXvfrz7re0TPexcYP5paISsVjWKh/E5uDYGOB1Emq7cY
	 DAAVkcxDcLm92fGAFg0nUUcuenUvTsgR8LeMdDxh8auuKeLcPNYYH+4GFGrA7c8LnC
	 JU58Psl7m9C0QrSqJforYaBcEvUCmIG8Jg3MBcKUHVHTQd23JaQpY5C1YlIk1AdmWx
	 Pl4rPa8KlBgUA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CD69586FC;
	Tue, 29 Dec 2026 14:43:56 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Tue, 29 Dec 2026 14:43:53 +0000
Subject: [PATCH net v2 1/3] gre: fix the checksum of partially segmented
 UDP packets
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
Message-Id: <20261229-gre-gro-csum-v2-1-5ce71096ac65@jamessawyer.co.uk>
References: <20261229-gre-gro-csum-v2-0-5ce71096ac65@jamessawyer.co.uk>
In-Reply-To: <20261229-gre-gro-csum-v2-0-5ce71096ac65@jamessawyer.co.uk>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 Alice Mikityanska <alice.kernel@fastmail.im>
Cc: Alexander Duyck <alexanderduyck@fb.com>, 
 Brad Fitzpatrick <bradfitz@tailscale.com>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798555435; l=1891;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=Dp1a863IRqgay99lNq80kRx9ezJjLGdh/uABl0gUf7o=;
 b=jwKc/okTYTJgPOZY5gQnrPIsMwmHXXDLJzH7teWTsHHPxwQpPv7hGEvrKXIHTIur6QplT6fMI
 QcpaPeqLL7KDDYh2oi1EZUTQm0Gi4p0EQiT4CQXzer6gKPWJpsN3B7t
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

With NETIF_F_GSO_PARTIAL, gre_gso_segment() adjusts the GRE checksum
seed, because the partial checksum of the inner packet is normally based
on the actual size and the headers need the MSS size.

Since commit 5f17ae0f595a ("udp: gso: Fix handling checksum in
__udp_gso_segment") the inner UDP checksum is already based on the MSS
size. The adjustment is then applied on top of it, and the segments that
the device sends have a wrong GRE checksum.

Skip the adjustment for SKB_GSO_UDP_L4.

I have no NIC with this feature. I tested with a dummy device that
advertises the same GSO features as ice, and checked the GRE checksum of
the first segment that the hardware would send. A UDP_SEGMENT send over
a GRE tunnel with csum had a wrong checksum before and has a correct one
now. TCP is correct in both cases.

The fix was written and tested with AI assistance (Claude).

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179849878938.2435140.8491465395640622703@kernel.org/
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 net/ipv4/gre_offload.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
index c8129782d39d..ef8c49145d80 100644
--- a/net/ipv4/gre_offload.c
+++ b/net/ipv4/gre_offload.c
@@ -101,6 +101,11 @@ static struct sk_buff *gre_gso_segment(struct sk_buff *skb,
 			partial_adj = skb->len + skb_headroom(skb) -
 				      SKB_GSO_CB(skb)->data_offset -
 				      skb_shinfo(skb)->gso_size;
+
+			/* __udp_gso_segment() already uses the MSS size */
+			if (skb_shinfo(skb)->gso_type & SKB_GSO_UDP_L4)
+				partial_adj = 0;
+
 			*pcsum = ~csum_fold((__force __wsum)htonl(partial_adj));
 		} else {
 			*pcsum = 0;

-- 
2.98.0


