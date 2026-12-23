Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031942;
	b=w9jPIDmGeMEMqZoFBBXEx1BwxIVh8JcAOVRUyHWKkmfyruGodjW9a9YepTLbZWls7Hyg
	 Mge/ndZGEGeN6qXvlTsSNw5tRSY/iOQuJlleRJC+/TI6RLUVZ14LAamsQGUDya95ePr3G
	 lrFE9VqnUgOMdY7a6DTVBsQwg/0buW8u2CySBxn34w/HsxaRQki0wTcsRHc2OApQ9Bf9W
	 YNWr63ysq0aejRYIi4cVEsxUKT2uSOVVx5crWQqU1GYQvrOmCPAO0NSsNBWI6ZkVg2EsJ
	 d2+5D/1vsfagsSbHo0P4raXkJDdpI0Sdu2PI7XScMHRGnWcWZoAMrjmsMgFue/sqJEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W5GE2cQamTc6rKPrY7R2LJONpDx9bTI6hrhnpShiqfI=;
	b=OCIYlFuZgYt9GZLYkL1D2/7Bsy1eohqXxCNsQLdk7B+SimfxBSKjZV7RtIlyljF84Em4
	 Fz4je2wLTU6NLUI8Q2Zycw6r+mA0T412iFNtUy+V4awspqKAYUD/MxDSmyxpSxx12ZUxR
	 kV/UwlHCXbQh5kDU2Y6cjm3WId8oVGTGsSNauPPDpnItCxKP7cZPhXJUbxzDHYjwBqGUk
	 2Hq9eKcTtb55ANmgARYZxNSa2LXsUVLfVAaii8PAXy41C+iwxYnfm3d9rzfvWJe4Xe1CC
	 tkJ+rfOJ6AbQM+GTt+zVukWDXgWHC8zlaWUyHGPjRNeKrkpEbxKYO0xmCQok7ZSBOdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=AqjfQXxR;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B1B606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 13:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=AqjfQXxR
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560910df2e6so16891391cf.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 05:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798031940; x=1798636740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W5GE2cQamTc6rKPrY7R2LJONpDx9bTI6hrhnpShiqfI=;
        b=AqjfQXxRm+o2Jx8ltaH+wweCj9jNxhfsynZ2mZA10s0GqEoebgZcbbbLaG1MibD1H4
         +8ZdSyDIQX0KAUV1Ho8w3HoAEmGojNo8w0R0Mdro4KAC/4YmIdFDfHKLxXscwyJ6sO3D
         L70eSCGeY4WUCEhCqjWLR3RRa4ZWCWYh4mSL8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031940; x=1798636740;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W5GE2cQamTc6rKPrY7R2LJONpDx9bTI6hrhnpShiqfI=;
        b=pvMltq6GHblqdZlhgaXe89u1RarOgH/B7A8j+A/s8YPwU0IcyXsf8kzogpnz/On6kC
         dVluGLlPfdR/6iaAMrYRcfTBvKyqPyPGTkoDNIWkH4wE+DaU4hMty/2Av4YSvhlBgWoa
         Qe4baXgihw0FOoY8YQ8x+dfdTt7H3d/6RaPMwIgH1BGZfsvYHCr+yMZiI+5DHXUCvtZ1
         ZttATN8WOVg/okQyDUH04XMQvUmppsCAfkHL6iRGcu6pcl5KReA/lE65lJfAhiRfmY6u
         iuCWea37qzHMEd5g8azNHJ/CcUB71KyHxcR5yD5tu93A9K4ciwFf79mHtLQYuQhanv62
         xdXw==
X-Forwarded-Encrypted: i=1; AL+hErHHACMDxzY43ZVY3uyFlTGRwCSsKPAqifW82BXpQ+uGDlrLIHRxwXr1e59fvv70p+VlIt/fsYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIBIemX+40NqTRj6L08AiA6Ia2EwMY1aaa86EFOYsM978Kfb4v
	NeRf+s3R9YNWaDUPpdDYPlGnVkSOx3mnU3rZnBbfEp3h8rz/482W4K5itZc0n3f7gg==
X-Gm-Gg: AZFdTZcMNKbvxOfU7ZilCxoJwdCuqwOL1vQ08kmBws49dteru3In/5QWhBFLuFhwvK7
	AF02V0XFExj3TA83RUpywqJ25nkRcLtjH2KKJMWUsr5EGp3UDrY7hiS/G9tmMexBbxutTxG/7MA
	PS1eZu5wNHeS23uQxzSzdHPAUO8ObDIEKJTsVoRQtV2yNtrow/B+uzZcCnUcaSu6GY49LNFc1wQ
	iGe5QgBu2f2mdHWE7NXbaWx9zxTu6v+8NHUPOi0B8hQhW739DsPjZpnUUZl8vmCeBNZa7jFEufI
	yv7+6FnLa+yaCVewlP/sVphkYj+vECYD07uO7AEVQSvTmlR7WWoqIPrcIr+biNNYoUObqHL2o57
	gvkNSHRdq0szk7s4wRtIcmOxdyXjwJgF8sU7FoX2Qyv2EFSXhoJj3kr89y6N1lmPJ73zeIDj/1n
	qu+ErmpjArxwKw7asGN7V1e3CE851p6yX/olFiSWTQVLjWJqFXCuZlclX2AOGdJo1UKkdRpb4eP
	j6zA3xh7zMlymCx0lx9gsS6KV1meQRFq+U76UBnuLWWnhZEeWBqhMzg9kHbt/y8QooOZOVrgcv2
	347qbuAMdT5RDEi/KwrRWEqCYN/bqAqxbMlPao5RQYbzGPpOeYEfyk91lOnF/88HFXQVkmuAQq6
	tdBRWTiHsvAcMHkjzwMHDBnuD6JWbXvPGdNQnH27zA7bxVRWuLc/YLFAKxuDwy5jyL0VJWF9E5x
	xvTGn5IMtb7Pa4Vu6fw+Zy4CcBxakjJYegYHGzlYaEbX19UXOiJMF7+aLS1ETEHo5ZzYFNeIyRI
	r/oZBaUZ8p/
X-Received: by 2002:a05:622a:38d:b0:560:33c8:db01 with SMTP id d75a77b69052e-5608f45e178mr92260381cf.15.1798031940284;
        Wed, 23 Dec 2026 05:19:00 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm119278621cf.27.2026.12.23.05.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:18:59 -0800 (PST)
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
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH net] net/sched: act_mirred: clear secpath on egress to ingress reinjection
Date: Wed, 23 Dec 2026 08:18:44 -0500
Message-ID: <QDISC-FEVZ.v1.r0.20261223070124-1@mojatatu.com>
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
netif_rx() for an egress to ingress action.  That transition drops the dst
and resets conntrack, but keeps the source namespace's XFRM secpath.  The
secpath holds a reference on the xfrm_state used to decapsulate the
packet, and that state belongs to the source netns.

If the target device moves to another netns while the clone is queued in
the backlog, receive dispatch can enqueue the clone on a wildcard
AF_PACKET socket in the new netns.  The socket queue then owns the skb
while its secpath still pins an xfrm_state whose xs_net points at the old
netns.  The old netns can complete XFRM per-net teardown before the socket
releases the state, so closing the socket later reaches
xfrm6_tunnel_destroy() from xfrm_state_gc_task and walks the freed per-net
tunnel-SPI tables.

Drop the secpath together with the dst at the egress to ingress boundary,
so the reinjection no longer carries an active secpath into the receive
path.  When the clone shares its extension chunk with another active
extension, split the chunk before deleting the secpath so the delete
releases this skb's xfrm_state references; if that split fails, drop the
clone.  xfrmi_scrub_packet() calls the same helper for its cross-netns
scrub, which runs on transmit when xi->net differs from dev_net(dev) and
on receive when xnet is set.  This is narrower than skb_scrub_packet(),
which drops the whole extension allocation bar its SKB_EXT_PSP carve-out.

The clear is unconditional because the target device can move after the
clone is queued, so a cross-namespace predicate evaluated in
tcf_mirred_to_dev() cannot see the crossing.  A same-netns mirrored copy
of an IPsec-decapsulated packet is therefore delivered without its
secpath and is subject to input IPsec policy checks as a fresh receive
packet.  An ingress to ingress reinjection is left unchanged: it keeps
valid same-netns input metadata, hands the skb to netif_receive_skb()
which can defer it to the RPS backlog when the target device has rps_cpus
configured (an init-userns capability setup), and for a redirect can pass
the original skb with dont_clone and return TC_ACT_CONSUMED.  That
deferred path is tracked as a follow-up.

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

Fixes: 52f671db1882 ("net/sched: act_mirred: use the backlog for mirred ingress")
Reported-by: 신승민 <guncraft2000@naver.com>
Cc: stable@vger.kernel.org
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---

Notes:
    Report is private; no public Closes:/Link: exists.

 include/net/xfrm.h             | 20 ++++++++++++++++++++
 net/sched/act_mirred.c         |  9 ++++++++-
 net/xfrm/xfrm_interface_core.c |  2 +-
 3 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 47aae21ea1cb..b5b30b30d571 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1206,6 +1206,26 @@ secpath_reset(struct sk_buff *skb)
 #endif
 }
 
+static inline bool secpath_reset_release(struct sk_buff *skb)
+{
+	bool released = true;
+
+#ifdef CONFIG_XFRM
+	/*
+	 * Split a shared chunk first so deleting the secpath drops this
+	 * skb's xfrm_state references instead of leaving them in the chunk.
+	 * The guard keeps secpath_set() in its "reuse existing" branch, so
+	 * it cannot start a fresh secpath.  On split allocation failure the
+	 * active bit is still cleared and the references stay in the chunk.
+	 */
+	if (secpath_exists(skb) &&
+	    (skb->active_extensions & ~(1 << SKB_EXT_SEC_PATH)))
+		released = !!secpath_set(skb);
+#endif
+	secpath_reset(skb);
+	return released;
+}
+
 static inline bool
 secpath_equal(const struct sk_buff *skb1, const struct sk_buff *skb2)
 {
diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 657dbc86c31e..d7e2de02032d 100644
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
@@ -299,8 +300,14 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 
 	/* All mirred/redirected skbs should clear previous ct info */
 	nf_reset_ct(skb_to_send);
-	if (want_ingress && !at_ingress) /* drop dst for egress -> ingress */
+	if (want_ingress && !at_ingress) {
+		/* drop dst and secpath for egress -> ingress */
 		skb_dst_drop(skb_to_send);
+		if (!secpath_reset_release(skb_to_send)) {
+			kfree_skb_reason(skb_to_send, SKB_DROP_REASON_NOMEM);
+			goto err_cant_do;
+		}
+	}
 
 	expects_nh = want_ingress || !m_mac_header_xmit;
 	at_nh = skb->data == skb_network_header(skb);
diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea74..f99613dd2210 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -304,7 +304,7 @@ static void xfrmi_scrub_packet(struct sk_buff *skb, bool xnet)
 		return;
 
 	ipvs_reset(skb);
-	secpath_reset(skb);
+	secpath_reset_release(skb);
 	skb_orphan(skb);
 	skb->mark = 0;
 }
-- 
2.34.1

