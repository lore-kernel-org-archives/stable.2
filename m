Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347679;
	b=k3VeO8eo0ErfshlzgTApdJEKpRt7Maye2/x9pzyKbdCxIN3FElUlufpmmC69L/Vvcwu2
	 axmawV/G0VCUFRNay64LO8rg7dEHaVFGAd3t+EJYrpPXPklxXOgGO3xls/uHEzBqKaWeA
	 yBV52+hVdxvxDTnC8E5OsSQo5YtoMTZv37oGNMDhPefOd2QWsGTmGRV5UUVpMDlcrkQWx
	 Wb6FMyDk+eFhScU7F28zgyunVqDobK4s75BCjHQOq8MylWxGz/D0m0srq8EkPfd+ZPBWi
	 kNQi1+KS8T3ANHdMw7ZsV9B6000miS8h3K5OY58FRegQQBKcpTP/V9j6LgYsNwSW2Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AYc0fS2apToF4bz9yFW8iAqaPDhsESzo1LRIcrQ8aUA=;
	b=K/+neuSIoHwlWIJi9LLi6D5Ztc/ZtD0bJ2XHTtNxPLOAB8lVNjWTfwWopnctZVIAMcop
	 a/sw3Yr2obZ2D4nzWyD6rSHlREcdB7xDR3Co7jgmOOGNdVSeaFPmqIWAxqlZZwoIBR8Ap
	 GPUuBywZAr5CUQ9cw0Pll6vasH2IvbNgZqr3zVXkPz0xormQlGA4sEZcyVkJWpwC2E7oH
	 R54hKC7KsK+0KRTYwbq7IHuqokdGNXFYiJF/rG1Bm/WWxCD82ZCHEW7SlEStWfKQawvPa
	 zyor2hddBJEbYSmE93kDaZdgCC3R0IfAcan4cU6zbAmHNYvT3cS/KXPrVVa8XsXCNtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMFGb3yV;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8541F606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8541F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMFGb3yV
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so944502c88.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 17:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796347679; x=1796952479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYc0fS2apToF4bz9yFW8iAqaPDhsESzo1LRIcrQ8aUA=;
        b=AMFGb3yVCJET9+nFz6BltnUhYcK3OvvkLra9uOUFdIfB4O/3VmPx4sibagB1V2naPo
         A1HM5wyQExlDpcqr4O9Vezp+pQfwieSjajtMG7mzGNGe8Gm8ZYYzcTKyFXE5S2+TT4LF
         fcKUaAiohcpOe2JUyUJhVvpRkoYM7nTkFfmKoc54/3Jsu2Pe65g2O/vPGPtEDu/iNo0o
         99QNpdJ4OOXryK6+8gv+NUCw+LfrDcoRkkbtLCJ3JPj8gfk+eAFtAEhLy3pAr9KgoNV2
         sW60bDHXcy5PUP7zAt/3WDz42eX/CUiebGSj7MLcCej/DhtE/IzMDZ4ybiSJFFL5Dc3k
         4VkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347679; x=1796952479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AYc0fS2apToF4bz9yFW8iAqaPDhsESzo1LRIcrQ8aUA=;
        b=siL+8VsP3Fnb5HbKrt5CrBUbrRjUAw6g3xZUnx2Jn0MtZUKghjcUy7eETx72KL2CN8
         UdNSDg7FJLvDYv6iJZn3mWbpI0kKPiwKBP0OLvVA/NdHbBoQwDmgrf5Ko+XOomuG9aFd
         jqXbH7vXWF2y0AEZ2gFy3kHH6ng7TiDD7jq3V+Q37BI11v85ZwrQrJLL4z7rW4RCoeWS
         k3iEsVJQudIXmL0xjvgakyl/dyWkR3ydwsdagosOLcIIXiKrJOhEXWVB7C/XebuyEf6p
         YFJgH5jLQIUfkLGffA+YKwtX3gKiI5db1HR/RS2YCI9dUZ+lRpbWV4wipUYU78VA3kV/
         gliw==
X-Forwarded-Encrypted: i=1; AL+hErFYwGiXRZ3oUqrZnijnvCvzfF0hBXOkRSekPN45yk8KWj02AEGFmYaAL9t654B+oQKI0RLGxd8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6mz766PzUH8qGOf8IbBzGLGqp74xRfLFLxOWgpgGW8J+tOxJT
	0ROM3SeB0LAocq54LpGMnEFKC94hAe6ewbjtZ1ersWHGZ9ASZyhozTxZ
X-Gm-Gg: AZFdTZdBrXAMuqo7qXb4w0wR1uJlaWQO6rCs5m3oLqNj0zUYeJcwWLBqjFsASvJAzPu
	JCl67h6Q404oGFfo5tjMN7K0mN/YE2qdFXxqSNLOL04SU8GVpxi4qX8vAWXmX/QVi3p54MrYFXD
	OawYkfp4kgLpKWMlWMn5gXjKC6CX3UHud63qmJgauzJUAeQTZSVxgYX0OU+ZQEpZz5ZpWwZAc+6
	5/yKk9VQ7YquUUEOnN2GjsK9VqHj8b2YsSjh6KR3UqKutt8wJ7XI5yELbkXUzeE99tkowAtbz5K
	vAaN8FN6d7zLk3cctqw+/IO1hFv53v/FoQE2aZSrmJD4ws076L48b/jbfVndncjXyVPpcu4YBHv
	DmiWXYoDb0K0t91OPNilBQFzbKyThMgZxWV6OUPLWbAGafqzkM8V2oruifsDnek7YX+wgMWF130
	8s1sXTqccH1w261YLQ4Npjm4rWDk4OfKuTI4wOFqA5ag2pJQL7DJajykwUD8XbhAbkYi9ynmM+7
	xX68PHwSsKJxg1yK9xbYblgbzi44/8p90IkA6GDWPO8Na2D2OjhHnRlLjEFWKg2WqCSJZo96FMI
	kpLbl8U1cuc+nVZ0q2pkv/3+PcSJZ+Olc+or9cFLz9aecr2ovKe2XkwvGgvitvin5Q==
X-Received: by 2002:a05:701b:270d:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5d710bb33mr680818c88.30.1796347678543;
        Thu, 03 Dec 2026 17:27:58 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm2376547c88.8.2026.12.03.17.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:27:58 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Barret Rhoden <brho@google.com>,
	Josh Don <joshdon@google.com>,
	Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH sched_ext/for-7.4-fixes 1/2] sched_ext: Don't enable or disable a task being forked on class changes
Date: Fri,  4 Dec 2026 01:27:43 +0000
Message-ID: <20261204012744.195571-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204012744.195571-1-hang.zhengyang1010@gmail.com>
References: <20261204012744.195571-1-hang.zhengyang1010@gmail.com>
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

A new task is visible by PID before scx_post_fork() runs and stays in
SCX_TASK_INIT until then. If another task moves it to or off the ext
class with sched_setscheduler() in that window, switching_to_scx()
enables it or switched_from_scx() disables it, and scx_post_fork() then
makes its own transition. ops.enable() runs twice, or ops.disable() runs
for a task that was never enabled, and the state check warns:

  [    8.241338] sched_ext: Invalid task state transition 0x4000000 -> 0x8000000 for scxfk[266]

Leave such a task to scx_post_fork() in both callbacks, and make
scx_post_fork() set READY and check the class under the rq lock that
the callbacks hold.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 kernel/sched/ext/ext.c | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 4139b90d37fb..95149321b18f 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4959,6 +4959,11 @@ int scx_fork(struct task_struct *p, struct kernel_clone_args *kargs)
 void scx_post_fork(struct task_struct *p)
 {
 	if (scx_init_task_enabled) {
+		struct rq_flags rf;
+		struct rq *rq;
+
+		/* synchronize against switching_to_scx() and switched_from_scx() */
+		rq = task_rq_lock(p, &rf);
 		scx_set_task_state(p, SCX_TASK_READY);
 
 		/*
@@ -4966,14 +4971,9 @@ void scx_post_fork(struct task_struct *p)
 		 * Otherwise, it'll be enabled in switching_to_scx() if and
 		 * when it's ever configured to run with a SCHED_EXT policy.
 		 */
-		if (p->sched_class == &ext_sched_class) {
-			struct rq_flags rf;
-			struct rq *rq;
-
-			rq = task_rq_lock(p, &rf);
+		if (p->sched_class == &ext_sched_class)
 			scx_enable_task(scx_task_sched(p), p);
-			task_rq_unlock(rq, p, &rf);
-		}
+		task_rq_unlock(rq, p, &rf);
 	}
 
 	scoped_guard(raw_spinlock_irq, &scx_tasks_lock) {
@@ -5107,7 +5107,13 @@ static void switching_to_scx(struct rq *rq, struct task_struct *p)
 	if (task_dead_and_done(p))
 		return;
 
-	scx_enable_task(sch, p);
+	/*
+	 * Only a task being forked can be %INIT here. Enabling the root and
+	 * re-homing take a task from %INIT to %READY under the rq lock held
+	 * here. scx_post_fork() enables a task being forked.
+	 */
+	if (scx_get_task_state(p) != SCX_TASK_INIT)
+		scx_enable_task(sch, p);
 
 	/*
 	 * set_cpus_allowed_scx() is not called while @p is associated with a
@@ -5137,10 +5143,14 @@ static void switched_from_scx(struct rq *rq, struct task_struct *p)
 	 * scx_disable_task() would WARN on the non-%ENABLED state and trigger a
 	 * NONE -> READY validation failure.
 	 *
-	 * Either way, reset @p after ops.disable() has seen the final values. A
-	 * %NONE @p can still be a rescuee under the parent.
+	 * %INIT means @p is being forked and hasn't been enabled yet.
+	 * scx_post_fork() leaves it %READY if it is no longer on the ext class.
+	 *
+	 * In all cases, reset @p after ops.disable() has seen the final values.
+	 * A %NONE @p can still be a rescuee under the parent.
 	 */
-	if (scx_get_task_state(p) != SCX_TASK_NONE)
+	if (scx_get_task_state(p) != SCX_TASK_NONE &&
+	    scx_get_task_state(p) != SCX_TASK_INIT)
 		scx_disable_task(scx_task_sched(p), p);
 	scx_reset_task_fields(rq, p);
 }
-- 
2.53.0

