Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145117;
	b=oTNyXVgwAlPrvMYhb7d8Hn/59DjsWAmgbVe8Zg6D1wGaEIcPz6X+cLhsg0Sy+tq/LNsd
	 IXNzZZuuWnFvJkm4jZcuMb3rBSwXGskeICTxthV7cRN2RsB+pBB/pcowrjDgOx8hmUofS
	 AI9T9GBpDBkfK/Sf4jotG0tISTuWIluGFl/sCXMbNUWYap4/WZ6JS7A/oJfgEeJntegbB
	 2wHVr3Z5HNqkjg5nGejBXHPQeaDW5A9XR9oKaXSXegQeUQGLFgMmnHQBfxkazGKH1sI0G
	 foz7CjLOEOsz0qNaTaoerWo+fCica0BkNaOjfCNAF4Hq0lOg7dVShwqDKZQ/4WI9JuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MslYzo3DeDkIZ7WedXYbz6/mdpAs33NV9aabV/YyJPo=;
	b=jZZHDSML6HQdh1D8N6FSDagnTC5Ii33jcOvbdKdXhqKtzjiD3j7BvzbE3QCeefEjWmLT
	 j+Bk3UlziOXaKrlDd6yEQZcVw1lZHT1xpn7L0qLc9+rQgFmaPYYmkYzwVidPKW4X65Omz
	 mIMoHe/qHc7zKIYuM0yR4O7VYjLe3SD3yEeDZBbMLJ8mPwm75dw+5XgtLHcM0YShPXpFc
	 1XM78vTkEN2gcaUiVdyZFqVuzqnvprOARnvi/rZ7dqrz3Dmx24cL7y+eLXjQV5IaRX2us
	 3e6jIH5SqG730deJbF+CkCrgYZiyx4dxe7bkNVS2XuOAMt/IdrgboVl9RzjYtjo2olA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=pIrVlZXq;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC14606A32A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC14606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=pIrVlZXq
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92489d5040fso26144216d6.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798145116; x=1798749916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MslYzo3DeDkIZ7WedXYbz6/mdpAs33NV9aabV/YyJPo=;
        b=pIrVlZXqaVlEtXbfIIn7A/v+SRhqgAujSH1UB+ojTf1DL2jeWk0zAf/my2xceIjd+A
         5sDayxfH1UKe6+sQ8cPsP48Pw4va7j2ems6qgnlaF8OKNXVOlpgJ+dur6mn8wq6cVP2n
         wKb6kBpXooNNHsE6rx3qYa06+b3h+pZnzgIjI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145116; x=1798749916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MslYzo3DeDkIZ7WedXYbz6/mdpAs33NV9aabV/YyJPo=;
        b=j7031ZhUsYmszGFvTmcHZgAJ2rCVvBeIVHK2QGkFz45xq4Ll99GmCEfCK7KvlLlPkJ
         sKu/5hHVk8oCoF4+SQgCfx/K8YlmEVKkQ61cirJnuQegXh+ksJSbr7Oy+1r2VojhzqJo
         sjhcRL6r2pLsN+b/YkIdrnRV+TLQVPvzVMqleRKlvoRndLGTrEacZZkmp1B4cJ2RoajK
         Tyqi8do3favTklyejXDRCQELqaJAl9QKI8IwuoAS3PzIFkpfSY4l23YRZxC33cGb8Aof
         wAkZtzLufYMMcDToMSehLoxKyxt2vLWIpUjp+1OED3VO/yO70xdUyoZbYEH43gHSsZB+
         Xl0g==
X-Forwarded-Encrypted: i=1; AL+hErHrfXEOHsCqQZIVskHkgIBZg/uDzTsNZmycuc0R3e0FSgAnjNmXJgUpNt5MCNZloYfIdKFXl9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUXHBI+55nF7OXtOAWzm/15td3t6RWm8g7UYwcnfXBV9vxBED6
	EUmx5cdIQ1wrbLgIh99/zLDqU8fFMHgUXNcU8AhOTtpC9WKyyChrFW1PHoZoiigyFA==
X-Gm-Gg: AZFdTZdPr/zRc9v/6tr5VNSOSO/RchHRoTg/rUwUAxiE+aHWHi5P3bWfrj+u0nmb+mb
	eUp1RilncyGLLd+L8yoNPqdrI2AfFQnDY3aNETcC54subkA2+apI+rTYmtVK4zdBt/Bi46EvPqC
	XJeyKqRG6raqr6xQxJK/y1xTyVrfw8UZffI9w3f8VvK6u5+f4g2oDlqE0QiOMo1d5fDjZUfR9DP
	7w+lt4hH4rw33xCsTklgakdY+EghQiqLZX2x5JeJtZcrY1KVVhUaTbpokaZKUyXarzlfG/oFkHg
	Tz64gbGW9b6CRNSo5J6gdFE2r8MNVAag99eJlni+X62A5saxWXV4mW2q4rZVmEd90c03X0OJ98Z
	La6uFes5K7JuCQ35XCw8k9Fz0JiRsVfVofbp9mlobjDit5O0ioiN34zBntxAybQf5/kJDjbi3qs
	DufqrtUzG9UrMLspufoGQLkwsh4lB7fzjWeEI4tGlxb4JMId+lH0TVOWFqkjnc3mudMHs5rVLp/
	otC2rwKD4eKfX8qn4YmoO4xV7fhhT+9waLwA5UL8J64myuDbGt6h9QB5WShy2xjCf4l4GK8nHgn
	K4kzfVYnwdkqdLTngV1ytdZzTHGGLW9UuimluAEFtbcLFuGY0T0j5BnzEA18xLYiFExJ1GpcLaY
	T6YeyNuLcSiW2tKlrMEnvP9/w66xlDfC4cP+hxWGJCGlUKOZqDsjK4u39w+hkSMckDBOGmTDLra
	ptj9SCF9upJk3oNusos7LsrQ73k2GQjxZk5RbstQlEUw==
X-Received: by 2002:ad4:5deb:0:b0:926:55a2:b9cd with SMTP id 6a1803df08f44-92655a2ba9cmr102069006d6.50.1798145116569;
        Thu, 24 Dec 2026 12:45:16 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm9567666d6.11.2026.12.24.12.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:45:15 -0800 (PST)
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
Subject: [PATCH net 1/2] net/sched: sch_sfq: serialise perturbation rehash with reset
Date: Thu, 24 Dec 2026 15:44:56 -0500
Message-ID: <SER-QDTR.v1.r0.20261224151213-1@mojatatu.com>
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

