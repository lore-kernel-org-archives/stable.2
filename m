Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567309;
	b=31GT+miYDioAbEVlQiNeDv4jLTyVZSGkcdZl5ubgA1OsU/YVFkp2lhXrEMwZfQswlkWg
	 XS05JXRfJYlh8mgKBu1JmGQLxIbjaeLreArH0KuDq8WMNAGcA3dtLO1OFiffQqIu90nVt
	 9YDD5eos+jAVM8W/9ZKlUuQmlArpKp16D8nrHMM4egg+/8/qm3cU/lANZXJ0gnhhM7+EP
	 /dcQxJoSrr8BAZqb0TFmtTYNPjSMj/aLavGXuhptel/vGD/7SJGA0Ifw1UYIB37LnP+k3
	 vNEe37EaYKSMzHl8/4K6Tmm84Bbjpi3/SxrasPyMbtcF7jtkrmUtRUa7X4JRQQz4VgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dv2omVN07biPlyqoFkMzDKz5R+lMBzqVi6u/tWj/Ftc=;
	b=eNNBsMf6lALncATxNc5SmLwfJa5fCGeoA+rDay9YVFSOODxt/Xxnphy7ur/H6MoExtLn
	 frrrmjtVNFhuCnvgyjISSPNChtaWJ6KkwE8cL7cx5AFvi3DyRVr/EDKRdwIhQc3Bu5Qxq
	 g1FQ8rKegKVSXNA6ZgIVn5hfJLtvKIsByq/GPBn/VqQ74+1esJD1WAY8a7tRbeubcPTAC
	 I5gXJtNEI/L0yYsPbFeeuzQHOLFh4Voo6UZw89CwaafWEYZDghW9MgjhF/64OcWuB+1My
	 ZeCSGkTRvZUfpIxtpCmvQUSHwGKtAhHKyGjS0gq2t6qd9h1F1v3ol/1M4vZpylFnj+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=x+jvTRmG;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A68B606A684
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 18:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A68B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=x+jvTRmG
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94b098d8ce5so512488585a.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798567308; x=1799172108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dv2omVN07biPlyqoFkMzDKz5R+lMBzqVi6u/tWj/Ftc=;
        b=x+jvTRmGr3sv/J/B5Qo4llC4an28CgpZEeKNtUdmX3oNfJCiGF1MSj4oDbDdeJZPLG
         2eYINC9dhKHYgvDpUNEAThwju1MrUPHrh/BggZd8hZWvAoFJfF9CpsBanA1JVvcx7A7s
         gkvYsJB1Cu4DDizy9wfWDpkZc2DqoBj16HYFQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567308; x=1799172108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dv2omVN07biPlyqoFkMzDKz5R+lMBzqVi6u/tWj/Ftc=;
        b=ueauIef6NK5rrMjYYi1H4Tff+CbJNlMw/gtXiIjD/hh5A6X2PwzELMSICCcDE5gwoF
         ywLqGlSEqlQdU0lBnFZqkdhi4JGldFcHwn/SFGTtdGjDSun/gE+GU/kLbal4OqRRX8W7
         uJIoeLQ+GCL00fK4qgRgGkAisIyJ6XZpNq2EoWwZW+8qZiyLDVT+jCkQaB717FjRNVvE
         fwUfciFMlUYArjnd4u1rDOq8XPtquJJV7/Y2ps/1Ll6e9efMH+coKluvpW76oHy6BfWr
         3UHPg5aWghapbq+Q6eYIY3nCiRpZaIGLIanDpEjTxlK292/WtGD7viNRt1GUW2UK1YQ3
         /StQ==
X-Forwarded-Encrypted: i=1; AL+hErF7xGY/vIoxUf4QrDiuGTi+1ThYreC4pr/xTC3a7samOAt04unH6hqQNYNY7JGeSrArEKlC4LE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWF7qEn51wZk3iVnOY1k7ZgtgDFf/A11WzCqd601im8DSLqMKH
	DXUcwIjM/S2Xr6LVCc7f628AcBbtIVjGo4GXDxS5qH/x05+69M2KFNVde/Ejo3cr+A==
X-Gm-Gg: AZFdTZePt5NsGDp2s/9vKy0/aeKodxdwoBN+R/mxK3AhgQcwsGQpyT4SOF22WyHzXxj
	Sw0GTqgq4rfRm/ghsSHac5uHgz52yHfA77h3pReT5qVho3oHQATqvN442WjLdourlVvq4dNtnDN
	3fuKR7CdZAZoK8CjhXFr+47+RIwRDESNn/VoF450kGqWpDzQHJ83uymkKU48zlmQySblA8/jNEi
	CdFXdS43XY4X2CSpl71/Dl+xrcbRqM8/ZMPKLgeXjIg5iTV8n02kTgnBm1Y3w6k3sh6O2UJYAc4
	7DWUroH4Y4KXh2VZkocG5yi7XJLBBw6xt4bqs+hlIzrx3YpXZPpfwlRdpoAMRt6VOMqtSR961Ph
	DLzwI4dNJLZ9MZD01/Aa9i/gtvIZuOKVo4AyDqCCK3dRNimM95Gmhoy+De35h/k6Glof0uPaRLg
	x7mq5VzoN8q9JsI6uHhebguL8fhIYI8UKP0Lj+QF9QlUqUvQ2a2p6vpVwIeDy2EV73JeYEls8aU
	24wDv/25wUB2jIaVRcHQ/PmTA2inhT2RLBjMQjLN59OF8x7BYA9W39Ex+T8OTn6nlAko54yOjuX
	4tU/83ZGe6h1dd4nCq3k1rvglLo+HrEHzmiY3qfesVy6V33Bbw8Bw4SQUisd1KlJkWHE4HHzhcD
	g5L/s7+KgnySJpSYvUr9G8J+ySbG0h7eM/qF5MBviJSH2ldoR1bCS1GcYm1euovx92QD6m9WoyE
	BkNhdx7ciSs/WGfxgLlo84
X-Received: by 2002:a05:620a:178f:b0:95d:462a:5d0c with SMTP id af79cd13be357-95d462a60c4mr2349735485a.37.1798567308250;
        Tue, 29 Dec 2026 10:01:48 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm2352427385a.6.2026.12.29.10.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:01:47 -0800 (PST)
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
	syzbot+00f5a4ef4bcb8f4d19f1@syzkaller.appspotmail.com,
	Sashiko <sashiko-bot@kernel.org>,
	Kyle Zeng <kylebot@openai.com>
Subject: [PATCH net v2 1/2] net/sched: sch_sfq: serialise perturbation rehash with reset
Date: Tue, 29 Dec 2026 13:01:20 -0500
Message-ID: <SER-QDTR.v2.r0.20261229113907-1@mojatatu.com>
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
Since commit 47e8dbb6e763 ("net/sched: do not reset queues in graft
operations") a deleted or replaced qdisc tree keeps its packets until
__qdisc_destroy() resets it, and that reset runs without the root lock. An
sfq in that tree can still have its perturbation timer armed, so
sfq_rehash() and sfq_reset() can run at the same time on the same slot
lists, depth lists and flow ring, corrupting them and freeing skbs that are
still in use.

The Fix:
The timer cannot rely on the root lock here, since the reset holds no root
lock or a different one. Add a private lock taken around the rehash in
sfq_perturbation() and around the dequeue/free loop in sfq_reset(). The
timer still takes the root lock first, so the order is always root lock,
then perturb_lock.

Some context:
The next patch drains the replaced qdisc before unlinking it, but HTB
offload is not covered: htb_graft() unlinks the leaf before qdisc_replace()
purges it under HTB's lock, so the timer can take another txq's root lock
and only perturb_lock serialises the rehash against that reset.
sfq_change()'s limit-shrink sfq_drop() loop does not take perturb_lock;
with HTB offload it is left to the same separate fix as
htb_offload_move_qdisc().

Conditions to recreate the bug:
Boot a KASAN kernel with panic_on_warn=1 and nohz=off. Create a dummy
device, add a TBF root qdisc (rate 100kbit burst 4k limit 100m) and an SFQ
child (perturb 1 flows 1024 divisor 1024 depth 127 limit 100000), queue
40000 UDP datagrams across 1024 destination ports with sendmmsg(), then
busy-wait on the same CPU so the 1s perturb timer expires around `tc qdisc
del dev <dev> root`, and delete the root qdisc. This needs CAP_NET_ADMIN
(root, or netns-local CAP_NET_ADMIN in a user namespace).

Fixes: 47e8dbb6e763 ("net/sched: do not reset queues in graft operations")
Reported-by: syzbot+00f5a4ef4bcb8f4d19f1@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=00f5a4ef4bcb8f4d19f1
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030042312.74363-1-kylebot%40openai.com
Link: https://lore.kernel.org/netdev/cover.1795540952.git.kylebot@openai.com/
Link: https://lore.kernel.org/netdev/20261106161455.2412769-1-edumazet@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v1 -> v2:
- Explain why the patch is still needed with the second patch: HTB
  offload is not drained by it, and only the private lock serialises the
  rehash against that reset; clarify that sfq_change()'s limit-shrink
  sfq_drop() loop does not take perturb_lock.

 net/sched/sch_sfq.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/sched/sch_sfq.c b/net/sched/sch_sfq.c
index 8bbcfc9e85d9..62241d8b242c 100644
--- a/net/sched/sch_sfq.c
+++ b/net/sched/sch_sfq.c
@@ -134,6 +134,7 @@ struct sfq_sched_data {
 	int		perturb_period;
 	unsigned int	quantum;	/* Allotment per round: MUST BE >= MTU */
 	struct timer_list perturb_timer;
+	spinlock_t	perturb_lock;	/* serialises rehash and reset */
 	struct Qdisc	*sch;
 };
 
@@ -519,10 +520,14 @@ sfq_dequeue(struct Qdisc *sch)
 static void
 sfq_reset(struct Qdisc *sch)
 {
+	struct sfq_sched_data *q = qdisc_priv(sch);
 	struct sk_buff *skb;
 
+	/* A detached sfq can be reset without its root lock held. */
+	spin_lock_bh(&q->perturb_lock);
 	while ((skb = sfq_dequeue(sch)) != NULL)
 		rtnl_kfree_skbs(skb, skb);
+	spin_unlock_bh(&q->perturb_lock);
 }
 
 /*
@@ -613,9 +618,11 @@ static void sfq_perturbation(struct timer_list *t)
 	rcu_read_lock();
 	root_lock = qdisc_lock(qdisc_root_sleeping(sch));
 	spin_lock(root_lock);
+	spin_lock(&q->perturb_lock);
 	q->perturbation = nkey;
 	if (!q->filter_list && q->tail)
 		sfq_rehash(sch);
+	spin_unlock(&q->perturb_lock);
 	spin_unlock(root_lock);
 
 	/* q->perturb_period can change under us from
@@ -787,6 +794,7 @@ static int sfq_init(struct Qdisc *sch, struct nlattr *opt,
 	int err;
 
 	q->sch = sch;
+	spin_lock_init(&q->perturb_lock);
 	timer_setup(&q->perturb_timer, sfq_perturbation, TIMER_DEFERRABLE);
 
 	err = tcf_block_get(&q->block, &q->filter_list, sch, extack);
-- 
2.43.0

