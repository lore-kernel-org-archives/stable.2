Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062957;
	b=T+9mXYfFKfGY98TeEPXwBeTLqnCAICCCD37Gmyyx4XJmgjtZ+7LxDmMfgh12us2qfGKw
	 rq6bgyKZUMYmMNXJUIL8V2d7p2JrLl16vopDst6dgb29G7iwwU9tJdCmEIfkPWrtsNRRn
	 2F2qTqPsdpIP5LG8npmDcOnKjH4GaQPgSPBKqmdQJb4GRmhmEvYxDEEby3Fgh4Gh0yM6p
	 4N0qdPJOx8Uw5W0EArEOdyXJgAuliAA8r/q/lnCpyNPV6rcdJvdCcObrabc6RAxBQr6dz
	 bYZUWhLeGAdthRS6V+ICOg8qpg6DHHpV3drtx66+j4RzFNwr/5u1iQA/E1jUzDXQzOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XcUkNkR5LdYqoiyx1GUgYSWOWv9rS3Uu1u1zxHtjvWY=;
	b=ml03kgZD23C1HiEkjZoR2yK2sKne+dP+w3XgKQqshkVObWAUrFWlOuTpdwoPZMSJO8TA
	 TWk+SM2miNTzYMxnf5MPKpVALC0U+z0I5HXOJd+Fgspd8FS33JnxiO2v8dj7seddTxNOj
	 SpMIT6dtX3/H/YeVUzsL52QNIdSY3MKgrwJ+3qC1tz4dsG86wmK5pp2f3mytNmvmqQYn6
	 ALRe3BvZVUMGUQ95coizy3qnNIl6qeasKBgGQcXPRVGtarOCeyzszCbIt8mXsg/lt5hXB
	 2AyNaD/o/Uz6XyxSGepuF2Ed6uzFADiw30xKADtlac6maoqCentKHave1VrtyjGNTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=C7ZU6GOb;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD09606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD09606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=C7ZU6GOb
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so4353363c88.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796062957; x=1796667757; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XcUkNkR5LdYqoiyx1GUgYSWOWv9rS3Uu1u1zxHtjvWY=;
        b=C7ZU6GObIRoIpcwGMNORoqurtMsUB9+o/EfKO4DKIts0OHj4imw9OMnxxX076UWyER
         YALaQxB4O5dGwDNFK8YLqbYqr2NAPGJWWVV9c0TS66H4c3wwwnWugbKMqsPsfjD5w3uo
         EmKGU4gU6PQLZnITLx45QSMYWfDWVYqoYmLaaMSHhszmYe9OKtKiCqv1iL9td7FSn7H1
         o7SEMyMMmyJ/qk5Mty8OV2Y38hz9EPLe10iySjMa015ebre2eV6GlPJT0JLtisL0ImzF
         it144ZLSe9/RUJbyNbK53LuyHt3Bv50r2iQ64Qtnj6tgJFEplhn3KZhAYTWKIGx+4/Hs
         vY/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062957; x=1796667757;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XcUkNkR5LdYqoiyx1GUgYSWOWv9rS3Uu1u1zxHtjvWY=;
        b=0T/qZyMz/xxWAqvxJhynG5bVHsesXxj5QQNjyxCwdbWVojwkLSy/M5T27mKd4rAY7w
         nTcfVnmGxtn6CqPp2nbAfijKhkJt/fvM+IyMOM61pBODTv36bqQqJoxhjcoN2BWY1q2D
         waFXNZciMn2zeCxILLT7fwTVH7BceV5kEhf5Pb+C8pF+PVuDY9TV/CwNwwzSsu0Xz/X0
         sZmu4D6NGW0WmYpvWAxKYTycQtWFzTzeKkNUsEE1oc2qF/irALCURGDJZY+2JiojCIy7
         skafgqFGuGG04gJgdjxMiBKaR9o4SbblWdiMY3ZKYnutuh+YAb3c5LrrXU/K/27Z97HC
         Fu2Q==
X-Gm-Message-State: APuU4Z/V7tvLbHKMQVrR3yLXFlhjPGFw17MIbSBrbRXTI12DnFVlrv34
	jPmSizq1yw+F4vctvoPzC0HeL39jLfuFWVK99rBtCxmPPgQTRTtrELx3N3XCEdiIn3LZEqsYZcZ
	bpzisUGY=
X-Gm-Gg: AZFdTZds5TlAunqf4iXN/uo0zHHWHB/c/UWB1jc1aFHOL3EPC7oc+kE4hRYbLAYqEO0
	xfRPYcjbVyDTrz2hLnx7IF42aEUpsj38ecdjX03a21/dswzLUMS7KwB7I1xkY9D1iMiEyM4BjfJ
	CWU6MgbOo6flBXoB5L0fwnpbbuZF+lV+W3RTxq7yVsUGdiyOApk+0p+kcrCeIlGe4S90esW5eDa
	ai2ZVUXD2XAxi6LQ2vCY4PbwyuKgfYIl7oSZlo2IafXdcbXBLE4zR6HfKJodzys3IFc6Spz3H6/
	RsRD/MqoPfbMcbNYHP68TAhh+W5KkqWxozpyLxxLdWBPyUrJGSGzKuTp9KexRt6dhC6k5SZot0s
	vNu539f43suH0Q0vAXt0oEqaYJZe7zsh82CF7xA691QTymJS+RyF+4Hidn1MHzE74borSsPfH4c
	F1eTdBDh32eSAZURyCLfTnsc3DAUdtsRV9zCcS9oUqRgHJm0TRlhQ1qcqhaJBsq8RsbmrTohLxZ
	njsJt0Fxlqy/0EMxma15k/D/MQ3ZdZtRlV053Ece5Jslx4zYzNdaDQdn9ZL4cWzPJUdgOE5L0aY
	18Zw43IP+Nq8wpO6XGnTEQxwKOcNSS4hhwnM9Ve44Hu/+oO6iP9eafTeCBGpqDkUCdXBYorijmQ
	44PxHWRh169uwERo1vvrjAZ+gAA==
X-Received: by 2002:a05:701a:ccca:20b0:1b5:71bb:6800 with SMTP id a92af1059eb24-1b571bb698bmr23173320c88.3.1796062956357;
        Mon, 30 Nov 2026 10:22:36 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:69ad:25af:f892:8dbd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm79805376c88.8.2026.11.30.10.22.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 10:22:35 -0800 (PST)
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
Subject: [PATCH 5.10.y] net/sched: codel: bound the dropping loop per dequeue call
Date: Mon, 30 Nov 2026 13:22:20 -0500
Message-ID: <20261130182220.37645-5-artem@trailofbits.com>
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
[ Backport to 5.10.y: context adjusted in codel_dequeue(); 5.10.y lacks
  the upstream WRITE_ONCE() annotations of the codel state. The added
  code is unchanged. ]
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Hi,

This is the 5.10.y backport Sasha asked for. It fixes CVE-2026-98427.
The diff is the same as the 6.18.y one apart from line offsets.

Compile-tested on 5.10.275 (sch_codel, sch_fq_codel and mac80211).

I used an LLM to help prepare this backport and reviewed the result.

Thanks,
Artem Dinaburg

 include/net/codel.h      |    5 +++++
 include/net/codel_impl.h |   16 +++++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/include/net/codel.h b/include/net/codel.h
index a6e428f80135..025e1c6abec1 100644
--- a/include/net/codel.h
+++ b/include/net/codel.h
@@ -137,6 +137,11 @@ struct codel_vars {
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
index f7615981d39e..6e9c91b8c56f 100644
--- a/include/net/codel_impl.h
+++ b/include/net/codel_impl.h
@@ -89,12 +89,17 @@ static void codel_Newton_step(struct codel_vars *vars)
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
@@ -150,6 +155,7 @@ static struct sk_buff *codel_dequeue(void *ctx,
 				     codel_skb_dequeue_t dequeue_func)
 {
 	struct sk_buff *skb = dequeue_func(vars, ctx);
+	unsigned int drops = 0;
 	codel_time_t now;
 	bool drop;
 
@@ -176,6 +182,14 @@ static struct sk_buff *codel_dequeue(void *ctx,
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
