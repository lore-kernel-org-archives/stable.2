Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916447;
	b=ktmItkAQJVIr8ncI9YMBHtU8V3RU8wSd9uFGcY7Hl3oFzkYdk9X5IaphS0AU6jehHI6h
	 M+zqACN9U3jkyxcEw5qo0ugra2l7sd74RSFScA0o0djjMR9U4avilTxSlYppCqj6klDDb
	 mDdT+x4neNdvglLN+by5Gnwj7A25GB+PQxyrZNQLAzpDq/f6iaAv+XyvhdOMS5rS02aV4
	 LDUW/aN9iDU3bFkw2At7meBzUlrIxO7HSKQW5MrrrLDD8d/39K58oLY+ujojWiNorBKj6
	 FyZRWAZFSdit+ldoakKlq9qYnByerRPE43jr+Lt0WCoyJVMmNPS2caLaAmOHvmPeULA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916447;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1nn4pghaada0QO42EBd4sEWjonhhAP4qmc0gIjBXl2A=;
	b=gYUH5G2xxTYTBeqKwskBwn9WSU7ITQli3BEx0HmSEGiPNt6lfvyqTyFY3Pk1+I7RJNfc
	 TlQSxGGFDkBQ3Ksr56QgP/c9EKu9j09McWkk3KaQXnWpIi9ylosnQCywNsfSntrClUOEW
	 jZMNy1fBxanX5zZUhATOQOQnAnOcuIrSK7MzobVeo88TcCCD6Sn6V3XxXVhKZDcSK6ufU
	 w+onvgb3+/h7SsJk87jKB04xcd3j7Ijuy7INdStglL/tZcrBpz66hAtGpdnuj/QfilgL2
	 iXgmmUKWHd3YbgFEBBNkw8EVeOLqvnxNKHrCTjUacPqgB6QOh1JX5ZaDmjz65OlNICQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiNX3Qzx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E01606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiNX3Qzx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79191F00A04;
	Thu, 10 Dec 2026 15:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916446;
	bh=1nn4pghaada0QO42EBd4sEWjonhhAP4qmc0gIjBXl2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CiNX3QzxUycTZTQlyF/AKSVTAnBGmnN2GgeFBn1J6yAtUamVnjIfx8iJP0vzFmWaL
	 ieSON1abgx08ePeGBd3FxKQ4n6TH3yoc4KU8DMfsjZ/lIML4YFKjejdT4hyhMjyKXh
	 yrQsX+4f+UTZ21m/43oVEQVC614JqmRq72K/aaXIoQ17scNCae2hbgrbalRdiyHltF
	 D8SZ9t3bQfIMJyyRxTPPUTT3JWULbiGA6hdNs6NsuCtL7g++5ZU7429C8r8bmTs87K
	 C6eNYw1d2lZUZTp9h8NO9O7pq6rLxfd2yRf7FIZN/MFd4TThRoGbBJSexlbSBU9NMz
	 K9afvWd5e0UJA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jason Xing <kerneljasonxing@gmail.com>,
	James Sawyer <jamessawyer@outlook.com>,
	syzbot+f16c1b285c9f63994eec@syzkaller.appspotmail.com,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] xsk: set network header on skb at generic transmit
Date: Thu, 10 Dec 2026 10:27:24 -0500
Message-ID: <20261210152706.3403706-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121030-tinsmith-blooming-f0f0@gregkh>
References: <2026121030-tinsmith-blooming-f0f0@gregkh>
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
[ sashal: Placed the network header reset after skb_reserve() in both xsk_build_skb() and xsk_build_skb_zerocopy() because xsk_skb_init_misc() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index c8dfa3464019a..81211ed74a319 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -814,6 +814,7 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 			return ERR_PTR(err);
 
 		skb_reserve(skb, hr);
+		skb_reset_network_header(skb);
 	}
 
 	addr = desc->addr;
@@ -881,6 +882,7 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 				goto free_err;
 
 			skb_reserve(skb, hr);
+			skb_reset_network_header(skb);
 			skb_put(skb, len);
 
 			err = skb_store_bits(skb, 0, buffer, len);
-- 
2.53.0

