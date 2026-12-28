Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468388;
	b=n362d3kY4m238fjAZKjuPE/kPGAK0qSVSKy72aAbgb/KaG+EJB6Z4p68RZ7g0spYGUwM
	 ODW4A2lg4lznAT95V/PJX1MD4Tbt0fhG8E4FJ2b8Be3nFZzjtlFozhp7RMDVHYdIlTul/
	 VMtfMdSXFZMWOOV7WvQUhuILfvhWlzByfbOz6Z7oIl0azjqhlNA/ihm/SnEsggkI2gtpM
	 1qjF0h8EAtIRgrIIsWtiykEgeEbgfqaTPa/oo0YomwJpmMdjzZtpfXFlRn23O9uO5WvLq
	 6Lx6jgCYq5UkmXNhuJrW3JSbSU5iV/diYU6KC5IBOAHoOxYIY9CBzMj8VcZkylR5pQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jhi082VfTY57pqIZcrZeF/d0rMIvGq3oId5EgOYKIuU=;
	b=l16ebzVAkhRFRDoq9Da4hhaObPnUtp7RhV0sLYfysb1LdR3dgUaFddgQkeRBgIzN2q+6
	 Vde6LqYQw+A58k9ZZbRvvf9gaZI2riDbbu+ka7/5gDmxuYXDvJkfrtAu9CZNU6eZSu1tn
	 78cFwu962cE90UwwZvbFiBhRWZr3uoDDLNiOH6g3lrpypHXZwMB9a3AfdmlGkAAEttCpw
	 W+DsHzb1bvMY6caO3hbn5xKr8QtLaRb4vH65MzZ3cZMrG3zdjHSjqYUSUyOhZO/uQMyTr
	 9QSgxCTbrIcI4ogCyrlnir8uuo0+6Bn3KV8JCVSq8e3HLkjhfO7yhHrkN+HGCj7uVjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="n/TvBNMx";
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249DB606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249DB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=n/TvBNMx
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5608cc01925so58942151cf.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798468386; x=1799073186; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhi082VfTY57pqIZcrZeF/d0rMIvGq3oId5EgOYKIuU=;
        b=n/TvBNMxv3mxkDvi94UBI4KN6pLvrjLpmsj4mVLnd3NJVHQvSDlZiYhd9I1rNsRkAG
         rEKuDTdtE//u7qxwy/I+Wwvd+3m/RPgD9PJMYuOBrCRepmU/8njDQeNvFi6C0N8KUia2
         2UV8qGGgMj1QZVr06oeq3Gyi9pV7HOnKLEz/E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468386; x=1799073186;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jhi082VfTY57pqIZcrZeF/d0rMIvGq3oId5EgOYKIuU=;
        b=E7k225Ae+KXMxoiWQvudM3Z+9IRGtV+dMSCdR/nQ5jcPGf4PiVAZrmsqUqXlfylq93
         rF4jAs8gGBWBSIr2t+AJv3MVa2gXt4y5AM/jRHT1pLN+8jBVJysp5cQHzZ9YcmYHVbYp
         jMFZO6PWQ/CtxE4hPReQi3ex/hTl49jevM6CVkKgnkAO1M2QsinbvxMCJIBiIje2vY8v
         cMCyRgYfKNhBjaY+UUg41aAZL9G+YVJe4rdFDv3cV7ubTMJSlXjM6gfpXhOJU37L6gtF
         hHWWAfNsXzSW+1YAfEGuToOSzH6h9fSu5ZvPO9t32oyVLcnNaAvnURnq+Z4Lb3bL5rKu
         d73A==
X-Forwarded-Encrypted: i=1; AL+hErG+T9BLFF/VSkIeGVsygfzvK1jYJVhCTM8WA+zBlnIjSkpEoX6n5rHIC0PPImp+7DmIaF1xX2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0Xo6t1zlFwL6dIXkZ37oS7S83B/DuXDTF6a5tRImMBTAldV6T
	f0B6GvWA+JnZp5jNodcQE+t9WiMKydvmvMKIVhGSoXqViLIOWRvti6ElJRjMpk+4DQ==
X-Gm-Gg: AZFdTZeBmzn54I3CC/+EDTwE3TtmSCPpLNP21p1yzwyJ+IDAvrtOiSf1u6SsVy+LsaL
	FwUbnzITuL269VfmaFq2+fmjkxZfMqEua7II58b1oelHmk9hi2ML6fmIyIPVUrgalM3auXaQrIn
	Y3O53tUMngDCumGzvJMddO+jTS5j1/Y8tTOl8PULhsWOJ9l65kXVNdQ5tSupz0pa0Up8eOpFXaJ
	VaHmRbo3IkW85+TSMckvOtVQiq+76vM3uASG01oHP24yOBDeNRV9xvzjwZ5jMSrZw1H4cEl1Wmq
	A7BPFqnsZJkZPcJwAscVgxOC80XtBFpDw3XQMRnh/EIPYW2yv+CRsNQELUI5W20K53r9edLY01v
	bmKE8Mb7E2aPYXUFbg57mwJs8qmYgyPu/vVJyWQxOihpgnoau0lJJswlDGlqputSm5GH/MPS7/l
	0bxQwQpfEa61DDjWwcX3YILtrPF5HeVyQ85PoXUQ5DODrkYDI6w649K+8W+4XdSqi/T0Xs3PhWM
	vPaBy9dG746yGyP16GK8dyZUFkTErhymnGnVpHq14v+/UK26CDFiwvoPOLCU+/3hIqgBe/UTPV7
	xlwguXTuKewnNnrpEzSHtXPYfYX6AuJZ/LR3oyCQgv5FOPRUOc0bZkLZ2BHTdmGUyupSER+afyA
	o5A3FGHAydE+5r+STIQ3UxHJkyLovAIsg6h+ZjIAu/m0Aon4+lfIxLuoqGsvtSXAvx7fHy/jg8i
	sqxKk2zxsK71rihOSOmBCsF0rLNQfjrE/Fc+mSwinRkS2viLOSalpMbAyad3ld94lZXmNYCitiw
	XSHpYgcUk5A
X-Received: by 2002:a05:622a:8b08:b0:560:4178:1bd7 with SMTP id d75a77b69052e-5608f488e46mr330330451cf.67.1798468385872;
        Mon, 28 Dec 2026 06:33:05 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92493a954bdsm190150146d6.23.2026.12.28.06.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:33:05 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Willem de Bruijn <willemb@google.com>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?=EC=8B=A0=EC=8A=B9=EB=AF=BC?= <guncraft2000@naver.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Davide Caratti <dcaratti@redhat.com>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH net v2] net/sched: act_mirred: clear secpath on egress to ingress reinjection
Date: Mon, 28 Dec 2026 09:32:29 -0500
Message-ID: <QDISC-FEVZ.v2.r0.20261228092000-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported by 신승민 <guncraft2000@naver.com> with a reproducer, which was
verified in our test environment.

tcf_mirred_to_dev() reinjects a clone of an already-decapsulated skb with
netif_rx() for an egress to ingress action and with netif_receive_skb() for
an ingress to ingress action.  That transition drops the dst and resets
conntrack, but keeps the source namespace's XFRM secpath.  The secpath
holds a reference on the xfrm_state used to decapsulate the packet, and
that state belongs to the source netns.

The ingress reinjection has handed the skb to the receive path without
clearing the secpath since commit 53592b364001 ("net/sched: act_mirred:
Implement ingress actions").  Commit 52f671db1882 ("net/sched: act_mirred:
use the backlog for mirred ingress") later made the egress to ingress
path asynchronous for every call and widened the window.

If the target device moves to another netns while the clone is queued,
receive dispatch can enqueue the clone on a wildcard AF_PACKET socket in
the new netns.  The socket queue then owns the skb while its secpath still
pins an xfrm_state whose xs_net points at the old netns.  The old netns
can complete XFRM per-net teardown before the socket releases the state,
so closing the socket later reaches xfrm6_tunnel_destroy() from
xfrm_state_gc_task and walks the freed per-net tunnel-SPI tables.  The
target device's RPS backlog can defer the ingress to ingress reinjection
in the same way, and net.core.rps_default_mask is writable from a user and
net namespace, so that direction is reachable as well; this change leaves
it unchanged, so the RPS-deferred ingress to ingress variant remains open
to unprivileged users as a follow-up.

Drop the secpath at the egress to ingress boundary so a queued clone
cannot carry an active secpath into the receive path across a device
move.  secpath_reset_release() detaches the skb from the chunk when the
secpath is its only active extension (the chunk releases the references
when its last user puts it), releases the slot references on a private
chunk, and otherwise splits a shared chunk with the secpath excluded from
the copied active set so the references stay with the old chunk.  Other
skb extensions are kept, so splitting may allocate with GFP_ATOMIC; when
that allocation fails the reinjection is dropped rather than delivered
with a stale secpath.  Stripping the whole chunk would avoid the
allocation and keep delivery but drop other extensions such as TC_SKB_EXT,
so the split preserves them and a split failure drops the reinjection.
xfrmi_scrub_packet() calls the same helper for its cross-netns scrub and
propagates a split failure to its callers.  The
helper relies on skb_ext_put_slot() and the excluded-slot handling from
commit 0f48b1d42710 ("net: fix xfrm_state refcount underflow and leak in
skb_ext COW"), recorded as a stable prerequisite.

The egress to ingress clear is unconditional on the skb's path because the
target device can move after the clone is queued, so a cross-namespace
predicate evaluated in tcf_mirred_to_dev() cannot see the crossing.  A
same-netns egress to ingress mirrored copy of an IPsec-decapsulated packet
is therefore delivered without its secpath and is subject to input IPsec
policy checks as a fresh receive packet.  An offload-shaped secpath is
kept: an outbound packet with pending crypto still needs it for
validate_xmit_xfrm() if the copy is later forwarded or bridged out, and an
already-decrypted receive-offload secpath must survive a later ingress
pass so the stack does not try to decrypt it again.  Plain software ESP
also produces this offload-shaped secpath, so that case keeps the
source-netns pin; a copy queued across a device move and later transmitted
can reach validate_xmit_xfrm()'s xs_net(x) error path after the old netns
is gone, which remains a known residual.  For an egress to ingress
redirect, the original packet is consumed and only the reinjected copy is
delivered; a target policy with a non-optional IPsec template rejects the
empty secpath and drops the packet with no other copy.

Conditions to recreate:
- CONFIG_XFRM=y, CONFIG_INET6_IPCOMP=y (IPv6 IPComp fallback tunnels),
  KASAN=y.
- unshare(CLONE_NEWUSER|CLONE_NEWNET) as an unprivileged user, then create
  user-owned netns A and B: a veth pair, a dummy device m0 in A, and a
  wildcard AF_PACKET socket in B.
- In A, install an IPv6 IPComp state plus an XFRM forward policy, and a
  clsact egress matchall on out0 with egress-mirror actions to pressure
  veths and a last TCA_INGRESS_MIRROR action to m0.
- Send IPv6 IPComp traffic through out0 so the decapsulated skb carries an
  XFRM secpath, then move m0 from A to B while a mirrored clone is still in
  the backlog.  Release the retained clone after A is torn down.
- Unfixed: "BUG: KASAN: slab-use-after-free in net_generic" from
  xfrm6_tunnel_destroy, with the per-net storage freed by net_passive_dec /
  cleanup_net.  Fixed: no report.

Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
Reported-by: 신승민 <guncraft2000@naver.com>
Link: https://lore.kernel.org/netdev/179837896435.179043.4871362481905336269@kernel.org/
Cc: stable@vger.kernel.org # needs commit 0f48b1d42710 ("net: fix xfrm_state refcount underflow and leak in skb_ext COW")
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v1 -> v2:
Considered comments from Sashiko
(https://sashiko.dev/#/patchset/QDISC-FEVZ.v1.r0.20261223070124-1%40mojatatu.com
and https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-FEVZ.v1.r0.20261223070124-1%40mojatatu.com).
- Handle an inactive SKB_EXT_SEC_PATH slot in a shared extension chunk,
  releasing its references with a COW split that keeps the secpath slot out
  of the copied active set.
- Propagate a secpath_reset_release() split failure from xfrmi_scrub_packet()
  to its callers.
- Keep an outbound offload secpath that still carries pending crypto, and
  leave the ingress to ingress reinjection unchanged with its RPS-deferred
  residual stated in the commit message.
- State the redirect policy-drop consequence, the kept offload-secpath
  residual, and the 0f48b1d42710 stable prerequisite in the commit message.
 include/linux/skbuff.h         |  6 +++++
 include/net/xfrm.h             | 10 ++++++++
 net/core/skbuff.c              | 47 ++++++++++++++++++++++++++++++++++
 net/sched/act_mirred.c         | 16 +++++++++++-
 net/xfrm/xfrm_interface_core.c | 17 ++++++++----
 5 files changed, 90 insertions(+), 6 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14..22eae185b011 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -5100,6 +5100,7 @@ void *__skb_ext_set(struct sk_buff *skb, enum skb_ext_id id,
 		    struct skb_ext *ext);
 void *skb_ext_add(struct sk_buff *skb, enum skb_ext_id id);
 void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id);
+bool __must_check skb_ext_del_release(struct sk_buff *skb, enum skb_ext_id id);
 void __skb_ext_put(struct skb_ext *ext);
 
 static inline void skb_ext_put(struct sk_buff *skb)
@@ -5171,6 +5172,11 @@ static inline void __skb_ext_put(struct skb_ext *ext) {}
 static inline void skb_ext_put(struct sk_buff *skb) {}
 static inline void skb_ext_reset(struct sk_buff *skb) {}
 static inline void skb_ext_del(struct sk_buff *skb, int unused) {}
+static inline bool __must_check
+skb_ext_del_release(struct sk_buff *skb, int unused)
+{
+	return true;
+}
 static inline void __skb_ext_copy(struct sk_buff *d, const struct sk_buff *s) {}
 static inline void skb_ext_copy(struct sk_buff *dst, const struct sk_buff *s) {}
 static inline bool skb_has_extensions(struct sk_buff *skb) { return false; }
diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 47aae21ea1cb..ee47f16a4bf2 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1206,6 +1206,16 @@ secpath_reset(struct sk_buff *skb)
 #endif
 }
 
+static inline bool __must_check
+secpath_reset_release(struct sk_buff *skb)
+{
+#ifdef CONFIG_XFRM
+	return skb_ext_del_release(skb, SKB_EXT_SEC_PATH);
+#else
+	return true;
+#endif
+}
+
 static inline bool
 secpath_equal(const struct sk_buff *skb1, const struct sk_buff *skb2)
 {
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c8..e62aefd1de6f 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7912,6 +7912,53 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
 }
 EXPORT_SYMBOL(__skb_ext_del);
 
+/**
+ * skb_ext_del_release - delete an extension and release its references
+ * @skb: buffer
+ * @id: extension to remove
+ *
+ * If @id is the only active extension, detach the skb from its chunk; the
+ * chunk releases the slot's references when freed.  Otherwise release the
+ * slot's references here when the chunk is private (including an inactive
+ * slot), or split a shared chunk with @id excluded from the copied active
+ * set so the references stay with the old chunk.  Returns false if the split
+ * allocation failed, leaving @skb unchanged.
+ */
+bool skb_ext_del_release(struct sk_buff *skb, enum skb_ext_id id)
+{
+	struct skb_ext *ext;
+	unsigned int active;
+
+	active = skb->active_extensions;
+	if (!active)
+		return true;
+
+	ext = skb->extensions;
+	if (!__skb_ext_exist(ext, id))
+		return true;
+
+	if (!(active & ~(1 << id))) {
+		skb->active_extensions = 0;
+		skb->extensions = NULL;
+		__skb_ext_put(ext);
+		return true;
+	}
+
+	if (refcount_read(&ext->refcnt) > 1) {
+		struct skb_ext *new;
+
+		new = skb_ext_maybe_cow(ext, active & ~(1 << id));
+		if (!new)
+			return false;
+		skb->extensions = new;
+		ext = new;
+	}
+	skb_ext_put_slot(ext, id);
+	skb->active_extensions = active & ~(1 << id);
+	return true;
+}
+EXPORT_SYMBOL(skb_ext_del_release);
+
 void __skb_ext_put(struct skb_ext *ext)
 {
 	/* If this is last clone, nothing can increment
diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 657dbc86c31e..96afbeda612a 100644
--- a/net/sched/act_mirred.c
+++ b/net/sched/act_mirred.c
@@ -20,6 +20,7 @@
 #include <net/net_namespace.h>
 #include <net/netlink.h>
 #include <net/dst.h>
+#include <net/xfrm.h>
 #include <net/pkt_sched.h>
 #include <net/pkt_cls.h>
 #include <linux/tc_act/tc_mirred.h>
@@ -299,8 +300,21 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 
 	/* All mirred/redirected skbs should clear previous ct info */
 	nf_reset_ct(skb_to_send);
-	if (want_ingress && !at_ingress) /* drop dst for egress -> ingress */
+	if (want_ingress && !at_ingress) {
+		/* drop dst for egress -> ingress */
 		skb_dst_drop(skb_to_send);
+		/*
+		 * Drop the secpath so a queued clone cannot pin a
+		 * source-netns xfrm_state across a device move.  Keep an
+		 * offload-shaped secpath: validate_xmit_xfrm() or a later
+		 * ingress pass may still need it.
+		 */
+		if (!xfrm_offload(skb_to_send) &&
+		    !secpath_reset_release(skb_to_send)) {
+			kfree_skb_reason(skb_to_send, SKB_DROP_REASON_NOMEM);
+			goto err_cant_do;
+		}
+	}
 
 	expects_nh = want_ingress || !m_mac_header_xmit;
 	at_nh = skb->data == skb_network_header(skb);
diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea74..704f362a5926 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -290,7 +290,7 @@ static void xfrmi_dev_uninit(struct net_device *dev)
 		xfrmi_unlink(xfrmn, xi);
 }
 
-static void xfrmi_scrub_packet(struct sk_buff *skb, bool xnet)
+static int xfrmi_scrub_packet(struct sk_buff *skb, bool xnet)
 {
 	skb_clear_tstamp(skb);
 	skb->pkt_type = PACKET_HOST;
@@ -301,12 +301,15 @@ static void xfrmi_scrub_packet(struct sk_buff *skb, bool xnet)
 	nf_reset_trace(skb);
 
 	if (!xnet)
-		return;
+		return 0;
 
 	ipvs_reset(skb);
-	secpath_reset(skb);
+	if (!secpath_reset_release(skb))
+		return -ENOMEM;
 	skb_orphan(skb);
 	skb->mark = 0;
+
+	return 0;
 }
 
 static int xfrmi_input(struct sk_buff *skb, int nexthdr, __be32 spi,
@@ -403,7 +406,8 @@ static int xfrmi_rcv_cb(struct sk_buff *skb, int err)
 			return -EPERM;
 	}
 
-	xfrmi_scrub_packet(skb, xnet);
+	if (xfrmi_scrub_packet(skb, xnet))
+		return -ENOMEM;
 	if (xi->p.collect_md) {
 		struct metadata_dst *md_dst;
 
@@ -503,7 +507,10 @@ xfrmi_xmit2(struct sk_buff *skb, struct net_device *dev, struct flowi *fl)
 	}
 
 xmit:
-	xfrmi_scrub_packet(skb, !net_eq(xi->net, dev_net(dev)));
+	if (xfrmi_scrub_packet(skb, !net_eq(xi->net, dev_net(dev)))) {
+		err = -ENOMEM;
+		goto tx_err_dst_release;
+	}
 	skb_dst_set(skb, dst);
 	skb->dev = tdev;
 
-- 
2.43.0

