Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844389;
	b=UKS4bqai/GCYIlC32jalyJ0Lh/4AORAgRIvJViZgScqD3Y1/Ip3b8f9cXg07Uwg2f08X
	 fAsuAFk2+HeMDzAuhQLP0mhb1h+EjehzLpNnKxKXVuKKvUVu03eYdjNwgTdQs82EHKlaE
	 m3Wr1O5jjxxU+Z+4LwHaIlHzPWbWDe9gNre8Ti2fxjOhXPP64H3PVyCuhqeEOladJvKcd
	 nIz7XI7pK8vdnCX0zsjUu5ajY2ZLiVMgxjqD1WLJSg5a3aUtoyTIl5RZArc9NwVN4pv/H
	 wGWFlT8rdaGlAAYQasGLGFkQoljP34sSBJpA56TGeWKaHwuY4mflq5L+9ldwTzY+lug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qDh273VTnEmoI78/l9UGjcv2YYvzj+ddcfu36lFsD3c=;
	b=FkqSsLThxI387vbNqf9UIh00HZY1luRcp6b2ZKmIC4d3xW86Iou0NsKqff1wWDjH1hoT
	 z1X5TiNyg0Y3LHnvLIeFB5m5NSA1aXMNG6sBJIts+0YVCnzL/tO+/taKf0bZHGsqqF7mv
	 lX+3iTjgyX739N9yIn9rC1fxckLPjrS2+I6ME1DKx8LytzhFlLLwq/XB3zgYKVpjPXzts
	 K1Y+Knj8BO07ix2Dhmnu2xDMuzIc0Uz7s1V1a5fMSkWzTtuD4RoAQQTWvBIGK/nHEcNVn
	 86k8asDk3Z4Htn+doj9qgh1FfySMjVUzgw7po5C1q7V5J18lOUPSTba0V/hafLIrloQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Be1VuXpD;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11E5606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 22:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B11E5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Be1VuXpD
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce41378f809so6873914a12.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 14:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844388; x=1799449188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qDh273VTnEmoI78/l9UGjcv2YYvzj+ddcfu36lFsD3c=;
        b=Be1VuXpDQXIQ7LfWDObAQuHSNmWRNJcRGcG30V3J0Xxis5TCg2u9jm4Zgu3ChGKEV2
         Ybb3XTurScn5fo/unsdovsQc+3eFQMNBhh234klSjITk1G1bysc4AHlXVhKC8G7jOR4Z
         N++8Nb4j1RxWAE5PiJzOH724QJZAS8jRaoMaJ5aV7JcIuh744NAqf6jCISWEjVX6ZG0J
         sLNykkS/F0leNtTPwPn9lKbVlmnKlMGA7miR220jaqrFU2/xkcXY1Ic5OPegk3BU6oLs
         E6NYUl+gsHOOz7HGjIJnrRr9qzPm9YkxDfDQq35bWYR/Fvs1Yvu+U3VMMoLEKuiAJOoy
         7hcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844388; x=1799449188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qDh273VTnEmoI78/l9UGjcv2YYvzj+ddcfu36lFsD3c=;
        b=B5uh7Bj2O3bnsdD2JFZK7LeDX9v4OrBsNrkKxRNsEkTTAfgat079NZNK8WoSoG10L0
         FFhYtSuiBkX3590hSQeq5B1ByDDpKQLpij2JBpvYLeOXZJrPtAJOUqmO5FdUmI8PnpR4
         7JEUhSL8XSttE3lRTfto7WDRZszEANq8jEOrAx7Kt4AucQHNtLDoOeknzbBFp1i1AaVM
         geIwqOC5m4NCKy5uIWnsqaWH/4PJxBzFvTBh/zZpu4dbeiuX2JcKooTfSybVQm8roGRt
         5FcsAmim8Z9SUx1HWbBGDduLQQO61C2mCsRjGm85VY3TI3d5pyxwf7txvWmRY8F417hv
         ysOA==
X-Forwarded-Encrypted: i=1; AL+hErEPav555Jhf+ObSawyh0Qy43osCQ2JlTR5dtEASYGhiTBforgwlmGrDAKnZCk1kJXNLObWyvCo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC5b7GVaP4/fYQ8KpTShHpKpc7EKRW/SMJqNOkZDNwEs4fTy3U
	WvnmcavmOtqNr5MY7FqrCvqPkuL27K7SEkQAHKynCJvHY4i2b7GH0Cac
X-Gm-Gg: AZFdTZcIGFaRRO2i6cXmRvLtIF3ZOl7rt7Y32WdkMYNozgSgnWUzgAhUTMcTSqPTckn
	b1w5fph90Bp0T/qANs3UoqPuus/5z/m87rvyErMoqjyiXekWbwSr9QfemjV3+oOKvR+QEK2oVrY
	BaKOophu7P4UszoY4oRQ4cI6tjUDkgL+KRlZfrKpTL9l2Vr9lTYi7M9CTqmXAfrFPnuk7ZQSzKe
	qPTFsscZFrg1RrsEPRWKyrZXK+UBoQ66XkqV3AFhWQhn8hTMiFmt4k7DkSBqTxj7LXGY4ElhwzI
	KS0sGal2sLbYMdUQsjpoGhu5HjO713EIWQv12sQ+3XiBGbu9e8lJ0nwbNiILEIwH6QvkqPGQetF
	04zZtiQWI3Ea0ZpRAmgqsG8pYm/7lK+/dS76Gz73fGRbB0bb8RcL81b/XTccItNRavAHHEqHtLz
	hHDO7tYfFSsPbhO9Q28J9re7YKmlEi4HhtKzZC38VYdLdkvG8+DicIrTXuJdGQHWA62XwkuZYWm
	4wVBsLhGyL71Z663bpfubHu0W5TPfV2H5NiJdd5GQHqm+CUhzqbzI3VnFXrlBuqt/yrrTdvIR75
	1tjbk02X1j+wX4Z/7/mA+H4vgF+XyPDilI6SPHVUubjH+RxZDkCAwnyqD6AfqnLIAg==
X-Received: by 2002:a17:90b:4d83:b0:3b9:4b13:8714 with SMTP id 98e67ed59e1d1-3bbbb7b44c3mr24818199a91.37.1798844388027;
        Fri, 01 Jan 2027 14:59:48 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm65150905a91.1.2027.01.01.14.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:59:47 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	toke@toke.dk,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 4/4] net/sched: leave an unconfirmed conntrack entry to one GSO segment
Date: Sat,  2 Jan 2027 07:59:22 +0900
Message-ID: <20270101225922.1546-5-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20270101225922.1546-1-sbfmt06@gmail.com>
References: <20270101225922.1546-1-sbfmt06@gmail.com>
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

If tbf, netem, cake, taprio or dualpi2 split a GSO packet, all segments
have its conntrack entry. netfilter treats an unconfirmed entry as owned by
a single packet: nf_ct_ext_add() moves ct->ext with krealloc() and takes no
lock.

lo and VRF devices put a sent packet back into the receive path with its
entry. If the segments leave the qdisc on different CPUs, they are also
received there, and the old area can be freed twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof (mm/slub.c:7098)
  Call Trace:
   krealloc_node_align_noprof (mm/slub.c:7098)
   nf_ct_ext_add (net/netfilter/nf_conntrack_extend.c:126)
   nf_ct_helper_ext_add (net/netfilter/nf_conntrack_helper.c:187)
   nft_ct_expect_obj_eval (net/netfilter/nft_ct.c:1474)
   nft_objref_eval (net/netfilter/nft_objref.c:22)
   nft_do_chain (net/netfilter/nf_tables_core.c:237 net/netfilter/nf_tables_core.c:285)

The entry is unconfirmed if tc act_ct attached it on egress. In a VRF, it is
also unconfirmed for the first packet of a flow to a local address.

An unprivileged user can do this in a user and network namespace.

Leave an unconfirmed entry to the first segment, and drop it from the
others, which are looked up again when they are received. This can not be
done in skb_gso_segment(), because nfnetlink_queue needs the entry on all
segments.

Fixes: e43ac79a4bc6 ("sch_tbf: segment too big GSO packets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - New patch. v1 covered this only for lo, by dropping the entry in
   loopback_xmit()
v1: https://lore.kernel.org/netdev/20261229072014.143-4-sbfmt06@gmail.com/

If NAT in the OUTPUT hook changed the destination of the packet to a local
address in a VRF, the later segments lose the translation together with the
entry. A TCP connection still works with tbf.

nfnetlink_queue has the same problem when it splits a GSO packet itself.
Yongjin Lee sent a patch for that:
https://lore.kernel.org/netfilter-devel/20261231122607.5128-1-contact@marulee.dev/

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN:
all five qdiscs, on net main and 6.18.71.

 include/net/pkt_sched.h |  1 +
 net/sched/sch_cake.c    |  1 +
 net/sched/sch_dualpi2.c |  1 +
 net/sched/sch_generic.c | 16 ++++++++++++++++
 net/sched/sch_netem.c   |  1 +
 net/sched/sch_taprio.c  |  1 +
 net/sched/sch_tbf.c     |  1 +
 7 files changed, 22 insertions(+)

diff --git a/include/net/pkt_sched.h b/include/net/pkt_sched.h
index 90d3e7943b1..aaa31c91cc9 100644
--- a/include/net/pkt_sched.h
+++ b/include/net/pkt_sched.h
@@ -113,6 +113,7 @@ bool sch_direct_xmit(struct sk_buff *skb, struct Qdisc *q,
 		     struct net_device *dev, struct netdev_queue *txq,
 		     spinlock_t *root_lock, bool validate);
 
+void qdisc_segs_drop_unconfirmed_ct(struct sk_buff *segs);
 void __qdisc_run(struct Qdisc *q);
 
 static inline struct sk_buff *qdisc_run(struct Qdisc *q)
diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index af8d8200539..d49f347207a 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1813,6 +1813,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		segs = skb_gso_segment(skb, features & ~NETIF_F_GSO_MASK);
 		if (IS_ERR_OR_NULL(segs))
 			return qdisc_drop(skb, sch, to_free);
+		qdisc_segs_drop_unconfirmed_ct(segs);
 
 		skb_list_walk_safe(segs, segs, nskb) {
 			skb_mark_not_on_list(segs);
diff --git a/net/sched/sch_dualpi2.c b/net/sched/sch_dualpi2.c
index 79eba7209e3..814ddf23a61 100644
--- a/net/sched/sch_dualpi2.c
+++ b/net/sched/sch_dualpi2.c
@@ -463,6 +463,7 @@ static int dualpi2_qdisc_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		nskb = skb_gso_segment(skb, features & ~NETIF_F_GSO_MASK);
 		if (IS_ERR_OR_NULL(nskb))
 			return qdisc_drop(skb, sch, to_free);
+		qdisc_segs_drop_unconfirmed_ct(nskb);
 
 		cnt = 0;
 		byte_len = 0;
diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
index b9442dff018..3bd5be399ee 100644
--- a/net/sched/sch_generic.c
+++ b/net/sched/sch_generic.c
@@ -29,6 +29,7 @@
 #include <net/sch_generic.h>
 #include <net/pkt_sched.h>
 #include <net/dst.h>
+#include <net/netfilter/nf_conntrack.h>
 #include <net/hotdata.h>
 #include <trace/events/net.h>
 #include <net/xfrm.h>
@@ -83,6 +84,21 @@ static void qdisc_maybe_clear_missed(struct Qdisc *q,
 		set_bit(__QDISC_STATE_DRAINING, &q->state);
 }
 
+/* Netfilter changes a conntrack entry without a lock until it is confirmed, so
+ * only one packet can have it. Leave it to the first segment.
+ */
+void qdisc_segs_drop_unconfirmed_ct(struct sk_buff *segs)
+{
+	enum ip_conntrack_info ctinfo;
+	struct nf_conn *ct = nf_ct_get(segs, &ctinfo);
+
+	if (!ct || nf_ct_is_confirmed(ct))
+		return;
+	while ((segs = segs->next))
+		nf_reset_ct(segs);
+}
+EXPORT_SYMBOL_GPL(qdisc_segs_drop_unconfirmed_ct);
+
 /* Main transmission queue. */
 
 /* Modifications to data participating in scheduling must be protected with
diff --git a/net/sched/sch_netem.c b/net/sched/sch_netem.c
index 41f96030b41..078913e08cd 100644
--- a/net/sched/sch_netem.c
+++ b/net/sched/sch_netem.c
@@ -459,6 +459,7 @@ static struct sk_buff *netem_segment(struct sk_buff *skb, struct Qdisc *sch,
 		qdisc_drop(skb, sch, to_free);
 		return NULL;
 	}
+	qdisc_segs_drop_unconfirmed_ct(segs);
 	consume_skb(skb);
 	return segs;
 }
diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 9902a87c28f..25b20a06db8 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -619,6 +619,7 @@ static int taprio_enqueue_segmented(struct sk_buff *skb, struct Qdisc *sch,
 	segs = skb_gso_segment(skb, features & ~NETIF_F_GSO_MASK);
 	if (IS_ERR_OR_NULL(segs))
 		return qdisc_drop(skb, sch, to_free);
+	qdisc_segs_drop_unconfirmed_ct(segs);
 
 	skb_list_walk_safe(segs, segs, nskb) {
 		skb_mark_not_on_list(segs);
diff --git a/net/sched/sch_tbf.c b/net/sched/sch_tbf.c
index 58c9687efb0..534e2b4ac56 100644
--- a/net/sched/sch_tbf.c
+++ b/net/sched/sch_tbf.c
@@ -220,6 +220,7 @@ static int tbf_segment(struct sk_buff *skb, struct Qdisc *sch,
 
 	if (IS_ERR_OR_NULL(segs))
 		return qdisc_drop(skb, sch, to_free);
+	qdisc_segs_drop_unconfirmed_ct(segs);
 
 	nb = 0;
 	skb_list_walk_safe(segs, segs, nskb) {
-- 
2.43.0

