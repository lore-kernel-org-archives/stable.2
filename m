Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525809;
	b=WB1LXSJLjxtDGhvK/4QTUruA/e6oUAe0BpggDafLb4HX0rRhRdqnrClA/4N9HhiHp26+
	 QovWF8SpzNXl//fDs9v78ZToM6yscRYTjVmR8HVR25ehT2TUJ1MwvFq5aX0R4POFw/e0C
	 rMYXkmE/DenrMpKbRL4pAprcw+5hUkVNGSE3xeOy+Ci63koyiLFxGQ30jcyM9KrYrXLE+
	 NihnN38pu6oK/rNlSR9LwM2IIREKT8mF7sURpFFNgKZc/fGFXOPk6T3pIzDBlNNbsQ1oq
	 L8Dyq4VCVAGRrLpXxpfuoLLp8e2UP2Bzmt2khUjP82Jjf4qR20u0LVU3MDKCBcM6qJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=9MyCppZoMoBgh7pKVeGQ/BytLnpyf/Bxw7Ei46s0T5g=;
	b=5iHo8veVkzR6ubD01f511poBgjRJoau6sP9xVBuNuUoymt7ARajqD3jxTFRFe7gJ98Gj
	 euTuhfE9jHwg1OzbB4xjqyzBdk36DCCIgj6ks/eArpHBodWbXpllSVCObRECC+RlUUKiA
	 r8xDupr03HQmajuheOpCCymJe7iyw8aao1fmcEUG4Xc9DfCu2g1A/YMH/rYGiKRQ3hkSJ
	 r3AssOVeuEgF+aNC37wS6cFsJXRtMm1Wav2FaM3WG/9VmuFhz6sC1atbP5VARWJ9hKark
	 RLZM8vO15MReSG22NdOVlxhW3vpD8nst/wr6kWxGPQr7s5afrfOwXJFsUmpU8mXGrjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HtXQ+tPc;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D80606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D80606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HtXQ+tPc
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso6938175e9.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797525807; x=1798130607; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MyCppZoMoBgh7pKVeGQ/BytLnpyf/Bxw7Ei46s0T5g=;
        b=HtXQ+tPcvCv/zuJSFAulA1dr+QvhzDDrlwSGIjZWTQtyQtMGYRUdUSIreTDfHcKVXi
         hZhLRXeLNKnrryU3SbnICcWoTSsAtZgTdFLY3PQt/WnA4kQ7/mlRtkR21SkbfeSWQzOs
         iX2GZRVejAppTTJzDdPtGPipOKXkuCcDJ6CfsMGVWOaDcMUiSbs6Fjv7ffePbwCWK6tc
         SyFlZe+QhTairGxgXbmwJUNXLhNyK7dLIer1fVCU2YD1o0wpILIGwP1w46he49xS6UuO
         FtB/Q/3ZSBBRSPOxlu7VPKrRSf+AzS8f6kzZnEuWqbnH/Ed/Ptj2BTrfe6URnbIkz8eS
         MUOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525807; x=1798130607;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MyCppZoMoBgh7pKVeGQ/BytLnpyf/Bxw7Ei46s0T5g=;
        b=Wo+6ojPabbiuV+aaJ6KBVNgfR/2OLp+rKpUZpk7eCbLjN/xJoV32C8i8acORc2IjhY
         cM4pICPTeZMxd3VL9T6iJTQRVuTfEasRmHZYt4bX3oUb7jD8KriL3FWpBny72VUW82Kz
         0CYmuKniPKVy3KemW7tFA6b5EaozdmNfuoVW+Bzjaon3D4xa21SPwW3IdkvgqHw+1h4Y
         sCwSZ+M9vTs9qeJQrTMO91xhX2YmEFlWUFPUZmNTeemsCREFEofV+kugd0lv0tEMQx/L
         czdTz9OYP6TE4Ep9KxY37ynDtH8Ayu1gLI50hSS41JWK4hd6NJK6P2iyjATiYfUtgZZl
         6GTw==
X-Gm-Message-State: AB4q+uHTuOzdHxSJ6y78b7+RLdP3VSregbCjlNA+VVBseJ/gkUbpTLnL
	LOVZUduv1QiRpij7+RFNtz6m386TPmW/CZGB+q/oBcpWNqmyfV4AfOCpRFurN/jl08MiAjkw/+4
	x754cdc8pW/517eaCSBhJuo4zlKzad4aO+Nk6sTYb8RXiWuv9+8YVgOAXJUX3oGBoBmDLzOZtIH
	KgH81kYVTdMqHuwTJKXyvLVSdJ+YrTHi8DtoG/FU8E18EGfjM=
X-Received: from wmsy2.prod.google.com ([2002:a05:600d:6002:b0:4bb:73d5:ab38])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1f91:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bd9e0ebc00mr45759325e9.25.1797525806786;
 Thu, 17 Dec 2026 08:43:26 -0800 (PST)
Date: Thu, 17 Dec 2026 16:43:25 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217164304.911435-1-jpiecuch@google.com>
Subject: [PATCH 6.12.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST warning
 under core scheduling
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Kuba Piecuch <jpiecuch@google.com>, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Stable commit 6267ebee9f2f ("sched_ext: Don't warn on core-sched forced
idle in put_prev_task_scx()") (upstream b7d9c359e5cf) gated the missing
SCX_OPS_ENQ_LAST warning in put_prev_task_scx() on
sched_cpu_cookie_match(rq, p), assuming a forced-idle CPU always has a
cookie mismatch with @p.

Core scheduling can also force a CPU idle when both @p and the core have
cookie 0. If @p is an untagged sched_ext task with an expired slice, a
cookied task is picked for this CPU (from a higher class or the local DSQ),
and an untagged task on an SMT sibling wins the core, pick_next_task() sets
rq->core->core_cookie to 0 and skips sched_core_find() (core_tree only
holds cookied tasks), forcing this CPU idle. put_prev_task_scx() then sees
sched_cpu_cookie_match(rq, p) == true (0 == 0) and trips WARN_ON_ONCE when
SCX_OPS_ENQ_LAST is unset.

Replace sched_cpu_cookie_match(rq, p) with !sched_core_enabled(rq),
matching the relaxation in mainline commit d954004205c1 ("sched_ext: Fix
rq->core_pick corruption under core scheduling").

This is a stable-only fix: mainline made this change in v7.3-rc1 as part
of d954004205c1, whose remaining hunks depend on commit 4c95380701f5
("sched/ext: Fold balance_scx() into pick_task_scx()") from v6.19 and
cannot be backported to 6.12.y.

Fixes: 6267ebee9f2f ("sched_ext: Don't warn on core-sched forced idle in put_prev_task_scx()")
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

Sasha asked for this 6.12.y version of the 6.18.y fix:
https://lore.kernel.org/all/2026-12-14-1-daily-reply-0015@kernel.org/

 kernel/sched/ext.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index b460a15796d8..11d3dc5850a9 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -3107,11 +3107,12 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 		 * ops.enqueue() that @p is the only one available for this cpu.
 		 *
 		 * Core scheduling can force this CPU idle while @p stays
-		 * runnable. @p's cookie then won't match the core's, so skip
-		 * the warning in that case.
+		 * runnable. @p's cookie then either doesn't match the core's
+		 * or both are 0, so skip the warning when core scheduling is
+		 * enabled.
 		 */
 		if (sched_class_above(&ext_sched_class, next->sched_class)) {
-			WARN_ON_ONCE(sched_cpu_cookie_match(rq, p) &&
+			WARN_ON_ONCE(!sched_core_enabled(rq) &&
 				     !static_branch_unlikely(&scx_ops_enq_last));
 			do_enqueue_task(rq, p, SCX_ENQ_LAST, -1);
 

base-commit: d55bde4653692400e0cbb40c5400b295da34bf82
-- 
2.56.1.987.g2ec0ab4260-goog

