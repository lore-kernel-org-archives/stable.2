Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478740;
	b=SRdpEuEW6e/+otLPcuIEjj+Ath7hTq6Ed7QFpGqSWv0ttgiMTkwVcHhx4+2riBYWZ1uW
	 PGKJRg0NTpkwgR+5ZZT5UrKnUSZ87+nDD8/Qbm08cEVy5NpAowaPXMIY8ryhzzau+r88x
	 SuQ9oV0+ZN9i8pGjf8ZV3zGz6LclLDv7VTt7v0jVGWd6Tu1tnDsNtwWnbQJiSj10q7Jqz
	 I2Z3Jn40cLM5jvwADswzwNYVCpKX2qNEn9AoNxGeCeVCmoE3pJjVXgLwysovS8V4hxWQa
	 1q5jbr4US4mjAgVFrgT4RAxXLq4YnqXJWwsUabJJf5I3zqHLqwmuwoK1ruzTpmEVy1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8xXH9zPUZPUKMSJpLYB+zwYvmsH0S8wv/FpYjxJWveQ=;
	b=VqWnb/UzfJGRAcCPohDtITuLrta159iPVTi1alBpfu14RNxXI8VaXn3wtBr7FJoY25Ol
	 VGFqPbQbi7xzBEu5flQ7KS6aRae/beMEhxlqvkGq9+Du7ugtsoFuT2aCRP3Y94MtyD+8j
	 GIv/Y64mNiEKjbEvE4fTJXNYjDZMtx2Bw47mIYSMbr/MIMjqtn7RB7hkGwMvUj8QgRlvx
	 aIvci32jRjSvKtM4RLA2aaKoQ9HWm0LaX0tKga+TTew9PSBPaSNjJnk+Kw+9/AQP13cdU
	 f+u3r2ccJwauZPlcNkIK/C8jfuTzt1XMylnrN4aldotsQqsDxnPD4Y1ywx/gQbuCI/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=amn2D2HL;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137C4606A324
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 137C4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=amn2D2HL
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4cf8e45c10fso307074fac.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478739; x=1798083539; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xXH9zPUZPUKMSJpLYB+zwYvmsH0S8wv/FpYjxJWveQ=;
        b=amn2D2HL7szYVZVWujFtfKLxrtnyIqWwkQIknm+sRJfE5JnZav8mRNLi4fILxx3KJP
         1Vo7xJd685/SWJS93fkocj2laCp8lsRv03zV4KBE0i64nbQjLKHomEc7ugMAKFi+QPKB
         8gARwsepAC3D0YmREntPlsVtLAp9ksn8x7cWMZNjVgN/KCwznSod6dBsq/d7XYFcFn9u
         4HmqF74B6GxQd/DQ39a6NplXkN+xVdVO+4aTCG6fRHaGAkxgKEmKg7gUUlDKecYdZVNz
         EkXc7ItKC+4hM7D9xeW964BOS+ABPMchcZ8U5Cbqei+Ql4j+n7zYCJjfgCDSmnNOvMDn
         wE6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478739; x=1798083539;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8xXH9zPUZPUKMSJpLYB+zwYvmsH0S8wv/FpYjxJWveQ=;
        b=Hu1QgXS99BIelCW4Dae1bl9Vp0HE7Qmx8kt74rvDOnvzVxZjHr+2KGgxZEiBnCC782
         f5hJN1wlT6BpH3sNOTlRtEFU1ESbS46otLk2Uf4u3P6CKJJHXHaGZU6XLdNraEnob+xa
         DCHgaF765G4yPM4uCdb71DUjznIlxqT+X7i5AfaU2X077bGJTA3akwbG6x1M712QQh2V
         N2+1zF7alzxQ0EBLmGfJr2mmqK70XsL2+N79jUqISgEMgIq30n2vRiDtxYOA/9ZeXXwI
         UoylY6KxCapNPgOrTr7BlHzcdMldBNDWRkvZseLfA1fpvpTxU3/Rr0pJBnPjtYggyYEY
         dhFA==
X-Forwarded-Encrypted: i=1; AL+hErFxXjXCjKg3myWCM5Nk9D62DltoV6BAGSUOz0Qcz1Kg7VotGBO0iRlqvfjDej5jbumUHCQ5+gM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmXQTP6TQLyapEjKPB6ouD0taIK6Q6ZYoS8jsXCbQlv6hhoxyp
	ldTyVCcaxZAKzYFzPsdck/qxt01VsRq87oaCt5UZDFZE3vpZM/WvUZNrJ9x+NWeK2HZDN0+K/0O
	d/akvk0GArp/jXuMlQg==
X-Received: from oabfp9.prod.google.com ([2002:a05:6870:6589:b0:4f8:1e32:ca61])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:d150:b0:49e:377b:3270 with SMTP id 586e51a60fabf-50c8f79c0f0mr314779fac.44.1797478738795;
 Wed, 16 Dec 2026 19:38:58 -0800 (PST)
Date: Thu, 17 Dec 2026 03:38:38 +0000
In-Reply-To: <20261217033839.4044509-1-tsehanlin@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217033839.4044509-1-tsehanlin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217033839.4044509-4-tsehanlin@google.com>
Subject: [PATCH v2 3/4] perf/core: Fix unsigned underflow and race in wakeup check
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, David Laight <david.laight.linux@gmail.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Hans Lin <tsehanlin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In __perf_output_begin(), the local variable 'head' is declared as
unsigned long while rb->wakeup is local_t (long) and rb->watermark is
long. As a result, 'head - local_read(&rb->wakeup)' promotes to unsigned
long and the comparison against rb->watermark is unsigned.

Because __perf_output_begin() only disables preemption, a nested IRQ or
NMI perf event (such as an x86 PMU NMI or an ARM64 PMU pseudo-NMI) can
preempt an outer event between reserving rb->head and updating
rb->wakeup (with initial rb->wakeup = 0 and W > 64):

  Outer event                     Nested IRQ/NMI event
  -----------                     --------------------
  head = W - 16
  local_try_cmpxchg(&rb->head,
                    &offset, head)
                                  head = W + 64
                                  local_try_cmpxchg(&rb->head,
                                                    &offset, head)
                                  head - wakeup (W + 64) > W
                                  rb->wakeup += W  (now W)
  head - local_read(&rb->wakeup)
    => (unsigned long)(W - 16 - W)
    => ULONG_MAX - 15 > W (true!)
  rb->wakeup += W  (now 2 * W > rb->head)

Once rb->wakeup advances past rb->head, every subsequent sample on that
CPU underflows 'head - local_read(&rb->wakeup)', adds another
rb->watermark to rb->wakeup, and causes perf_output_put_handle() to
observe 'handle->wakeup != local_read(&rb->wakeup)' and trigger
perf_output_wakeup() on every sample until recording stops.

Even with a signed comparison, an IRQ or NMI can also preempt between
local_read(&rb->wakeup) and local_add(rb->watermark, &rb->wakeup) when
both events cross the watermark, causing both to add rb->watermark and
skip a wakeup cycle.

Read rb->wakeup into a local variable, cast (head - wakeup) to long
before comparing against rb->watermark, and update rb->wakeup with
local_cmpxchg() using unsigned addition to avoid signed overflow when
rb->wakeup wraps LONG_MAX. If a nested IRQ/NMI already updated
rb->wakeup, the outer local_cmpxchg() fails cleanly without advancing
rb->wakeup twice, and perf_output_put_handle() still observes
handle->wakeup != local_read(&rb->wakeup) to wake userspace.

Verified on ARM64 hardware with pseudo-NMI enabled under high-frequency
perf sampling combining software context-switches with PMU events (4 MB
ring buffer, 2 MB watermark): wakeup-storm latching dropped from 13/20
runs (65%) before the fix to 0/20 runs (0%) after the fix.

Root-cause analysis and this changelog were prepared with assistance
from an AI coding assistant (Google Gemini).

Fixes: adb8e118f288 ("perf: Fix wakeup storm for RO mmap()s")
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/ring_buffer.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index 1f30fc1bff3e..8715dec98ff0 100644
--- a/kernel/events/ring_buffer.c
+++ b/kernel/events/ring_buffer.c
@@ -157,6 +157,7 @@ __perf_output_begin(struct perf_output_handle *handle,
 {
 	struct perf_buffer *rb;
 	unsigned long tail, offset, head;
+	long wakeup;
 	int have_lost, page_shift;
 	struct {
 		struct perf_event_header header;
@@ -235,8 +236,10 @@ __perf_output_begin(struct perf_output_handle *handle,
 	 * none of the data stores below can be lifted up by the compiler.
 	 */
 
-	if (unlikely(head - local_read(&rb->wakeup) > rb->watermark))
-		local_add(rb->watermark, &rb->wakeup);
+	wakeup = local_read(&rb->wakeup);
+	if (unlikely((long)(head - wakeup) > rb->watermark))
+		local_cmpxchg(&rb->wakeup, wakeup,
+			      (unsigned long)wakeup + rb->watermark);
 
 	page_shift = PAGE_SHIFT + page_order(rb);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

