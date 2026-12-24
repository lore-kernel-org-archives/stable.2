Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143538;
	b=44HdcSJ2OBFkpXSUhGyuVz8WYiREZOFJ1BBffC433Pu7P/eK24O8RVfnxZLpT1D89y8u
	 nucebBiFJRr9eEzf6v9M856tgewXG1M2cqcRFTHFQdZXLXnPM7e11x2DmPYQpLsHom8NC
	 P2vmzZR2GgWuqx0Swe3pO0xpIYbpXbosf+P6idxpZGJ9BijvLt0GXU1cuZiwpIjWfCKTl
	 YVghVCHT4lmXRGwAa/wiM2BxVRwh2OZAk6a/F8xLqO4j4/SgYyRdXdzA3l9JyNaLGnApg
	 0odHs6P8k0HkSt9q1ECaw5suASEAEQDYQ8WnTipx4pSUnt0YWqFeuJI/T40uLasJ3CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5fLpwtYwnqZsWe+Glu7aOtxLy9pZwUHkboacYo2HCjg=;
	b=gQqfT2Q4w+WYrQqxnPuHEA0w7IDH2FExlCvkxU9i02X37+YusQ/xSH4HT4HydrrfQaaP
	 4M1qtZ/OJtPq6KTxrcioNCZZEGq7phoryC4t3cGEJdQSvRK1Y6GP1UbKKem7S6h608u+j
	 4TReSQMRVx6WM2DhqtI+JNAkDPaaIdfBIm8AaSC+z7V3mlC9J2bCx50ZK+kojhgrTDJUl
	 ebtbp4Bom9XDdxtvdjUW+f0n7pL691YMQGl8BhwB0hNhUgYYRXKIxZofledFKoRiRIgGf
	 8w/9gjl/ofXngCkv9jsXy2+Wpt8tILJqC5W3XdIaX2xgPxs0i0/UaqNv+GudcqHL2/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BORoGYKO;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2546E606A327
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2546E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BORoGYKO
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so21316515e9.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143536; x=1798748336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fLpwtYwnqZsWe+Glu7aOtxLy9pZwUHkboacYo2HCjg=;
        b=BORoGYKO9+UaHcAoQEIHscg1L2ey3pBr1fnEL+7qTk7SlB4uScPssH61sGYR6aWHwl
         l4hJ92w5/DSQbq/XrcnxSegNRfl/OTpxA0iKNVoHBiRnIUmKPg6t4fyYM8etYRuIs6Be
         gfijDkfT8kTIMRP9nNCCJ1AWipVtI0NRrJkJgXDN3FN3V+vrkQzOpCiSpIJOCqQHnveJ
         jedrjkWZquCERMHFPzwmQh7CQrgN2PIxgmws4Rsvv9L0X0HxEzT8P1MQH337lBIHLwYT
         6CjSU0eXHgd5qY/31BfeXwiOJbWO+pd4bdbsPBjzVUEJHPS2jmD7LFAtMnb99wDP//Hx
         s9Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143536; x=1798748336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fLpwtYwnqZsWe+Glu7aOtxLy9pZwUHkboacYo2HCjg=;
        b=eVmn6b/DZdYQftinEqVfh4enYHwjcU4Ymhn1ye1ImiwFx32WrrWSD+Ky8IKl63fobr
         maLU6x8B2xWngHOJmCc33Ufs6GnpvG39Yof3jWD3fYJVYdrXBnExxYTWhQ6HYLbZnq1u
         PEy63MG9B47HpeVV+MouzWt3Sd8l7YGsLgK7qY/w0x9J7wIri8Vaw/raifJZZi4RsAb3
         35Ojm5ZpTJcGEtD43qXILtY34mMwHKhde33p0mDmBnu5JODJz/p3fBYx+VpwGdxV6Z1k
         3F+949qsDdvRKrqu+uN0WJ4zTRhr07vlA0OYymsoABmUM/njiwNPu3tl7uWHO91GfLq6
         kCfw==
X-Forwarded-Encrypted: i=1; AL+hErEkVYTd8X9Rgy7VktUEZkiu6iAcEf6jB1QCrXIkrIDfil4clwIbUMAsvQiP/I7nSBiGpX/eTXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZUG/vqtvAuAD7xDrDk5wzt/nUwksdVgrusHq11Yp+6r/t46rp
	iZSarAAqRcWyl/GpKHzZNkPVuvXTJrJtN9pFv41TKGTNT1d6EdXKxWc=
X-Gm-Gg: AZFdTZeglPfZUZt9GZlOk859/1t2ly7V6MAUIACmNcbMSoTUNj+Z9RIucRTcjMj/7RZ
	BR1rA561X0QJICunrFvr1hF1jxeWGzJQmtsav0SoAz81X3AqIgc5aVzefrRctB+PaooHa9AE5se
	uYH48UqWcb6Czqb9S1WfdwzmxNzxaBG9z6j3j+AfoqZRNHN5jUjDk52Uz08j9iXTlbmL7GmAM+0
	5br6lxy8fBLmkZ+QQsWJjl/Bn5tSxbzVHS1r25UjThMxkXodbUJsAgDnPu3NrGnjJJ/q5hbxL6J
	yRnxAxgMRVZ8qwj9ADIIoHNQs53IgwH4JxPDwcgOunK6Is4HQBVdqoqM7EYig6B9bzzppBZ6SFM
	VmfI8iTEaQFYWPpe4fT+fIg98NP9tXLd1NGRL9xZcQkf2aO6HBLcycbdV3x52bOhFJq6pRIcNCy
	q2Qfm+o83nBSfTa724KJRK4Qb0Qo0iVhJtZC2a2VVt2lFqmJujzVsZdNNxOIDznmjdAJv9GbrGv
	OUw3cM9UpW/AvK6S+hQxIcoAD08MzG3oztJZKTI0KtLm4JpnXbzqp8pfco1zn6SUvc4eKchk9I+
	iTLkWF0EQFtZFkcxBMN9u6sATnBzLD6N2fhu
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id 5b1f17b1804b1-4bdcf8a25f9mr156701015e9.15.1798143536487;
        Thu, 24 Dec 2026 12:18:56 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm37489017f8f.30.2026.12.24.12.18.55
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
Subject: [PATCH v2 1/2] perf: Fix use-after-free of ctx->task in perf_install_in_context()
Date: Thu, 24 Dec 2026 20:18:45 +0000
Message-ID: <20261224201846.3749435-2-tristmd@gmail.com>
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

perf_install_in_context() reads ctx->task without taking a reference
and passes the pointer to task_function_call(), which reads task_cpu()
on every round of its retry loop.

ctx::mutex, which the callers hold, does not keep that task around.
perf_event_context_sched_out() hands a context to the next task without
taking ctx::mutex when the two contexts are clones of each other.  The
original task can then exit and be freed while perf_install_in_context()
still passes the stale pointer to task_function_call().  The reload of
ctx->task under ctx::lock has the same problem once the lock is dropped
for the "goto again" path.

Commit 6f85bca6e8f03 ("perf: Fix use-after-free read of ctx->task in
event_function_call()") fixed the same class of issue in
event_function_call() but did not touch perf_install_in_context().

While the pin_count mechanism may prevent context_equiv() from allowing
the swap in some cases, the reference on the task is the correct fix
regardless: pin_count is a performance optimization, not a lifetime
guarantee.

Reload ctx->task under ctx::lock and hold a reference on the task
across each call to task_function_call().

Fixes: 0017960f38a2 ("perf/core: Collapse common IPI pattern")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d9fad65f4c40b..ab9334b2847d0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -3264,18 +3264,33 @@ perf_install_in_context(struct perf_event_context *ctx,
 	 * store.
 	 */
 	smp_mb();
+
+	/*
+	 * Reload ctx->task under ctx::lock and take a reference on it.
+	 * A concurrent perf_event_context_sched_out() can swap ctx->task
+	 * without ctx::mutex when contexts are clones, and the original
+	 * task can exit and be freed.  See commit 6f85bca6e8f03 for the
+	 * same fix in event_function_call().
+	 */
+	raw_spin_lock_irq(&ctx->lock);
+	task = ctx->task;
+	if (WARN_ON_ONCE(task == TASK_TOMBSTONE)) {
+		raw_spin_unlock_irq(&ctx->lock);
+		return;
+	}
+	get_task_struct(task);
+	raw_spin_unlock_irq(&ctx->lock);
+
 again:
-	if (!task_function_call(task, __perf_install_in_context, event))
+	if (!task_function_call(task, __perf_install_in_context, event)) {
+		put_task_struct(task);
 		return;
+	}
 
 	raw_spin_lock_irq(&ctx->lock);
+	put_task_struct(task);
 	task = ctx->task;
 	if (WARN_ON_ONCE(task == TASK_TOMBSTONE)) {
-		/*
-		 * Cannot happen because we already checked above (which also
-		 * cannot happen), and we hold ctx->mutex, which serializes us
-		 * against perf_event_exit_task_context().
-		 */
 		raw_spin_unlock_irq(&ctx->lock);
 		return;
 	}
@@ -3284,6 +3299,7 @@ perf_install_in_context(struct perf_event_context *ctx,
 	 * thus we can safely install the event.
 	 */
 	if (task_curr(task)) {
+		get_task_struct(task);
 		raw_spin_unlock_irq(&ctx->lock);
 		goto again;
 	}
-- 
2.47.3

