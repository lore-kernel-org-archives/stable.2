Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143539;
	b=VTKzferY7AB4jFHUV8q5AK/UZ5Xh2ldPYjCC0W/C9XLEFMx+wDbp0k8ph6LE8BXUBi0K
	 4InQKBvl3WIGp/dBJoNLblPmfp2F+wTNjVss/GCroh9R9M0XYJKrPYpYPYv39s6BzhMF0
	 wmBpc5GSVqovKIIvKKTlMcFJigWRB0KXK56AZN39WvYaXgUG32CJtE29fAeMCvbKUr/hf
	 BOCGfAkxitOTIZuOx0b5qkYjUaiv9I7ePTbi2VaO6jvKonQepauo4EVy3WEuZQ6tZ0+9B
	 wkKxJVf6UzsIl+tICNqNbd5qAcLQ6EHmUwa+ShsMCvWwZC/XtTNpzDCIqtMBDR+8Beg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T4tCCarJbSflkGX+TBbePAim6V6ktpyg8RaWb2mBpUc=;
	b=COb7PT4GQNxCXZtoAgZdAd0ocuRFYVGtLaXFpRj1tnGksHstvK3Xzj+VyfmtbVcTQoIG
	 CPjoZBdUI3f1rhjuuW61zn2DUZBuSJtE0CqTdG4w5ExvS9S82rP+PPO/oH8J/aR7LuLso
	 Y8gKguEnkEPO0rW5ida84xZF1/lvZoPwAdQ+35ijHyGGt1gSgXb9LEi/lc7tFF9IUgBv4
	 k6NR7v6MTmn+T07mEwDqRyrrMRRld99WQueP/1oz+t1/r5PHLGcL8swCJZihFzj437UHy
	 qvc95EmrjTaYM51Q5yipYxigv7sC862W2KzqMh3xfdtSGHYQHV6V54D6k099UwCPx4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/xGwx25";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B941D606A339
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B941D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/xGwx25
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so1207199f8f.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143537; x=1798748337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4tCCarJbSflkGX+TBbePAim6V6ktpyg8RaWb2mBpUc=;
        b=l/xGwx25J8WAYwwLNwuF9s1JNFRIHt897cITySong+3uA1YoVLfNOD24R4r/rJrPBh
         nUnma/gpO/41HJZtdpADey5hQCkCgr+SX1ANVET4QMkzLfU18ubUXc7W3zwt9hxN2G0Z
         JirkWDkJiyzg9bRMYt2UXjep2XU8A6n868Fqin2zcOwIXhOnnFdEY4ES9u+iFEbk5BTF
         N6oQuv5XimIlXzwN/h25A+QU3yC1NgRzfTmEHn64wSmLpGMk0MWN+OIOMyVZOyHYL2Bd
         DGigEO7jdKO5bbgy29eDgKhJA4COy8TO9DQtzeVSPITYHiYLuhue7EERXLyOuEGyqbzY
         vTBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143537; x=1798748337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4tCCarJbSflkGX+TBbePAim6V6ktpyg8RaWb2mBpUc=;
        b=2QZAWQSubrRe4FoqMkANtzb/b7/CXPrqfmTwg9yD/QJsmZHQOuySmy0ID1GYt21Mzn
         61ejVrewrQvQdJX7sAVLpKfe2HC/WWjN78iedDBv5VQVY/rj5UQj54I4K9eMZLH3U3XT
         KCxdIZfLf8m9QjgOLlNuEnOXtglIMMtfUd5prJrCUVgOBGwXMEhuM6fC0pJi9IaygMAq
         0qADbPkt1+HDl13GavV5NBJFdiWcTcpVXAAoPlcZfpJqzAMzCr3aIw+K8pXIiYnHLO8F
         i4IGWw0/MOpnSkdFwvffrzBWsiNljh16s7xqzO8O74XyOuouiykVZcW7QAyyX16QWyuZ
         5I/g==
X-Forwarded-Encrypted: i=1; AL+hErH4iwfRAWr501/IsiqgznOgJz4WVHaS7LW1EKy+wi7vAMk/iIKjBEoJ2fC9QDrk+O4YhsOwjeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBdLA5rnm76/PrlaSE8bT0k6JbqWiUJvwSuMFJHOWsdirVAykk
	1Ws0S0IDVANvWcpQOFD+VBs3l5ZdmnXLFvh4gMVuRn5JBetx0KX8n3k=
X-Gm-Gg: AZFdTZd4VlIDQqQgdAAmT40IRXpuFvFWSjfZBnUGd0MtrBcdaF+f7+tEKxHOBBZJG4/
	JhXruN+IyXQQgG0tTx6alAEQNKh9k2fVdnATooAEIkkuWn4X1uOe90RZXm4YaW0VSumLKpl9/KJ
	JeteITd3+TiFus4sHVhUq3FTHQ1FSmqdVm8C+EPT5mwP0MCCZROM+Vht1+CzzPz8sgcdBiM/29q
	Ws0/CbkMOhe/11R/diqI6+cr+vDXupu8hcWaCfeYItEhgopTIDSUuqo0t0K5lWzyPofIOHruE+L
	s49VcKpZe7wAt4iT1NZTWZVG7NHnIO+AOFuA3m7Ic6uqPuOoNPr0EaDI2K4PwDvTUSH3cNzj+3N
	s4cdyUsRx/UzLkF0KAtXcDZ+TWzYC1PmIX7PglBSHJYgmtleZ+4MmXQd9jpg9KO06m/xj1Z9SdD
	EOLmqRBFnofnK6wn+AsunYVGYleoI+aJQvm+oOuFtcmjvigdoxm0AN9PuskHoRpHmi5rS7qlxgz
	jNmlwn4EUFMkERgwqw07X9PUPG9JZipOcJavMRTNkcXLB0fjJDKalSd0Gv5JziOAPGY2hAIlB50
	9IMUGkSyA3GcFyTojxsQOv+Se6qRcnKwJ3JH07SaW46YgL7QxExlqckYog==
X-Received: by 2002:a05:6000:2383:b0:4ef:d4dd:44a6 with SMTP id ffacd0b85a97d-4effbcc1efemr17537287f8f.30.1798143536975;
        Thu, 24 Dec 2026 12:18:56 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm37489017f8f.30.2026.12.24.12.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:18:56 -0800 (PST)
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
Subject: [PATCH v2 2/2] perf: Fix use-after-free of ctx->task in perf_event_addr_filters_apply()
Date: Thu, 24 Dec 2026 20:18:46 +0000
Message-ID: <20261224201846.3749435-3-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224201846.3749435-1-tristmd@gmail.com>
References: <20261224201846.3749435-1-tristmd@gmail.com>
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
index ab9334b2847d0..0224cd1863651 100644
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

