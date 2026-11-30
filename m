Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062954;
	b=DujdySdluM1re2lajVPsHMWEhJgM4tDORHBwAQ6WhjiGpgxkforUBmNLdc3gLvxLlSIi
	 rbmRpUyd5P0Akg4RDQvKdc4uzC+UF97SDcL4L2lds6YaSik7vSHadmF7lEE5VTL/P2UPD
	 arxFUHXY3iq3Quj5kZmK2EMNY3kMowTSVCP/0NELfmezrZ0z6N7+xAhULG9BpT9clcND0
	 DgTuuG34Uz4nQ9mWYrimAcgGNkATFebzI0GGkLvDbKWnoL5WTZd1fsn7QnYt4S5PJ9op8
	 Haip7igoMa4CohqhglKIUeh1FyqSuq1oJgAh5KXi3khteVtsHAFzIp3O9Si6KKqxkPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+9jrBzOU76ZlhsBfrMS1wDLeBrjo4c3Q23qLU9iotFY=;
	b=IdLs/KQB8d6We2Fer88W1s7PpG9lwWOgj2iS8XbPwAC0suWqn9hrxYTaKmGJtWpu3gNN
	 a1pSHadmKkABh3CIbU9yBuKqoWmrnZhNgcnrv6edh6ZaUD4ijC/7cZgOwkmAU/e+SEr+g
	 ez2P6MeFRMMJKSbbT+fykZR1s+Mh2PyeSDqhNFSDvBRAJHThakAQGm66s0zZLlWMkDV9V
	 G1F8HaSw1EpJ/HC6oySqAqtU8sOyk0Ca0T9KwZgsYEwoQgQfUe1sFOFx5zygt9skz7qiG
	 7/SZMmexc3unfE65d5fiTjDiGhuZOE95zJ1rksCU0aWVuqXMYbiinxarq8bW5dQWQ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=gXThcto9;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE128606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE128606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=gXThcto9
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b589050416so4353275c88.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796062953; x=1796667753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+9jrBzOU76ZlhsBfrMS1wDLeBrjo4c3Q23qLU9iotFY=;
        b=gXThcto9f2DyRXkF4YpAgGT5jaek73068IR1keTEVX39l0cTQlfzEOmd/DkE4gxIpN
         Z9oQLmyiUW1etoT4lC1r4LHHt3vnNaMRpNz9b96EIldjyeMP+7Nz1KpkAoyduugRkuT1
         EEgkMxu1s76d72siW4hChMpkUzmwXl2zzZF5L5KMeUWsUMafHdK3SMFWVBohsy/jiX0G
         qVg63WZmToB3hm0cPHC4OsumdBnzxa45Jlu2XkpLbGbw7QoLYolBh8bJmspatedT2RWo
         14XNyNiD7o1AMk0kRAfggvP/N5zJihrsno3IgISSZJ+nYmRvPLCOi4H6oiIUd3QayAJW
         z2Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062953; x=1796667753;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+9jrBzOU76ZlhsBfrMS1wDLeBrjo4c3Q23qLU9iotFY=;
        b=g3PBAJTkKdfRi4ougdM7Dh2S0Gm3GvzPZ6kX/a5o2EWWZ1bMOYq/he01G92S8kg3Gl
         eggD+6Y3fEAbapttBMkEsPdU+n4ZQFBrnPZddOFDSQa80WwtYKaNbYPJ2I1+AulZVbBH
         qShmAcIfTsM7rdVAxM7RNpzkpK1V48qpKialtXs7EjISXTKFsL963y58xV56DWJDtEzH
         ++CPc15QbpR0tVNTRjpLETKNAPCtNc4P+M6Ig5PChlYJuIWDxyG6qRpiKZEJHNYT2ilg
         sJLOAIeNgSTy+LlMn/LYSVT8FUmabZ+95GqHvmSdG2sRRpK0ZkPu9fbB5hsCa23ICxPq
         Yvaw==
X-Gm-Message-State: APuU4Z+w3eCNvJX5i+mOLo3tb6Bwn2OY33iGxtXfjqoHUeXGeNXi9Gvx
	TOKQ4+WzmDb25mTgrNnQsuCLP7iAP+I35lFUL7hdrJB7xKDKaNf3Jei2VUkSwAMT9vaz81T7aX0
	5NLs2oQo=
X-Gm-Gg: AZFdTZcS55Ukb4CcoJvgJNvGQVfyrfqnt/4IKcuG1Idbu8jE2DDY3m2tYBBN+ztvnQ5
	fqC6soRQP7ZhdNnmsA0SzcPMM73OulsC17qsFBx2bK8bLtUGdeLIsFQaLjgmx+0NSvLFHNnsA2M
	z51c7gZUzLIMoF9ZreVFI6MjA3Ifap+CeR6IDCtJXQ8mr1RwOOZ++8R0dudnk1wse46p+fSdkZI
	E+mDur1pACUQJhJd3lqOaDAa9wEAyRmgRpAPNELZz/qwRqzseVtF4It3HRqIH77TJW3J1lwq8uz
	jEsj+lwsqyHIUUGXAxe6y3T6ATHOepK+0FFIkK1VbOPEokFfc56tckrvMLfb9hwIbQyknuixYSY
	fOgivfHJlTUZDe8fuV2nC1gfYs5oVsRWNzpyYov3eKgjWCb9Yc6DJUEGpTZ4AlhB/evpj/Kcb+R
	ncE1RndHehfT5gooxA3Y/9tqRXx1ZfsKHA+aMB/XM/trJ7wmA1CVQ9l/m4LPDCswTZtaAs06R+s
	fbZcmv9CFlxRVC9uQxt5MLpPMz9HX9lSAlEc34ju4t+LBbeTzFaQy0QfNypaVYZkQCRqq4M/bCl
	R8N3pr+Kuai6JOjfjWJ5ubAzjumF2YEfvkq/KNDRPyceGoQOZDQlI1y24t8bE7tZ+VJg4y3f7t2
	jrZ1cJXsy/tdbpLkPxMsOma1hCA==
X-Received: by 2002:a05:701a:c9ca:20b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b5568fbf33mr29961204c88.26.1796062952641;
        Mon, 30 Nov 2026 10:22:32 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:69ad:25af:f892:8dbd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm79805376c88.8.2026.11.30.10.22.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 10:22:32 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	jhs@mojatatu.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	toke@toke.dk,
	victor@mojatatu.com
Subject: [PATCH 6.1.y] net/sched: codel: bound the dropping loop per dequeue call
Date: Mon, 30 Nov 2026 13:22:18 -0500
Message-ID: <20261130182220.37645-3-artem@trailofbits.com>
In-Reply-To: <2026-11-26-1-daily-reply-0010@kernel.org>
References: <2026-11-26-1-daily-reply-0010@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Sat, 12 Sep 2026 14:08:30 -0400

[ Upstream commit 7f4a5ec6258fd7c92633ec4b0493fc51166d9398 ]

The CoDel control law schedules the next drop one interval/sqrt(count)
after the previous drop, using the configured interval
(codel_params.interval). For very small intervals the scheduled step
rounds down to zero, so the dropping loop in codel_dequeue() never
advances and drains the entire backlog under the qdisc lock in one
call - an unprivileged user can trigger a soft lockup this way.

Fix in the shared codel code used by both codel and fq_codel:

1. Make the control-law step at least 1 tick so the dropping loop
   always moves forward.

2. Cap the dropping loop at CODEL_MAX_DROPS_PER_DEQUEUE (256) drops
   per codel_dequeue() call, resyncing drop_next to now when the cap
   is hit: the catch-up owed to the loop grows with the idle gap and
   the backlog, which no interval threshold can bound. This is a
   deliberate behaviour change after long idle gaps.

The cap applies to fq_codel (4b549a2ef4be) and the mac80211 TXQ path
(fixed interval, cap only).

The target sojourn delay (codel_params.target) is not validated: it
does not feed the control law, so a sub-tick value is aggressive
rather than deadlock-prone.

Conditions to recreate the bug:
  - tc qdisc add dev lo root handle 1: tbf rate 1kbit burst 2kb limit 1000000
  - tc qdisc add dev lo parent 1:1 handle 10: codel interval 2us target 1ms noecn limit 1000000 (same for fq_codel)
  - unpatched kernel: tc accepts it; a UDP flood under the 1kbit tbf
    soft-lockups (watchdog: BUG: soft lockup) while one
    codel_dequeue() call drops the backlog under the qdisc lock
  - patched kernel: same setup, at most 256 drops per dequeue call,
    no soft lockup

Testing: claim reproducer and interval 2us/3us variants run clean;
tdc qdisc category passes (see the selftests patch).

Fixes: 76e3cc126bb2 ("codel: Controlled Delay AQM")
Reported-by: Vega <vega@nebusec.ai>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Tested-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Reviewed-by: Toke Høiland-Jørgensen <toke@toke.dk>
Link: https://patch.msgid.link/QDISC-1L5H.v1.20260912080102@mojatatu.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ Backport to 6.1.y: context adjusted in codel_dequeue(); 6.1.y lacks
  the upstream WRITE_ONCE() annotations of the codel state. The added
  code is unchanged. ]
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Hi,

This is the 6.1.y backport Sasha asked for. It fixes CVE-2026-98427.
The diff is the same as the 6.18.y one.

Compile-tested on 6.1.193 (sch_codel, sch_fq_codel and mac80211).

I used an LLM to help prepare this backport and reviewed the result.

Thanks,
Artem Dinaburg

 include/net/codel.h      |    5 +++++
 include/net/codel_impl.h |   16 +++++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/include/net/codel.h b/include/net/codel.h
index 5fed2f16cb8d..5542bb18f377 100644
--- a/include/net/codel.h
+++ b/include/net/codel.h
@@ -140,6 +140,11 @@ struct codel_vars {
 /* needed shift to get a Q0.32 number from rec_inv_sqrt */
 #define REC_INV_SQRT_SHIFT (32 - REC_INV_SQRT_BITS)
 
+/* Cap on drops per codel_dequeue() call: the loop's work depends on the
+ * idle gap and backlog, both outside our control; resync when exceeded.
+ */
+#define CODEL_MAX_DROPS_PER_DEQUEUE 256
+
 /**
  * struct codel_stats - contains codel shared variables and stats
  * @maxpacket:	largest packet we've seen so far
diff --git a/include/net/codel_impl.h b/include/net/codel_impl.h
index b2c359c6dd1b..4d5e471472f6 100644
--- a/include/net/codel_impl.h
+++ b/include/net/codel_impl.h
@@ -93,12 +93,17 @@ static void codel_Newton_step(struct codel_vars *vars)
  * CoDel control_law is t + interval/sqrt(count)
  * We maintain in rec_inv_sqrt the reciprocal value of sqrt(count) to avoid
  * both sqrt() and divide operation.
+ *
+ * Clamp the increment to at least 1 tick: a very small interval (or a
+ * large count) can truncate it to zero, stalling the dropping loop.
  */
 static codel_time_t codel_control_law(codel_time_t t,
 				      codel_time_t interval,
 				      u32 rec_inv_sqrt)
 {
-	return t + reciprocal_scale(interval, rec_inv_sqrt << REC_INV_SQRT_SHIFT);
+	return t + max_t(u32, 1,
+			 reciprocal_scale(interval,
+					  rec_inv_sqrt << REC_INV_SQRT_SHIFT));
 }
 
 static bool codel_should_drop(const struct sk_buff *skb,
@@ -154,6 +159,7 @@ static struct sk_buff *codel_dequeue(void *ctx,
 				     codel_skb_dequeue_t dequeue_func)
 {
 	struct sk_buff *skb = dequeue_func(vars, ctx);
+	unsigned int drops = 0;
 	codel_time_t now;
 	bool drop;
 
@@ -180,6 +186,14 @@ static struct sk_buff *codel_dequeue(void *ctx,
 			 */
 			while (vars->dropping &&
 			       codel_time_after_eq(now, vars->drop_next)) {
+				if (++drops > CODEL_MAX_DROPS_PER_DEQUEUE) {
+					/* fell far behind the schedule */
+					WRITE_ONCE(vars->drop_next,
+						   codel_control_law(now,
+								     params->interval,
+								     vars->rec_inv_sqrt));
+					break;
+				}
 				vars->count++; /* dont care of possible wrap
 						* since there is no more divide
 						*/
