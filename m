Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149470;
	b=nlxYNh8NF4+0yhWH5tQoVFNBo/BpJwYORYXBOZ2qD+ptO+jtLHOfR8pr8glKP24n0VDv
	 m2Qncp4XI4QN8nmNZqTvWORWXr0TlfUeUwyOpk+SoCRnnphuguY4uguhV/BBNZrEX7Haa
	 35ccUGZw15BHo0Lr6It+L987iMLA0wTcOQyCe2zF31WYPKxdhq9Z83nOORaxUU4WuhRMM
	 LW5c8Sq/kIjGdgM1XZ1MOWbTG+PpDKbpuir+dYUXNQNNCQFWkOtX75gzjzm+UZr4nx9PG
	 hPa+dRy4pZza7+hOXwTjpdufJkapdYn2KIwES6QxbuCfYEXw3BefWCGl+1L95qQk6EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0NI2XAGg93a1aGm1pOCNEAJvIeX8w+/uX/QFX4wCZU4=;
	b=ltQVYPBIcBzt5KolXOuqRB0AlTkN68eNyy+jwe6Ryl21Gu3w0eHKNEOvPw3S5Ox+yb5Z
	 7yHXc7u0dGgStqyCmBPAGbQkQAt8WMDjfFuDW4m0XkWwHD9nyfum1hcc9Q6wGNOpCHUug
	 N8qJ39SlwtheqZzSs+cxjYJ67o1XGon/I94L0GCUzWcgiyTv9oyBAQUWKLHpsQV2mz+7y
	 X+dUSqn16BIM717cuwo/T4nZobaUZOfbGJT9lHH34QuOW+xF2nLu1GPhjADiEwNZcpiPh
	 +uxmer1/DhoQSaGiwJ3nlsWaGyweFN3Px8J5mvD7CU0/CWYltQ7ehgiEPDFH+zWjHuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqOUwRNT;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14D8606A334
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14D8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqOUwRNT
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso22290735e9.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149468; x=1798754268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NI2XAGg93a1aGm1pOCNEAJvIeX8w+/uX/QFX4wCZU4=;
        b=fqOUwRNTNCd+ghIGomWoQLnoYIIMRhr6BiePvXV++gAsZhS13g7A6GgczuA7rtzRH6
         3pEuizJsGA+Fq9gdHXxxDGjFSmeL5VmQ9zd7ktfk5GG8KO/sbL16tYeoSqjDx1rPvNOz
         XFiNA2Zj3W8TPcQxiykjDJxWtulxaHTlS1RWUHgJBel2BrMdH1XqfPL/iMRH/2IUFMbM
         /zKXfovH+UQNwQNrhmRycxehPxij9jMK+Si56Y/DSDHb57tVpwu3OHZN6OMDwM7k1NLD
         HOwwI9cDBEi7ZCkGcOGuqoHluleq5H9tZ8nKHkcX520Hf8wlf29ikDtZWg8LVR/5GUVf
         qgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149468; x=1798754268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0NI2XAGg93a1aGm1pOCNEAJvIeX8w+/uX/QFX4wCZU4=;
        b=ugVt0jmdcTv2hu1L6kHyKUXTP5Rvx9F4iSYAApkgH4MBT8JdU3AbSa8O9dvaPs5SzR
         DZCyk4y6lCuWpg51BmL4SjN6JZP1v9/m6WTsir5o5+M/3ymY3uwsr8pJKn4qnzNC9xeZ
         7p8OgsFKpaClosxTuYPfkWgHBa6MTiSYOkYZrAEoGNSFZtfY3f0Y2UI9LVuyuaGtbCex
         WH8dcfmCt+5izap2alSr2JJNM2Om/lRvpA9/NKePdYKezqOgWigAApROXw8BoRR2Yt1b
         461jhV0UXeUDG62JqsSOfLKVMMsYyH4eADWIrP+AfoJ8HdD0bNk8u2Q8sRPoLAdUmjv2
         AV6Q==
X-Forwarded-Encrypted: i=1; AL+hErE3NWVmw9ED8Wc06ReMTNQxdgdoYiMcL/UmKy9XrUQWy+y838LFp77pdzXDchVBHxwRPf6Mj7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuZpsOgZLhTQOx2GXveUqa376F4gjJCdD4QJ9FPCJXDW/6hbXm
	ZPN/odNaZfUveQLfgYx4VPC0dKtGJ7aE/otfYWkw1KIzGP6LtldIEWY=
X-Gm-Gg: AZFdTZelVJZP9QMGno28NevsV4BxSn+bMkuJoqeK4mo6vPe2aAFIMooH/nP9GsMyGRG
	bFTeV0EuxqZmPDsZ+tq6Hap8vdY9zkDRhr5/u2NgVoVQ+vJ/WXUO1bOQbWk7j7Bk5p0RVDrhraC
	4XwZRI0y3favuZLNlU1AYlYDRyzTQpiIpSla4+3tF9Zzs4ZaCsA3tkgI8KP+LURKik2RjLX13sz
	SWMYvgRTFwQm+TViiAdXbC4nlfy1Cb3QyneOdjusyP5kzgz1NEXhLHAXeyBHdPN5Kieo62nSpNU
	C9PPUYAQu+mXSmPnbgaGOpfM2BA8wXSLCNcOvXfF9thdoNNW8F74oxqV8GsyyuBdBQ+XKjTPX/C
	Oq2jvwa5NZVnuX1zVSzEINxMt1WHJk7/M68JF08LsVLtNzo20LvMoSJ26btoxH7v67O6UqDDw+i
	dmNn/iS+jhKIMbDfIpUm1FxcpB6kWTXiZir3IkItqb9QFzO+WIJdg9dv7PJCTv1+rRx+/dWOhsd
	JioCUEYDlx7dM4ANS+JkMPLZq/VE5y9ht0T+9wNmLq766EaNQ0Gol1toqdonFy3mcuGm3N5O6sQ
	Kyyj0GtSYlMrEJKjmQJ8rv6xeq8wG2baaXjCtWcDXwNZE47s66h2pvV5LnI=
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr165985595e9.30.1798149468380;
        Thu, 24 Dec 2026 13:57:48 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm420444395e9.4.2026.12.24.13.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:57:48 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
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
Subject: [PATCH v3 2/2] perf: Fix use-after-free of ctx->task in perf_event_addr_filters_apply()
Date: Thu, 24 Dec 2026 21:57:38 +0000
Message-ID: <20261224215738.418632-3-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224215738.418632-1-tristmd@gmail.com>
References: <20261224215738.418632-1-tristmd@gmail.com>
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

CPU-wide events have ctx->task == NULL (not TASK_TOMBSTONE), so guard
all task dereferences: skip get_task_struct()/get_task_mm() when task
is NULL and let the existing !mm path handle the restart.

Reload ctx->task under ctx::lock, hold a reference when task is
non-NULL, and release it at the restart label.

Fixes: 375637bc52495 ("perf/core: Introduce address range filtering")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 11c0991df8b1f..f9d3ecffc122d 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12190,21 +12190,34 @@ static void perf_addr_filter_apply(struct perf_addr_filter *filter,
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
+	 *
+	 * CPU-wide events have ctx->task == NULL; guard accordingly.
 	 */
-	if (task == TASK_TOMBSTONE)
+	raw_spin_lock_irq(&ctx->lock);
+	task = ctx->task;
+	if (task == TASK_TOMBSTONE) {
+		raw_spin_unlock_irq(&ctx->lock);
 		return;
+	}
+	if (task)
+		get_task_struct(task);
+	raw_spin_unlock_irq(&ctx->lock);
 
 	if (ifh->nr_file_filters) {
-		mm = get_task_mm(task);
+		mm = task ? get_task_mm(task) : NULL;
 		if (!mm)
 			goto restart;
 
@@ -12240,6 +12253,8 @@ static void perf_event_addr_filters_apply(struct perf_event *event)
 	}
 
 restart:
+	if (task)
+		put_task_struct(task);
 	perf_event_stop(event, 1);
 }
 
-- 
2.47.3

