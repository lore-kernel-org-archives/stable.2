Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466397;
	b=KAsK/QMO5rCRKRoyAV0B1r5B8k3dEeuN461NLnfcp733dexMPyFzqgk+bhgpv+98YUz0
	 6yx88bA8sIoJ6FdhUPO3XtjitvRweL/3AHw8kVrSxTwDUuERNa1LIf5n/MhEjNs8N542h
	 +1Izw/h0tN/NZBtEmIeurQiNWTP67T5Bo08ivwkxFYSd6BLo955dpqkRJfVt5LKlehikq
	 xXrvh+pcUIiBrR0sCyTeUWVVC0M1nDiEXYj5xOlQB1GNeQYZk4X7Zuw57p7ajKdisW5Jy
	 NflfYrBU5QAC8p+YF7pk6h4kdHLD6hFZvPs1/mViHWCg6QjhBLWZvcSZ8We6VLjVM3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oAizUtWm+qBQ9u4Z4+q/YnQoVb2FNj1/UlCUuY3H+aw=;
	b=sDNgbgg52+we/RpNYsTnzSIxWtF3rfdT3L9N5e6Wk8997Lu8oWivd3bTIlyxN0i5ED5v
	 jWntkQ4tbencR1C8ACSYYLpbk2b825k0Z1iTH62jCSCEbnQ2txDSQ93ZFIpCd9R7M0Y9a
	 rCIuMhOtcTKscBeK9q1DdixO/yPlKB6ctmI6P6/yb8nWYdffRugdiEL9qzUyxsMrloWUj
	 06S8dAVww/TvFitdpbDSwejG95jJJASDh0sHhRWrrNi6Dr+PMNcOu8xOd6XWJ5u6hBzLv
	 Rw1jq3rBcgJcYM/FkMnUZ0X3XnQhAOftUyGXWMVOjnXPDNMWAI8MCx6qBzz7+2DZngQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0LeBPiKE;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64385606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64385606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0LeBPiKE
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f47a869962so21242625ad.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466396; x=1799071196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oAizUtWm+qBQ9u4Z4+q/YnQoVb2FNj1/UlCUuY3H+aw=;
        b=0LeBPiKErg9n47T9goBgF108SM3eJNovcLfE3HXE6l1wYHWGNI+Cl0iYZ+GgaUvHKn
         hsIkpWILSjy4eRTNbmnz+hibM48os+9rzvuqUP5/libp3sDD0yq2wHd1xal3glj7f/v8
         KKsIsYSbZ2oBc+elmi79XZCWjW2Iid/tLVo45QYPqr9Uh0Px2x6BJ/DekmRDbCJuIGNz
         /nQupY1tbbRgu9HxehzSZKzA8OU6pRTxk14Ifzk4KQVo6B8iHzvlBrSwPEwpQMhYm5nV
         HDKTx0VOi0eJSGn0ljyuYKaBj+x90M90dIzgJEv4vawr9XUtBJ9/rWvlThnEU2QKn8qJ
         C9uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466396; x=1799071196;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oAizUtWm+qBQ9u4Z4+q/YnQoVb2FNj1/UlCUuY3H+aw=;
        b=rER/5/iluwL6ROQ4iofSe1McPPMHk8fFKWx1OI0gd/G1MGjidLhJCoQ7SzrZlAv/Nr
         zuX+e/iA4U3eKF1RW2obQTrhlJqXcwAMPqbCWn3pQZhFMMShW5cnpgGNRcp1hynbGMXM
         idys9n4eVecMdNt+as7I/ROFz+XrDY0hQK4rKJnNYTeNxKELneKFfT4IDiMY05JbMuMT
         bXZmciAe3+MdQ6qPfJdV5MDneWoka+ytF19oUGMgftnpzH+T/8han2jKhmoKLsZv8Pz1
         O/y95+QANAoCNRG81Vw9savKS7XjkjXai7YXs2V/RA+kdKt1ke/BesmGxAcUY2jkjI4M
         UuWw==
X-Forwarded-Encrypted: i=1; AL+hErHLTAbosL0Zu3Jp6NHHrDRYMbAjdgGoEJaelCQveZXUMOS7l71kfkLes3G+Ee99hsjeLNkwels=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdoFO5pl6374Pdij35cTByzFEEsMJm3PPrl9NPjBNkpxwKt5MY
	u9Oza5LpHMOUGZMPHRoQQQoRy8bpu9r92QDtE+P0x67CqhfP9tVz0fpW9y2J5w==
X-Gm-Gg: AZFdTZdij6UoGLB5DxeFNTJlC/ZDyuWS7bi+9evNxbw+UXB/U22YU2tdKVkkumXvfi4
	V8VV/yqTZv5uu9QClia1Jppmklu46BYyjIae0cWvFVQUfMUn8xzjvEO1faAiHDx4+GZ3JPgxR6v
	CNYl6YfdY+Cr6fZ4lkWtcV7KP7DpO1gglnYKoeG6j4TRt2FwRAg0+pjz2WPEsYkyMx+oVrqp46s
	HOQyKynUCtsYbPzjM55ikCQLx+MeLYEKOTEUPGht507asYjhHOk0YPy8g9ISznIG5njAxdE1iNe
	3Qg+pb+6ENuSCzv2C9/azSZv9hwkfLmOXbhWy/dg5Bs3zd4kJe+fnuKJGvDmb/trGDDMVKJr+/c
	GVBZjbnOAP96WdaDpIbxh/S/aLY/72tQxNFXClbigBDNhWVhG9xKbrXYOugk6vHuwIfhjnreZOP
	dR+k6UeH4WtE+d6toYB5y6Nratbn6jP8V9FAU6uYw5lKUbEW7hFBDEBeXYWFE7DLr82WTsowFDb
	Ntp7Ud+mc/ucxIf0b91nt3OqJFMVpUNdpYj1XlNcYnvtWwOARktQ/u6inGcJYP1X3s1QH/BYb1/
	R9q48iF2NuHt4oOgrofpKmWZHZxHzuCfLWX5IHFv3Z+ZfwgVVcGw5DZuLuHY1naG6w==
X-Received: by 2002:a17:902:e891:b0:2f5:47c4:7f7e with SMTP id d9443c01a7336-2f77210a4f6mr165062835ad.5.1798466395545;
        Mon, 28 Dec 2026 05:59:55 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76b81967dsm138236605ad.3.2026.12.28.05.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:59:55 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: limit the headroom passed to netdev_set_rx_headroom()
Date: Mon, 28 Dec 2026 22:59:36 +0900
Message-ID: <20261228135936.1576-1-sbfmt06@gmail.com>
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

An unprivileged user can raise needed_headroom of a veth device to about
64 KiB in a user and network namespace:

 - The needed_headroom of a VXLAN device is that of its lower device plus
   its own encapsulation.
 - A bridge passes the largest needed_headroom of its ports to
   netdev_set_rx_headroom() for all ports.
 - veth copies this value to needed_headroom of the peer.

If the VXLAN device is on top of the peer v1 of a bridge port v0, and is
itself a port of that bridge, v1 gets the headroom of the VXLAN device. A
second VXLAN device on v1 starts from there, and the first one can be
deleted. The nesting limit does not stop this, because the two ends of a
veth pair are not upper and lower devices of each other.

After 780 rounds, needed_headroom of v1 is 65520 and LL_RESERVED_SPACE() is
65536. The 16 bit header offsets of an skb with this headroom wrap around
to 0. The neighbour code then calls __skb_pull() with a negative
skb_network_offset(), which moves skb->data forward by almost 4 GiB, and
eth_header() writes there:

  BUG: unable to handle page fault for address: ...
  #PF: supervisor write access in kernel mode
  RIP: 0010:eth_header+0x40/0xd0
   neigh_resolve_output
   ip_finish_output2

With a slightly smaller headroom only the transport header wraps, and
ip_frag_next() copies memory from almost 4 GiB behind the skb into the
fragments that it sends.

IP tunnels had a similar problem, and their needed_headroom was limited to
512 for that reason, see commit 5ae1e9922bbd ("net: ip_tunnel: prevent
perpetual headroom growth"). Use the same limit for the rx headroom. It is
only a hint: a packet that needs more headroom is reallocated.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: both variants
of the reproducer run to the end without a warning, also on PREEMPT_RT, and
pings and a TCP transfer over veth, bridge and VXLAN work as before.

Fixes: 163e529200af ("veth: implement ndo_set_rx_headroom")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
IFLA_NETKIT_HEADROOM can still set needed_headroom of a netkit device to any
value up to 65535. A limit for it was part of "net: cap advertised device
headroom" in July, but was not merged. That needs a separate patch.

 include/linux/netdevice.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3febc..d2626969216 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -2796,8 +2796,16 @@ static inline unsigned netdev_get_fwd_headroom(struct net_device *dev)
 	return dev->priv_flags & IFF_PHONY_HEADROOM ? 0 : dev->needed_headroom;
 }
 
+/* The rx headroom is only a hint that saves reallocations. veth and netkit use
+ * it as needed_headroom of their peer, and devices on top of the peer add to it.
+ * Limit it, so that it does not grow every time it is passed on, until the 16
+ * bit header offsets in struct sk_buff overflow.
+ */
+#define NETDEV_MAX_RX_HEADROOM	512
+
 static inline void netdev_set_rx_headroom(struct net_device *dev, int new_hr)
 {
+	new_hr = min(new_hr, NETDEV_MAX_RX_HEADROOM);
 	if (dev->netdev_ops->ndo_set_rx_headroom)
 		dev->netdev_ops->ndo_set_rx_headroom(dev, new_hr);
 }
-- 
2.43.0

