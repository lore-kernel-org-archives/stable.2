Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145119;
	b=RYpltvTQ94KyZVlvSKSM1R7aBa5lM3WwaQZ2M5XkJ3GqYoGolC5mgIDgp+Gu2PGsAhNM
	 vv0fG7FktMZMlW2r3yV7Pw9u3ywSf7yxaGxvsZROAGfdafQdxR4oPZOaewo9BgrtNGZqu
	 aFN3H4dUI9qnGUJ7aQtssLR+plLNqKwdi+b6h4qGDvY8A5ogCjKYqhF5ZNiWwKIIY9TgY
	 7hA/aysig4voeljnxpDD8vPdXJBQ2LcEG1/f4uawFg6tkbyOW0f3/w5R37xuW/IAEaDI4
	 lZtlZoBTbeiOoClQOj+eHYxcwkLpavUQJsijlocGdLvE4lFEdF8pC6OX7dZebL78eOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZEuFe0ZKzl/Q2nd8S2jaBtzU9jUZASElM2cS0iOzhsg=;
	b=Hxy07QlKzRcc20/9kRdgZ+4fZzeWmP+hg54EAr1b8Y2qxgVgrtDJ+/hEPSpU2T57FB0n
	 gaz4fAqqCFLfqDvGpgs9bnVhQYyj/snbVYTOaT+iN2Ns/hwAu/OiBRUSRFX7vkZD0gx+v
	 AtTGMjHg83+v6zk+sA+OaLopHvbvT4wp+Bn4KWO7MANjgVPvIZYUP1he+hH6I9KybB4yJ
	 BYWHYAbLT3IJfxHmwZ/rl+RE6wU1tvx/Wmhpn3kWtkXIsDyn8JxrlLfMX3gkShM1umKkg
	 /dy1WfbBBPQMI2D7aSS6jiYF4YxCGvaaLyMaQgqbGeSB5ki4jQeTVi62KZgV/uUuBSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="WHy/l2MS";
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB18A606A326
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB18A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=WHy/l2MS
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9265cc57429so7334466d6.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798145118; x=1798749918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEuFe0ZKzl/Q2nd8S2jaBtzU9jUZASElM2cS0iOzhsg=;
        b=WHy/l2MScLlYCohKFZ+nlsWOANdyES+AVaiL/lvDVy3ZImAbAADQA+8O6i2FiQT5RL
         G3j8qqZEZRzoNSSVSYDm3pnCNSXj97hzNQoZVU6qU64tl8i2soRcZ54cZpuXQYEHxnD6
         xjpR145O2qxPgxKoMw3OQGoeSno35k6PvrvHs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145118; x=1798749918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEuFe0ZKzl/Q2nd8S2jaBtzU9jUZASElM2cS0iOzhsg=;
        b=L56wNQQWtGXPQ4NB29HSyVCZZAPzDs6hOBiWoPaINzQuZYOEM+GXYX6h9cmN8etvHi
         xRwetjTMFKuULISYuFefjo6g0Pumnf4lOG5A7q8cLGv9Tyhw2YKHrU2SQ0KzPonDThwJ
         /mGY1XeCGah1GJYJVV8yMPpT1xXthu0Wt0+MON6ZuZix6U+cVHtSff78UD5//GWVZaRP
         a9gBI0QsKUP/53RqggCxVQRx1G2+jwtd2kNXJTE/abcrlU3vv7NvgcxR4dqb+0Ax2qd6
         0uqkCScQEdjihW34Wyryl2ujxhXQ0lk4Lv7w/S43rSw3A1j/ShOguXXqBwnYi3HA3A/I
         8Dtw==
X-Forwarded-Encrypted: i=1; AL+hErHKq4RmNjVoI2wDw00QNR9i4NgF1n4WdbeC/KJpT64WZcMPo3K/lFvyzbok9YtggpEt2K34d2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvScAMqzV/bVPfX82QVsBSv3NkNhvQalZxjmvRWn7ncACi62wN
	Mw8i1kQWbNYGQLv5fUiKsBQnTXdMYA53aPOyR7zReHm2+ZQS5e1QwLq1no8KH/VL1Q==
X-Gm-Gg: AZFdTZf7/H1NawMNrR1S7fA0lRGhHonxCWKpFy40UjeJ8CIXUfdP/9oYgeufmRFBJnn
	zjPquhU/qmK1kVU9ut9/8VhCpXLPoQIVSzNn64d0UNdOEJE18wI9MHhpMIXW9nCueXQbexgK9YP
	pIvKT8trK8Kl8H1IaZUgiKUXibIOpdau7eORWXE3i7FQWYNr77w19k7D18i7bJ2Jj9OKBUkfqpE
	hDM4/Tz/qVV8ZtYzYNwoBa57DsR6fxuzboX0483yQXuIr7hcBkw2pPKpRWeuioxCLBx6wFB0v6L
	8kFMjPPRO7U95dTCMekcTeeyW/TrbFfX//HGrtvfalveJnccON4pYa47bRffWIYfY0pars/nPtt
	8Drm5m705Uy0HyTNH5qxn8b0aHB/ob4uVrWaGXDEKfNPflSFSsadi2JQC+oTP12RqnGGbJUKWgz
	dGBHJdjaNWdETZIvN4ByYujCc7grH5HZjBSkqZD89xhis1tCceCZvQ9q7xlJQKuEqxn8EKaOsVL
	7GZty41Xad43ouj4HMiZDlN+3UXQLRMoBS484a15UHJWWEvwmMBw7L2nj+SKYardsooza8d7YKQ
	3or5ScZ+H3ex0P84JFPvXc+UHsu6YpxQxaKnuME2v1RjvJam+RYv8cpKuRtzDL3+v23AHG8M6K3
	oE62WFuMqeBr8pDoJYuSUaRagiasQS0qKxZGRThAMwqAv2kbRveIvovq8Hxm/gDytcE0PVTfpCt
	ZuMZ+1FkANZzT3qLBCxcSs/lB/ybtWfwDkmWKY13Xm8w==
X-Received: by 2002:a05:6214:19cb:b0:921:33fd:c96c with SMTP id 6a1803df08f44-9249fc72118mr170988586d6.9.1798145117803;
        Thu, 24 Dec 2026 12:45:17 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm9567666d6.11.2026.12.24.12.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:45:17 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net 2/2] net/sched: stop qdisc_tree_reduce_backlog() at a detached parent
Date: Thu, 24 Dec 2026 15:44:57 -0500
Message-ID: <SER-QDTR.v1.r0.20261224151213-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-QDTR.v1.r0.20261224151213@mojatatu.com>
References: <SER-QDTR.v1.r0.20261224151213@mojatatu.com>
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

This is a followup of commit 47e8dbb6e763 ("net/sched: do not reset queues
in graft operations") as reported by Sashiko.

The issue:
Since commit 47e8dbb6e763 ("net/sched: do not reset queues in graft
operations") a deleted or replaced qdisc tree keeps its packets until it
is destroyed. In that window a child's timer, e.g. sfq_perturbation(), can
still call qdisc_tree_reduce_backlog(). The parent lookup by handle then
either finds nothing and hits the WARN_ON_ONCE(), or finds a new qdisc that
reused the handle and reduces its counters by packets it never held.

The Fix:
Only walk up to a parent whose class leaf is still the child, and drop the
WARN_ON_ONCE() since a missing parent is now expected. To keep live trees
working with this check, qdisc_replace(), prio_tune() and multiq_tune() now
purge a child before unlinking it from its class, as tbf_change() and
ets_qdisc_change() already do. A missing parent or a classless parent stops
the walk.

The class lookup and leaf check now run at every level on every drop
instead of only when the child becomes empty; classful lookups are O(1) or
short hash walks, well below the existing qdisc_lookup_rcu() cost.

Conditions to recreate the bug:
Use a KASAN kernel booted with panic_on_warn=1 and nohz=off, with the SFQ
perturb timer reset locking fix applied so the reset UAF does not mask this
window. Open 1024 NETLINK_ROUTE sockets subscribed to RTNLGRP_TC to widen
the notification window in qdisc_graft(), then on four dummy devices add a
TBF root (rate 100kbit burst 4k limit 100m) and an SFQ child (perturb 1
flows 1024 divisor 1024 depth 127 limit 100000), queue 40000 UDP datagrams
across 1024 destination ports, busy wait 150-350 ms pinned to one CPU per
device, and delete the root qdisc. The SFQ perturb timer fires after the
parent has been unlinked and before the child reset, reaching
qdisc_tree_reduce_backlog() with the parent gone. This needs CAP_NET_ADMIN
(root, or netns-local CAP_NET_ADMIN in a user namespace).

Fixes: 47e8dbb6e763 ("net/sched: do not reset queues in graft operations")
Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org
Link: https://lore.kernel.org/netdev/20261106161455.2412769-1-edumazet@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 include/net/sch_generic.h |  2 +-
 net/sched/sch_api.c       | 13 +++++++++----
 net/sched/sch_multiq.c    | 11 +++++------
 net/sched/sch_prio.c      |  6 +++---
 4 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
index 07fce017061f..484ae2a5b641 100644
--- a/include/net/sch_generic.h
+++ b/include/net/sch_generic.h
@@ -1392,9 +1392,9 @@ static inline struct Qdisc *qdisc_replace(struct Qdisc *sch, struct Qdisc *new,
 
 	sch_tree_lock(sch);
 	old = *pold;
-	*pold = new;
 	if (old != NULL)
 		qdisc_purge_queue(old);
+	*pold = new;
 	sch_tree_unlock(sch);
 
 	return old;
diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index c3ea91560b90..04245b53f11a 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -847,6 +847,7 @@ static int qdisc_alloc_handle(struct net_device *dev, u32 *handlep)
 void qdisc_tree_reduce_backlog(struct Qdisc *sch, int n, int len)
 {
 	const struct Qdisc_class_ops *cops;
+	struct Qdisc *child;
 	unsigned long cl;
 	u32 parentid;
 	bool notify;
@@ -863,17 +864,21 @@ void qdisc_tree_reduce_backlog(struct Qdisc *sch, int n, int len)
 		/* Notify parent qdisc only if child qdisc becomes empty. */
 		notify = !sch->q.qlen;
 		/* TODO: perform the search on a per txq basis */
+		child = sch;
 		sch = qdisc_lookup_rcu(qdisc_dev(sch), TC_H_MAJ(parentid));
-		if (sch == NULL) {
-			WARN_ON_ONCE(parentid != TC_H_ROOT);
+		/* Stop if child was detached from its parent, e.g. its tree
+		 * was deleted or replaced but not yet destroyed.
+		 */
+		if (!sch || !sch->ops->cl_ops)
 			break;
-		}
 		cops = sch->ops->cl_ops;
+		cl = cops->find(sch, parentid);
+		if (!cl || cops->leaf(sch, cl) != child)
+			break;
 		if (notify && cops->qlen_notify) {
 			/* Note that qlen_notify must be idempotent as it may get called
 			 * multiple times.
 			 */
-			cl = cops->find(sch, parentid);
 			cops->qlen_notify(sch, cl);
 		}
 		WRITE_ONCE(sch->q.qlen, sch->q.qlen - n);
diff --git a/net/sched/sch_multiq.c b/net/sched/sch_multiq.c
index 66df30939aa5..dd2438ac6b5c 100644
--- a/net/sched/sch_multiq.c
+++ b/net/sched/sch_multiq.c
@@ -191,16 +191,16 @@ static int multiq_tune(struct Qdisc *sch, struct nlattr *opt,
 		return -ENOMEM;
 
 	sch_tree_lock(sch);
-	q->bands = qopt->bands;
-	for (i = q->bands; i < q->max_bands; i++) {
+	for (i = qopt->bands; i < q->max_bands; i++) {
 		if (q->queues[i] != &noop_qdisc) {
 			struct Qdisc *child = q->queues[i];
 
-			q->queues[i] = &noop_qdisc;
 			qdisc_purge_queue(child);
+			q->queues[i] = &noop_qdisc;
 			removed[n_removed++] = child;
 		}
 	}
+	q->bands = qopt->bands;
 
 	sch_tree_unlock(sch);
 
@@ -218,12 +218,11 @@ static int multiq_tune(struct Qdisc *sch, struct nlattr *opt,
 			if (child) {
 				sch_tree_lock(sch);
 				old = q->queues[i];
+				if (old != &noop_qdisc)
+					qdisc_purge_queue(old);
 				q->queues[i] = child;
 				if (child != &noop_qdisc)
 					qdisc_hash_add(child, true);
-
-				if (old != &noop_qdisc)
-					qdisc_purge_queue(old);
 				sch_tree_unlock(sch);
 				qdisc_put(old);
 			}
diff --git a/net/sched/sch_prio.c b/net/sched/sch_prio.c
index 79437c587e7e..f4bfbf104bf5 100644
--- a/net/sched/sch_prio.c
+++ b/net/sched/sch_prio.c
@@ -207,12 +207,12 @@ static int prio_tune(struct Qdisc *sch, struct nlattr *opt,
 
 	prio_offload(sch, qopt);
 	sch_tree_lock(sch);
+	for (i = qopt->bands; i < oldbands; i++)
+		qdisc_purge_queue(q->queues[i]);
+
 	q->bands = qopt->bands;
 	memcpy(q->prio2band, qopt->priomap, TC_PRIO_MAX+1);
 
-	for (i = q->bands; i < oldbands; i++)
-		qdisc_purge_queue(q->queues[i]);
-
 	for (i = oldbands; i < q->bands; i++) {
 		q->queues[i] = queues[i];
 		if (q->queues[i] != &noop_qdisc)
-- 
2.43.0

