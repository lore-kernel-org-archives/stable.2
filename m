Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122518;
	b=jhd7SHRDNpFNNLGWkla3A4V3ynGJHN7fCZ6PZsMrGkHlmOwop4/6Ih/M8aiRLgODz4v/
	 uYwNYuI6W1a/1UwdP8NyHOdFiqoirQQ/kZ4qIAzHzNbAr1Y/3L6dHoi4Kl4SQ4HyVdP6Z
	 Q3k0rWJpUxdajd4N/L1mbHa18wczj7GI5xVVqd8dd0drauzEcKdNxsZlqYrtMNu8JxpUr
	 km80xU1OGCdAJX6rMEiqSStZ6HPDOno+AWF01Fd2A+rCAxAzPLACngIndCHCeMTh7r4mx
	 rWc5ruc/4hVT0xw3ddJ3j0dbS8XUiiCLRQtsnIGxVDCainaaE+39/5JfaPfARIg+gtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OBnn3tdhGg0hKj9rwoticIMzdXJtX23xFz9gKRoVPg0=;
	b=bKNUhUMDCrg5JrluXZG64U496gasnTFmdsk7172epDnU4Wf/lOua9pi/QlOZl3Fc8hv2
	 aYcgpmflNlJIS/PYxQ7Ko+WtSJnLl8gyK4BrXZ7zZpEVasEzbI2x4eB6kHZLIAXXK9QxV
	 X8PxhcaZ3AmedtEMWMZudqCzHMjqR7gXQW29eOE77LkmIFw7BCNkHhcHrzI2RHuW2lIhX
	 e4GMJBwbDAPSiPoFiM6GTBi05EIObBKbQ05fp7yIEfodWNPpPTW0wNodW/VaAYz5HndaE
	 YnoJpSrVaY/EpPMnxcuZGlYUDnvkJpCMCJu+U92woPxjp20rnxcPt+lYooMr43ayU5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9Lp7fz6;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC97606A324
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 14:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC97606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9Lp7fz6
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso22271355e9.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798122517; x=1798727317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OBnn3tdhGg0hKj9rwoticIMzdXJtX23xFz9gKRoVPg0=;
        b=p9Lp7fz6U5LWbjYBzRvGc6W2cTYLFeUHXmywhvSkPhdm4IT2zN2xQbVPES+cijR3ye
         3gqLUGHmY/qTqzFCy/sdgQGdMqJJG6nE2+npIM091rDI/Xz+oEstmub09gixoVgIiIwa
         ZX2CSz5DVX5FnXIAxZHbR4o+GT4YnGoc1KT7iCdzSudpMlqA/l4gty6ci1K+HVfx3d+b
         g59DdIHwj/wPJKdk0i8TcqFz8eevU4CLWjj7pyME3yIADvaG+T/XqgkRfata4iIOeL0F
         3iYvvvpna7toVeJEE8DN8H3YOSkLPX4OJuCIBsL9eU4tObMiVnW/5y3C93aHlycYZtaE
         9j2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122517; x=1798727317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OBnn3tdhGg0hKj9rwoticIMzdXJtX23xFz9gKRoVPg0=;
        b=U+vd9OrFTw9GU2TP2iqewV3qfZTYPF81Ua4fJhOIpjmpHk8/TXij4gawPYNN1vQi9w
         e4DjkqEkufseDRX4qHgiQf8BP5KnwCvjXP6e1lC0h5l6Uml2VKtGk957T1Mdjo9QJAUA
         QZzWGnuO/i137MQ7QPP1llzxor4TkRisbCw+wLbVUju7eyoG+hMqN72ZW6sWYP6CmhTc
         wCPiu5+TjvFnpuo9QgIuI2qBEZwBZZdcD6xXw5UAT3WmUaQn4fz7Gdpl45B5L4EE6dqm
         LmogpCWLMd8wbh7PhHuowUEpLY3ru+06HznzfgEUBAOFL2Vk7SJEEn7I64GVBMibAQFq
         Msaw==
X-Forwarded-Encrypted: i=1; AL+hErEPP05d/duJ4YCKnlDmFRJ4jJvk5Kr4LkqatR+rXQAGWzWWLxb3p1LEcpMQGv1h+gtVsJA7qo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoN7oSk3a1YhFiZwvpnzYEmAMibZxTXKl5PfTkWYAIMoYZ89n9
	/EFiQb9xgYLJGVZnfME1QQPcUkAMiKjdPniwaibskHt9AF23a4UcEPo=
X-Gm-Gg: AZFdTZessrm7QYlG+gZdHsCD2c/z16ITDox4O5EW33B+/k+muPEuhx0jew+O8UFvPNp
	yDFSxOl+Iypyn5fMRQKBl++CB8wEAqW5UpS8bpCmfEisqBPqve/xcWduf9vrcbp8HsWCBC0yC1r
	bjhvuIlBQNMt7Kz8oqXo6HlhEgymx5esP7QP2wqz+wMKOZgpUIh2ffEPrCw/hlb0X+3JyrEA5BW
	PlzjqSCmzNaJK/U28O4+2Lkld+oS9YX6ieAA8pMbS5Sd9ZH+83iAy7ckB6Kcs69Z2Obd3bFPsE8
	aaZQ+ko6k6OjlXcHkP6AUEqJdddV/Q7Nq0fU+hDeFBTCMFVujwLtqzC5FMlrNs5qlc0shyVVbb6
	nwn9j4wweY/Zklur7yDpvRcQCm+Nry7KbRDUL5WZKxOWhJAT27UvB6HoqsWHGjjQ1wqyL1GUhsC
	sJ4YugyuXB2DpDIrfo4tMwsWQSZDbuI8O7yodZH8RQpfy5EyqWk9YEDlOLv1nBx7TLt28ZKE+P+
	og0FEvJcL7PKPaPlHvJv143EsqkN5xG4r9d4Fa8aZ+FAoSpqlzqw7ae8L87X/3oj/OXvF9w7RtE
	DgIGch1GfjPgMdlZpNs0U592S9NX6LwykH6T
X-Received: by 2002:a05:600c:3e85:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bdcf8d67e4mr156152985e9.21.1798122516753;
        Thu, 24 Dec 2026 06:28:36 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm6314309f8f.2.2026.12.24.06.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:28:36 -0800 (PST)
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
Subject: [PATCH 1/2] perf: Fix use-after-free of ctx->task in perf_install_in_context()
Date: Thu, 24 Dec 2026 14:28:26 +0000
Message-ID: <20261224142827.762700-2-tristmd@gmail.com>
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

