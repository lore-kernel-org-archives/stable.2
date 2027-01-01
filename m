Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798765466;
	b=rLVrkPeuE7OahDUq/fTLgXtQ95zJsu6NPbDDULA4zDzYBtqyTgmyga3E6YfJTNibrgHY
	 xc3aBhiwqZ+YBetJBf0tFUtWG0X8ja0ry4Tk4Nz5rRW9NnfwjzVvXj9W1mje96AK9Ay7G
	 lyZGslglhvK+faKNU/jrGzvfYkB+A1lSzKU7tDaqK16a1wNFDAyk41Vt4lFdOIgeEr8lv
	 LVmdrM/zm6kiarCOOwov/OpQQ02LtsTR1T+UJezJVUT+/zhtT73KwWj8K6uTEYD01RZFE
	 zYg3EVo2QKJtHIHwr7JKinka9BdaKljHcoOE/ly9CLjLLln7FhopGWu4JL997n2J05A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765466;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=St7HxmLOsNVJJKeuPVGwXQux/yjPIXhhd8tTfLXWH4U=;
	b=XVOcKnK3eZ2kpBBWKRKMGSOKJjWNKa+4cml8nEqVBRmpUb2yaqIFvNBaQ78j2lt2Wqp0
	 edsXwRPysdIQA0C7zLzCRZzB+JweUwTOzHHqfNGw9noUxkyIrmkn/PIMtlsVNkjOhlSvq
	 BsXAfhuDYe4SwW9ZA+C/Em/urfWqpWXDWPIM/kGCTa/q4eB9U8MbLpMFIEwEeqLpH0ssu
	 kGmJia6Edpt5erKxUaiKui9rRcE9R2CQ16iWfL71ahfkgyGsamFjeu5znVXRkaQyEAO7i
	 /K6Qb4wgRNJebihhkO4GEA08TtA3UklJRx1kxPEUWI1aAyWrJtGyrsxUlgMSPUPakPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJxyjxO8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4270606A683;
	Fri,  1 Jan 2027 01:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJxyjxO8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798765466;
	b=lYcmdInPEzTGZLvWaktVx6/7gX+VfvnhIfXvLEZdpyuhW/7dvIkNeuR+RQ0T33G/rA5p
	 LMOlKraxQGEYXz1KvVHQuwY8WbDSmjKFn/GtXVabzoQytQ/6H6Lo1xEcVpuWDt65PljEn
	 O+ZNGsd+HoPUvjJMYvSaft92SEGFkO+p7dCOMgilqoxSYAdMoWG/NM3K9s7upETUJhKH8
	 Rf+TwJ4SDiRFjyRYBu8sn0qnE904CVx3UHKTsuhWCmd0PxUWg7yc3RE5E4jrd80brSw+m
	 Rm3mQbbpeN6wiTUEB7foHYY4v6y3cXMit7qjRm/xpTg5se9rsU/s2F5cNL/c8TzrzLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798765466;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=St7HxmLOsNVJJKeuPVGwXQux/yjPIXhhd8tTfLXWH4U=;
	b=BgV4HLh360t+85Lvmyk5z1J4+142TJ0RIztWF8tYt44R1Hws2dOhJcZSF1L7d0b2ghJZ
	 rAOJvw7UTye1CwIdmjSKxvu3AMyAj/HWvt8PrZv9ul7PojKjPfDYJPdYTZahuldbowAX1
	 oml/coALENKizC4xsVeQrMZI1jJu1hnsGxhMx04aGZCe02/rD9ySPHtsv5PLM+qMpuHuV
	 4iohr3OoYuYKoRNu1lAdChNGtpIFBDg8AN3lSDHr3HNmofWIFfyt4lMkSWCQrvmoEqLRu
	 LMJaGLiNBi0pVO8/qz1W5RdMr4+LbvZr0UDvVRiV15vvJKCuj0Ji/BZNTJTXyLGYMhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D7C61F000D0;
	Fri,  1 Jan 2027 01:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798765466;
	bh=St7HxmLOsNVJJKeuPVGwXQux/yjPIXhhd8tTfLXWH4U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TJxyjxO84RAa305W4DWXgtLFoKMsXc1zxmfVxfFsFWdT22UR4T7iEWwxy1GOiWWY9
	 LjiAqqGUmUH5VfBKaz1Fs/YWqFMMbsAR0XDmUoVyfDyIw4pe+np+qCvhexNtDq0rti
	 WAOgsN6BDkFnauxP70RfWa9tID/fDIxr7xHE0V917/W1cTim9zmZlJAHblIuvAHA1P
	 qk/h/CSuS69Ky/CMUG2TF1t3c4lMDO3sJreP9RmBEnpODVCEJAMNjAJmYkrzyNhVb7
	 5WIa1Xix4C528aeIvbeEoPeTQA92TNnHpQF5dL/VzaAmOMQICHwkPG7QJU07rEjCwC
	 rsGYDsD4QIvJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DA5F54F5E;
	Fri,  1 Jan 2027 01:04:25 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 01 Jan 2027 01:04:21 +0000
Subject: [PATCH net v2 1/2] net/sched: em_meta: do not read the VLAN tag
 from the network header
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
Message-Id: <20270101-tc-vlan-ingress-v2-1-5f32b2606252@jamessawyer.co.uk>
References: <20270101-tc-vlan-ingress-v2-0-5f32b2606252@jamessawyer.co.uk>
In-Reply-To: <20270101-tc-vlan-ingress-v2-0-5f32b2606252@jamessawyer.co.uk>
To: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, 
 Vineet Thakran <vineet789thakran@gmail.com>, 
 Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798765464; l=3783;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=q1o67T77nQBGrT8T1MGwEvmq7a3wG+D7COugPRc2Djk=;
 b=L7xSvWIMBfUltINxOhdVVv9lmgeIBnt2JMTW4Zb5AKGw6/ZdCsLs1eUjgG9i8ptAnm9KY1pDu
 T7c5N7aoBAUD6ay+D1JChdECIpNaRAF77TyttTGsXKnW5EeJnQ9WfCa
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

If a packet has no hardware accelerated VLAN tag, meta(vlan) calls
__vlan_get_tag(). That helper is for the transmit path: it reads
skb->data as a VLAN Ethernet header. On ingress, and on egress of a
device without an Ethernet header, skb->data is the network header.
Address bytes of an untagged packet can then be used as the VLAN tag, and
the packet matches a filter for a VLAN that it does not belong to.
Filters with 'protocol 802.1Q' are not affected, because they do not see
untagged packets.

The helper also does not check the length, so it can read past the end of
a short frame.

Add tcf_vlan_get_tag(). It uses the accelerated tag if there is one.
Otherwise, on a device with an Ethernet header, it reads the tag at the
MAC header with a length check. On other devices there is no tag to read.

The helper does not look at skb->protocol. On egress a frame can have a
tag in the payload and the protocol of the inner packet, for example from
the DSA tag_8021q taggers or from a packet socket.

Tested in a VM on net/main of 30 December, with TX VLAN offload on and
off. Frames with VLAN ID 100 from a packet socket, on loopback, from a
VLAN device with reorder_hdr off, and with a QinQ inner tag match before
and after this patch. Untagged packets from 129.0.0.100, on ingress and
on a tun device, match VLAN 100 before this patch and do not match after
it. Frames of 14 to 17 bytes with a truncated tag also stop matching. The
DSA case was not tested.

The bug was found, and the fix and this text were written, with AI
assistance (Claude).

Fixes: 3113e88c3cb3 ("[PKT_SCHED]: vlan tag match")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 include/net/pkt_cls.h | 31 +++++++++++++++++++++++++++++++
 net/sched/em_meta.c   |  6 ++----
 2 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
index 68ea87271c4c..79917ee560d5 100644
--- a/include/net/pkt_cls.h
+++ b/include/net/pkt_cls.h
@@ -2,6 +2,8 @@
 #ifndef __NET_PKT_CLS_H
 #define __NET_PKT_CLS_H
 
+#include <linux/if_arp.h>
+#include <linux/if_vlan.h>
 #include <linux/pkt_cls.h>
 #include <linux/workqueue.h>
 #include <net/sch_generic.h>
@@ -13,6 +15,35 @@
 
 /* Basic packet classifier frontend definitions. */
 
+/* Get the VLAN tag of a packet on ingress or egress. __vlan_get_tag() reads
+ * skb->data, which is the network header on ingress and on devices without an
+ * Ethernet header. Do not check skb->protocol: DSA taggers and packet sockets
+ * can send a tagged frame with the protocol of its payload.
+ */
+static inline int tcf_vlan_get_tag(const struct sk_buff *skb, u16 *vlan_tci)
+{
+	const struct vlan_ethhdr *veth;
+	struct vlan_ethhdr _veth;
+
+	if (!__vlan_hwaccel_get_tag(skb, vlan_tci))
+		return 0;
+
+	if (skb->dev->type != ARPHRD_ETHER &&
+	    skb->dev->type != ARPHRD_LOOPBACK)
+		return -ENODATA;
+
+	if (!skb_mac_header_was_set(skb))
+		return -ENODATA;
+
+	veth = skb_header_pointer(skb, skb_mac_offset(skb), sizeof(_veth),
+				  &_veth);
+	if (!veth || !eth_type_vlan(veth->h_vlan_proto))
+		return -ENODATA;
+
+	*vlan_tci = ntohs(veth->h_vlan_TCI);
+	return 0;
+}
+
 struct tcf_walker {
 	int	stop;
 	int	skip;
diff --git a/net/sched/em_meta.c b/net/sched/em_meta.c
index 48bdd77df0a3..89236c56567f 100644
--- a/net/sched/em_meta.c
+++ b/net/sched/em_meta.c
@@ -171,11 +171,9 @@ META_COLLECTOR(var_dev)
 
 META_COLLECTOR(int_vlan_tag)
 {
-	unsigned short tag;
+	u16 tag;
 
-	if (skb_vlan_tag_present(skb))
-		dst->value = skb_vlan_tag_get(skb);
-	else if (!__vlan_get_tag(skb, &tag))
+	if (!tcf_vlan_get_tag(skb, &tag))
 		dst->value = tag;
 	else
 		*err = -1;

-- 
2.98.0


