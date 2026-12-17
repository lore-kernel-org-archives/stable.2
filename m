Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525778;
	b=ExOozfobUYHhIMIAw2fQN1j3yFO/VptvWkh8LUMBA2Kq7ZnLVSnyTq6VboHWi3ESXKWN
	 F1KbT1eJONWW6RllV/4M2ZZ4AbL6sLLRz8xyZcKdylxnNMfhoizCoWE6uiLR6hJwX+rQg
	 myEUcgtpaocJquYgQ/1vq0bC8zaupwEoujdpjw97m+8Al5bR+rA/peYkZMkhYY3LxO4VU
	 aJVCZmpw4+Hy8+IPN6FDuHhFJZ3LXg4skvWWUC0K0mwR4AKUlQlNzSf7pN5oa82XOHumg
	 RwJt4nGTDlSunLp/0mjQM/Uz8k34bNjbSbGP9GZy1ov867/mOE1yXTRWg+bAGHSgS+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=/ifnFZwUlAEbTfVpH5vc8XmRnMrE6//9eV9uVtvd2IE=;
	b=KtsSUufDPEWLNfGoMEpIP4zX1c3/cFv5wcVOZVbzkXUgHDGesvCpAJImVxRb6phGP95R
	 CuvAV+BsJ/n/2eqW0rGl2c8THjJn7AC4vw12D2h1AJpl/1+kUbO6c3rKjUYDtE68rVr4O
	 5r0SXoCzHwdI+lhXqRAR6UVU9NPkCyEC7arvCec1C+z4tR6DJy2nNeu3Spezhty8xMJJT
	 P0M/8rcP125N6trCu0nU/u2qjkgw9fbFe8X77UfsMslXuYq+DTwmjfbvGnF+WF28tbzLS
	 AcC35vWISQilCVRNXQUax0+FPyZl/a833e5MKfhNfBQMatXy0n10Wf4hKLN3BZxoJpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RQrLyKQZ;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9035606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9035606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RQrLyKQZ
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e4e1376c6fso693638f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797525776; x=1798130576; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ifnFZwUlAEbTfVpH5vc8XmRnMrE6//9eV9uVtvd2IE=;
        b=RQrLyKQZEZ5g9XAjgq1QKP2ceatlo7OX/M5c3FAa/5R1tTbLQZpXeY+gSWCHdeZxWT
         hxrLdft3CS1eR+H1q9p3N/zCqu7wZuK2e7Ov5fSNyEjI+//aA+g9JmAupmMcmVCTVTSX
         hNGjOr0UA35nxSZpIrnv3g/Gjksa1lBPkfBKGhyJU8auM0haEXokVvzfPWEhKVRMXmtO
         o+PfTdgGuKAEOVRfgfdcqssGsr97PvfaOcw3UIdUWjmGCtMQBbBjtFNxpKVSfj/6ZI+q
         r74BmabhDDhGHudykD/HeRm5omhKt2/QJlx4LDLtNmhIRalGInAPhW0iapEjI3htwUrY
         xW1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525776; x=1798130576;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ifnFZwUlAEbTfVpH5vc8XmRnMrE6//9eV9uVtvd2IE=;
        b=dFt0AB2dtHkzvJG6FCwOb9ph/yX91Z+ECzocuLyjoanMlw+xVlaCCVHqO5FrWUfbwU
         wjywuaZrZp7AK4s2uCNk6dIZIh+QelUnEJFPq161eyBql+T85siAEkJ/FSPvBaXdgPxQ
         S1dNKpCFQkZa28f+yGxCkVar1DX0N64pFRj74hF9qO5ILkoutlvpyjBEIuGQnlZTzZ+G
         lyYpqxYIjcBvBKQ2QdWVErNwoOvsjMSDehxWpA9bfN29Qkl3NCJi6ZP0CXw2ROYq0iwF
         pJGDiGVpsUBza9ZvcszGBC63htPjPeoGQbjp97eGuiJmOVeCGsxW3KCmicdKypzJ1I8O
         PUhQ==
X-Gm-Message-State: AB4q+uE/YSKLHSKIZqKQ13zN1CBpmUVor1GY6ElNIMrwQ67sCfJQHUM0
	oGlR7NQFkSoqcUWBQo7tv3O7dGtl7yi72iP3ewTG7W6qdlgWq/Cc5k++/+mIE1ExkM7DULYZI2Y
	CD5xtgpSTigw6iFeSK9cXAw8sbdILZxcH+3IuUpQwPTRUgEjsCCbHbkiLQY/hALJlDDi1E7mERF
	gasoanhCsnScZsz7iPUW3L5IxofFz2yWtmIXLJ1AH9jXbZNKs=
X-Received: from wrbeu2.prod.google.com ([2002:a05:6000:2382:b0:4eb:3e25:1c4e])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:310f:b0:4ec:b2f9:5378 with SMTP id ffacd0b85a97d-4ecb2f95c39mr2258808f8f.47.1797525775656;
 Thu, 17 Dec 2026 08:42:55 -0800 (PST)
Date: Thu, 17 Dec 2026 16:42:54 +0000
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
Message-ID: <20261217164208.3710940-1-jpiecuch@google.com>
Subject: [PATCH 6.18.y v2] sched_ext: Skip put_prev_task_scx() ENQ_LAST
 warning under core scheduling
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Kuba Piecuch <jpiecuch@google.com>, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Stable commit 2907e9d0f05b ("sched_ext: Don't warn on core-sched forced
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
cannot be backported to 6.18.y.

Fixes: 2907e9d0f05b ("sched_ext: Don't warn on core-sched forced idle in put_prev_task_scx()")
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

Changes in v2:
- Rewrite the comment for the 6.18.y code instead of copying the one
  from d954004205c1, which refers to do_pick_task_scx() (Sasha Levin,
  Sashiko).
- Fix the release of d954004205c1 in the changelog: v7.3-rc1, not v7.2
  (Sasha Levin).

v1: https://lore.kernel.org/all/20261214141447.2096622-1-jpiecuch@google.com/

 kernel/sched/ext.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 793a4e0e509a..dccf84d893d8 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -2452,11 +2452,12 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 		 * ops.enqueue() that @p is the only one available for this cpu.
 		 *
 		 * Core scheduling can force this CPU idle while @p stays
-		 * runnable. @p's cookie then won't match the core's, so skip
-		 * the warning in that case.
+		 * runnable. @p's cookie then either doesn't match the core's
+		 * or both are 0, so skip the warning when core scheduling is
+		 * enabled.
 		 */
 		if (next && sched_class_above(&ext_sched_class, next->sched_class)) {
-			WARN_ON_ONCE(sched_cpu_cookie_match(rq, p) &&
+			WARN_ON_ONCE(!sched_core_enabled(rq) &&
 				     !(sch->ops.flags & SCX_OPS_ENQ_LAST));
 			do_enqueue_task(rq, p, SCX_ENQ_LAST, -1);
 

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.56.1.987.g2ec0ab4260-goog

