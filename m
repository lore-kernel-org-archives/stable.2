Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339190;
	b=MMHaqGjmvjqb7bTRS1Rbi8S5nnYxRL/0KXvB7W0ul63BcLYBk8vkCw3vA6RTw6R8vs3T
	 7ACrUhp9TfsjqBnQ3PGeCUJnluGkbfMD21MvsgUrOXZzOJ9yLDnUumcCEBgS51cbXBKWd
	 cYaXjbiJpqsZTSao848dtsop01ZCdgT9pXHH5wdrZeGrSXS6xF++LkF/WqFTIwAhdi9WB
	 iD/G+nucp1h5L1ec2BGQGzd33n8TpmUN+cM5nI9dHRRPv6VArwMcWXerCgSoDNjENIFGK
	 1Y5yOjDyyQl6PYSPQBvxOJUugnKyTuVF28+p3WWCdY5Dtcb3twzZSMcXoVSLFVJ/njg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YENFki41oftcBOrf4wYkWvo3mrxkgDdR5VQ3zrObOow=;
	b=NFxmEcWEpgCwoDFubqJPyZkSpEpzksE/xF4t9Me1y9/t/H3YSGdQg5Jg+gCsklDHQs5v
	 ZVHssn4SreKUUnLSxaSYG1pHoGMBtua/ie9awBbDZumLVcK0f3TqXIHBwQMnVwwDGHLEl
	 ZpegXxfhEotWKvMyfft3QaKUjhaTZB/j4CYIUrnhGZl4FYKDfR7zC8CVLB9IN/j0zrYNy
	 thHsQaLnNV74lW5ApvvwJCrVe2jNIslGotisSawPWZMGRVq4fFG7f4IrrH8wOiuZYB1Jw
	 /n8YOCy9DtI4UvI8P8EiQDAXciAsxKisz5aoxg/ONQNp9Jd/mojE6ZIVs6D/YIuXUrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9uaShDW;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1236606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1236606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9uaShDW
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02f04a426so5184185ad.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339189; x=1797943989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YENFki41oftcBOrf4wYkWvo3mrxkgDdR5VQ3zrObOow=;
        b=g9uaShDW8S9aWxC/RVAJo2pE9C7/1/zaPO9hKpIn8AvZlTXNtqWNf+pJ6GP/OG2+79
         AnCLF5mYuJI2kjFODHS4m2iJOwIsMiXwUo0YwwtxtMngVgMuCLYl4XMp7KH17W50Y6RG
         8XmJYNUrfUVO8LyO7++oHIKi/Zul/l+GOUiFZNHs0N/fSp9na/uEETkoFY7HRITgFmxI
         4TCddSk+qfcJdlSciOEyToRfin48q/6/fNW9PMduoP0Fgw771m/iNi9NW3r6hPGAHgHf
         u/W06GOSYGaBLnLdVOuSAwIdmSTPkfvlIE8aaS9rpP96GsuuN98ZF6hHZ0/gw98Fp+T7
         uG7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339189; x=1797943989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YENFki41oftcBOrf4wYkWvo3mrxkgDdR5VQ3zrObOow=;
        b=Sl/Jt70F+j649hY+aJ7WQpY6YropvIHOmUNxVl7zzSm0YGOAvMJETvtfRIKMQzts8u
         Qk/9lp/7lCJQYJabSQNXRmK/43+uGLkIAZi3fDfp/zXwo2ROkCiTKrRocVOpDL5MqgZp
         bQI3vbhzvV+mDnN6fDaMP8tALpMShJUvOmiDmB30KUWW1HF1vTinEjkS150aWAQGaRI+
         k+kYySExOVLMdoF3ML7XxroveqE79q8BrlTXOCov3WkEBD+VkNVHnK7m22bDy42Auar9
         deG0xq5IpJDcPUL3wTXrnuFue+O1NSRWLiCMWpPlEYaABkl8/5V0OPwY9VuTjivE3GYP
         WyHg==
X-Forwarded-Encrypted: i=1; AL+hErGyerLKc2M1+9JoKO2GvNcbL7ur8HFd5538YbrzP0bBONBIsLcwhgipqeQyJybTCYvJb1ulXzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpSMWvO+CDeoqnhFhyKQVN2oQbVnskhkg8vLPLmdnmNnQlSO7q
	DfNCiieK9hwJdBtjpi+i+2WcC6b9RX/BSFYFkINYOvq8uJJW2S3HJd4a
X-Gm-Gg: AZFdTZeuMFy/1CZzIplPMt0dwSKKFDn1jgGXPzt9zQ/ob0JbX40E0tN93QAlUTMtZy6
	yQkSJ9A6cImUrKzRCi62q2ZlTH/bre20AFZURfO7dJoCqzgj5/26wDoJUWVagvobdG/YTo4q+dM
	BGRLQ4yJurZ6mLZ2wV8bNr7oLossRoUEOM7H+/wAUC3Ns4R5qZ7QxNHNyq2RXjbJQEmAFE9mrBA
	sb4gUCybNLcnurzQ0pHk+RbMerP2O+YJiGFdwbOZ92GAwwWLumT3R+ZLwA6kvYOWi0FNdLoUpnx
	t65pbsIfHbXwJUmsWrG502pdqRDlyMwXD5wDHlbmzBVm2HpqQwadFLIz82DMUxkT5nIQ93CbKf1
	6LEiDKhj9Ljz6+fGxsGnNB+3rjtepDHRSrOE27rfFQ/I6w3uKW3Wb8F6crfedbgYtuoa3KqQ//y
	zyrg1sgE7gf8dIrmhHp+4pUx/Zj9Wd1miGjQ1owc/uGeBwPypKm32wEb3lH5FtJATvgs6C5ChLh
	MjZt495UaFCFH5gC5lJZmMgIYKcPW+6MLoZWI/3peDSvXdWCNERsAz7ofA/zyCg2fvsy6/2OSFM
	9iccOVZHxeckVlu6dGcBqMOIDWtTSQyN9Fm3BqZiQrTV2TWzB3WH4Nw4pNfap4BfRhlfW5oUY57
	AULlR6+J3rAzXDg3Z1A8WdNYnAFSKh5NKUQRuy3qzYvtJ4i86NKpEFTv2wh0xvJA/GbAg0e0VNf
	W7MTAkJf5bf40F6d+CzfIibj7gwi/4vLvoc6mGWomF54g=
X-Received: by 2002:a17:903:28c:b0:2f0:5e4a:deeb with SMTP id d9443c01a7336-2f5049ff613mr19123875ad.47.1797339189039;
        Tue, 15 Dec 2026 04:53:09 -0800 (PST)
Received: from localhost.localdomain (ec2-52-221-251-137.ap-southeast-1.compute.amazonaws.com. [52.221.251.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf9fafsm18310155ad.70.2026.12.15.04.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:53:08 -0800 (PST)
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
Subject: [PATCH v2] perf/x86/intel/pt: Fix output offset for regions after a smaller chunk
Date: Tue, 15 Dec 2026 20:52:52 +0800
Message-ID: <20261215125252.3730949-1-gality369@gmail.com>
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
buffers with a smaller chunk before a larger one had wrong starts, the
22 others had none, and 1607 of 1639 TRUNCATED flags came within 2s of one.

[CAUSE]
pt_buffer_reset_offsets() programs the hardware to write at

	head & (pt_buffer_region_size(buf) - 1)

within the ToPA region that contains the AUX head, which assumes that
every region's position in the AUX buffer is a multiple of its size.
The regions are the chunks rb_alloc_aux() got from the page allocator:
each chunk is first tried at max_order and rb_alloc_aux_page() falls
back to a smaller order only for that chunk, so a buffer can be
2MB + 4MB + 4MB + ..., with the 4MB regions at 2MB mod 4MB in the
buffer (their physical bases are still multiples of 4MB, as the
hardware requires). In such a region the hardware starts
d = (position % size) bytes away from head. pt_update_head(), which
computes the region's position correctly, then reports the gap as
data, or takes a write pointer behind the old head for a wrap and
advances aux_head by almost the whole buffer.
Since commit 5768402fd9c6 ("perf/ring_buffer: Use high order allocations
for AUX buffers optimistically") this can happen on any CPU; before, it
could on CPUs without multiple-entry ToPA (PERF_PMU_CAP_AUX_NO_SG).

[FIX]
Compute the offset from the address of the page that contains head:
a region's pages are contiguous, so data_pages[pg] minus the region's
address, plus offset_in_page(head), is head's offset within the region
wherever the region is in the buffer.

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
Signed-off-by: ZhengYuan Huang <gality369@gmail.com>
---

Notes:
    v1 -> v2:
    - Reworded subject and changelog per Adrian's review: the regions meet
      the hardware alignment requirement; the bug is the assumption that a
      region's position in the AUX buffer is a multiple of its size, which
      fails when a smaller chunk comes before a larger one.
    - Adopted Adrian's expression for output_off and dropped the
      pt_buffer_region_start() helper and the pt_update_head() change; this
      also removes the loop over the ToPA entries on every start.
    - Removed the Assisted-by tags.
    
    Testing: builds without warnings with W=1 (x86_64_defconfig and
    i386_defconfig, gcc 13.3), checkpatch --strict clean, applies to
    linux-next and tip perf/core. The reproducer and the kprobe scripts
    are available on request.

 arch/x86/events/intel/pt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 3782af40f0..1efc83d2b0 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -1210,7 +1210,8 @@ static void pt_buffer_reset_offsets(struct pt_buffer *buf, unsigned long head)
 		cur_tp = topa_entry_to_page(te);
 		buf->cur = &cur_tp->topa;
 		buf->cur_idx = te - TOPA_ENTRY(buf->cur, 0);
-		buf->output_off = head & (pt_buffer_region_size(buf) - 1);
+		buf->output_off = buf->data_pages[pg] - pt_buffer_region(buf) +
+				  offset_in_page(head);
 	} else {
 		buf->output_off = head;
 	}
-- 
2.43.0

