Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306369;
	b=Ys3KcRdgYvrvyUkDkAMqGQDtqRgyVRA1Ej60KsrEhItofUBYAzBzInKnmvhFE2a2fWKh
	 hG0S8Y25mBVUL7/vbJOWZYpw5GODWkEdSecII/0XcID2Umd2MCbcNTEPdMEc7AfRlwLgf
	 cz2kgji4sllEoRKaML8gp4Xw66Wd0ImMFKg9PLm0sCKGaQWYSsh92azJVlYnpAupNmGhI
	 xJ8Ih5Xa9fur2mldu8Vlh5TdV30oqKrk9706XL6onlNxBw+oQyFZmhLc68s9o8UBagvdE
	 g7BdPdRSNfeNlOwqndQPajOBl9+hJhTN161icWra5N9wY1zrQxbJsayduuNdkprR2Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2HF3q5L0lTfXpnu3SLBbxojhXDbALCnY7WPsiOxgaEc=;
	b=5oCbf4O7Hh9I4yGuWdNQjtzvyLigAlgT/IJpM9GrbqddlhwdFBzCB4HeVrQoP4/cVhrR
	 WbvFeyEk9Gdopd5bd614lF/nj3dkYaEyI/xM5iUfmsjsgGqYaTwOqPABO+x1RIfaEsKRK
	 l/OsDoSCzo4o4n/P60tI1VihENyPkUZ+DsuYYR2Ekov8qJ6lXooaq54s4Zdf0HGB24Q08
	 JQGCGmcB+mgZO6WiyS4QTPPTiz1B+tv1tmtgKzo80lqdtMJ6qjKvs4+TcM1gefJME3EeI
	 Qncstlj6vYwa50VIvNj70gyVeaRXTfaTl7fB7/3kukJcoK1kjlZ5RjwtoqGkaSdl8Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQA2XW6U;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB030606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 03:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB030606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQA2XW6U
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so693480eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 19:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797306368; x=1797911168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2HF3q5L0lTfXpnu3SLBbxojhXDbALCnY7WPsiOxgaEc=;
        b=FQA2XW6Um+CmJURdYptQi/cVxeC/yovufEfPot1YuN9/LoZg0+PM7K5aFtfx54reed
         +CC4sbmxlA8fLwnlHumJN2rnIzNUeQsk1Dwt5lSe550HjOlOzlENRaxVg0+cD8clF9vN
         cBHUSGqBXYf2CcLZtLjuiERmRpT8XMKRurCsNREkh2y4qRd+bNWhmqXYL8vLvoarwXW6
         PxUFXWfvj+uA7AiLPZCqvSIGP00yw1SeqPnTCqDHnaGFRNX0m7HtpHuJ9lBRfTUOVnLn
         D3w9/TtHr6MBZ5exGi7s3H5XDhNC/vRjooIkxa79tHaMmwbNidymnyc4aoD2m1ZLT0Yr
         KnHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306368; x=1797911168;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HF3q5L0lTfXpnu3SLBbxojhXDbALCnY7WPsiOxgaEc=;
        b=Jz/wDuemF6Ciazgap5ILYtPiGIBB7SaAGVsxUY5gc5qqlMM0aw+UQgqkoWneoIwGux
         U8nH5vFQAYPyNB7adUwsq9hv3CDJrt1ZJHVECc1tpXfABnyhTcsVkJZjr5NpK1crhE3b
         LBU6pJnykCbbKamKDFzoauzpA8DU1WIXN7+qS54la0Tsl0yuwoxI3oPUahoQF7vBgK2C
         +IxXZRD9RL7pHbIDAok5unH9Hr9NIhL1bDwTioguibo4RL1b0vOLxnp7ZUsJL5LUdJ6v
         +ZWqa3iF1OKsVqAHa55RAjLwjHqtmTGlvTl1HUNUOCLFnib5gSPu8H8oCdDDq/OPZMqr
         vC1g==
X-Forwarded-Encrypted: i=1; AL+hErGIiyONokaKTgo8viS+eaTa03e1JN+dw4BFBDNGKoiU5UULOM3hSdnToDEeDr5e/wDaqmPFFbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtem6MxraM6yBg/HbRnBAqYqdOVrHlH9yYrlbZOuBhVttR836L
	Di/lcTUXEcDkvfnyN2mqka4j1mHKnwRtayJvdqV8yyLeSIfVrcTZQ99/
X-Gm-Gg: AZFdTZdNCYqEyc+ch7kMHxyQ0d9YGZAgVJH7MseQqcPIS+wvVbH0GaXlUOHVTbeTAxB
	XmaBCKcd7OAxnppvuB4d2HFSxxFgGF7J9ZLpZ+o4gurCZkkkvjTfR9zAsE+FfWl4XY5cPWguEYI
	h4GaFym1g8eQRy7QV3sg6U0p3Y9Qx5xQZ2F211SkeQfVlZK0YyOSypXN/JCDId3MFWtPU7m4Lip
	/AcDAsGTGGZBySmXQaA5U4qLYSoWy0n5BR81QZFjKj3DkQPjlD2ZiGBLE7gpyjAHDxsivN39WqX
	7eA/ziNRxQlrTUcq+DgZ3LmOML4gGo85nek6KAUV8tzxmh7W4uxL4FwjzpJT49pEb00nVuwKy5f
	aN8Cf4uYzgtw7CBlu8cVFbpaYRHJQvRc1tDJScKU8AIt/sJZRLfX5gaRi2jZ7DcH9EDT/Q9WhKm
	17SgcdJLlB4gZEJS/LbnpmURx78sNjiOz+RPkd7s2/6/k+073KpUyj93cYXnWs7UC6CBwbi4xmV
	8dDHtbDy6KBNGl71T6XcVP1eHgSLMZbHSRh2XUpXia33x3Loe9panWIdmp210qjKrEOw7HQnk7j
	5pViBkuL55ZAqhA8ZGCkiF7oVmKc32R0gBeAZ9AM8GP//ZiDXEYLYB7R5+EGnjvCFsEHhbP4502
	BAJ8m7q/gb/pHC53jnTtpqR8Wz7QcVDwPWbhCflI0WKqqXzEL9LNV+kL42rqtMzXWIyWbhthQly
	fJGg9+BpVf1LygJaKdD/b2kzlCr9XnP5/nOs9IxbNM0iPOqH0=
X-Received: by 2002:a05:7300:114f:10b0:38a:3963:e636 with SMTP id 5a478bee46e88-38a3963e6e0mr1705223eec.9.1797306367622;
        Mon, 14 Dec 2026 19:46:07 -0800 (PST)
Received: from localhost.localdomain (ec2-52-221-251-137.ap-southeast-1.compute.amazonaws.com. [52.221.251.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm1468942eec.14.2026.12.14.19.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:46:07 -0800 (PST)
From: ZhengYuan Huang <gality369@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>
Cc: baijiaju1990@gmail.com,
	ZhengYuan Huang <gality369@gmail.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf/x86/intel/pt: Fix ToPA output offset for unaligned regions
Date: Tue, 15 Dec 2026 11:45:51 +0800
Message-ID: <20261215034551.2570984-1-gality369@gmail.com>
X-Mailer: git-send-email 2.43.0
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

[BUG]
On a host with fragmented memory, a non-snapshot intel_pt event with a
256MB AUX buffer, enabled and disabled a few hundred times a second,
now and then reports a 16ms window of 270806656 bytes of "new" trace,
more than the whole buffer. The reported range is zero pages that the
hardware never wrote; the buffer is then "full" and later starts fail
with PERF_AUX_FLAG_TRUNCATED until the consumer has moved aux_tail past
the phantom data. Kprobes on topa_insert_pages() and on the return of
pt_buffer_reset_offsets() over 36 buffers and 730k starts: all 14
buffers with a misaligned region had wrong starts, the 22 aligned ones
had none, and 1607 of 1639 TRUNCATED flags came within 2s of one.

[CAUSE]
pt_buffer_reset_offsets() programs the hardware to write at

	head & (pt_buffer_region_size(buf) - 1)

within the ToPA region that contains the AUX head, which assumes every
region starts at a multiple of its own size. The regions are the chunks
rb_alloc_aux() got from the page allocator: each chunk is first tried
at max_order and rb_alloc_aux_page() falls back to a smaller order only
for that chunk, so a buffer can be 2MB + 4MB + 4MB + ..., with the 4MB
regions starting at 2MB mod 4MB. In such a region the hardware starts
d = (region start % size) bytes away from head. pt_update_head(), which
computes the region start correctly, then reports the gap as data, or
takes a write pointer behind the old head for a wrap and advances
aux_head by almost the whole buffer.
Since commit 5768402fd9c6 ("perf/ring_buffer: Use high order allocations
for AUX buffers optimistically") this can happen on any CPU; before, it
could on CPUs without multiple-entry ToPA (PERF_PMU_CAP_AUX_NO_SG).

[FIX]
Compute the offset from the region's start in the buffer, the way
pt_update_head() already does, with a helper shared by both. Affected
kernels can work around the bug with a small aux_watermark (e.g. 64KB):
all chunks then have the same order and every region is aligned.

[REPRODUCE]
Fail the first order-10 allocation of the AUX buffer, e.g. with
CONFIG_FAIL_PAGE_ALLOC=y:

  cd /sys/kernel/debug/fail_page_alloc
  echo 10 > min-order; echo N > ignore-gfp-wait; echo Y > task-filter
  echo 100 > probability; echo 1 > interval; echo 1 > times
  sh -c 'echo 1 > /proc/self/make-it-fail; exec perf record \
      --per-thread -e intel_pt//u -m,16M -- ./sleeper 100'

where ./sleeper does 100 rounds of ~200k loop iterations and
usleep(100), so every sched-in restarts the trace. The 16MB buffer is
then 2MB + 3 x 4MB + 2MB and perf record writes 63 PERF_RECORD_AUX of
260MB in total (272.6MB perf.data), mostly zeroes that decode as PAD
packets; fixed, 104 records of 6.5MB (6.8MB perf.data).

Fixes: 52ca9ced3f70 ("perf/x86/intel/pt: Add Intel PT PMU driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: ZhengYuan Huang <gality369@gmail.com>
---

Notes:
    Testing: builds without warnings with W=1 (x86_64_defconfig and
    i386_defconfig, gcc 13.3), checkpatch --strict clean, applies to tip
    perf/core and perf/urgent as well. The reproducer and the kprobe
    scripts are available on request.

 arch/x86/events/intel/pt.c | 38 ++++++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 3782af40f0..bf148a585d 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -868,6 +868,28 @@ static void pt_buffer_advance(struct pt_buffer *buf)
 	}
 }
 
+/**
+ * pt_buffer_region_start() - obtain current output region's offset in buffer
+ * @buf:	PT buffer.
+ *
+ * Output regions are the chunks the AUX buffer was allocated in, and those
+ * can be of different sizes, so a region does not necessarily start at a
+ * multiple of its own size.
+ */
+static u64 pt_buffer_region_start(struct pt_buffer *buf)
+{
+	u64 topa_idx, start;
+
+	/* offset of the first region in this table from the beginning of buf */
+	start = buf->cur->offset;
+
+	/* offset of the current output region within this table */
+	for (topa_idx = 0; topa_idx < buf->cur_idx; topa_idx++)
+		start += TOPA_ENTRY_SIZE(buf->cur, topa_idx);
+
+	return start;
+}
+
 /**
  * pt_update_head() - calculate current offsets and sizes
  * @pt:		Per-cpu pt context.
@@ -878,7 +900,7 @@ static void pt_update_head(struct pt *pt)
 {
 	struct pt_buffer *buf = perf_get_aux(&pt->handle);
 	bool wrapped = buf->wrapped;
-	u64 topa_idx, base, old;
+	u64 base, old;
 
 	buf->wrapped = false;
 
@@ -887,12 +909,7 @@ static void pt_update_head(struct pt *pt)
 		return;
 	}
 
-	/* offset of the first region in this table from the beginning of buf */
-	base = buf->cur->offset + buf->output_off;
-
-	/* offset of the current output region within this table */
-	for (topa_idx = 0; topa_idx < buf->cur_idx; topa_idx++)
-		base += TOPA_ENTRY_SIZE(buf->cur, topa_idx);
+	base = pt_buffer_region_start(buf) + buf->output_off;
 
 	if (buf->snapshot) {
 		local_set(&buf->data_size, base);
@@ -1210,7 +1227,12 @@ static void pt_buffer_reset_offsets(struct pt_buffer *buf, unsigned long head)
 		cur_tp = topa_entry_to_page(te);
 		buf->cur = &cur_tp->topa;
 		buf->cur_idx = te - TOPA_ENTRY(buf->cur, 0);
-		buf->output_off = head & (pt_buffer_region_size(buf) - 1);
+		/*
+		 * Not head & (region size - 1): the region need not start at a
+		 * multiple of its size, see pt_buffer_region_start().
+		 */
+		buf->output_off = (head & ((buf->nr_pages << PAGE_SHIFT) - 1)) -
+				  pt_buffer_region_start(buf);
 	} else {
 		buf->output_off = head;
 	}
-- 
2.43.0

