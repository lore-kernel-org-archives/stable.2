Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460982;
	b=mJH5ulB9QoQ3WZ+sJbwzbRwOv/YGn+sY7JJzprJwnFjLPmt1Hii1oFFd2fk1Ffke3Dre
	 5Te0fdY3YEclOfKRoBPwILaZAzvacOUkcXmPVreqrKiTN1YSbjSihFMaspTlkxF0yH8W6
	 AcX1KkiAyTnEbNg3OpOLiwq8vXDKuZZyVCPm33h0b32+OYNDMnlwtVi4bUF5vIo7LqUNp
	 UdB7F761FyQaA90IdQ5VSF+e6dkfVrHJ26QrXsfIfvDJzTpfvnHVTzEkNojT5co6WY45W
	 W9YP2D7NpSsidiIjr8S78jAHx0ZlXHeAH28kGu/QmwKLwEsPMU0JgTTFz8mnTnWaBXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xvml3UjqpsnuDQjpCRjzqVWvvoeTqgZpOdx0v7m0QQs=;
	b=pbh1D2WeJzJgY/ImRyID9vFwUiOMB70E8R81kOUGwiiAEQ2oSbUjA/DbiU8Ypamy5UKt
	 FP+Z943RiNqVf/ZBcLDjCJGhYLC7ffiYkOgLxssKjolzRDzd1ni2IPMCRSCcuA6w29Ldw
	 kpqAnUlJZgPWb7LVA4hqnqzb9s+BXkm8YeZxllDqQDsrVF4Y+KdUi6TIbQFZFTxr24yK8
	 5LnCko95DvfgbItSFrss9qIGZ3AY+1DS671uHapSt6Ji1edqe/Gw9aFmZi0ewHPvEStXE
	 oNamiNvA+qU3srAR77gSoNpR/hF9WCziPEoS5jyHiUYuyfgDTiUWDVNZ/i1agc06mBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIjcPtrB;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D193B606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D193B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIjcPtrB
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso35964105ad.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460981; x=1799065781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xvml3UjqpsnuDQjpCRjzqVWvvoeTqgZpOdx0v7m0QQs=;
        b=eIjcPtrBu1cgn/3ino0SauH+Fz2hhq3C75c9OXoPcQ/3uBgxFYJaYAN1su2IIpYUA3
         x1ZoMCy7KiTYhdDRuAiVqSaYuNw7n/+mx5Df1heU03h21IjPYEhkJjFda6lAU71ZasOF
         ebwbEX6iW8+asH2upadOtiDSh/0QUKLbuZbzMmwhRGnMzFiJhtEaTuVHTfdnejHWdWu6
         VUVZnlR+GybZiotcG+guey1Q0JrdBM/A4BcCdlY/ujln5FKIKb98rurxEEVSW7naOvUa
         Rq6uLuqxZHVyr0dz5MqufeTu5/ThfGZHMO3PrnlzodWmcbxTpNzY8uFzPeQOgNUiVAQh
         ruJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460981; x=1799065781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xvml3UjqpsnuDQjpCRjzqVWvvoeTqgZpOdx0v7m0QQs=;
        b=ZZvkUo2HDH1ze7wd/aCb6JbKBO0DX2jdZYZILCL3bMKsmCqBwZrm/5BMhQ0tHxLEb/
         zfsgwGMrtv3E4+Z8avpNv51zBgS8/aBDhhSKFUK9tySC84dC0zoK7WQlIwaNRG1G0mzU
         6xGwRf99CWRoO9Ws6uQClgAcC9Y8+78yV7J24FXvPqxZreiYMlzK8ABxW1mNhbUALdOp
         IVTlv3wfHTcBu+pjc2sq7a3uVrB8O8B6qKYogg2mlDTdvKiLnZx72RBRmqAubhQja4zF
         KY2G8+W8Br7KOt6DBvwPTkr/Hc5/2SwHnzYk4X6+b9imUbUrROC0SFbYGrF9msYBcMmP
         PQpA==
X-Forwarded-Encrypted: i=1; AL+hErEkxY4EaWOj2jO0u0+LtZbd+s6X60bc9ZrEYFOQ42G2wfoqGK0ai+7Py5Rq4EI/VSrHv56G3Jo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/d80N8lEK6G4DxSxmhREFyzN2fHG6aj+k8d5r1SqKql3YvhKl
	muJ0EgoWkWuXtM+85n80S0JZl/SkY0mVDzxBA8hs1AUglOUPV/xzgZTL
X-Gm-Gg: AZFdTZcrEN0R8oo8qr5sQ4ACqvmzm1YtqzCHl+gIF3yeHLDL+GqUAKq0GQsA+OtCtXe
	47xUJlMzZoqM1VNxS1F8qRIV5ub20fhRmvREPgzaxVEoE7BZAnL+Pc6cssffPCJJL8fR3YEXDx4
	CiDnWQWrbKhtA1G0isJzPDfi1uEGVOmzI0WwbUBJWUXI6XSffTEaS9wuvnRnQIesKTBJy/z5OmR
	XWdUaCGx8ttrg5mYtZW2yydXYqALb1yon5nlNwIyTz0FCMJPl3fxKWEsUZS2ZwGrkmVPBD/xcP7
	47gm0OnL6YWeG/Tz4N9h1lKTkJ+g6ILfZaZqsm699NfA4yLY4niCTB2WL4I65fLC66m6peyVu4P
	Vd8uIw2KybTbhyssUydcoY3kZT0KhHJyKBfct6rc7jwXbxU1FwXNhDLRV2WsWmGScqP4vqs1/Vr
	VFUdQmfhowgSwMCPM39zWy6pfBzzrtD8Vi1ShdQ0yWEspyZjcGbe4zDpS8x49fBk7NuHZS5gWgv
	f7s2qczKv5OE3/h/cP695uvMTXMGRXRbLioASrBg/4Ex0W51IRO7gYVjyOjS6/j6lImwu2JGrTx
	W0UB/etcwNyL1E5eO1LydkXolF+vQ85oLhRrBl11IXO3moeECsJl6rDhd2eEt4mfaw==
X-Received: by 2002:a17:902:f687:b0:2ed:38c0:3328 with SMTP id d9443c01a7336-2f7722fdd59mr163560905ad.28.1798460981039;
        Mon, 28 Dec 2026 04:29:41 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm185182585ad.55.2026.12.28.04.29.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:29:40 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: openvswitch: fix use-after-free when fragmentation is nested
Date: Mon, 28 Dec 2026 21:29:12 +0900
Message-ID: <20261228122912.1386-1-sbfmt06@gmail.com>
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

ovs_fragment() keeps the output port, the dst, the L2 header and the cb of
the packet in per-CPU data while ip_do_fragment() sends the fragments. One
fragment can lead to another ovs_fragment() call on the same CPU, for example
when it goes to a tunnel, the tunnel packet is fragmented in turn and routed
to an internal port, and the ct action there reassembles it. The inner call
overwrites the data, and the remaining fragments of the outer packet are
sent to the output port of the inner packet, with its header and its dst.
The inner call has dropped its reference to that dst, which can have been
the last one:

  rcuref - imbalanced put()
  BUG: KASAN: slab-use-after-free in dst_release+0x2e/0x1e0
  Write of size 4 at addr ff11000007f87a40 by task swapper/0/0
   dst_release
   __dev_queue_xmit
   macvlan_start_xmit
   dev_hard_start_xmit
   sch_direct_xmit
   __qdisc_run
   net_tx_action

An unprivileged user can do this in a user and network namespace.

Keep the data on the stack, together with the temporary dst that is there
already. Each fragment points to that dst when it reaches
ovs_vport_output(), so the data can be found from the fragment. This adds 88
bytes to the stack frame of ovs_fragment() on x86-64.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: the
reproducer does not trigger KASAN anymore, all fragments leave through the
right port, and large IPv4 and IPv6 pings through the ct action are
reassembled by the receiver as before.

Fixes: 7f8a436eaa2c ("openvswitch: Add conntrack action")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
With CONFIG_DEBUG_NET, ovs_fragment() still warns once in skb_dst_check_unset(),
as before this patch.
 net/openvswitch/actions.c  | 61 ++++++++++++++++++++++++++------------
 net/openvswitch/datapath.h | 15 ----------
 2 files changed, 42 insertions(+), 34 deletions(-)

diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
index c8503901c95..48e54c180ef 100644
--- a/net/openvswitch/actions.c
+++ b/net/openvswitch/actions.c
@@ -42,6 +42,31 @@
 
 struct ovs_pcpu_storage __percpu *ovs_pcpu_storage;
 
+#define MAX_L2_LEN	(VLAN_ETH_HLEN + 3 * MPLS_HLEN)
+
+/* Lives on the stack of ovs_fragment(). Every fragment that reaches
+ * ovs_vport_output() still points to frag_dst, which leads back to the data of
+ * its own packet, also when ovs_fragment() is running more than once on this
+ * CPU.
+ */
+struct ovs_frag_data {
+	union {
+		struct dst_entry frag_dst;
+		struct rtable rt;
+		struct rt6_info rt6;
+	};
+	unsigned long dst;
+	struct vport *vport;
+	struct ovs_skb_cb cb;
+	__be16 inner_protocol;
+	u16 network_offset;	/* valid only for MPLS */
+	u16 vlan_tci;
+	__be16 vlan_proto;
+	unsigned int l2_len;
+	u8 mac_proto;
+	u8 l2_data[MAX_L2_LEN];
+};
+
 /* Make a clone of the 'key', using the pre-allocated percpu 'flow_keys'
  * space. Return NULL if out of key spaces.
  */
@@ -729,7 +754,9 @@ static int set_sctp(struct sk_buff *skb, struct sw_flow_key *flow_key,
 static int ovs_vport_output(struct net *net, struct sock *sk,
 			    struct sk_buff *skb)
 {
-	struct ovs_frag_data *data = this_cpu_ptr(&ovs_pcpu_storage->frag_data);
+	struct ovs_frag_data *data = container_of(skb_dst(skb),
+						  struct ovs_frag_data,
+						  frag_dst);
 	struct vport *vport = data->vport;
 
 	if (skb_cow_head(skb, data->l2_len) < 0) {
@@ -776,12 +803,11 @@ static struct dst_ops ovs_dst_ops = {
  * ovs_vport_output(), which is called once per fragmented packet.
  */
 static void prepare_frag(struct vport *vport, struct sk_buff *skb,
-			 u16 orig_network_offset, u8 mac_proto)
+			 struct ovs_frag_data *data, u16 orig_network_offset,
+			 u8 mac_proto)
 {
 	unsigned int hlen = skb_network_offset(skb);
-	struct ovs_frag_data *data;
 
-	data = this_cpu_ptr(&ovs_pcpu_storage->frag_data);
 	data->dst = skb->_skb_refdst;
 	data->vport = vport;
 	data->cb = *OVS_CB(skb);
@@ -806,6 +832,8 @@ static void ovs_fragment(struct net *net, struct vport *vport,
 {
 	enum ovs_drop_reason reason;
 	u16 orig_network_offset = 0;
+	struct ovs_frag_data data;
+	unsigned long orig_dst;
 
 	if (eth_p_mpls(skb->protocol)) {
 		orig_network_offset = skb_network_offset(skb);
@@ -819,34 +847,29 @@ static void ovs_fragment(struct net *net, struct vport *vport,
 	}
 
 	if (key->eth.type == htons(ETH_P_IP)) {
-		struct rtable ovs_rt = { 0 };
-		unsigned long orig_dst;
-
-		prepare_frag(vport, skb, orig_network_offset,
+		memset(&data.rt, 0, sizeof(data.rt));
+		prepare_frag(vport, skb, &data, orig_network_offset,
 			     ovs_key_mac_proto(key));
-		dst_init(&ovs_rt.dst, &ovs_dst_ops, NULL,
+		dst_init(&data.frag_dst, &ovs_dst_ops, NULL,
 			 DST_OBSOLETE_NONE, DST_NOCOUNT);
-		ovs_rt.dst.dev = vport->dev;
+		data.frag_dst.dev = vport->dev;
 
 		orig_dst = skb->_skb_refdst;
-		skb_dst_set_noref(skb, &ovs_rt.dst);
+		skb_dst_set_noref(skb, &data.frag_dst);
 		IPCB(skb)->frag_max_size = mru;
 
 		ip_do_fragment(net, skb->sk, skb, ovs_vport_output);
 		refdst_drop(orig_dst);
 	} else if (key->eth.type == htons(ETH_P_IPV6)) {
-		unsigned long orig_dst;
-		struct rt6_info ovs_rt;
-
-		prepare_frag(vport, skb, orig_network_offset,
+		memset(&data.rt6, 0, sizeof(data.rt6));
+		prepare_frag(vport, skb, &data, orig_network_offset,
 			     ovs_key_mac_proto(key));
-		memset(&ovs_rt, 0, sizeof(ovs_rt));
-		dst_init(&ovs_rt.dst, &ovs_dst_ops, NULL,
+		dst_init(&data.frag_dst, &ovs_dst_ops, NULL,
 			 DST_OBSOLETE_NONE, DST_NOCOUNT);
-		ovs_rt.dst.dev = vport->dev;
+		data.frag_dst.dev = vport->dev;
 
 		orig_dst = skb->_skb_refdst;
-		skb_dst_set_noref(skb, &ovs_rt.dst);
+		skb_dst_set_noref(skb, &data.frag_dst);
 		IP6CB(skb)->frag_max_size = mru;
 
 		ip6_fragment(net, skb->sk, skb, ovs_vport_output);
diff --git a/net/openvswitch/datapath.h b/net/openvswitch/datapath.h
index 7a7afaeceee..3764552fa35 100644
--- a/net/openvswitch/datapath.h
+++ b/net/openvswitch/datapath.h
@@ -181,20 +181,6 @@ struct ovs_net {
 	bool xt_label;
 };
 
-#define MAX_L2_LEN	(VLAN_ETH_HLEN + 3 * MPLS_HLEN)
-struct ovs_frag_data {
-	unsigned long dst;
-	struct vport *vport;
-	struct ovs_skb_cb cb;
-	__be16 inner_protocol;
-	u16 network_offset;	/* valid only for MPLS */
-	u16 vlan_tci;
-	__be16 vlan_proto;
-	unsigned int l2_len;
-	u8 mac_proto;
-	u8 l2_data[MAX_L2_LEN];
-};
-
 struct deferred_action {
 	struct sk_buff *skb;
 	const struct nlattr *actions;
@@ -222,7 +208,6 @@ struct action_flow_keys {
 struct ovs_pcpu_storage {
 	struct action_fifo action_fifos;
 	struct action_flow_keys flow_keys;
-	struct ovs_frag_data frag_data;
 	int exec_level;
 	struct task_struct *owner;
 	local_lock_t bh_lock;
-- 
2.43.0

