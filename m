Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062952;
	b=0XaxDLfxCrEj7JIdFYhA0FW4o8DBLVT2cPPAbg2WtLFDQpfQNKTUzNS3DSJt8GuxMJ3Z
	 BDz312bnXHuOq8zIAW0LQsqqrMYwdaJcavvwfHND4AgNDMiYuiolIhvzSNmV9vGCeRG21
	 W2FFAwz9HZjxzDum5LbFnWqGDJ79fdrZei94vi1LNe2Sa5vkuVItODKSJ7sla9R0tvPXp
	 mzGVTamblN9ELbyYmRQmvvqa3qAhUQuHQwBtR06S0aNaKukTx/kXTVABVngimB96R4MoC
	 XH78EYBzJcMA7oD5HBWF71oww26xINFhYiQhrLe97kYyIzCfhIS0CN7FEIvVQTsf4eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BNFvvbj5wZVWBhwi7MHipMPxrUNpPPy0nKLPIUh5zxA=;
	b=OgN/jC01tFjBhcKKKk1lDgLSE6+W/QTkNyMDZU2Pw6ozFjzhDOg31SBuhdjyTwygEUrJ
	 Za6whk17ECEORpz7V1Q9AWBbPXpG0TyXPGmvC3slLtH/cnuj78HGMJGPvqkLsslJqQPE/
	 AOx2TwpGugf3LFqSqM0yc0OCWOcV5XV5UMM/iXTCflgpsxKG0HCdTCC/ypKWfP868x0Jn
	 0Z/P4GkvsJQg/zIvpuz6iJAtxaR/Wcvm2CUT962nHXgdHKY6KcJgrze9KawSLfFDPqqrC
	 pPS8iEaMHRmo0gzZ26rkRM7mX9g59e73O226RJaiwDk05XQXK3ItSP2EfiKlP0AwSkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=hBNtvNbY;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB49E606A327
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB49E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=hBNtvNbY
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso1011822c88.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796062951; x=1796667751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BNFvvbj5wZVWBhwi7MHipMPxrUNpPPy0nKLPIUh5zxA=;
        b=hBNtvNbYdeqLiFkkxV1Vw3kLNW/sbJVCkZNwFDX7JeSzHsmA6H0kQwriWJeXeeqBXM
         6dwlv+uEeY/X1KmRSVugp1Zd9aO1OPNytUkkAFMjpEbKR8tj2K7h9KKi0LeFXWyprL4o
         pQ2krfgK1mAavEgncLV2w2EuQSnwd+YrA8LvYxzYZI6oRDliKO2iPoW0jxBs/HiaOZCR
         SNz/B1HVkl2+Vo7/dY7cRVxAzArR+axXsm+bzdGiNRUwmky/BPexBIrnk4rK1Om4nzwx
         7R/4S7Vaz4EtzbB9WDas5rEtmCAerWpkthN7LWtsmrFo7a3PKsYSwkEzVEaLhk3XN7CQ
         muUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062951; x=1796667751;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BNFvvbj5wZVWBhwi7MHipMPxrUNpPPy0nKLPIUh5zxA=;
        b=HjCtTqxLKk+4sGz3DUXztnrC+hxql4h313bHxWUxsnGe+j1pXia6jZeIOou4UxzCqc
         TXWZm3jgCUwK1NiVvNowqu2lMQoCNp10ov2tQg08Huc9wxZxyxf45J4uNq5YEqpPF9XZ
         jMkueu0pSo39iJjFZ6BkcHA8UJZ7anyyKzPZAjb/z/KAd8QFHfTVhhAyggkQQxB443H4
         K2VRjOx3DeBPA2HvgTHFwKICUVA8Mb7eLKPF3vvBw8kbWHk/ZvUD94274Rmg2xkuJK/m
         40AZBOCAPbDXSsZ5MUK8tuKdCCsxPpBr8Ai+J2Ef4Bj+SRHHTqRvqykZAk++UTZK72jy
         Afww==
X-Gm-Message-State: APuU4Z+M0/9Myy8dA55x5g8tSUeVMOf5uhiCRErkqbbGfyeOKR3Sy+k3
	FRMG87Pj6DC2p452QU6a/Jqzsv780sk1e1EHHaDfL+pKoO6pD0V2TVxf7QNPzaBUxyeTqTecGkQ
	9lIuMl48=
X-Gm-Gg: AZFdTZcYl0gKpKkAozc0cvaS45TpkQNSdBWZA6npYIMyQHg440YQ/y/JCwezrhS8WfP
	31Ufk9MKcFnIcERSrrFYM8vxpMcdFgkSRJUuRKv1fEaZganlpJD2eVttiqDxbNUyCtUVklJ9Jt8
	fn4Xfx3ZZZjqliqZYNaAVKePoGB4yii0+qZKyQXmOBjFPpulntvKmbAmWRfmbTSnYAsDzUBDKm+
	kcvGw03y09Ifl2n0ySmmtuijtjs0ClE2+h6sU7WF9jhmTklqp2lwPeNu0zYu+E37W+p5sZ2csPh
	kBwUFrbgZQdbHkjzodaQuvQjd3faeXWPKpqxpGw8dvCGah6N4m759fF3N010rukxpyhus9hwX1A
	52lqe5wnjrOxAMc5uSvYT0e9yD8EjkIHM7MJF2oUBv6zHnvwvwtEWT/maXEhHjjyJmqoB7bwlv/
	46k7g1tFCoa+Hb1HFJFawvkZIaDevb0xOKtiZlACuFKkMI2crw0CHbF6eZ5Jz/Zcef6H3DrQiXU
	SNlNYwy/LENt7HI9nnQCiZLKrqqDDoUN1LLvcixanNs2lsytVtopyapOD2UUu/rwcajUwhCB92Z
	GbgW/Hi4E6bXmMzbe2O3kQkp9W7f2I5+8HEZYjuACd2Jwl7gtIk+hN60FGDu5AqyPf+e81itw5e
	D459YKbLL6yj372YRHDegSbCbow==
X-Received: by 2002:a05:7022:1587:b0:1b5:a243:198a with SMTP id a92af1059eb24-1b5a24319bamr11225009c88.18.1796062950589;
        Mon, 30 Nov 2026 10:22:30 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:69ad:25af:f892:8dbd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm79805376c88.8.2026.11.30.10.22.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 10:22:30 -0800 (PST)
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
Subject: [PATCH 6.6.y] net/sched: codel: bound the dropping loop per dequeue call
Date: Mon, 30 Nov 2026 13:22:17 -0500
Message-ID: <20261130182220.37645-2-artem@trailofbits.com>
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
[ Backport to 6.6.y: context adjusted in codel_dequeue(); 6.6.y lacks
  the upstream WRITE_ONCE() annotations of the codel state. The added
  code is unchanged. ]
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Hi,

This is the 6.6.y backport Sasha asked for. It fixes CVE-2026-98427.
The diff is the same as the 6.18.y one.

Compile-tested on 6.6.163 (sch_codel, sch_fq_codel and mac80211).

I used an LLM to help prepare this backport and reviewed the result.

Thanks,
Artem Dinaburg

 include/net/codel.h      |    5 +++++
 include/net/codel_impl.h |   16 +++++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/include/net/codel.h b/include/net/codel.h
index aa80f744826c..183d43c2bd43 100644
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
