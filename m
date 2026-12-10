Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917170;
	b=kgK3y7SOecVh5JtkaPUBLoYRhFQ5PZq9/l6fcDl48tjahYCZfH5X4cPvkAK1uBgwgK9L
	 Fv7pCP3RcCoVqenp+G3eymNlybvcF5xvAqPwvnmTlIQWRfwXD0mfffiEtGSEhYUh0P2XX
	 B3SV488xJ28mXLGxaGPh73bMnqsEh5+7rWJuQWKIof9UdaoIa7w/winL8r1LrlsRXIqH8
	 8pXPkQbCM+jyXAwQuZ+SI3WIdkj8NM4Dd8d1OmUNR4avv6cWy7403quPy6Sy2v2xET+tG
	 /asUqV80Etxj2ivTbUjmcLCwdcXyv3mWbtmmdUVszglhkKmGiZLGd488O01OJ5jZcfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A6KB4I9OaGmGu9gCnK+i+hxNlzM0HoTOqshdtiNG8Ik=;
	b=Eh+Gscw5niegJTyHbjPs/ESNMhHt6CKP/WJOxfF+7qrPAzlTpB7URKUlKfN0/XFqmhvX
	 Zz8RTOKcwhTMLF80Uh0ZBdN76L8nep/VdkRRw00UJzE3a10QrgJoRkpSygyrtbJN9bo69
	 kl6RcfoSr8mKjHMcXoDYdMuNldrNE6UkZMJfzBjts0AZShcIq5j24nXXT/dqhPyfJjSzb
	 MTMFTSekE7XvOd60hBXUAqWAQaB1LPf6dpxmJjOMGJ2Wm+L/uhXNhmXmCIes6bCQq/eBx
	 rdTNaDlVAKqeFGMchggP7iG6WScFpDwoB+r2zLYSJ6/TwgDnRVgBi1MtjjQEtw5qNPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyLV8as4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B78560A2616
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyLV8as4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66C501F00A06;
	Thu, 10 Dec 2026 15:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917170;
	bh=A6KB4I9OaGmGu9gCnK+i+hxNlzM0HoTOqshdtiNG8Ik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YyLV8as4TqfHutwQ2nYHE/g8zETaOB3I/OIyD4qKzfdXO6bhTbCF1uL/zyEZWRC2w
	 ta45NuPp5Iu4d5Uk0qXD8+Fya808Qtsx1Y34P+kBzGcEF9kamHF3vD4SKnUfVdgx3o
	 FR+yTiD+EWOxjoGvUx7iyem2ODxduMnY19KJZV9fltPbzNmw50vRqv9qcfdZRrW56G
	 jjocvRFDNB5qsowxXlEhTts1LBuC+J3A0+cXCK15kA7oG3I1k8nmWaHHx6TQ3g3Ci1
	 J8QoY/+TjSlQOTG4ZAv9UMMi2Bu7KalikctvA5+9YMh1PqNxQI/E5wgmwpUETvmdor
	 1nD7HG2pE5V5w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jason Xing <kerneljasonxing@gmail.com>,
	James Sawyer <jamessawyer@outlook.com>,
	syzbot+f16c1b285c9f63994eec@syzkaller.appspotmail.com,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] xsk: set network header on skb at generic transmit
Date: Thu, 10 Dec 2026 10:39:28 -0500
Message-ID: <20261210153910.3475994-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121031-mashing-humid-7889@gregkh>
References: <2026121031-mashing-humid-7889@gregkh>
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
[ sashal: Moved the skb_reset_network_header() call from xsk_skb_init_misc() to the point where the copy and zero-copy paths meet in xsk_build_skb(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 44115a24c69f2..4f59fe3dfe6da 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -503,6 +503,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 		}
 	}
 
+	skb_reset_network_header(skb);
+
 	skb->dev = dev;
 	skb->priority = xs->sk.sk_priority;
 	skb->mark = READ_ONCE(xs->sk.sk_mark);
-- 
2.53.0

