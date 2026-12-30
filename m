Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671010;
	b=JyP0l5/DxshDa2gkW6wQVmE2mhHvydpX9u3JUKQbzpwVeu2oWo29qTo03JcaocS4T9Fk
	 lZ1Ghfk3Nm/Ms4bV4/FZy3YMbihU440CqPo8QgDyV8cMhZBqcnO5oKrsFB64Xj2cmp12J
	 t4vXDX09ZObXorbcFDdK8JihO0sByjLd2iol9IRsyiU1Cco+X0cWTO9AEPenKK77GigRw
	 kaWwuHfBRpQSq0hhV7apzgBtRHEplFNDG17Ftxk/taVJiRHLA0TPPofJR6tt0WuejQEyU
	 F56ElzlWDTy1j8GVObOlSQBIxOvXU8ViJLHC9FIbSBIC6BqRgb18cDCwCF9+ueWNssw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R8y/kXY2jST/Rh2cW+r11TJ7Jes3ojAOFY5oPkn8drE=;
	b=MhBOCMXhL77IA9+d/GUgxZb3YSz6NPwJb39bDOcfS9/FOuCY7vSFZ/aYlcWSheXFdP8Z
	 giF94Q4KCTg5jBVkZABTe93V9K/mJXMdw0Fn6Rwrh/AkU7IwVh0TGcRmns28a1qybEokT
	 J63it9jiZ280MVNvFybF0Y8SSSw3/31tZoV+9sK9+sIsex1sM9P88nPzUICtgquZNr7Bk
	 bajWa3GzhLJk3+CtKReXex3zCIsZukV/mW1G57Qdj/IVaxu550fmE0zmWZFq6bS54PoG0
	 8QtPQwFvnBq8OYjJPmR4TL+H4Wd5wmA5f9Dhw1cJOaUh9Vli4PGx4kA4uShA3RmQlag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=To6bfMe+;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2771A606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2771A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=To6bfMe+
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f5a104417eso60328605ad.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 14:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798671009; x=1799275809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R8y/kXY2jST/Rh2cW+r11TJ7Jes3ojAOFY5oPkn8drE=;
        b=To6bfMe+ZH7a0W/QLS1uPooOWR0tOhN8YKyU8AlpbyuMJ1IETwhpg0U2evpHYaJ1Bb
         VHf8qpM337mUd1L+tNj2XfQUhpvHpMFj5ZWR0ML+FF93LCqNbjIpcgZK43XKh9yK1nQJ
         0UKhkf4TCuccxClb8JEgx3por6luN3b8xfY3afWGXCj7r1iJ1Von8XZw6hmJtWERctfG
         LtB4hl5tgb57aPPux83d7V+ElzBhHZbWLit2L6lWI/wNCRu4OdkBGFd4ldv2ZwlORR9o
         qXFKqL6ypeGnwj9PS1UGHyhFPNAvdmrBjmnoF3Q1wQzQcAdk6rKDB9IXlpozy5TqiRqE
         8zCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798671009; x=1799275809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R8y/kXY2jST/Rh2cW+r11TJ7Jes3ojAOFY5oPkn8drE=;
        b=t3qQXedsoiSBZepjv1rEbZxoDKXyuIEeb1aLso0cdjUQ/j4JF65F9X4oGRrh/01uMG
         ceadx3aOuIT8TqKGX2qAEMe4shbhr7PM0XQd6vIIMLR1UcsLk8K29LD9+VFksVbDq7fi
         mlO9zrkwVBv3uMVq8LyCfV642zTeyhFSVa/5sDgaThyHsniHSweBSOtx0y5IoJ5Dvv3F
         R7c0yCuS8ywXG5Bysf4Zg6Dxsi6UoBoV5rAWXHGYY9TEHpRsqcmxQrFxA+mdRZkh39EC
         N7+cGjk6Np8SNhYborJS7TItbJm54SkbsAmth3u70sd5kXhuGelGs1axy9Hpe7I1nyVv
         t1eA==
X-Forwarded-Encrypted: i=1; AL+hErHRp2ysaPTMqx9lPSqgFCdDX91E+Z/UJW0GNYVxqfjAkq4k7QCShhM5RrkBXxQyFyRfZlF9TjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk/AaFR/oCkcDBnGRIijVkkUYBfY/UtB5I6uWz054ZZOrT7Hs7
	KB4WgQleYAFG/dUshU6vLELn9GxKqYuNSqDgm/XIFWCWdWbw4GpIXrih
X-Gm-Gg: AZFdTZfCAmOZ/RIgSKmdWUD/s6EkoM10RaL/rCaotuhLWeH8+0dg8UdhKUPMnzSHp0r
	pZLwzCCzFs1/Iz2xdIyoZLHcAb0C/QQ8Mc5qbXL0UXUVnBlHBbSVf7/X54YmdZoIvCmhXv0W6lN
	A95rM+KGKUafs1UvOe3B6PVRpeMjSVgOXvwoyCE4T9vuEuQRjoBpkCevU276cFMeZQlgIqZRGcw
	Kle4J9crG1cVmzNiYnUAf1E+IX/EhTPPKFdRbrSGvoRebz02ZDJlWIDABowKZE/vFP2yWxWBzq7
	oufV3J+/W3cx7g1xVse8tqUzWcjsQC8QCTCWY7LiZzIARCmM9gfezMDIEh0ArDzdzS6FTazkZFr
	8dIHzK9miZ69t3eY7SCIQvYTZ+hjl/Xx0zNIOVHPhB8PxBLQ2DkWqPD4CSBuRRcAKFMLdyL6VXA
	sDkRwUwh+TpyUV5ffSBWDp8BJZnE9zP+DFpqiu0MFSL+eKC08THK9fKv97pw0uoH/v0FVjpzQLU
	Q82FGiIm5IVhsueYLI1YQb8Uducq4BSQMtL1Lqob/LYxEuZiU26C4O5Yi0YfcVhy1fUVnEgSA8F
	cx7IrmUfe4uprWFbM3wIrdK7HP9cH9GBfYaILhdAVohogZ4qJzliV8qEWt/MhmgC
X-Received: by 2002:a17:903:4584:b0:2f7:27b3:2c27 with SMTP id d9443c01a7336-2f772280507mr170846355ad.35.1798671009152;
        Wed, 30 Dec 2026 14:50:09 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a511353sm236391515ad.54.2026.12.30.14.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:50:08 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Xiang Mei <xmei5@asu.edu>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: limit the headroom that bridges take from their ports
Date: Thu, 31 Dec 2026 07:50:00 +0900
Message-ID: <20261230225000.966-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

An unprivileged user can raise needed_headroom of a network device to about
64 KiB in a user and network namespace:

 - VLAN, macsec and batman-adv devices add their own header to the
   needed_headroom of the device below.
 - A bridge takes the largest needed_headroom of its ports for itself, and
   passes it to netdev_set_rx_headroom() for all ports.
 - veth copies this value to needed_headroom of the peer.

If a VLAN device is on top of the peer v1 of a bridge port v0, and is
itself a port of that bridge, v1 gets the headroom of the VLAN device. A
second VLAN device on v1 starts from there, and the first one can be
deleted. The nesting limit does not stop this, because the two ends of a
veth pair are not upper and lower devices of each other.

This also works without veth. A bridge keeps the headroom of a port that
has lowered its own value before it leaves. The bridge can then be the
slave of a bond, a VLAN device on this bond the port of a second bridge,
and so on.

When needed_headroom reaches 65520, LL_RESERVED_SPACE() is 65536. The 16 bit
header offsets of an skb with this headroom wrap around to 0. The neighbour
code then calls __skb_pull() with a negative skb_network_offset(), which
moves skb->data forward by almost 4 GiB, and eth_header() writes there:

  BUG: unable to handle page fault for address: ...
  #PF: supervisor write access in kernel mode
  RIP: 0010:eth_header+0x3c/0xb0
   neigh_resolve_output
   ip_finish_output2

This takes 1260 rounds with batman-adv, about 4100 with macsec, and 16380
with VLAN.

Commit d41c79e10ccb ("vxlan: cap the headroom inherited from the lower
device") has fixed this for VXLAN, and IP tunnels were limited before, see
commit 5ae1e9922bbd ("net: ip_tunnel: prevent perpetual headroom growth").
For the other devices, use the same limit in netdev_get_fwd_headroom(),
where bridges and Open vSwitch read the headroom of their ports. This limits
the headroom that they keep and the one that they pass on. It is only a
hint: a packet that needs more headroom is reallocated.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, also with
KASAN: with the loops above needed_headroom now stops at 512, and pings and
TCP transfers over veth, bridge, VLAN and VXLAN work as before.

Fixes: 163e529200af ("veth: implement ndo_set_rx_headroom")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Limit the value where it is read from the ports, instead of in
   netdev_set_rx_headroom(). With v1 a bridge still kept the full value for
   itself, and the loop worked without veth (Sashiko)
 - Describe VLAN, macsec and batman-adv. The loops with VXLAN, also the one with
   xfrm interfaces from the review of v1, are fixed by d41c79e10ccb meanwhile
v1: https://lore.kernel.org/netdev/20261228135936.1576-1-sbfmt06@gmail.com/

The reproducers are not posted, I can send them to the maintainers.

 include/linux/netdevice.h | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index fa95ce92fab..f412add01c3 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -2788,12 +2788,22 @@ struct netdev_queue *netdev_core_pick_tx(struct net_device *dev,
 					 struct sk_buff *skb,
 					 struct net_device *sb_dev);
 
+/* The headroom is only a hint that saves reallocations. A master device passes
+ * it on to its other ports, and devices on top of these add to it. Limit it, so
+ * that it does not grow every time it is passed on, until the 16 bit header
+ * offsets in struct sk_buff overflow.
+ */
+#define NETDEV_MAX_FWD_HEADROOM	512
+
 /* returns the headroom that the master device needs to take in account
  * when forwarding to this dev
  */
 static inline unsigned netdev_get_fwd_headroom(struct net_device *dev)
 {
-	return dev->priv_flags & IFF_PHONY_HEADROOM ? 0 : dev->needed_headroom;
+	if (dev->priv_flags & IFF_PHONY_HEADROOM)
+		return 0;
+
+	return min(dev->needed_headroom, NETDEV_MAX_FWD_HEADROOM);
 }
 
 static inline void netdev_set_rx_headroom(struct net_device *dev, int new_hr)
-- 
2.43.0

