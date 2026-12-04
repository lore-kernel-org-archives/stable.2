Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358079;
	b=gHHWf6Guuf9hZDRYpdX4qDLTC/HXX5azJFJ5Xvmwouxa3HjlXmNjD9y7C0UCKofKnpyq
	 Jc0q2PqVGQSZonci2XfkAwzTqrCciANfAxTYm9AhaEsrRzjtXYpDYACzWwNlJCj2RQmZW
	 gyzO3AYznVfJjkyINHhHyVXQoilbAi3DcciEOzmz54FniSH2c+V5yG2PweO/nNSRPUAMu
	 iwIThCblLLFVFQ9nc8WHyVozre6MhJ4vqrYErO9g7lyA2MR17X9i+fN0a8M7WJLWY+vA2
	 pVgaYpSA9BYin8A8m+MkEfcLoRC1N6DHdP8WBhtrq0/liuZptd9l9Bx1R8NQh0yNC2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=z+WrqGr9uBlN+6yliNW97+kvgVIWVV23p+jc2cv3dF4=;
	b=X9hYLBkzcVxoIHX6w7hCBWUV8zeyVOpX6qBsnPt6WfFdiypu3bK4UjLshZuiGkn/CAsq
	 s+SnQVraO0TpA19poVAT9o9o8uJIsGCgewQFN9hXO7Q1kKRSECbSsWoRecNy9POUx+HlP
	 kTD2u5RtRaN5fGV7EeTqQ4sX6pRQvI11R6/SobQr4jAvbipml43fyX5MUBOxroyMDOQSo
	 mUITGDtOHrNaw5eoZVEytTZLcCqJkJ0m14dBMdlS52+uTeQex7qOBNspgPiLydnVXZ7g7
	 KfI6yJsec+ehnSkofGgHU408vL8PRLatYraHET3rBUW9adSkGgUWMx+LW2ZvObBqcVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXedroVR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AEA606A69A
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXedroVR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AE3B1F00931;
	Fri,  4 Dec 2026 04:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796358079;
	bh=z+WrqGr9uBlN+6yliNW97+kvgVIWVV23p+jc2cv3dF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RXedroVRTs+DDvh1WuiPUnrE/Uxi7X+CvHXW2zYpBr2sgnT7cfQqo3sBBbwMnBUQs
	 KsPwtmQOjhwaaENyHCKPLQMCFmqOj66pe5NHfpQI+3zLKnLirqIVf21efs+2bwIFsI
	 9tSvl1sGQVVqGmG1qpsDwzzo23hCgpFMMf6zrbkteUxNw8VNjUJO29ozzZ6pxpL5lb
	 PHLP7YSruVZW7eSiTpcTRdIVT0yOS5ftldLlwt82516tMVjPDrNwlNktIp4Zjf22GH
	 s5SYvBvBHj8P0yuYxKNntVDBd2rSsHVkdmGbwRloqikRuiZDmKdUPoZvgksjGJ2sxZ
	 jzesCHHnnVr/Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Paul Moses <p@1g4.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Athira Rajeev <atrajeev@linux.vnet.ibm.com>,
	Ian Rogers <irogers@google.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] perf record: Reject CPU indices equal to the mask size
Date: Thu,  3 Dec 2026 23:21:11 -0500
Message-ID: <20261204042102.2586131-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204042102.2586131-1-sashal@kernel.org>
References: <2026120243-tricking-diabetes-c833@gregkh>
 <20261204042102.2586131-1-sashal@kernel.org>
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

From: Paul Moses <p@1g4.org>

[ Upstream commit 82b4a28e758816365405e01d9ed09027d13ef77a ]

record__mmap_cpu_mask_init() rejects CPU indices greater than nbits but
accepts nbits itself. Valid indices end at nbits - 1. When nbits is a
multiple of BITS_PER_LONG, __set_bit() accesses the word immediately past
the bitmap allocation.

User specified recording thread masks reach this write before they are
intersected with the selected CPU mask. For example, an affinity mask
containing CPU 64 overruns a bitmap allocated for 64 possible CPUs.

==40343==ERROR: AddressSanitizer: heap-buffer-overflow on address 0x7bbab4000018 at pc 0x6195de57af45 bp 0x7ffe25545d20 sp 0x7ffe25545d18
READ of size 8 at 0x7bbab4000018 thread T0

Reject indices greater than or equal to nbits before setting a bit.

Fixes: cbd7bfc7fd99acdd ("tools/perf: Fix out of bound access to cpu mask array")
Signed-off-by: Paul Moses <p@1g4.org>
Acked-by: Namhyung Kim <namhyung@kernel.org>
Cc: Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Athira Rajeev <atrajeev@linux.vnet.ibm.com>
Cc: Ian Rogers <irogers@google.com>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: James Clark <james.clark@linaro.org>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: stable@vger.kernel.org
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/builtin-record.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
index eac672d02e94b..19291f060e70e 100644
--- a/tools/perf/builtin-record.c
+++ b/tools/perf/builtin-record.c
@@ -3546,8 +3546,8 @@ static int record__mmap_cpu_mask_init(struct mmap_cpu_mask *mask, struct perf_cp
 		return 0;
 
 	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpus) {
-		/* Return ENODEV is input cpu is greater than max cpu */
-		if ((unsigned long)cpu.cpu > mask->nbits)
+		/* Return ENODEV if the CPU index is outside the mask. */
+		if ((unsigned long)cpu.cpu >= mask->nbits)
 			return -ENODEV;
 		set_bit(cpu.cpu, mask->bits);
 	}
-- 
2.53.0

