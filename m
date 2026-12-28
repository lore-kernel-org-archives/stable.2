Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446952;
	b=IxgZYzvOq6dx5qGmCk9iZKVfmbjg+tEml0atKisXF7+R5kT2j5H0i5JV5Dts7tKLntV1
	 HWuz4wui6nQFDelem3jA7CxY+Fc6uCPzh8ZMXiWjL0xNxSNkz6yuLupP6+Y6U3FIT40fe
	 nSBIrfvNKViCRuEKBFACrijDcdLjUEdYPF8J0+NmvgJY379O6fd+r5qisjRmi8+ZdR0hL
	 xVgYwuT8zYj+KKvPULkL5GQN+wocxS5/jEUWpVVMF4az2JwRslYVyBHMBM8/1DyB522Ih
	 S0kodV2oXZm8JX4ZferABJtnZc/NZSdiyWU17x44CCez+dEnPMynfBsrqYnXWlzoOMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WxQteLpr1xLVUKEUEoFwkv5V+NYmXXinEZ2ZfceIygE=;
	b=tS/ei16L5lI55gehEMe6GljGLC6vU5B/uFOwejBcR5m09R17Mp2r8qitylgqPYRp8fYP
	 QrUMaFZtbn28M9R4tcDM4WP7VVENjqIs6aoAQZgFrETsNWrU+BtAIajyQYdY0v1CEpVEU
	 hikNv/1upgsOutfIP/9/2R94hU3sFbqIDJ2kItwnmpWk6Ap+PP4YvAx/Kq7ZlzYk8tAf2
	 2sDhjTxeLOK/zAARyoGJjeh5IhHC68NTejnXjLQccWcfSZx91Df2EMcJZYjX+bsRgWIBq
	 fFq/5IWwYuYwIfHdMlObJKT0s6dTrerRPsGSLU6GMwgwAtUO3Rr5Q6JEzySduJgG6Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g96RqFJU;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEA9606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EEA9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g96RqFJU
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f717c96531so30412195ad.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 00:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446951; x=1799051751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxQteLpr1xLVUKEUEoFwkv5V+NYmXXinEZ2ZfceIygE=;
        b=g96RqFJUU3TTodmg9tZy371/ETKkru9xQbJaaqrYZ96jtH4AjDCVM+8xTMSRqi5g5e
         pBm/v6yIcbWVb7Y2VrvWAsbtN+nmfpMItn27VV/pw9FIE0vqgcVfgjdGFCZrZlk84Zfh
         /7ZZJaMorr+wb8NyMPF67jKli2BBwruhvszdB2d9a18yIoglqvBJiIarN588zW9BqEJn
         N/2Y4M2N8UgYta9nTHn6wzGLSvrsrlSuB5DZoOVVyESKNnN1735V6VcC2vQClWOokNgn
         m5OugWnKQoKWD79C/tfkk1SrCE9UU/1fW9qACan/XqrBYhjv1I/KlVqEogb71jp2Ltaw
         4W1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446951; x=1799051751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxQteLpr1xLVUKEUEoFwkv5V+NYmXXinEZ2ZfceIygE=;
        b=nmejfw7Ze/D2SmPXAiHrNK6sx+gVwII7WVbobSE1pgpEy2NFOXVq7g/FQglvSS0eGt
         N0Cgr6OoeGopAGjfWw5HxGFECOVgYiOAgU4q/qbDFl3SF0roFO3BFPQ7J+GJffJS308h
         yFcBqmbs4ZYbB//zDiEheYtNWjvA9pOWTLCMc+m0Fij6X6sfznuIVdCRhCDIT/d7J8MO
         b5HSr6FJgsq2n/a9vubNcGUTi8E/FJVpZAVPNia49Tihq8GYAOAg2mcwKWz/wcFlKu/M
         awfhV74ELhpscZg80cVmW4Xvt2/79tODlaxiNm/FkuuE/9AC3tQTOt4rXTJXXNUf+Q0B
         mepw==
X-Forwarded-Encrypted: i=1; AL+hErHfGtVZ8Akz1qF6tw7RqpkY/DYKCjAhLUBEJV/WqkniBjnjza7VCNU55bW3DoFEjjWJm9vO0MQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmawb/j13fMWR4O0zkt5qF3mptzfJC12iK55l279e0ZvRo8zpp
	IEJIqsZ7RW6hGweUMUdoIojbchYyUQVMD699mBveVAEOdahlhIE+fy1Y
X-Gm-Gg: AZFdTZc9n2JkxxJrjV8v/AeJgnzMwEkZGK0mkDB6XZjP0nlXPV95Jq8aYOK9ab8TSjT
	TOmywZq9k8UBCStAQHObu5jdwqcRhNlFvA36lunbvOe/aP3lkhPdFu8+10/9MS9gyMYKgJkepLN
	XIqGnTFEUzgfDH5iSM+6lHcMRDe0M+DgOHsZ10eTDUdOuGcJs8Mzkhbgg6/2n+SbJXccYTU2djk
	v3YZunPFZaij9ZpMb2VFOIBHOBKllO1a/ShfgeZWaK7HG2bjRGFLxtQ7FeZcrPtT0aCos3F9bMn
	P10edqPMb++q3ROc5V40m2nai6BkKpUbPj1ipxwNpPLAwVsw00F+OmjRJZJv3S5C+wlmgASYtV0
	2TmI+mtY6L/4ON2Oa2dUppizSS+sRlOlYy/nrcNtHLK73RyDQrMCKqWbytNvk7vg9FaFtrO9PD2
	PuY8/odI90J/pLvkQwe1xzFgzzDB3arrrk5Q1poJr+WtTU2VwvfDA+DelKyAD3ylR5swnw7DDN2
	c4Gx7QDpaMI3HLNAmgH9b4O8PDJfmZMmgg+/pTejfj6O1ynEkM6AQPWBkVjr1KQq/X9VH1AnC5/
	aDyqDghPcAXbNCP631r+vThssBryAX1aNCO60pn/gOfJ8EKrOFWr6zDOOCkN1WuN1Q==
X-Received: by 2002:a17:902:cecb:b0:2f0:dc93:78a4 with SMTP id d9443c01a7336-2f772126fe2mr163459855ad.26.1798446950653;
        Mon, 28 Dec 2026 00:35:50 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a511353sm177489505ad.54.2026.12.28.00.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:35:50 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: count qdisc transmits in the tunnel recursion level
Date: Mon, 28 Dec 2026 17:35:36 +0900
Message-ID: <20261228083536.578-1-sbfmt06@gmail.com>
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

iptunnel_xmit() and ip6tunnel_xmit() drop packets that are nested too
deep, based on dev_recursion_level(). That level only grows for devices
without a qdisc and for the tunnels themselves. A device with a qdisc
that can be bypassed calls its driver from __dev_xmit_skb() on the same
stack, but is not counted.

Up to MAX_NEST_DEV such devices can be stacked between two tunnels. With
three VLANs with a pfifo qdisc on each gretap device, a single packet
overflows a 16K stack before the tunnel limit is reached:

  BUG: TASK stack guard page was hit
   ...
   __dev_queue_xmit
   vlan_dev_hard_start_xmit
   dev_hard_start_xmit
   sch_direct_xmit
   __dev_queue_xmit
   ...
   iptunnel_xmit
   ip_tunnel_xmit
   gre_tap_xmit
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can set this up in a user and network namespace.

Count the qdisc path too, separately from the level that is checked for
devices without a qdisc, so that nothing changes for them. There is no
check in the qdisc path itself: stacks of devices are bounded by
MAX_NEST_DEV, only tunnels can lead to another stack.

Since tunnel devices with a qdisc, such as gretap, now add two levels
instead of one, raise the tunnel limit to 8. The deepest stacks tried on
x86-64 then leave more than 6K of the 16K stack. Keep 5 with KASAN, where
frames are much larger.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
(also with PREEMPT_RT) and 6.18.71.

Fixes: 6f1a9140ecda ("net: add xmit recursion limit to tunnel xmit functions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
Nested gretap devices with the default qdisc now reach the limit after four
levels instead of six, and earlier with VLANs in between. Tunnels without a
qdisc can nest four instead of three deep.

 include/linux/netdevice.h      | 29 +++++++++++++++++++++++++++--
 include/linux/netdevice_xmit.h |  1 +
 include/net/ip_tunnels.h       | 11 ++++++++---
 net/core/dev.c                 |  5 +++++
 4 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3febc..3f1dba67ec2 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3716,10 +3716,25 @@ DECLARE_PER_CPU(struct page_pool_bh, system_page_pool);
 #define XMIT_RECURSION_LIMIT	8
 #endif
 
+/* dev_recursion_level() also counts the devices with a qdisc that the packet is
+ * nested in. They use the same stack, but are not subject to
+ * XMIT_RECURSION_LIMIT: MAX_NEST_DEV limits how many of them can be stacked.
+ */
 #ifndef CONFIG_PREEMPT_RT
 static inline int dev_recursion_level(void)
 {
-	return this_cpu_read(softnet_data.xmit.recursion);
+	return this_cpu_read(softnet_data.xmit.recursion) +
+	       this_cpu_read(softnet_data.xmit.qdisc_nest);
+}
+
+static inline void dev_xmit_qdisc_nest_inc(void)
+{
+	__this_cpu_inc(softnet_data.xmit.qdisc_nest);
+}
+
+static inline void dev_xmit_qdisc_nest_dec(void)
+{
+	__this_cpu_dec(softnet_data.xmit.qdisc_nest);
 }
 
 static inline bool dev_xmit_recursion(void)
@@ -3740,7 +3755,17 @@ static inline void dev_xmit_recursion_dec(void)
 #else
 static inline int dev_recursion_level(void)
 {
-	return current->net_xmit.recursion;
+	return current->net_xmit.recursion + current->net_xmit.qdisc_nest;
+}
+
+static inline void dev_xmit_qdisc_nest_inc(void)
+{
+	current->net_xmit.qdisc_nest++;
+}
+
+static inline void dev_xmit_qdisc_nest_dec(void)
+{
+	current->net_xmit.qdisc_nest--;
 }
 
 static inline bool dev_xmit_recursion(void)
diff --git a/include/linux/netdevice_xmit.h b/include/linux/netdevice_xmit.h
index 286ae5a6101..c51c1015e93 100644
--- a/include/linux/netdevice_xmit.h
+++ b/include/linux/netdevice_xmit.h
@@ -11,6 +11,7 @@ struct net_device;
 struct netdev_xmit {
 	u16 recursion;
 	u8  more;
+	u8  qdisc_nest;
 #ifdef CONFIG_NET_EGRESS
 	u8  skip_txqueue;
 #endif
diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 87046ba50d4..9489b60d895 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -28,11 +28,16 @@
 #endif
 
 /* Recursion limit for tunnel xmit to detect routing loops.
- * Unlike XMIT_RECURSION_LIMIT (8) used in the no-qdisc path, tunnel
- * recursion involves route lookups and full IP output, consuming much
- * more stack per level, so a lower limit is needed.
+ * It is compared with the number of devices and tunnels the packet is already
+ * nested in. Up to MAX_NEST_DEV more devices can follow the last tunnel, and
+ * tunnel recursion involves route lookups and full IP output, so leave enough
+ * stack for that.
  */
+#ifdef CONFIG_KASAN
 #define IP_TUNNEL_RECURSION_LIMIT	5
+#else
+#define IP_TUNNEL_RECURSION_LIMIT	8
+#endif
 
 /* Keep error state on tunnel for 30 sec */
 #define IPTUNNEL_ERR_TIMEO	(30*HZ)
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415e..167bb29c2ba 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5069,7 +5069,12 @@ int __dev_queue_xmit(struct sk_buff *skb, struct net_device *sb_dev)
 
 	trace_net_dev_queue(skb);
 	if (q->enqueue) {
+		/* The qdisc may call the driver directly. Count this level so
+		 * that tunnels stacked below see how deep we really are.
+		 */
+		dev_xmit_qdisc_nest_inc();
 		rc = __dev_xmit_skb(skb, q, dev, txq);
+		dev_xmit_qdisc_nest_dec();
 		goto out;
 	}
 
-- 
2.43.0

