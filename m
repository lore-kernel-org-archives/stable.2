Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798766431;
	b=N0pBjRpPQPXoZ4ZoszDYumVBRYfKRQK+TX+FZ1RifrS1S6jzbm+YHwZCyPI2uGbBoefe
	 nZEEjCtm51BVeXRtbJ4kbQ80pYJ7S909UQ6vHoqUNxAjgtciSvwRWfwzq7LS0IXnbpzuQ
	 vYyR/ECtqMUhjHggSw1Ad+Y6s5MiNmYWscBhyanEhzz7qbNacrTXvX7RTwSVrpxB320+0
	 pV3eMGFKxAyx1F2FgZVgzZ2sDhEiS/hgQaSESLQoFwyMI9gLcXw4YlSfmyNof3+KurwtV
	 m/Ytig7ectaLKedsjiBzXrIfTmh7GEMtHZRqa6AhK6RnL7yEcZ1OFFO6J3mbyqm9Ovw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=45zVF8M4wYI4Z0fIwz7xoO4fC/1mrEsOVS3fxnOIsXY=;
	b=uajmO7Tg1dXnhrs7o9cfSCQ3W+3J/QoCdGqj2FeQ7gmmqtyRGo7TOTaZPcUNbkjnV1cy
	 fzayq36A5ImC15dIatWDx0mdEY3DWjV01A3SeeA7zhhBTBgjqi8VVOoQpODbx1Pll8GE/
	 hcJ8co2ZrplkT7LdO6rvi6t3MIyIXuUrZWbhOmgjhCpZ6aiN0g0Pm8jJR9C1gDKrLXHd7
	 2C43RsGQaMkASRNCZO7loH8gnRHiaa+k1gajw/Vp3EJBK81cwOQFGAyBcu2oO4HThtS8K
	 UXH4lJV9nZV1q8emHH6dF6T6mHY9fmK0zX9Qb2ohtLY6vm3B8TSjReTw7QdnUIhLFKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwxeBkQj;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82FD606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 01:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwxeBkQj
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f59f770a06so48145615ad.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 17:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798766430; x=1799371230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=45zVF8M4wYI4Z0fIwz7xoO4fC/1mrEsOVS3fxnOIsXY=;
        b=BwxeBkQjhlYuIIsb4Lgj1t3Gqpgk0AT/LYhhXJhMFsg0icsiE9ZdkruLDTYIoy+g0y
         emuDA3FL3c6BW9zviIfM7fhM//MtKd+W8Vnr8xsrfM1akKg01hjDTDBsRWxUKto3ysaZ
         ej+ogZeDXBgkNBcfDod+F5dLqCxYQT9z7Ft/uKWws1SQPt+Ay7LMt9jWFnlhf46CgPQS
         HwFO/EXVQIBXaGpBaKVtthU/r4asNomYtJ6mRs3OXYMpwrDNcyheyQHmNn0uqC9iNx9K
         7bz93q23nFW/5MWmqK7uZHN++Z9D47e8q3R5ov2y8UFrF/7OLJ1+PMSFm8zx5jLGFFg1
         0RrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798766430; x=1799371230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45zVF8M4wYI4Z0fIwz7xoO4fC/1mrEsOVS3fxnOIsXY=;
        b=1Tj0tEusNxoQ13ZjwxoOeAOnDZIhS5PZ+I3jCEepYn99H6+Tl/wY2hvU0LtVA2MJYc
         km3hYVNNCqmjhWlXCQ7skB0LYVH+FA0eYQQCmNGj4f2pw0bBapKqswc12oMpmfywVJ3x
         0ebaUKf1XDQ1QEdFcmEtWhYXhOYSNhfFZiWeNCgxYiupKWjxE0oKhnTRXex2Hr5Oo1UQ
         lmO1QjgXPvdFi1BHaVdXKd9WQy2ypFH0POGsT7GPDvfg3ID5hmc3SI6ANivOxX6eBr6Z
         QqlqXDwAi1U5RQ6wciqo9hCDHA+HoMDTZgR+b4GUctKJNN9T3ykLY9AQjLigGgsBkYDn
         b8KQ==
X-Forwarded-Encrypted: i=1; AL+hErHuolRvXmqOBELXMN/R1bQi5JsFUartR/+y74aEgC7YQ2cH25eV5dp5OMHQhhN6mouMmtfvsXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLprirQUFY2ZbtwiTkKQOQqBY3pegZeDK7u8SYS8jxxgEiLwvT
	0q35OcJqQcI5HYayZDBUTDu6kEf67mRpSI3zN4PKMHGgC9CnptnLEfMt
X-Gm-Gg: AZFdTZd06G2JntVjNx6KDbmx/USC578jXFjEzBtA7QsMQ2TLXIl95HUrgvZo2nEQiyu
	yi+sXNLCJ0ac/+ohKTTEWXJwuE3jibiBBRj7dV8yaGDflEj1nnwc3dyvowaVyfMFMOMTVO2u37Q
	4BtWnMr5f/HWXHnhz5V3oBVlMEeJdNEAltlRoPs4r2VZGYTRIZaJUOuH4FcaNp4s0MS4VPufHuY
	9/+coWnCiz1pcs5u/LLqADnRgr4RyrO7JJfPQ8ZEHi2FHRCVYCHNXtwJl+g5M45rjSEiBTe8L3u
	T1/MyBeQ+g74zKOgHGyfqFZPhZOnJJZ8bd6R0q4p83bBnlrvXMnFgDzDcF/zVmxe8OnJeFzcOhG
	WHuZbTaochooywo/LtNWLPtYePhCOZXKGC2TlPH0p20PhATbXEPj9Ymn2L2OaBcyJ/3mCbM4Ibi
	Ms7djYG6xoCrZbSzNQFXFbbiZNgCATo7buMzVJDduvWULhVnuFWuYLc8mjeFuNcWL3bOs674xuW
	dDgFET8BgcVDS3w+oS4XEEbVE5KCaDHHhDlZ0l1QHVfbYoIerEBKsmILBHAUNCXJ9TdjTYG2zwj
	KGy3Sv7K3EpEdzTR5+6RXoVz7jNDQ1hGDiiK9vA6GItSyaYFdWKJ1fYZ/Ym7JA3LNg==
X-Received: by 2002:a17:903:1c9:b0:2f7:13f7:529c with SMTP id d9443c01a7336-2f771d44308mr265016105ad.2.1798766429930;
        Thu, 31 Dec 2026 17:20:29 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm237094345ad.57.2026.12.31.17.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:20:29 -0800 (PST)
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
Subject: [PATCH net v3] net: limit the headroom that bridges take from their ports
Date: Fri,  1 Jan 2027 10:20:23 +0900
Message-ID: <20270101012023.660-1-sbfmt06@gmail.com>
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
For the other devices, limit it in netdev_get_fwd_headroom(), where bridges
and Open vSwitch read the headroom of their ports. This limits the headroom
that they keep and the one that they pass on. Use 1024, like netkit does for
its configured headroom since commit a9187d012cab ("netkit: limit
IFLA_NETKIT_{HEAD,TAIL}ROOM in netlink policy"). The headroom is only a hint:
a packet that needs more is reallocated.

Fixes: 163e529200af ("veth: implement ndo_set_rx_headroom")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v3:
 - Use 1024 instead of 512, like netkit (Nikolay)
 - Move the note about the AI assistant below the ---
v2: https://lore.kernel.org/netdev/20261230225000.966-1-sbfmt06@gmail.com/
 - Limit the value where it is read from the ports, instead of in
   netdev_set_rx_headroom(). With v1 a bridge still kept the full value for
   itself, and the loop worked without veth (Sashiko)
 - Describe VLAN, macsec and batman-adv. The loops with VXLAN, also the one with
   xfrm interfaces from the review of v1, are fixed by d41c79e10ccb meanwhile
v1: https://lore.kernel.org/netdev/20261228135936.1576-1-sbfmt06@gmail.com/

The reproducers are not posted, I can send them to the maintainers.

The bug was found, and this fix and changelog were written, with the help of an
AI assistant (Claude). It was tested in QEMU on x86-64, also with KASAN: with
the loops above needed_headroom now stops at 1024, and pings and TCP transfers
over veth, bridge, VLAN and VXLAN work as before.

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
+#define NETDEV_MAX_FWD_HEADROOM	1024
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

