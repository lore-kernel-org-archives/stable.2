Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460771;
	b=5dZkPAukpXWyZ/k9uUz3YgjoEhhBlewTYDqgh+ZnE53WTNEbyyn6uONSxCBJmMi9S8Zt
	 gwKvTY5sEqXb+CVfBDXrT4yU2MYl4HkK5H9FUaQSWu6p/xfNdN3HHM9xmyR/jMz7/udY0
	 /1qBqelqiymvnCDUzpQ38AtncXBEKM6EBz/h97wiq6Tue/iZEIHfP8Y0hUuWR8b5e21Zu
	 n5xcQU1/JYatJtmo9sr/sbVNSCTg8RYpjxAxRQ/u3ysSy8pVdOEwkHNBDbFTj3xCp925f
	 2YRyHnppqY2DSU7IiuzLPS+WoZ89tGOtKBmFfFGBfJS/9pA1C1q+z+Cge1gWFBd3UDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oBhH/2AFKPUd78fXjpqEiRpuV1MHL5Nxo+4H/aQtgok=;
	b=Z4EcWnQnecO30b8rgA2DuDwR/8dOA8B5fUp05CZrZ19vV3S57Ub8hbDs3miguCkC0khR
	 NfU+Fd0YCAHcqznFecJJFIAVZo5CRW9+M2V//lJOBIwzRoIWx4whBVudY+Scq0UxH0JF4
	 Qsj9WxXFPR2UrF2/ab6iURV5ij5IwoI2zonwLPfE/KO8T1IUa8ImM2odLozARQeuOA3lJ
	 iI++qZf5awPlGslSn2WGHvMK4q2+0fDp5XJjpHXwUxTLS/u1zcYbDrK5LTyBkCm2/+egk
	 CyVe0GrNInlFyfkJknPFVrN2Jj+7lIPaAxqe9JzvHZSfJ9OMXS3Dssg1oTW4CeZeOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yxdTDwaY;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9A0606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C9A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yxdTDwaY
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f723cd65f8so22618125ad.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460770; x=1799065570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oBhH/2AFKPUd78fXjpqEiRpuV1MHL5Nxo+4H/aQtgok=;
        b=yxdTDwaYPbBmFLu+v68sx3EhtEJ4smC5fKhTrsA33PwqROg8Rrk4E/l6azc0XxNs5H
         FC0GL7cC1oEz8mU4okpM5f0PGkZTXJCsQPw2d8delB1sjr/UhMCND4zPehHsn3wgikbt
         fDalca3fWXXKECTCzR/Wgd3kedmE5VcnDngJVTEyw+SPm+74Tu1kv4OPggJEDe/i7glP
         F52lJi6jf6BgNY7oL65yALJ8+0KrqMWUbrgyW8Qf8CsgziLjaIaJCRf4cuv7se2tsKxQ
         sdvEj4a8HYFcu8sBwvG51A40dtTV9yBXF4CehZer2CuBFJ/WJw31EZ/O5zyiUZeo0JBU
         jUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460770; x=1799065570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oBhH/2AFKPUd78fXjpqEiRpuV1MHL5Nxo+4H/aQtgok=;
        b=MGspYWE/MjTSDniZwtldROZlUc4w1ZZMmZZO4dIdgKWdMP5UXAhcnsrF5BuFXdWxHm
         rLWTCkqbp5M4Icd5SdFuB97rcSC9WKEnRtuocekXzDDHB0u0e2k12Uyek9HvQsCIRNbB
         RyXttUZavoygXFux3KaiVuuaSEE4xFOAj5MBGPjzVeYv17VvpMw26KYYKJ2N/Ft8PUql
         aTtg5QKhJw9oh8RabRtrfdGTjdIp9pIzmP0ssOnwoQQR844aruy0nJYVml3A8r5ok00A
         y1f0cmGSKnvkt/RJTIKnr8bk8n5K4bKDPCV0mPCsHS7xDalRPdueeXXnokSUlvai5S8J
         cftA==
X-Forwarded-Encrypted: i=1; AL+hErEtzk6Xyria3EMG4Yg8hIjbjTvDRrD2Z1aVFiLxHzsOnX6Nkf4S5Wzs3x4hIOIHUmTTpEnfqMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG32WAJModNAE5FOzKcqR+LN8tTfzATMzyyokTceZq8VKYYtWnw
	2nfNgnBRpUt1QetZGRGBaRHgdmaX+ffj3Wt8C8czJam6O0ODC/kQDRvG
X-Gm-Gg: AZFdTZfEtWPTBv4D4XLmKlcCG+zDCksydEvZc0wyppwROVgErpuJ6Xru9mAMAFDTRUt
	JZL1cZAueBLG73VyIOghSB5U2ryxethgJPnqu/yzz2hkOSATScPbisBLKWCKZl/KIi39UM2EJw5
	vK5sjhNuCAHfA2xj7AkHEATJ2yg3GZOPXJg1Jgg7dGoelDNuQoy/HbcgaZbN4SsqnQXbyZhMFg3
	GGsH0+JxtIxd/kixYHtzFXU84vfDz9x8gqcllt2vvAu0iG+0cZSfc/LH+V0xrVY8h7ija9iwwWr
	3HjBrqqbYFSZcntibu4jXJcQg5hD2VbTLR1jHutKWILspk6ollbrbo9VhyWTuN/nWFnXkWVo0Zo
	qSTeY8t98OzGWxAKwWcIDpHUHZeEEF8aO+PeblyR0tRaclP9QNJkRNdSkauYKmzezRuXPZkwj/i
	atLL8dQElIIaZU5Fp3YuekZkdU2wI9xZGpWek+dEkOWPA4i6WmI5ClnMNXGAmMrv+uqSL/0lcpn
	3UErbOZKh49uQX7ok3QkF5JlPv0qTJ723Thzdj9nIIijOJi0PUBe0F2qNr8YWCvxmptkt0pozMm
	GOs1T7vlGPAqj1JzT20od/aHWqcnCyLJWbX9pQRnPL2Jip9JE9IWDcsbpXr7HUuZCA==
X-Received: by 2002:a17:903:350d:b0:2f6:c1b6:9752 with SMTP id d9443c01a7336-2f765998bcemr128421845ad.19.1798460770343;
        Mon, 28 Dec 2026 04:26:10 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm182230985ad.69.2026.12.28.04.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:26:09 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	wenxu <wenxu@ucloud.cn>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net/sched: sch_frag: fix use-after-free when fragmentation is nested
Date: Mon, 28 Dec 2026 21:25:10 +0900
Message-ID: <20261228122510.1293-1-sbfmt06@gmail.com>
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

sch_fragment() keeps the dst, the L2 header and the cb of the packet in
per-CPU data while ip_do_fragment() sends the fragments. One fragment can
lead to another sch_fragment() call on the same CPU, for example when it is
redirected to a tunnel, the tunnel packet is fragmented in turn, and act_ct
and act_mirred on the lower device reassemble and forward it. The inner call
overwrites the data, and the remaining fragments of the outer packet are
sent with the wrong header and with the dst of the inner packet. The inner
call has dropped its reference to that dst, which can have been the last
one:

  rcuref - imbalanced put()
  BUG: KASAN: slab-use-after-free in dst_release+0x2e/0x1e0
  Write of size 4 at addr ff11000007efba40 by task swapper/0/0
   dst_release
   __dev_queue_xmit
   macvlan_start_xmit
   dev_hard_start_xmit
   sch_direct_xmit
   __qdisc_run
   net_tx_action

An unprivileged user can do this in a user and network namespace. On
PREEMPT_RT the inner call also takes a lock that this task already holds.

Keep the data on the stack, together with the temporary dst that is there
already. Each fragment points to that dst when it reaches sch_frag_xmit(),
so the data can be found from the fragment. The per-CPU data and its lock
are not needed anymore. This adds 72 bytes to the stack frame of
sch_fragment() on x86-64.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: the
reproducer does not trigger KASAN anymore, also on PREEMPT_RT, and large
IPv4 and IPv6 pings through act_ct and act_mirred are reassembled by the
receiver as before.

Fixes: c129412f74e9 ("net/sched: sch_frag: add generic packet fragment support.")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
With CONFIG_DEBUG_NET, sch_fragment() still warns once in skb_dst_check_unset(),
as before this patch.
 net/sched/sch_frag.c | 54 +++++++++++++++++++++-----------------------
 1 file changed, 26 insertions(+), 28 deletions(-)

diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
index 75ee5275091..142b7f98c41 100644
--- a/net/sched/sch_frag.c
+++ b/net/sched/sch_frag.c
@@ -8,7 +8,17 @@
 #include <net/ip6_fib.h>
 #include <net/ip6_route.h>
 
+/* Lives on the stack of sch_fragment(). Every fragment that reaches
+ * sch_frag_xmit() still points to frag_dst, which leads back to the data of
+ * its own packet, also when sch_fragment() is running more than once on this
+ * CPU.
+ */
 struct sch_frag_data {
+	union {
+		struct dst_entry frag_dst;
+		struct rtable rt;
+		struct rt6_info rt6;
+	};
 	unsigned long dst;
 	struct qdisc_skb_cb cb;
 	__be16 inner_protocol;
@@ -17,18 +27,14 @@ struct sch_frag_data {
 	unsigned int l2_len;
 	u8 l2_data[VLAN_ETH_HLEN];
 	int (*xmit)(struct sk_buff *skb);
-	local_lock_t bh_lock;
-};
-
-static DEFINE_PER_CPU(struct sch_frag_data, sch_frag_data_storage) = {
-	.bh_lock = INIT_LOCAL_LOCK(bh_lock),
 };
 
 static int sch_frag_xmit(struct net *net, struct sock *sk, struct sk_buff *skb)
 {
-	struct sch_frag_data *data = this_cpu_ptr(&sch_frag_data_storage);
+	struct sch_frag_data *data = container_of(skb_dst(skb),
+						  struct sch_frag_data,
+						  frag_dst);
 
-	lockdep_assert_held(&data->bh_lock);
 	if (skb_cow_head(skb, data->l2_len) < 0) {
 		kfree_skb(skb);
 		return -ENOMEM;
@@ -53,12 +59,11 @@ static int sch_frag_xmit(struct net *net, struct sock *sk, struct sk_buff *skb)
 }
 
 static void sch_frag_prepare_frag(struct sk_buff *skb,
+				  struct sch_frag_data *data,
 				  int (*xmit)(struct sk_buff *skb))
 {
 	unsigned int hlen = skb_network_offset(skb);
-	struct sch_frag_data *data;
 
-	data = this_cpu_ptr(&sch_frag_data_storage);
 	data->dst = skb->_skb_refdst;
 	data->cb = *qdisc_skb_cb(skb);
 	data->xmit = xmit;
@@ -89,6 +94,8 @@ static struct dst_ops sch_frag_dst_ops = {
 static int sch_fragment(struct net *net, struct sk_buff *skb,
 			u16 mru, int (*xmit)(struct sk_buff *skb))
 {
+	struct sch_frag_data data;
+	unsigned long orig_dst;
 	int ret = -1;
 
 	if (skb_network_offset(skb) > VLAN_ETH_HLEN) {
@@ -97,39 +104,30 @@ static int sch_fragment(struct net *net, struct sk_buff *skb,
 	}
 
 	if (skb_protocol(skb, true) == htons(ETH_P_IP)) {
-		struct rtable sch_frag_rt = { 0 };
-		unsigned long orig_dst;
-
-		local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
-		sch_frag_prepare_frag(skb, xmit);
-		dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
+		memset(&data.rt, 0, sizeof(data.rt));
+		sch_frag_prepare_frag(skb, &data, xmit);
+		dst_init(&data.frag_dst, &sch_frag_dst_ops, NULL,
 			 DST_OBSOLETE_NONE, DST_NOCOUNT);
-		sch_frag_rt.dst.dev = skb->dev;
+		data.frag_dst.dev = skb->dev;
 
 		orig_dst = skb->_skb_refdst;
-		skb_dst_set_noref(skb, &sch_frag_rt.dst);
+		skb_dst_set_noref(skb, &data.frag_dst);
 		IPCB(skb)->frag_max_size = mru;
 
 		ret = ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
-		local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
 		refdst_drop(orig_dst);
 	} else if (skb_protocol(skb, true) == htons(ETH_P_IPV6)) {
-		unsigned long orig_dst;
-		struct rt6_info sch_frag_rt;
-
-		local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
-		sch_frag_prepare_frag(skb, xmit);
-		memset(&sch_frag_rt, 0, sizeof(sch_frag_rt));
-		dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
+		memset(&data.rt6, 0, sizeof(data.rt6));
+		sch_frag_prepare_frag(skb, &data, xmit);
+		dst_init(&data.frag_dst, &sch_frag_dst_ops, NULL,
 			 DST_OBSOLETE_NONE, DST_NOCOUNT);
-		sch_frag_rt.dst.dev = skb->dev;
+		data.frag_dst.dev = skb->dev;
 
 		orig_dst = skb->_skb_refdst;
-		skb_dst_set_noref(skb, &sch_frag_rt.dst);
+		skb_dst_set_noref(skb, &data.frag_dst);
 		IP6CB(skb)->frag_max_size = mru;
 
 		ret = ip6_fragment(net, skb->sk, skb, sch_frag_xmit);
-		local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
 		refdst_drop(orig_dst);
 	} else {
 		net_warn_ratelimited("Fail frag %s: eth=%x, MRU=%d, MTU=%d\n",
-- 
2.43.0

