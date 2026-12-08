Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750105;
	b=dxNVoiwiMXNyfkeuZLn11Kqf/wcmMcLuwxx/Y8R4tFywfcaPPH/L+jcCb0UN8FpJLVHB
	 09mtE8A9FT18L7DEQZzVFvx/TuPCESJ5AQTs2AmFYneJyevxdMzJuSJlm6vkk3bGmbBBF
	 rkc5iAdZGCD9Cnp49Q1oWwzao2yPXNy4b5GnM8AqiK2GcyiMo+bCJgzWF2hsh+e7Y2aZt
	 pindVtr6tczVVzuOdgfZRY/hY0mCs8xGF2JhGb1Yi0d5c8LMlIp00geHwG4uDvfDfPA+j
	 AFB+TpAaRKnA/U1xvkljX6hOV6o/dvD+UYy74Hp3OgvAX39QywbaImXyEuZhFLGQLWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0omHIplkmefR20wnm/S4k/MUNS4b05iXjS5hU+KMfpA=;
	b=ArXgOFiGKK7UJ5rAm9tdJJqCy6AVA24w2pUUp3Romllq6wVhQFK4a2HYnYFjD8jNYU3j
	 UudXS0+a9ukdy1ofmRvz5MXYoupY035MicdUHp7SFwih7UlLP0dwj03w1xL6qJgy6JAF1
	 KC33IML8q4w2lpydE4eZKfg/qyhNHXIs61WN7vWKhDXp2vVDpJF9TQYw0KnLijR5hTiyH
	 f78PGWt8CrsWUOsjZeIT23UKRazsdZpu6UxhMzCv19RmCEBnlPPsnaKcJFIMXfLYkov7/
	 fQktUl2jbmUFkYWu1ptpZi/K9039Iy5NWfbVRkZVS+2/kRTBQ22k9fBgLvAobBNyPRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikhqF14O;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0860606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0860606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikhqF14O
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so275267eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 09:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750104; x=1797354904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0omHIplkmefR20wnm/S4k/MUNS4b05iXjS5hU+KMfpA=;
        b=ikhqF14OqqkxU2JWUmTDtK8v87qfwbu7cOPYSLrDaJEaQnvxEpGChdoGTJNZigJYsZ
         ZU/ZAsSQ4dtqP+NxPPPhcbcpRS0v1oWrCACM1fsYfRkHRGL2Po3Hu8u2xq1eZaT+cfqR
         jH811JdHZIjBXxi6U1i9hVcQf+uW6nb5QRo4FA6T/ObdK2VVrCZXk6jYktAbiHNYXGli
         W99sSNsjw06Y8Rg6BvgxHOwzNRoKQtdy/pcx7MtS/Oy7Bl96RBvrq+XFuKe8qg3MKE9k
         MjywE76uxleDamNQkfPHVNRHoS/VHIrPV2j/E63hOO6UZALLnOnF8BKV7gSfT3vYvXKk
         9f1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750104; x=1797354904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0omHIplkmefR20wnm/S4k/MUNS4b05iXjS5hU+KMfpA=;
        b=udl/JZcrFYQJCB5N8YcQz9EjVmJa64RWqhqfg8uC6XQrcThwXPEzALi2Nb7rw4boCJ
         Px/JwP476TU9TueDErWOXLEfpbjiwZJ/Z3SoNrsJsj7frQxZd04M6i9JWS59fHpmPoFj
         2i/632X6eH5h+ckkob/fZwW4eqdsK2F7JqudqmIUGfFXpW56fsMv5rqV7EvFS2R6QcNe
         ROCA3CUIKqWCe08W26r2CFbI3jHIWb4OSKjaHqxU7H5cMJF5NlintdFT1LLNu+HjlHd6
         KDfLPwiiQQPJdHAj8Zbx0msVYLiTJUzUfzVrjiGNvldnc4wiu5gY2y6z2phERjQz7sS1
         exxw==
X-Forwarded-Encrypted: i=1; AL+hErHu3MkvqnJG3qCwYL7Zo04muceQKGnCRSuMdMkyIeaKJA+H8JQNA+6R9pKfmZ807m3PjrWt1BI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCRir7cbtDETsGXMw2L/t/I8iKzgaCQXeDfXGLGuQHomysz9Ok
	jxYjBJ1TZzhV1KtnnHQwmAeGphSwUD+k71Flg+b8kZkgaUB1nZqf3czm
X-Gm-Gg: AZFdTZcx9dv3h7TW2pqK6QdVorgCoOETidmSLarUaA9FagalwdgKY2TbYNEGadCFHF/
	f8qiccUzaS9IoaTv8aEMCINq51ls1AL6puL8Urh/MSsqQD4jtvyRTjne7y4NHL1qOixov/5a7cO
	zfXn4G551BfqJ8/VW7MhFmncxfJ8y97I0TcAeguZrTBPXaO60XVVSLJKs+IzOcnQ2GtPyN5Aq8s
	scUcl9swduW41HqIN3U41eoI82S65qLEBBAIw14zu7/QaflE0UUB6n5el7ITPLijAFO51TcYjZh
	3UIyPbPrSEQYIMnH2v6E4RHnYXNvJ9Gn9TqfV2+g0J+4CAyxMxCJIBf3dWc78H5ZUWkF8mR7Vfa
	KxDm8x4jniY5Bi3m3sV6YbvEK6bAeeTLPV8KbnnNGkh5cMi6O5G15Qd0XZbyp5SKuYOg5NFpR6Z
	zK3CeVjBH1H1GlEOn7UmDsmOrCIDxbTAQHZLcGqXuycNXTDJyxTmx8FhsU0ewtap7ZN5QHKg/+g
	gU8N+Vujl4f0dgkQkBdvIb3DWbcP2VQgdnxP05BCrXVXtE6gFSTQl/Bzi9vODOQTqJTp08kUzys
	iFMLyEO4vhA0PmL6KxFl6oW0fSu8o70az06jTknNuU0/zmhx4T1Xx7ksKFarDefCU6KYPr1R8L4
	04g==
X-Received: by 2002:a05:7301:514a:b0:387:4cfd:2e29 with SMTP id 5a478bee46e88-389bc3a77f2mr147886eec.34.1796750103471;
        Tue, 08 Dec 2026 09:15:03 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm62276895eec.0.2026.12.08.09.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:15:02 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cen Zhang <cenzhang@linux.microsoft.com>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net/sched: fix rate estimator use-after-free when clearing NOLOCK
Date: Tue,  8 Dec 2026 09:12:31 -0800
Message-ID: <20261208171230.2285426-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

qdisc_create() sets up the TCA_RATE estimator before qdisc_graft() runs.
When a lockless qdisc with per-CPU stats (such as pfifo_fast) is
attached under a locked classful parent, gen_new_estimator() saves
sch->cpu_bstats in est->cpu_bstats and arms est->timer, after which
qdisc_graft() calls qdisc_clear_nolock() and frees sch->cpu_bstats.

Creating the dangling estimator needs CAP_NET_ADMIN in a user/network
namespace:

  tc qdisc add dev lo root handle 1: prio
  tc qdisc add dev lo parent 1:1 estimator 250msec 500msec pfifo_fast

est_timer() then reads the freed per-CPU stats on every tick. Because
per-CPU memory is not KASAN-instrumented, those reads stay silent until
a freed dynamic per-CPU chunk is reclaimed and unmapped, at which point
est_timer() faults in softirq context:

  BUG: unable to handle page fault for address: ffffe8ffffa5dbc0
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:gnet_stats_add_basic (net/core/gen_stats.c:139 net/core/gen_stats.c:160)
  Call Trace:
   <IRQ>
   est_fetch_counters (net/core/gen_estimator.c:69)
   est_timer (net/core/gen_estimator.c:83)
   call_timer_fn (kernel/time/timer.c:1749)
   __run_timers (kernel/time/timer.c:1800 kernel/time/timer.c:2375)
   run_timer_softirq (kernel/time/timer.c:2387)
   handle_softirqs (kernel/softirq.c:669)
   __irq_exit_rcu (kernel/softirq.c:786)
   sysvec_apic_timer_interrupt (arch/x86/kernel/apic/apic.c:1062)
   </IRQ>
  Kernel panic - not syncing: Fatal exception in interrupt

Pass the parent qdisc to qdisc_create() and clear NOLOCK right after
qdisc_alloc(), so gen_new_estimator() sees sch->cpu_bstats as NULL and
falls back to &sch->bstats. Keep the check in qdisc_graft() for stable
trees predating commit bc50835e83f6 ("net: sched: Disallow replacing of
child qdisc from one parent to another").

Found with an LLM-assisted code review (also reported earlier by Cen
Zhang) and reproduced in QEMU on an unmodified kernel. Tested with the
reproducer in QEMU; tdc selftests were not run.

Fixes: 8a53e616de29 ("net: sched: when clearing NOLOCK, clear TCQ_F_CPUSTATS, too")
Reported-by: Cen Zhang (Microsoft) <cenzhang@linux.microsoft.com>
Link: https://lore.kernel.org/netdev/20261030030453.31928-1-cenzhang@linux.microsoft.com/
Cc: stable@vger.kernel.org
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Pick up Cen Zhang's v1 and credit via Reported-by/Link.
  - Leave qdisc_clear_nolock() in qdisc_graft() for stable trees and
    defer removing it to net-next (Jamal).
  - Note the CAP_NET_ADMIN requirement and add the tc commands to the
    commit message (Jamal).

v1: https://lore.kernel.org/netdev/20261030030453.31928-1-cenzhang@linux.microsoft.com/
 net/sched/sch_api.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index f36c41224bcc..6e3ecd1782f6 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -1327,7 +1327,7 @@ static int qdisc_block_indexes_set(struct Qdisc *sch, struct nlattr **tca,
 
 static struct Qdisc *qdisc_create(struct net_device *dev,
 				  struct netdev_queue *dev_queue,
-				  u32 parent, u32 handle,
+				  struct Qdisc *p, u32 parent, u32 handle,
 				  struct nlattr **tca, int *errp,
 				  struct netlink_ext_ack *extack)
 {
@@ -1351,6 +1351,8 @@ static struct Qdisc *qdisc_create(struct net_device *dev,
 	}
 
 	sch->parent = parent;
+	if (p && (sch->flags & TCQ_F_NOLOCK) && !(p->flags & TCQ_F_NOLOCK))
+		qdisc_clear_nolock(sch);
 
 	if (handle == TC_H_INGRESS) {
 		if (!(sch->flags & TCQ_F_INGRESS)) {
@@ -1817,7 +1819,7 @@ static int __tc_modify_qdisc(struct sk_buff *skb, struct nlmsghdr *n,
 create_n_graft2:
 	if (clid == TC_H_INGRESS) {
 		if (dev_ingress_queue(dev)) {
-			q = qdisc_create(dev, dev_ingress_queue(dev),
+			q = qdisc_create(dev, dev_ingress_queue(dev), NULL,
 					 tcm->tcm_parent, tcm->tcm_parent,
 					 tca, &err, extack);
 		} else {
@@ -1834,7 +1836,7 @@ static int __tc_modify_qdisc(struct sk_buff *skb, struct nlmsghdr *n,
 		else
 			dev_queue = netdev_get_tx_queue(dev, 0);
 
-		q = qdisc_create(dev, dev_queue,
+		q = qdisc_create(dev, dev_queue, p,
 				 tcm->tcm_parent, tcm->tcm_handle,
 				 tca, &err, extack);
 	}

base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
-- 
2.56.1

