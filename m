Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122519;
	b=LCwp0UlkH4iRPpfrNWSkrAZTNc4OHlvwuuFa7CzpzjsVmsfhBxP8pZQ/JAMGdi2kWHpp
	 xuqZvMpCOKFLA6uxI5tHcauDpKAEZMSej3pbw/DvFGkLuVzXYTAHvcXP8+/TaYie3ZzIy
	 dd1i8GfQcSkS5DMDx7lCg4xy5MV/PPKcCaiEVQOx0zgY/Hf5rV9IIjI9tqZB+DHVWqnaf
	 7GId5qNegs4jZes9jKhKRF3JcSMX30QNcc22WSQYG/ibT38IdH6nwZC7wgSd78nRTBNRQ
	 178oTjUygVKjaQOM0KHkKBPU6lrNvGKhwNYaNslQf3LIgCtxjn6Zexfv84k+yZPw4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LSaH0YFS5Dk3VihGN0PiGiGodBzICi0hgmaigr1Fgec=;
	b=f2gHZPNNaBjMBIw4Uc+A21Bvz0RLN0tKqofHotBnfHkonPoJoeth+/34ZyZ7eKGRihcj
	 omeCyOh61DxaZt7Rov63VccHUF94IYOPfPiFWY6p1CUiwPICpZ4s5zD6f79x+9IXCOnIv
	 fhKn91M7ackbpbAcmToC/H1sXw1RRardeadYEr3oYY+9kSD5FcaArs8sCSArZ2g9gUk2o
	 FhwXAWYJGq8kVlpqi/GAvu1UhrJmUJohSBNmAs6YGXx7j1TLMotwdo1ffDYQU9/WWDD6R
	 Vp+W6NPphvUYwtfdOzOdboZF7m5Cj8snZnWnb3ulkGOG3pkmx7+4Bz8Llydysa2mbsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vc4Gbh1w;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93EB606A33A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 14:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93EB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vc4Gbh1w
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so21220725e9.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798122517; x=1798727317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LSaH0YFS5Dk3VihGN0PiGiGodBzICi0hgmaigr1Fgec=;
        b=vc4Gbh1wJZOq/4hj/r6S77ekYTKdExNZowUkWUkUdXeTocoU+StpeyBnXvElt5mzKS
         rmNL31kukbBDnFDNoaqXzGLijfag+x+tEAMB8PR3aav1hiaa4DtNw4rxjfi/7CDgxqlt
         dwVFPVcQmBMGy3LI9do4TpeDQZ+WQowyfoEaHrET3E3yhjDtIpoSEAr02XLfUlnhG10g
         XiOPd80G7w5J+bqpXTw4qnsv/eyc0D9pBfjejNn12yTI3bPGltZNS9oLKZDonNsHHcSR
         xql69NX0L5BSYYlhEJ+ahGVh87ftbar3bHSCwQGwroqF2OoJmMkP3ED7TyV3fTKXD4kQ
         hDqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122517; x=1798727317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LSaH0YFS5Dk3VihGN0PiGiGodBzICi0hgmaigr1Fgec=;
        b=ghu6THyiuUSLjdLLYBb76/0rYc94cDA8guvCkxAVB4idLraX47azfmUbELZTYWhajA
         BQLgKk9yQBzMs/9TTi+tVDddZDJoYLO1EVxb3bHdzUplOaBuTdF0l9cp7UuLOw9f/JfI
         xKJ1RrX0CRvNuXc9NUcYgxB6smfFNrqfpRoWN9qbLL8JdCZbAOHKRfxTG8Sn5moDd+ei
         w6rFNxNkLB21xF4OJGCzVVY1vkRztNxg8KSCHWQtV3UEdjn5sXBfpxFwbdTx0g7GlzaK
         EqWUBMBI/iEstwMwqtYBw78zZiRMB7HaqSvaNFwjva3LdihCIAw/2kR4624Ymmp7WL30
         vXSw==
X-Forwarded-Encrypted: i=1; AL+hErHr7q2mQK2k+Mnw3BoMSzVguJCIt76gKSqNo3AYzqFmJHsPAf+4WXcvTKJj7AYnD2BdWnTWzSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiTV+AOu3ivdWlV1kHqfhLyV6q/+AjVhpug1MgUEUCRBK0txxW
	vFbtWrOo+QsW7jGctOLdZ450sbuOiOrCt8E8BHsNZ5dmKqAINSz0aT0=
X-Gm-Gg: AZFdTZf6WxJs/J7yCr50xUuUzgc7kGjuxWxKXqZUtx4mNV7Y7ETGS+O0d7QEcRdSuUG
	jXxZVght8aMtCErKWDk8dH9+PRiu5EgGzbID8JzekSdQHL74QErsuJpFR9e5siSABOYJJEmmf+j
	JtWALEFfGD15pYjMFb/SR+uLuKjbp/dQeGxwbwCdp2lH+e37caB0kr103HqGuRJvKYWgxOcsgzj
	AqyqSURxWdl9CgRXeeeCTg+zl+L/Dt3KUUDbB9U3mXWpeZuXYGHqt0aiFmdjNdZdf1W8+GGFRhY
	ruubSDwnx8Jfue4dnE1bgLQ+zD3zidUWYun+EKLxjCnxXXdHtAt8c0TSTGCE7nTxpLYcngXRYOv
	8b9VCa6bf1daeMV3OvvOIhSThITgqJHW3ouQdyFjDbDsDST8Z/xZrHDSSNaP1YM8ENBPJyfE6dv
	23Ft69/U/e3/Q1L0sS1fqkupb87zrKxsiw60wOYCIXamNk1cESXT/pvtcJuAb2UV45AFwGxmoID
	SNXnB3cknCNsvRFnYaW1npGhNgTbiIurr11i7NQ1VvrN5ubBjT4XLsmCkOKooFUMK0J+eizg7Qm
	vmLloCKTG1ujUy2dfYgGsEE4FMq45Rg6RWFg
X-Received: by 2002:a05:600c:c8f:b0:4bd:c862:b810 with SMTP id 5b1f17b1804b1-4bdcf8a0abbmr155186905e9.13.1798122517331;
        Thu, 24 Dec 2026 06:28:37 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm6314309f8f.2.2026.12.24.06.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:28:37 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH 2/2] perf: Fix use-after-free of ctx->task in perf_event_addr_filters_apply()
Date: Thu, 24 Dec 2026 14:28:27 +0000
Message-ID: <20261224142827.762700-3-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224142827.762700-1-tristmd@gmail.com>
References: <20261224142827.762700-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

perf_event_addr_filters_apply() reads event->ctx->task via READ_ONCE()
without taking a reference, then passes the pointer to get_task_mm()
which locks task->alloc_lock and reads task->mm.

The same clone-context-swap race described in commit 6f85bca6e8f03
("perf: Fix use-after-free read of ctx->task in event_function_call()")
applies here: perf_event_context_sched_out() can reassign ctx->task
without ctx::mutex, and the original task can exit and be freed.

Reload ctx->task under ctx::lock and hold a reference across the
function.

Fixes: 375637bc52495 ("perf/core: Introduce address range filtering")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index ab9334b2847d0..deb2d2a9a7970 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12190,18 +12190,28 @@ static void perf_addr_filter_apply(struct perf_addr_filter *filter,
 static void perf_event_addr_filters_apply(struct perf_event *event)
 {
 	struct perf_addr_filters_head *ifh = perf_event_addr_filters(event);
-	struct task_struct *task = READ_ONCE(event->ctx->task);
+	struct perf_event_context *ctx = event->ctx;
+	struct task_struct *task;
 	struct perf_addr_filter *filter;
 	struct mm_struct *mm = NULL;
 	unsigned int count = 0;
 	unsigned long flags;
 
 	/*
-	 * We may observe TASK_TOMBSTONE, which means that the event tear-down
-	 * will stop on the parent's child_mutex that our caller is also holding
+	 * Reload ctx->task under ctx::lock and take a reference.
+	 * perf_event_context_sched_out() can swap ctx->task without
+	 * ctx::mutex when contexts are clones, and the original task
+	 * can exit and be freed.  get_task_mm() below would then read
+	 * freed memory.
 	 */
-	if (task == TASK_TOMBSTONE)
+	raw_spin_lock_irq(&ctx->lock);
+	task = ctx->task;
+	if (task == TASK_TOMBSTONE) {
+		raw_spin_unlock_irq(&ctx->lock);
 		return;
+	}
+	get_task_struct(task);
+	raw_spin_unlock_irq(&ctx->lock);
 
 	if (ifh->nr_file_filters) {
 		mm = get_task_mm(task);
@@ -12240,6 +12250,7 @@ static void perf_event_addr_filters_apply(struct perf_event *event)
 	}
 
 restart:
+	put_task_struct(task);
 	perf_event_stop(event, 1);
 }
 
-- 
2.47.3

