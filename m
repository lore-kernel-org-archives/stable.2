Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149470;
	b=YVKQmZmGLA5b9Pspt9Y/bZWyZUM7WyXPwLVuPeZrHd0bTe/i65xwDOm9DqPvW/30DxX5
	 2oQgK5Edz6YMk8YzhS5Y4FII4wrRnZXgz3wAjdPTDLV+wSBr9TXrYu6dkxjGDQpiWyf9r
	 pHnhkq0gUnin3JkF0j12WtTizQxDueBeD4BMYBwCbOrWWfW5XK7FbZEfUc75uVQ+gttBn
	 H+Vg4YzO/oD43fKg8ZsQ+oj9bLbCa913WcRhDihWeMQYpFRUcFkaRhOvufgjMWv41QiBJ
	 Gx/OJHWr6bmP7fByDaHuyq8sdyVVwVJu/Q7nq9HoL6MsmGCjCcpIvXTzKgVS3uOe4Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uD9kx8JV7pzEQ35b9dZpawazhKqjTc001TzrY2dCawo=;
	b=sUa6eDhxRtOP7MicgYvTQL9iLjvTLpD3P7IYkbvj16CUerxMaQtFjqbQJIEaAqNXNSBh
	 ZRhhig2SAYKxmr2X9ZsSZY47wmPa3X89dTMHKLzMGidafIWT6jEVdqhnmYul3SVcf3bKM
	 R3Ofd6BElkQYBVFnwrVK9UE+PeUxUMtjGI3VlU5ZEzD1V8T+tC3JP0JQsV5nVCWk/ZIFM
	 ckUiAF8RbARMmPj5c2F8X4TrzycAv2Bq1GnHUDISxfuISZ4Q6icj/JnW3nGv+XDKeYQ6y
	 nzUxHY7nzNNQocXVx3MNV5fulZeSsKR+VeOBR/T+O9pHYZzlXrQg3AvIWrm6FIqGw0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBEpPyV3;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52B7606A333
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C52B7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBEpPyV3
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so30047875e9.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149468; x=1798754268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uD9kx8JV7pzEQ35b9dZpawazhKqjTc001TzrY2dCawo=;
        b=vBEpPyV31Uv1wERoUFNkajhXTP1aUaHmrQPEXq96pCv+MhLVMwuKXpDjqTDqYQC8vy
         1LsgWsCouaS84+APQWrFlNuHvX9HXk4/fWZfMfE/YvzQpGEF4PZNUkffungpM0f6zf9D
         J6VemWLAe+uC/bkEOG1wviCux6X1HQ1ZrdkPU8ZO3vRBz/etVRKhmXxaQ9jbmPftEF/e
         LAjIeiYM+K4mMrmAReBWhyk/TP4CmIdPhOOs9aL1B2p12rw7w52DoV+iX3B6JyK+9DfL
         yi8/ePLxSU/5FXEhMwCz4VSVL2DrG7k4goTjTCGmjMlBgvCooc7pPGxY09vNKd1gICC/
         LW0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149468; x=1798754268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uD9kx8JV7pzEQ35b9dZpawazhKqjTc001TzrY2dCawo=;
        b=DmuXrVMkrmX7CHGoeMtro0k1pikV/hMJH6cdJ8WAj9Q+Pe+21teF+PvAnoSZfGzi/J
         lI6B8TZcmFS4wp2VhZcZe413a8zebQWqj5W4nSkxOE2UrMqGMNgYfjLYvE6K9Pd38DBi
         keXGnfWw/0+SFwlHDGxkyI7cKM3uL3VJ/J2DHslG+AUwOnKOqSPabZwdbeOhNKee0OPU
         oqzZESpHtbg323HxOpP3K7Ft5/6kpkve2EoRYiOXc2TwmvAtHrR1xfjqeOKMBvjxOvi1
         fC5Jwuf38XehydllUlP0jyxn7IaW+AaGb49+85wnn/Pn7aOeq/F/q/UQpdUcwwe5vEgs
         +A7g==
X-Forwarded-Encrypted: i=1; AL+hErFZYB6TiU2mlhxocSmdC1FnOnvjEwTEYg+kYYDpDe3wmYOt51v1BaIblS4tsWgoY7oPv7SB14k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtZ/Xo2j58tWMze/c8BpIzM+z7OxXGos98HRyWHmt4vBINW8M/
	vU0EAZ0Go2u7WVBpnH5epS2oNdGW65dgCmgnOv6B8zaRY8ATS3L1wy4=
X-Gm-Gg: AZFdTZeBZD5GuhwhZFN2+tAWR9095r4tjK9mAPK5oF3gnQl2PKoo63uIqBIWhntnTNa
	A2+Ox/xrg+c0CDtV3MviWlekiD5YAD5rhAFJSPrXzgvTC7JQHUJmnimA05zgCV7/BSIgKXxdiaM
	5hhph37vjdwbWUVG0E5D5Xf03ECGIzpYJwhpEqPpgIwa61BQSIg8PNwObfewBmvZEWhkn46YhKC
	z35A25k+ePNR2NcFOjeeK+64+pWppBg2QFTLjJngIF5uei9h5r0vRHshmQODNwAzvyuig6zKtKf
	APGjopBww/iaeKqu2Xy8NsKJAk/bkm6W/145nHIZwlE4E5jMk3vkhpU3NCSdrNFeqJXcMJCW/H7
	dee519ORGtNCCWgpilDDL0Erhr92yBkJKJ5dZqdZb+he5yVmBri63SGyegvv1T48tp3jevgODrN
	ZZwV3m0nKIZPX0SJvDQb3aRz5PL2kJmbQk9fIYU6hZHeFW5hFX9ClcrPBm5V9LXjmA+AemwpBKL
	wLCGGDD7Un2QkQ6Q6KUZDVhE2BehNha068JCLmpDzJRHbAShzwmWziGI8BHa+hXvc8SklVdXpE8
	3dPoUMFSnf5F7WcrWAVqSVhA1Ne0P5yEH7Oo
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr183575625e9.17.1798149467898;
        Thu, 24 Dec 2026 13:57:47 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm420444395e9.4.2026.12.24.13.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:57:47 -0800 (PST)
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
Subject: [PATCH v3 1/2] perf: Fix use-after-free of ctx->task in perf_install_in_context()
Date: Thu, 24 Dec 2026 21:57:37 +0000
Message-ID: <20261224215738.418632-2-tristmd@gmail.com>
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

perf_install_in_context() reads ctx->task without holding a reference
and passes the pointer to task_function_call(), which dereferences it
on every round of its retry loop.

Today, the callers of perf_install_in_context() obtain ctx through
find_get_context() which pins it (ctx->pin_count > 0).  A pinned
context prevents context_equiv() from allowing the clone-context swap,
so ctx->task cannot change behind our back through that path.

However, the reference pattern established by commit 6f85bca6e8f03
("perf: Fix use-after-free read of ctx->task in event_function_call()")
is the correct safety contract: hold ctx::lock while reading ctx->task,
then hold a task reference while using it outside the lock.
perf_install_in_context() should follow the same pattern rather than
relying on pin_count semantics that callers could change.

Reload ctx->task under ctx::lock and hold a reference on the task
across each call to task_function_call().

Fixes: 63cae12bce98 ("perf/core: Fix sys_perf_event_open() vs. hotplug")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 kernel/events/core.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d9fad65f4c40b..11c0991df8b1f 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -3264,18 +3264,33 @@ perf_install_in_context(struct perf_event_context *ctx,
 	 * store.
 	 */
 	smp_mb();
+
+	/*
+	 * Reload ctx->task under ctx::lock and take a reference on it.
+	 * Match the safety pattern from commit 6f85bca6e8f03
+	 * ("perf: Fix use-after-free read of ctx->task in
+	 * event_function_call()") instead of relying on pin_count
+	 * preventing the clone-context swap in context_equiv().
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

