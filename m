Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357759;
	b=tH3dOAr2ro2krsVttIGoTqegbYIw99Vr2JF8eXFN1B5yrR4rLdaQtz0w+wCPYojV8g8M
	 vshAf3Kw5x0R77HlJGOWtuSQZa2bnwz5uaVdw0pT4E8y18zPAVmGG8WMEts4LBAAb2Rk3
	 +rEWZtKKaYG1WMRP2Vwyc5aXTjYzTJ7V2+zlDzUufkzMKWoaOM4nlu2RewBonlGup53iN
	 SLPGZb2fgLr+aSgJG2EeujO8zSj5H2DlVfZaCEOhdevM2TVSM7KojD0gL2QoEqfSMMKKh
	 2qH58NC5MrNn+QQvt5EI+k/atXOjEVGKBWVVPD0iuO1dn4uwgW3Odnqy9xqPpHtrwkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tUp17AFujYsO+zluTSfEZtroOmpOm+dMfsOySObUMQ4=;
	b=yykdh+MWa2iU30enwR3Uz/o0PkNAlECmFpP4fbP+SN1z+UlNMb/WksdYBNRxRdjSY97S
	 MUaBSVztvytKiU33i9Vg1S6rAH35+TaejXiO87jqgzcbJ1W2MrvbXGJTf97WA/ShB7sYT
	 G2JbUuNN1Iqy7f3QR0vWEf/JA5PHiqa5ZItdfV6FEANpB/pVPQGb6XV4WHQFnXYajzWT0
	 /lqNvstkUER5v3Iy5/xXK2BKb5P0Pi4VkQm6Yfk5j7M0EzoWG5oqUJsJ5xRt0WuBdlOYC
	 sNb0J2EEq25cS5hfWkq1NeVwfKPVYia8/XDtHjqyeCPeoUqD9B6D8GfJIN6w/ySaQ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq0hAIwf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1176606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq0hAIwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E231C1F000CE;
	Fri,  4 Dec 2026 04:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796357759;
	bh=tUp17AFujYsO+zluTSfEZtroOmpOm+dMfsOySObUMQ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lq0hAIwfNEmjPIr6dG6SEGeiaO2xrncFfobs58KjdRSjNuKNmErBfpqpFP1mt9FZS
	 nTzE5OIQkpB29OCtyKZv67Qzs8CjPssK7u0EWp/1GR6ga0xjL8PX6AcQeY/DsFNrZL
	 tR/VSC5sUKNnsIyvjpAbmJw1ApVu+FCZH2NHjjjLT/Rg9PgG1gqNIRdqVDiaYF3G/E
	 pXs380F0DmcxzQlWmnrlxEnp5kB+nkTHz3u85FHXYY3/0pGWmXY9/HsO4RGXZeFrNB
	 0EP0QEcrjzK5e353PiPtcT0qLBVEoLUddFgRbcAH1npWilGUCHxpF8IKlyubJ2ApdL
	 pQbXLL3S3DFKg==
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
Subject: [PATCH 6.6.y 2/2] perf record: Reject CPU indices equal to the mask size
Date: Thu,  3 Dec 2026 23:15:51 -0500
Message-ID: <20261204041543.2574571-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204041543.2574571-1-sashal@kernel.org>
References: <2026120242-finite-impure-8f05@gregkh>
 <20261204041543.2574571-1-sashal@kernel.org>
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
index 30e57aae7f252..492c8568ff179 100644
--- a/tools/perf/builtin-record.c
+++ b/tools/perf/builtin-record.c
@@ -3532,8 +3532,8 @@ static int record__mmap_cpu_mask_init(struct mmap_cpu_mask *mask, struct perf_cp
 		return 0;
 
 	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpus) {
-		/* Return ENODEV is input cpu is greater than max cpu */
-		if ((unsigned long)cpu.cpu > mask->nbits)
+		/* Return ENODEV if the CPU index is outside the mask. */
+		if ((unsigned long)cpu.cpu >= mask->nbits)
 			return -ENODEV;
 		__set_bit(cpu.cpu, mask->bits);
 	}
-- 
2.53.0

