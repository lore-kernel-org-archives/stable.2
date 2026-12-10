Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916190;
	b=Q/I53mm5gPQ+Dx362fJCjGvv3iYPKb7WvHKMf+iWtH7hmpgh0/AuFymSgPgwf0MArM9z
	 /vXCFcTW/Hg16E3x7VqaEszcV9KDv9Q3XE7B7OMqf+16vj+RFvs3bbKm9LHk2xKwC7eD3
	 16mocpPw/xytkafcUapQBLXwwP8qeeI/QIHVCHJCKRNhfAIhF576JMScryNnG84itp/Uj
	 UFvFjYI9puwoKY658RC4PL9lW+fbFvUalzrVP+yy3nUxTRxbkQDzp9Kt2ZI0GPhGfpFIA
	 KMUGf3xusQ69Sp5Fo10q4h+WU5tlfIn/GFdmN05yvkCCJnJ3FthzFsiB/o67LBbqNGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eYBtwCay43jlcoMGcI5ALKFmTAJ6DsN2QId6PHw1aio=;
	b=UuwV69Erg1cDPorW0uqUmSc3R6bA9Pt+toKSnn32v45046ecTtX+/YFq5fryhQ7mpptK
	 fGi0CNhdhgIiyyg6DtMQHAI1m8dk+rWqER43hu7vOgrEWBgJxOVDroykFLY8mH+TQOh78
	 aa7hjd9bxuGc0eJmCfDIAbXE2Rp/PzDGth9L2HDi6tV48ofOt3TDJkzuQHIlkSA2odKAu
	 ncmpniJei6dOuh99bBFGeWdBrfrxPz1oG5I+h6PNXCSH1qxA3EG9vruwQWJgijQvCvHtu
	 H1SrvgGhbP74nRo2yXjcVuhpVKUbZBLcGQKE65eKLlxSDcnh6Rw4rjsSFuCo43rHcIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfZ+onki;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A17606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfZ+onki
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02E0B1F00936;
	Thu, 10 Dec 2026 15:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916189;
	bh=eYBtwCay43jlcoMGcI5ALKFmTAJ6DsN2QId6PHw1aio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mfZ+onkiojIRrnaQTdbG3LIzNIlwREaQSwKOnv7RgbpcTrEqBQqAQhdGARbSwhthi
	 vVz1rLy1HWC0PqdCrg+RVf6bMAhhHg14jEiORzXspgyjW+Z3WI6JhAXv0bbCbX7yxR
	 l0OAOTxHVZLw8LO1m52XA68lPLG/ztJFN5FJ2oe62Ri8d+JBy9wdvfub5rCYcbFZt+
	 pASGH1nUOGJHf6CS3fvcNTI/hfsooThUgrO7BK3OvPaeI7dIY14npnNEX0U2GSmaOu
	 mTjzn02CYwRft6IGaz+ng/E1Dfdz7R+oh0qtXjlBbf+Hc4xITOirYV9g9u4FTMNI4f
	 P30gvbboPdrzw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jason Xing <kerneljasonxing@gmail.com>,
	James Sawyer <jamessawyer@outlook.com>,
	syzbot+f16c1b285c9f63994eec@syzkaller.appspotmail.com,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/3] xsk: set network header on skb at generic transmit
Date: Thu, 10 Dec 2026 10:23:05 -0500
Message-ID: <20261210152224.3390827-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152224.3390827-1-sashal@kernel.org>
References: <2026121030-siesta-vagabond-1491@gregkh>
 <20261210152224.3390827-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 674f86de1924d..c3e0031b5ee31 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -860,6 +860,8 @@ static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
 {
 	int err;
 
+	skb_reset_network_header(skb);
+
 	err = xsk_skb_destructor_set_addr(skb, addr);
 	if (unlikely(err))
 		return err;
-- 
2.53.0

