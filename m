Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961417;
	b=tDtlumBjEVbnVDS805Kb2aFQoPNSi3q5VFNpvhQ9/25EUXj6KJPaRG7GLLMBg6Tcss1Y
	 Tk5D5dMUg7+eFrkCoP/DN2GxDFluoi/9Y/i5I48Io8VXn9LJ8Ne6CkAK/y3BQmZfdIrfO
	 pdw+BXIRTR1Fs31TNkiFWHwk/Hda+iFI66Sg7pBpgwvw8pSwLpuypm0rl5hMSwO1Yq7yt
	 +vXH+M+McufdS4R20D8S3dZm0XBSALnjoiI+PmDB/WhHrTzR6mI+ThxZUvJOq8FZRrOFT
	 XByLtKJN2j11yynuaPyB159iUMsbl8O3T5ddpACA/u1WhWiZRB0ElrUgWhQxIB6phLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wpXfuzno+b0m9WW7VXMH5dPA3HwOH3p4pIxEr0lB5xA=;
	b=QLHMSqIjKS+UuAx4VLanQpxYOtUn0eLB/G6zTuslMfF4+pkQji+t+KenTl784Ad8UAoo
	 4Lm+4MxHmZZu2UyohRDu0pI11+3CiSiRNqDDg3wjJSXJALEb6eyo1WUM1JE0E+pU0WVKW
	 dRcvfhSe68D4PpWoV7i2CEomHw7qrDPbk7TAQjFm5WzhVjI4RSOdDW9axgBsTx4gOI86x
	 ja1gslOM1zNVpyZ8rMrLz7iPVWqq49mweuo3bJlbGsNSGJvDcXfvkiCH9hcPKYwirVg7r
	 BvMnN4YbPyeNh8y4iasUAopSS41WjqfMjifHQq0bMkU0MaJ+CjSKl51i8jD7WirpuTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D3SYNosm;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6F7606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D3SYNosm
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so390338a12.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796961416; x=1797566216; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wpXfuzno+b0m9WW7VXMH5dPA3HwOH3p4pIxEr0lB5xA=;
        b=D3SYNosmg6VitrNPnkCce8ruJe080RaecuYihNEMOJSlVPWmUrS4jCdtsSKOWAvU9j
         wjjjT4hv1Odx8NpVBIqvuuqPwS9lnzuu3iceKxX92NhKhJuj+h6XXWZGKjxY9NBnw36Z
         zttrZu98elO96iORO8xJfnixq3arq4ot/wp5CbXy1Gyi8EMeS7Shjb32CnygqQgbyYq0
         bgpBh6YoXMT/8TmtXV3Jfo3j3nv3Tx83d0dkod4dR+sxk2SSAA4Ul60Ko4w5MkVnsBiZ
         kwzaRt2R3L8qv6lEqX+a2g3B1VxtRlTTvCtUJVzDf0L2pSgWRoZPL+BSlqS9/C6uYmCe
         NeLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961416; x=1797566216;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wpXfuzno+b0m9WW7VXMH5dPA3HwOH3p4pIxEr0lB5xA=;
        b=vsrSZ++qVX9IE8PurhlR+Lx/2vZa4kt4Bv2EVAj6ifJa/8fqR6LgnF4KtscsBU9J/G
         x9TMo0ez8F6xrQVXzW9ati8FmhNGCZhsexs/rd1qgmeTgUnoH8VepUObhtJ5wAZ+gmUv
         qKyNBKztuBpifSmL3SQESg1uOkteCxYGmFO1GSLRYQRygtuhC4oMuf+65lH9jG/uN30s
         V/zu3NdCsvCkfArWOngJq0e7sxC0IdDyy4CkbHiHdTz/VQB0vfv9EdHv3vwuxOkEntWu
         cEG9DwHRUR9bxX/OH/XkdfLTea3ibdNhPBUzOCobzy0JUvIBUgRZH+qqtKCREosZMP7p
         aHQg==
X-Forwarded-Encrypted: i=1; AL+hErH7NT4SssOuEyL6QuLCwgEsAsnDc3bdsQEFQ6jc8Y+5Q+s/zDo5rY7O28/h9wIjFvMwei9dHic=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oJaPodeBdOdODumiMUf/PpD5sbZCvM1KT9Yi/W+v+cVCe7RPY
	LcxA0uC8/zVjwFOgBBKq859ohGj2mueWeOQuj+ITvzr+0A5EFYbDPI6oSUcPCBUJwzG/AVtbmg+
	XH877bMNuRYOa2bDTtg==
X-Received: from pgbeu26.prod.google.com ([2002:a05:6a02:479a:b0:ce1:6357:b0fc])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:ed12:b0:41b:352d:8496 with SMTP id adf61e73a8af0-41f31e8acabmr1555417637.45.1796961416002;
 Thu, 10 Dec 2026 19:56:56 -0800 (PST)
Date: Fri, 11 Dec 2026 03:56:30 +0000
In-Reply-To: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211035632.2181390-2-tsehanlin@google.com>
Subject: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Hans Lin <tsehanlin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In perf_mmap_rb(), event->attr.wakeup_watermark (__u32) is passed
unvalidated to rb_alloc(), which currently accepts a signed long
watermark and forwards it to ring_buffer_init().

On 32-bit kernels, any wakeup_watermark >= 0x80000000 converts to a
negative long. ring_buffer_init() then computes min(max_size, watermark)
as a signed comparison, storing a negative value in rb->watermark
instead of clamping it to max_size.

Change the watermark parameter of rb_alloc() and ring_buffer_init() (and
max_size in ring_buffer_init()) to unsigned long, and clamp rb->watermark
to LONG_MAX as well. This keeps the clamping unsigned and ensures
rb->watermark is always non-negative (<= min(max_size, LONG_MAX)) on
both 32-bit and 64-bit kernels.

Analysis and this changelog were prepared with assistance from an AI
coding assistant (Google Gemini).

Fixes: d57e34fdd60b ("perf: Simplify the ring-buffer logic: make perf_buffer_alloc() do everything needed")
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/internal.h    |  2 +-
 kernel/events/ring_buffer.c | 13 ++++++++-----
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/kernel/events/internal.h b/kernel/events/internal.h
index c03c4f2eea57..e9bddd0fea11 100644
--- a/kernel/events/internal.h
+++ b/kernel/events/internal.h
@@ -80,7 +80,7 @@ static inline void rb_toggle_paused(struct perf_buffer *rb, bool pause)
 }
 
 extern struct perf_buffer *
-rb_alloc(int nr_pages, long watermark, int cpu, int flags);
+rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags);
 extern void perf_event_wakeup(struct perf_event *event);
 extern int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
 			pgoff_t pgoff, int nr_pages, long watermark, int flags);
diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index 95f4fbdfd276..39448cdf758c 100644
--- a/kernel/events/ring_buffer.c
+++ b/kernel/events/ring_buffer.c
@@ -311,12 +311,13 @@ void perf_output_end(struct perf_output_handle *handle)
 }
 
 static void
-ring_buffer_init(struct perf_buffer *rb, long watermark, int flags)
+ring_buffer_init(struct perf_buffer *rb, unsigned long watermark, int flags)
 {
-	long max_size = perf_data_size(rb);
+	unsigned long max_size = perf_data_size(rb);
 
 	if (watermark)
-		rb->watermark = min(max_size, watermark);
+		rb->watermark = min3(max_size, watermark,
+				     (unsigned long)LONG_MAX);
 
 	if (!rb->watermark)
 		rb->watermark = max_size / 2;
@@ -827,7 +828,8 @@ static void perf_mmap_free_page(void *addr)
 	__free_page(page);
 }
 
-struct perf_buffer *rb_alloc(int nr_pages, long watermark, int cpu, int flags)
+struct perf_buffer *
+rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags)
 {
 	struct perf_buffer *rb;
 	unsigned long size;
@@ -909,7 +911,8 @@ void rb_free(struct perf_buffer *rb)
 	schedule_work(&rb->work);
 }
 
-struct perf_buffer *rb_alloc(int nr_pages, long watermark, int cpu, int flags)
+struct perf_buffer *
+rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags)
 {
 	struct perf_buffer *rb;
 	unsigned long size;
-- 
2.56.1.987.g2ec0ab4260-goog

