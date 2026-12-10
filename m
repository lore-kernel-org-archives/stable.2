Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916678;
	b=ap+sEfnjsFHlFQOL1cfxf4xSN4FYF/gxQB5ZFKdeCB/JJUvWbVH0ghWYrESnYL1DQghG
	 syppplDP/YPK3V5f8cAJGOa4S5fUeMI1M6XXaI9JXcIwUXCcGQhJANe3KfkURMYTtG44Q
	 a82kFgNl2wyxfKHwgouxLlzSDCeOhL6BkoYSyeU+69kmVePWRaIhzTiEo44zyCjCzvBJn
	 w1+5P1ZmlUf+aIK2AZu2JXyIL8mSo2ratVXsGgdh5PtIfOqd5g82zUFazOyPRYiwO4w3u
	 541q/2riER7udEmQc6MvCgeIGyMYiz4BiyJyvJe1gro8TqHUNgQmjySd3gUEwefgAwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vT7uBcckjpsi+cPlNy3KwGiKqp0WLiskYE0WWGR1EH4=;
	b=vbEnKiY9dXhke9FnhZBXI7y3IJj0rlROMpIP6xd4AJZ9uK8kGT4RzOIQq3oMhz9CwAEc
	 dzJmDjpTKa5BgiZsOTa9ArAmODHo7sNTploOMQ3wn7yPuI4B8QK+YtCqLmeOqsOVEJz2v
	 bIxhPnAHKjZZI/PX16KYp9sMhp0nvcsIyp+oJJeqKoxDJ4lW99morj28po1tNLGXw3wQl
	 v20QUdBHJie1Fp5llkBNDEsHrH2eJnwlTYwwhJSnFQQcE8K30SwuLBEQdspnFxO8aEVzc
	 HjUdG/cYctuzBCuDp+ZdDdSw5BjHwF41C5U3a2SmyO8b8dW3MLhaC6v18+xhEBIYUQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CePyEIK3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A961F606A33B
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CePyEIK3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2CED1F00A06;
	Thu, 10 Dec 2026 15:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916678;
	bh=vT7uBcckjpsi+cPlNy3KwGiKqp0WLiskYE0WWGR1EH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CePyEIK3vKl2JNOegYsfZOWTLi6HeZ/OOtyyOl72leQQhkVmzb7D+jC/c7FVwrMVA
	 r+lNfU9/hAN1YGGZTTTKGLnUXEttM7QW4ezDTcTQ/5KxSTUMAqxV2ZPHCh6FIcWYh/
	 yFa7x8ATVtM9rysTINtHIqTPLTYgpThPZKog83f+gizHllMheIJ+XV7elT1hHqRMTS
	 y7VURkwpLvvL+AQefeLNNyRgpMOnhOC/0DB0ttOxm7PS6/vxSqiyZQHEtmiw8Md4ZN
	 YaoOvInptAuO9L+yBntLvI/YDUGtjX871BzwAZyUgz8300xZu43C2TmoIyb3GKSiSE
	 3eVLKe2AwK7Xg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jason Xing <kerneljasonxing@gmail.com>,
	James Sawyer <jamessawyer@outlook.com>,
	syzbot+f16c1b285c9f63994eec@syzkaller.appspotmail.com,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] xsk: set network header on skb at generic transmit
Date: Thu, 10 Dec 2026 10:31:16 -0500
Message-ID: <20261210153057.3420243-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121031-molecular-finishing-fa2a@gregkh>
References: <2026121031-molecular-finishing-fa2a@gregkh>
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

From: Jason Xing <kerneljasonxing@gmail.com>

[ Upstream commit ef7bf0628915c18d9391fb0c1fa78b581ab2c4be ]

When constructing an skb in the XSK generic transmit path, neither
xsk_build_skb() nor xsk_build_skb_zerocopy() calls
skb_reset_network_header(). After __finalize_skb_around(), the
network_header offset defaults to 0 (pointing to skb->head). The
subsequent skb_reserve(skb, hr) moves skb->data forward by hr bytes,
but leaves network_header still at 0. This makes skb_network_offset()
return a negative value (-hr).

When such an skb reaches a tunnel driver like ipgre_xmit(), the call
chain pskb_inet_may_pull() -> pskb_network_may_pull_reason() computes:

    pskb_may_pull_reason(skb, skb_network_offset(skb) + nhlen)

The negative int from skb_network_offset() is implicitly promoted to
unsigned int, wrapping around to a huge value. This triggers the
DEBUG_NET_WARN_ON_ONCE(len > INT_MAX) in pskb_may_pull_reason().

Call trace from syzkaller:
  ipgre_xmit+0x958/0xcd0 net/ipv4/ip_gre.c:658
  __netdev_start_xmit include/linux/netdevice.h:5400
  netdev_start_xmit include/linux/netdevice.h:5409
  __dev_direct_xmit+0x4b6/0x730 net/core/dev.c:4942
  __xsk_generic_xmit net/xdp/xsk.c:1079
  xsk_generic_xmit+0x277a/0x40a0 net/xdp/xsk.c:1120

Reset the network header so skb_network_offset() is valid (0). For the
non-CHECKSUM_PARTIAL case, unlike AF_PACKET, AF_XDP does not need to
locate the real L2/L3 boundary: an AF_XDP frame is always a complete,
opaque blob from userspace. So resetting the network header is enough
to restore the invariant and avoid the crash.

Note this is not sufficient for CHECKSUM_PARTIAL skbs, where drivers
derive the L2/L3 split from the header offsets for checksum offload;
that will be handled separately after this patch.

Fixes: 3914d88f7608 ("xsk: Respect device's headroom and tailroom on generic xmit path")
Cc: stable@vger.kernel.org
Reported-by: James Sawyer <jamessawyer@outlook.com>
Reported-by: syzbot+f16c1b285c9f63994eec@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f16c1b285c9f63994eec
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Tested-by: James Sawyer <jamessawyer@outlook.com>
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Link: https://patch.msgid.link/20261120073917.63158-1-kerneljasonxing@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Moved skb_reset_network_header() from xsk_skb_init_misc() to just after skb_reserve() in both xsk_build_skb() and xsk_build_skb_zerocopy(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 6fa2320f751c7..59955165de4e2 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -640,6 +640,7 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 			return ERR_PTR(err);
 
 		skb_reserve(skb, hr);
+		skb_reset_network_header(skb);
 	}
 
 	addr = desc->addr;
@@ -702,6 +703,7 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 				goto free_err;
 
 			skb_reserve(skb, hr);
+			skb_reset_network_header(skb);
 			skb_put(skb, len);
 
 			err = skb_store_bits(skb, 0, buffer, len);
-- 
2.53.0

