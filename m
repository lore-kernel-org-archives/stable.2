Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062956;
	b=RCq0tpskaYAc/gN5HEtXbxccoTPQ2qjQIAJ6DcPStRct6AceY9bIim6iYiHG4VWihIlk
	 6A718kvJowsTi39Qb+R/GPySs9HenVUiKnv9gRgDHg7GGb19P9Rewn2yzskq2AXZSukbX
	 tMhbU9cJiXgljmMUoq58/DSDTF8Rvt9X9Lpz/Qtynep8ch5V/zNt7/WEGqRj6eBfKzNNw
	 1gdvSXUAy2GEaqbtILZyPb1h+g3fpbB8/8UYYLZlKXyUKO4fqruyGMx4sgApAXmwD085q
	 sdQADF4tbrWEfBGp0jtyh1LImRrsVYKC3xowpotaIfZUcUfhi/pD+O/z4Jkw1UxrpHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pIMbneMIQxM0n37iTIPd1vpX4aQWkx+6/dkmApN+eiE=;
	b=CIAY8CNeLwedkHeClaGRWOI+kgTTzgoCBjpS8yDqFEOJMCblnF5PaFshMF2waJ8RwR8Z
	 DGcZ+O/MoeMVYNUENjja8lV3Ey+vK2hfRsfh8qRFRi92duLqsmGq1eqM/8NLZ2i1eemnL
	 6vPhHXR9TURiStG87Gkkx2OtQPGneR28AfAwH/ogMhWfkEf7RbINtYtADBh3Kjv09SB3b
	 gtsGgaIIc6XR8L6FNW8q6hbW41GQO+P3+oEJS42fz/b9Ud9o4yZ9vnGGX36ou9ybOFtuv
	 laNg9tY4V/iwjUurl3ejSXGoOyC+w+42fGXQThzbpdQ6SFxI1hQsiLQVneCjzE4fweQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b="RVBq/FrM";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F08606A330
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F08606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=RVBq/FrM
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5786e099cso10603036c88.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796062955; x=1796667755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pIMbneMIQxM0n37iTIPd1vpX4aQWkx+6/dkmApN+eiE=;
        b=RVBq/FrM4G7MpIJ0b6L5nJSOF7MRi/AjhPTib3PUAD/Xh+8p8dW3CFtKyVtyDWVWDL
         ERDAHWjj5r+myzpYjfF1I2T2Rsei/VlM2coVDLVYkBdrPlJ/WlKu2AwUdGwuuKrOb5/+
         5C+lozAxYkbQE78QlamLVoKgHxemuVOcyPmY47q7mKAhEKsUK/oG/3+kEDAPZd+MaAm6
         NFam0F1QAiMUs9QpKeSb4jCaJXa9QuWTgmXUqPRjIzzcFmLNyl3t2AIYDrfFaq6Ya5xF
         GssldYzbkO0e6W2TDW+InzzZAEzmZ5+eE8JKgF0Kx8QoXWInPAElaZeXCzyC2CgzwCQp
         1QCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062955; x=1796667755;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIMbneMIQxM0n37iTIPd1vpX4aQWkx+6/dkmApN+eiE=;
        b=wZluk3jqoG+EAj63IR0FOuRhLnURQFmgK2p3XkghYfp/MynLhrBl7OpCEBhCaLIMGn
         7VKyryw0UKSkNX6xXBDKiFVTa3e8oYxN27BG3Ren4jLlI6SIc71Y265/8PnW/+tlbGZ3
         WqB4ybqzDuU/Qj7L1euqWPvNzJSJtmn8XsQ5IsPwWs6qWxOGns5dltK01nWlbCOiSTx8
         sJB2y34cJh4nt9g9U0dEQM5qKMv9oLxIMaTeNnUB/AodwGaQNuo3v4FCe0aaT42A7KDY
         cxYDs4mVVD2Ya7kUtrmHrpQz9O48vdl5zs0u/wXbGOji23O9HFV/KFl+/XvFqSWKZrGQ
         hbqw==
X-Gm-Message-State: APuU4Z+a0xuOvSO6H5YyDO6qln6la87gI1TilOqXKIIJreTi4loPpXRd
	TGhfijg6kN43CysNpCuqE8Bz9DadpDBneZaee8gdHELiE/gKGclQ/NuWqyXvQCu2SKfWXmal8yz
	HHs9N+iQ=
X-Gm-Gg: AZFdTZewoJYl5Bcdf6ALoqdkMhNyuVVzaxhtuJHlhFpJaUQeJvhRMKB8dT9NpRj3L41
	Ui9d5GsHdaNSEzfnuuQFQudVEk9jnIueKyHCAN56RTevxgTFzF2g7CTg4HNtzBb6ZRSueloG54C
	WMeXbTYwfeXrNdgkGhpW0/gizW5D8rRhgx39JDAccWUOiqtVPSQyQLkAAM6i6U+hzvg7srqaI5H
	1kdzzQAGWUPZlAJlo/Yt3PtnmhK3RX7ksbzXo5VG9MDS4sHClWRTiKp6nZX05hfZBrz+tY4AYsu
	vVjGn6D6+lYa5GzJG7kNH/dv8jCORVNjpjvgkedZ//oermdd4upsmMUJ7ZLwZsm8abr+oE/egMA
	92dPqXjhBpgChLHAW53qxDgTI5ve1h2Jwfb8hW9Xab+syCMvpkel9RrFoWzbYmcD1eWMfLgwTQE
	QFIs7SShPOXUeztdQi0jBccLSXNbA1gqPNA/TFHt84jaXw0U189SPxyg1k485w/Uz1OkaI4TrsZ
	yP9bFL59YB/GEVTTWO/40YUB/+6d+wIwE/lVOYFyM5DNxwJ77gcr2YDa26jNRaDPAR45zJ7iju2
	uxK6oKgfbHVKlfz8WAV8gjO31RXekgu584J0TkLRWh9ro1N06N5ADAmGLH4pj81/i5x0NT6d5+P
	zKAFqb0Q8Kr2oZbuZfrVK+qi7tw==
X-Received: by 2002:a05:7023:a8b:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1b5568feb77mr33680349c88.25.1796062954512;
        Mon, 30 Nov 2026 10:22:34 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:69ad:25af:f892:8dbd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm79805376c88.8.2026.11.30.10.22.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 10:22:34 -0800 (PST)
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
Subject: [PATCH 5.15.y] net/sched: codel: bound the dropping loop per dequeue call
Date: Mon, 30 Nov 2026 13:22:19 -0500
Message-ID: <20261130182220.37645-4-artem@trailofbits.com>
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
[ Backport to 5.15.y: context adjusted in codel_dequeue(); 5.15.y lacks
  the upstream WRITE_ONCE() annotations of the codel state. The added
  code is unchanged. ]
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Hi,

This is the 5.15.y backport Sasha asked for. It fixes CVE-2026-98427.
The diff is the same as the 6.18.y one apart from line offsets.

Compile-tested on 5.15.226 (sch_codel, sch_fq_codel and mac80211).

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
