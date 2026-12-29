Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552900;
	b=L72tQH+Eu5GB8KMHOZ6Z3nvrDG9FfZw8RuBUev3Rt8ZWV9y88d0HLY3e3RfnubyJzHzl
	 crNwwht10FWSQl1zmDi10UoJkbUTspwoSDVx4LrZ1+pWqFPi2tl9BlpMnge8DI9XHVhxq
	 MmVKK3ULoQNChfKcpcj7i63+Bnh54FHdrjmefbNQTnzQQAQ+EErh/cH8xBCbhXc7JLSWd
	 tIVySjKE6RfatF4iuQ/DT0jMpUHsta0bJjpyaL0N2K6FrXEFWoz7i908YcJ/hv4gHoPCe
	 xFhh02lkf/uoIeGNzSbhLUDFBqnU0DIJF4lBXOkyklzpkL7nmzFu+H6Rzru6cDWu5EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BbtW8CwDs3ujDsXyPCY8Y/J9HcB3wAM911Mu6kGR/jA=;
	b=aGGy4lhQoSsOqfopkb9XAfG0KoNDXgpk25dz+id+P7mFR5YJfa+UNTH1UTkuPIN79HIY
	 5dPnc7NxKJ/ay2upPgcE0Wwv2Y9hDzDEc2nPk0grhOH8pq1j0bGc0S2EAaDPfytCMX/xt
	 V2OKReecIY6wv2Q4DJ7JLzpxoTtd9iQvYmqI1V9CNbu+2PVifWuiOFmGp7RS6f93Z97Bp
	 SQFrT3A5Hbe7an3XsSQ/UfcgVqki54Ea6k6E6HzLo9UOeTs+YcUfDh/7V87s29MmpBxSm
	 C393OUxd0dUKZ8kz6jza/QB4He35DUi6YfuVKxBU3tQ5/7a/79bNUNUJpJIuGUmZxCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RlCGFZBH;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F353C606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F353C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RlCGFZBH
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f720af013eso40749705ad.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552899; x=1799157699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BbtW8CwDs3ujDsXyPCY8Y/J9HcB3wAM911Mu6kGR/jA=;
        b=RlCGFZBHSDNlSTP3J17L37eejgCiIs7jt1a+w96wGfk1WQ0b+kyk5K18iTIEnOOo1T
         e0o6MuhaIWwfTrTQ7xieE/RGgwTHpeLLpzULSffc2k2DNMQDiQKuPqu6TaaiVc1x36QP
         suvnVZh9VSF1nJXBg9W036bTqi0mky6AJQS6m1MZtokT4+QIDKBQm36IIXxSaNzph9yw
         cpZbuz2LHFmZXCiIh3ugGOXEZ/xVqSu12PHf35X8H4LG4IWD8SZhGuBjTGkOGLaMRz1+
         sRdo8+Ld9m4itlTzXnj8sgqhryQ5Me0hVaU4WPJc8QOZEOKvHa3/Rpk9eokbBsupiAOV
         PTjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552899; x=1799157699;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BbtW8CwDs3ujDsXyPCY8Y/J9HcB3wAM911Mu6kGR/jA=;
        b=Oinvp8p5ZGinP5RbWfbs8hDkrvkNaHl/o1aBHgt16xpTOHRpvWmkR2i7VfrvWYni/Q
         4jWKn3Pry4O+/vWE9Brtc0xwt+IpcRJC0yDQp8vMtLXAuC1JBq2ql8nE+qxAsBpO4+n4
         ztOxkUQDVhXIK5PnOKR7UIQ1SC9UmHAUkCEmsPmQiZUG5bC5KFtpy4W7914hO5iUWTKE
         e8eN+b8hWID0slE1zCeCKpcUJpjE5Wz+YTXoAhnAEdC6h1/sTwOFXh06hT10xpUGKE8T
         cp8r/VJwVPOTe6zgNLk76FsCSIi8bQVRh++sMIAuPg3v2dM0YxWhgWs9fdTzzKCWcL3T
         JyCA==
X-Forwarded-Encrypted: i=1; AL+hErEcmifQ6l0c7A+nQwkaW3koFNDG4J17NXmj8jJU3BUFKwlRuIJEd0Vmpf+eWk78Fvjp/qG2LBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4JahAMxb6ha/bQBvDaZ0N5HlrUVxE8e8PPqp1QWPybHr53r5c
	tS/XeUSm3vHLi+7mY4wAytT53vY9rwsfswY7wnuZUc9v03ERMt04X7A3
X-Gm-Gg: AZFdTZfK6UnhBh0PD11OErVDcWUl7VT+9rEja7Ss9U1VnvEpnz6/CcojxzjXMQVVTXH
	4RNI9r2frSllJZO7HsYijbYDkMy04qoRMHEAQ4QFm/VSunx1RBc4sjrRzJd6pyypRYbmEhIqYq+
	HoRIkd15sK76vz40YTBFI1/d4qn8r2Mi8anq7MMYUzYSs9l5cRAACW95BGabolfst70vWNyfX2d
	PvRtDDY6GiL2rz3sse7rkolZ0MJxvv6DIdFTt03e5CGF7wIyDuREGYQMqKzSA4fMTAHiqXPVeyQ
	WTBwuMM2VtzqSexW2dOoRiREBYljFRcZaIbwQ++Z4ouXvpfpSUob9yxRtvBMaEvsGIZdr4dTXH5
	g/bJah8ezRZecZe28gWjec4F5cbGlIqVRH9xqJe/NoDmgixpJCPajyhaLQoa0DbqjF8CAcj6NYI
	UgL21XLOZ77oNk2Vx9K6gggo97rAYVRLfHboZ3svC8mVDD6VNkHicWs2ajuyji5X9xGkuYYTkkX
	n8oCosQ0Y3bYLZ+tyFgTpaD9CHGvW5KF7U/r745q6Dw+wDl5HTPkjL7lcS2vzgwrLik4FMrVXXE
	ZXgSS3hcQxdA+ND8MxwamtpcVosUh2GexObnIvL28mY1L3lX2+frfsy6W95ebAJQ4Q==
X-Received: by 2002:a17:902:e74f:b0:2f7:34a0:8e86 with SMTP id d9443c01a7336-2f772267ee7mr169423575ad.66.1798552899275;
        Tue, 29 Dec 2026 06:01:39 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b814c1e4sm103723225ad.65.2026.12.29.06.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:01:38 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: count qdisc transmits in the tunnel recursion level
Date: Tue, 29 Dec 2026 23:01:31 +0900
Message-ID: <20261229140131.731-1-sbfmt06@gmail.com>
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
that calls its driver from __dev_xmit_skb() uses the same stack, but is
not counted.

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

Count the qdisc path too, in a counter of its own, and add it to the level
that the tunnels check. dev_recursion_level() and its other users stay as
they are. There is no check in the qdisc path itself: stacks of devices are
bounded by MAX_NEST_DEV, only tunnels can lead to another stack.
net_tx_action() starts on another stack, but count the device there as
well, so that the limit does not depend on where the qdisc runs.

A tunnel device with a qdisc now counts like one without. So three gretap
devices with their default qdisc can be nested, like three without a qdisc.
So far, it was six.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, also with
KASAN and PREEMPT_RT.

Fixes: 6f1a9140ecda ("net: add xmit recursion limit to tunnel xmit functions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Leave dev_recursion_level() alone and add a separate helper for the
   tunnels. v1 also changed lapb and the IPv6 MTU checks (Sashiko)
 - Leave IP_TUNNEL_RECURSION_LIMIT at 5. It is also the limit for GSO, and
   nsh_gso.sh would have failed (Sashiko)
 - Also count in net_tx_action() (Sashiko)
v1: https://lore.kernel.org/netdev/20261228083536.578-1-sbfmt06@gmail.com/

v1 raised the limit to 8, to allow four nested gretap devices. That is too
much. The worst case that I found, bridges and VLANs in turn with a netem
qdisc on each of them, below the last ip6gretap that is let through, left
1.6K of the 16K stack with 8, and 3.6K with 5.

6f1a9140ecda has already broken a valid setup once, and the limit was raised
from 4 to 5 for it [1]. Tunnels without a qdisc are still counted as before.
But more than three nested gretap devices with a qdisc, or fewer with other
devices with a qdisc in between, worked so far and are dropped now.

A recursion check in the qdisc path was turned down for 6f1a9140ecda, because
of its cost in the fast path [2]. This patch does not check anything there, but
it does add an increment and a decrement of a per-CPU counter.

The L2TP deadlock fix that I sent separately uses dev_recursion_level() for the
same purpose. When both are applied, it should use the new helper.

[1] https://lore.kernel.org/netdev/20260401173843.7a2bb607@kernel.org/
[2] https://lkml.iu.edu/2603.0/03799.html

 include/linux/netdevice.h      | 34 ++++++++++++++++++++++++++++++++++
 include/linux/netdevice_xmit.h |  1 +
 include/net/ip6_tunnel.h       |  2 +-
 net/core/dev.c                 |  7 +++++++
 net/ipv4/ip_tunnel_core.c      |  2 +-
 5 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3fe..c54774006 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3722,6 +3722,25 @@ static inline int dev_recursion_level(void)
 	return this_cpu_read(softnet_data.xmit.recursion);
 }
 
+/* Like dev_recursion_level(), but also count the devices with a qdisc. They use
+ * the same stack if the qdisc calls the driver directly.
+ */
+static inline int dev_xmit_nest_level(void)
+{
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
+}
+
 static inline bool dev_xmit_recursion(void)
 {
 	return unlikely(__this_cpu_read(softnet_data.xmit.recursion) >
@@ -3743,6 +3762,21 @@ static inline int dev_recursion_level(void)
 	return current->net_xmit.recursion;
 }
 
+static inline int dev_xmit_nest_level(void)
+{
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
+}
+
 static inline bool dev_xmit_recursion(void)
 {
 	return unlikely(current->net_xmit.recursion > XMIT_RECURSION_LIMIT);
diff --git a/include/linux/netdevice_xmit.h b/include/linux/netdevice_xmit.h
index 286ae5a61..c51c1015e 100644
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
diff --git a/include/net/ip6_tunnel.h b/include/net/ip6_tunnel.h
index d1f0a427e..5afb965b4 100644
--- a/include/net/ip6_tunnel.h
+++ b/include/net/ip6_tunnel.h
@@ -157,7 +157,7 @@ static inline void ip6tunnel_xmit(struct sock *sk, struct sk_buff *skb,
 {
 	int pkt_len, err;
 
-	if (unlikely(dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT)) {
+	if (unlikely(dev_xmit_nest_level() > IP_TUNNEL_RECURSION_LIMIT)) {
 		if (dev) {
 			net_crit_ratelimited("Dead loop on virtual device %s, fix it urgently!\n",
 					     dev->name);
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e41..087eb14a5 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5069,7 +5069,12 @@ int __dev_queue_xmit(struct sk_buff *skb, struct net_device *sb_dev)
 
 	trace_net_dev_queue(skb);
 	if (q->enqueue) {
+		/* The qdisc may call the driver directly. Count this level, so
+		 * that tunnels stacked below see how deep they really are.
+		 */
+		dev_xmit_qdisc_nest_inc();
 		rc = __dev_xmit_skb(skb, q, dev, txq);
+		dev_xmit_qdisc_nest_dec();
 		goto out;
 	}
 
@@ -6140,7 +6145,9 @@ static __latent_entropy void net_tx_action(void)
 			}
 
 			clear_bit(__QDISC_STATE_SCHED, &q->state);
+			dev_xmit_qdisc_nest_inc();
 			to_free = qdisc_run(q);
+			dev_xmit_qdisc_nest_dec();
 			if (root_lock)
 				spin_unlock(root_lock);
 			tcf_kfree_skb_list(to_free, q, NULL, qdisc_dev(q));
diff --git a/net/ipv4/ip_tunnel_core.c b/net/ipv4/ip_tunnel_core.c
index 6c2855adf..1c9d0889a 100644
--- a/net/ipv4/ip_tunnel_core.c
+++ b/net/ipv4/ip_tunnel_core.c
@@ -58,7 +58,7 @@ void iptunnel_xmit(struct sock *sk, struct rtable *rt, struct sk_buff *skb,
 	struct iphdr *iph;
 	int err;
 
-	if (unlikely(dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT)) {
+	if (unlikely(dev_xmit_nest_level() > IP_TUNNEL_RECURSION_LIMIT)) {
 		if (dev) {
 			net_crit_ratelimited("Dead loop on virtual device %s (net %llu), fix it urgently!\n",
 					     dev->name, dev_net(dev)->net_cookie);
-- 
2.43.0

