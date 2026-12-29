Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567311;
	b=Xdp/WG2BUQ71qOJeJTH9ujStlsw1uL7f9j9LqYw5utaegs0cb5TczDAuX3LGK52KvC6W
	 gam6wDZsRtlOzj3fL0fybykQ2lZpMlM5o7f5enImtnkZHCDHxjDwPNcBB2w6X9caBIPop
	 I0YjJWVYWbloqD3nfS2gV/2mWPAzedyRm+S+qIQQQQttpS25Xlhnl6wRrKqtpAdgqtm4b
	 wkUhY9rrBl6v/bUifTDk+H3J9unR4RHZ6jKueeUzewHajaDiTmTTYLG4BNSSwg+RRI+fL
	 LOk+l37jhhi/b4nJUKtldLGTPn9wV9C1mzV81UoiurA+ieABPk7/UM1hr2SPVUPV4cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pTtJ3nfuko++MNOv5ohTFBDYSp7Aq3hB/lAR1vFz4+M=;
	b=J5QO96UvuvHoTw0tENNHAJBWTp7Ui5MHSxUGJmHC615m2X+lpMNyGLoO5CG6RPiVGFeL
	 2qndp/JLFvbxph+llfjAsd7wMIFsOjrjHg5Tw5tF+nTpEXYqyUID1x9DQ8GCLJi9QjQKS
	 ThxHeDAxKFcr7/xxDQGCuvQYspBO8iJIsY/C1iq7vgQ40WX2RbL8nErX9yroizVBKVph9
	 lXRXpbBezc0CIU3rOtydnPKMpKNTtKGFVCsiLYVnDO/ImvnlA/zMtOnZqbq59Iz6jR1Ea
	 p40kR1jElPCw0Pwr8Qj9ybV3ExTcJJN6foiroH5/4WHOzy3yg59KASUihQVhOlZbcHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=AYNCSf+b;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10CF606A684
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 18:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C10CF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=AYNCSf+b
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952a565e2b2so441984285a.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798567310; x=1799172110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTtJ3nfuko++MNOv5ohTFBDYSp7Aq3hB/lAR1vFz4+M=;
        b=AYNCSf+bop9JVUiFYvpzxOCZ3+j9hDqPUsHMq4m6T+UZZ+2/kQDtbqpFsi3e9V8bNF
         dVNcpEVL44aRDEFS514jIaVYOgJCyWlT+p0+w2pdnxUanYP8/TzQWr/EgQbvZyhi4oMf
         Nrf1usWb3LA71raGqegw6KxyrK4ceyDYblB3M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567310; x=1799172110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTtJ3nfuko++MNOv5ohTFBDYSp7Aq3hB/lAR1vFz4+M=;
        b=KDHoGoZI8XNOLoSupNEPBYhA6rdAex5LFZBt1TioKh+Qn83AfZ9ZBjnjUn2Tif5rqH
         CxsKEJ4IxGjU/nyQqrh/unUwHXEeskahHCtdPovl/0K11UNT7hfXfiyKuKlthykE601w
         rIuisatk5E1j1FUAduHbHiSZNTRXPFc6hiTDyEMP6mxdBXhVOP5Lavs52qrlmUbJUNhe
         +DFeovBGEAkduRAhj+3XZnKZ5D8VcVRRuNEabc4Z6soNnjMz9+ekOT3VIA5HMdjqzNEc
         RXrPUxMjShbi7UUSrGe3dZxiVcGrLnquqoegC/8J0i9MPDMUiTI11G9BOFJ7HynGhSp8
         aqxg==
X-Forwarded-Encrypted: i=1; AL+hErG9p4b9dXARQMiH9PLLcOzAjrsGEPpJcRd16S+zGun3MIKi4xFTlu0EIGJF0bad4vcQPmzRgX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnajmF+zu6RFNKm2hEdrWoxM2wRdWkMOTuLb7lXNalL7wEHxha
	ivgy942bfKiwcGV/QAoBbN5JEIXr5+r2eMTKzcWa6l48StWDt024jPXkdoQ3EJkHqA==
X-Gm-Gg: AZFdTZfcaWEBRLZY/Nfvq42AGF3jk47qZqIlKrgEvfhjzV0gPiNZ7f31LwvJGHye1ZL
	ei6SBQZEZDMzwT/7kwxH8mhnDhOG5HQvJaDUyNOn74830N39iaV4JBLc5+y1xeA/qhspxqqJ7sg
	edNjJHcQBH5nNtfPQejrEraM0aKtVRNlJkCpGYsAq/HVjrtNcTc7gQuAf74VSV6a7l+YkRLx3eS
	FA80g8wjM+3LfadubwrdOiqqYwSlxzoOI9lrqBj2Pd4c0M52OKR0MzY5xHp3uxJz9s2FXpclUi5
	DIH8SXwDcWBuLIqQJCiUvdGAPIP3ZMb3t6ys9MoS0+yL1K0q8IVtvg+TVms2bY2t91eaPc8Dcxx
	O7/77lSiV4d3RQCsEzHCuLsNqDocAf/s2+3D4/lJBKYtN7eD42nre23DVxstCIcxS19AsWOq1bi
	AALuuM7l6urKF8o5XGlHQrzoXoWxoyOJt9VBfGDAl6g78u1XU1DN6E3Ib6Kt7jkuEuHvlYt3oxl
	86ZPYE65Y0ksjqD2qMhyUCrijbkrsewEa/2TSdzgBbGYoEtDsfCcdnpHMS16AA1XEnyIoHamdbZ
	p1iqeZnDi9Z3o5R0xAWu6CpebmOx9vN9IgiSOolm0ogU3kJcV5UKdTsvcfQg+XbZeAAuVKP4dOO
	HaAb/SThK5T8aasT1xqe2X1DbkOo9SFbfoKi1E57ZYWAW6mB37t1uY599bKuQwY5PnIbv3rFrxP
	xQtYKJ5hShtIIenPQ9Y6uA
X-Received: by 2002:a05:620a:2981:b0:954:10e9:d9a1 with SMTP id af79cd13be357-9562d278effmr4271402685a.18.1798567309606;
        Tue, 29 Dec 2026 10:01:49 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm2352427385a.6.2026.12.29.10.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:01:49 -0800 (PST)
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
	syzbot+9744ccaabe337c6fb123@syzkaller.appspotmail.com,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net v2 2/2] net/sched: reset the replaced qdisc before unlinking it
Date: Tue, 29 Dec 2026 13:01:21 -0500
Message-ID: <SER-QDTR.v2.r0.20261229113907-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-QDTR.v2.r0.20261229113907@mojatatu.com>
References: <SER-QDTR.v2.r0.20261229113907@mojatatu.com>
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
Since then a replaced qdisc is unlinked while it still holds packets, and
is only drained later by __qdisc_destroy() without its tree lock. A child's
timer, e.g. sfq_perturbation(), can then rehash while an ancestor is being
reset, or walk its parent handle into a qdisc that has been removed or
replaced.

The Fix:
This partly restores the reset that commit 47e8dbb6e763 ("net/sched: do not
reset queues in graft operations") removed, scoped to transmit root
replacement, where every queue is being replaced anyway, and to the one
replaced child. Other bands keep the benefit of 47e8dbb6e763, and an
ingress/clsact replacement does not reset transmit queues.

Drain the qdisc being replaced under its sleeping-root lock before it is
unlinked. Transmit root replacement resets the per-queue roots through
dev_deactivate(), which also resets the empty ingress/clsact queue;
ingress/clsact replacement leaves transmit queues untouched. mq, mqprio
and taprio graft reset the old child under the same root lock before
swapping it out.

A software taprio child is reset under the taprio root lock, because its
tx queue points to the root. The root's own qlen and backlog still count
the dropped packets, as they already do after a graft today; that is left
to the software-taprio accounting follow-up.

HTB offload is not covered: htb_graft_helper() unlinks the leaf without
resetting it, then qdisc_replace() or htb_delete() purges the leaf before
it is unhashed, so its children can still find it. The perturb_lock added
for sfq_reset()/sfq_perturbation() in this series protects the SFQ lists
against that purge.

Conditions to recreate the bug:
Use a KASAN kernel booted with panic_on_warn=1 and nohz=off. Open 1024
NETLINK_ROUTE sockets subscribed to RTNLGRP_TC to widen the notification
window in qdisc_graft(), then on four dummy devices add a TBF root (rate
100kbit burst 4k limit 100m) and an SFQ child (perturb 1 flows 1024
divisor 1024 depth 127 limit 100000), queue 40000 UDP datagrams across
1024 destination ports, busy wait 150-350 ms pinned to one CPU per device,
and delete the root qdisc. The SFQ perturb timer fires after the old root
is unlinked and before its child reset, reaching
qdisc_tree_reduce_backlog() with the parent gone. This needs
CAP_NET_ADMIN (root, or netns-local CAP_NET_ADMIN in a user namespace).

Fixes: 47e8dbb6e763 ("net/sched: do not reset queues in graft operations")
Reported-by: syzbot+9744ccaabe337c6fb123@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9744ccaabe337c6fb123
Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org
Link: https://lore.kernel.org/netdev/20261106161455.2412769-1-edumazet@kernel.org/
Link: https://sashiko.dev/#/patchset/SER-QDTR.v1.r0.20261224151213-2%40mojatatu.com
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-QDTR.v1.r0.20261224151213%40mojatatu.com
Link: https://lore.kernel.org/netdev/179849185414.2435140.11426003585430629905@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v1 -> v2:
- Replace the leaf-identity check in qdisc_tree_reduce_backlog() with
  resetting the replaced qdisc under its sleeping-root lock before it is
  unlinked, covering the root, mq, mqprio and taprio graft paths. The
  detached child is drained while its root lock still protects the timer,
  so no class lookup runs under RCU.
- Drop the mq/mqprio rtnl_dereference() and purge-before-repoint changes.
- Transmit root replacement resets the per-queue roots (and the empty
  ingress/clsact queue); ingress/clsact replacement does not reset them.
  Graft paths reset the replaced qdisc with dev_reset_queue(), and
  software taprio resets the replaced child under the root lock.
- Considered comments from Sashiko on the v1 posting
  (gemini: https://sashiko.dev/#/patchset/SER-QDTR.v1.r0.20261224151213-2%40mojatatu.com
   nipa: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-QDTR.v1.r0.20261224151213%40mojatatu.com):
  the RCU class lookup and the rtnl_dereference() from softirq are removed
  together with the leaf check.

 net/sched/sch_api.c    | 2 +-
 net/sched/sch_mq.c     | 1 +
 net/sched/sch_mqprio.c | 1 +
 net/sched/sch_taprio.c | 5 +++++
 4 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index c3ea91560b90..7c4a7332ac57 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -1198,7 +1198,7 @@ static int qdisc_graft(struct net_device *dev, struct Qdisc *parent,
 		}
 
 		if (dev->flags & IFF_UP)
-			dev_deactivate(dev, false);
+			dev_deactivate(dev, !ingress);
 
 		qdisc_offload_graft_root(dev, new, old, extack);
 
diff --git a/net/sched/sch_mq.c b/net/sched/sch_mq.c
index 5a6b14557d85..2bebf199fc25 100644
--- a/net/sched/sch_mq.c
+++ b/net/sched/sch_mq.c
@@ -216,6 +216,7 @@ static int mq_graft(struct Qdisc *sch, unsigned long cl, struct Qdisc *new,
 	if (dev->flags & IFF_UP)
 		dev_deactivate(dev, false);
 
+	dev_reset_queue(dev, dev_queue, NULL);
 	*old = dev_graft_qdisc(dev_queue, new);
 	if (new)
 		new->flags |= TCQ_F_ONETXQUEUE | TCQ_F_NOPARENT;
diff --git a/net/sched/sch_mqprio.c b/net/sched/sch_mqprio.c
index 6ced7008ef5c..01b3d2e42d60 100644
--- a/net/sched/sch_mqprio.c
+++ b/net/sched/sch_mqprio.c
@@ -471,6 +471,7 @@ static int mqprio_graft(struct Qdisc *sch, unsigned long cl, struct Qdisc *new,
 	if (dev->flags & IFF_UP)
 		dev_deactivate(dev, false);
 
+	dev_reset_queue(dev, dev_queue, NULL);
 	*old = dev_graft_qdisc(dev_queue, new);
 
 	if (new)
diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 9902a87c28fa..0eaaa1446a17 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -2392,11 +2392,16 @@ static int taprio_graft(struct Qdisc *sch, unsigned long cl,
 	 */
 	*old = q->qdiscs[cl - 1];
 	if (FULL_OFFLOAD_IS_ENABLED(q->flags)) {
+		dev_reset_queue(dev, dev_queue, NULL);
 		WARN_ON_ONCE(dev_graft_qdisc(dev_queue, new) != *old);
 		if (new != &noop_qdisc)
 			qdisc_refcount_inc(new);
 		if (*old && *old != &noop_qdisc)
 			qdisc_put(*old);
+	} else if (*old && *old != &noop_qdisc) {
+		sch_tree_lock(sch);
+		qdisc_reset(*old);
+		sch_tree_unlock(sch);
 	}
 
 	q->qdiscs[cl - 1] = new;
-- 
2.43.0

