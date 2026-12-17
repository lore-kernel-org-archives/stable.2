Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532701;
	b=gFDwIR9SA98Qn8nH1tNjGrKmZy2dKcaYf87eXuAxJcCdXlBtXQMBtEoYnsnGK2k3eeO/
	 4+IM00fX0Dv673JPiIwKmn4npYrMu0y/UhupsCRbL/kslDVRtzubj4f2BOlP2DKARkNhU
	 Hh4UBmI6PjMmMejWNIWShL7drxcVIzNlMO20eil39i3sQH6mkq6NQ/qvmME3C8KY7HfLV
	 m0gy0s+mvLJbJHlnP96Z4w/2PguyKZkYxcHpwVRxXvxT6ib0qaZtuQp4m6Lw3SYTX9Ucx
	 5sDzrNYkh+EaHumL3ifIwvS/AowBAdrGC/uAvWmkxM2iAMrtOHLg4JwROCbeISa30Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=O52NEVMMsguiUzC1L/cUzJkm5QM8F9i3grh29bK62wk=;
	b=oDibR3EqVTkFVhwmDuzlJcjL9fVdSliVll/ytYF9UEzoK44o/fBbat0xs59g4T2uEOUQ
	 ub7tFS8q41g2d3Tr9oPAJN8C9ixX4iRNPbrThGw4Xq6/j0uaYp43SUZ9TmpdCEIApPNRe
	 VMmnZBelamHb3qOgqgLd6Tc/D8wyHOn8sdwvFYkbmcYoO5DFkSuPQeOHoRjbOqmCWRVlx
	 vvKAl0Lq+keoNKl6uuidiAeLTih55fsNSr5rnRd4vJtZGX4+Q5o3NjejgIKUJDlVqNCiN
	 hQN16S2ZhfVqQGkLivU2YnbvDSTVTMMFN+nkxnUg4+t+eYrjgsTtDXUJuHUpLR8iSEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/Efg3sM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555A9606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/Efg3sM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995DD1F000D9;
	Thu, 17 Dec 2026 18:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532701;
	bh=O52NEVMMsguiUzC1L/cUzJkm5QM8F9i3grh29bK62wk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j/Efg3sMsFgvW7BgbRdjciOcJZ6u4r2Ig0CCOtRc/cqpLJVaEHQ7qjNepGjzs4R14
	 +23m7T39gFZn5eOqYjgdi5KuZBdHfM8HJqPNjuMoBJsjvxhJhQoRYH94bCM6jGL9V0
	 zZ9jIKGhpvEOq0OutkiHzzWkqhNTut0sdhTnpuGIk/sir9OxcBPKaWaZOVqm4SAmhr
	 Gl/DRbPTx/3nqIwFmUL6e0Uruk//YGSsGBf4o6tKBYDLGgQ4sBqVQcV82TFB4liqMq
	 mmUwjOaab0i2+1ziXJhml85t8TrT7eHRDtsmGZu3DVLXQm88eTAebe/o/Cq6aIh5B4
	 CXPlNr3Iegpew==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Peter Zijlstra <peterz@infradead.org>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] perf/core: Cancel hrtimer on perf_pmu_unregister()
Date: Thu, 17 Dec 2026 13:38:19 -0500
Message-ID: <20261217183728.3541288-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121630-trance-unpopular-531b@gregkh>
References: <2026121630-trance-unpopular-531b@gregkh>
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

From: Peter Zijlstra <peterz@infradead.org>

[ Upstream commit 35fbc5a85891b2550425c7365ee3e011b505760b ]

Since perf_pmu_register() initializes the hrtimer, make sure
perf_pmu_unregister() cancels the timer before freeing the memory
it lives in.

Fixes: 9e6302056f80 ("perf: Use hrtimers for event multiplexing")
Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
[ sashal: Added a per-CPU loop in free_pmu_context() because perf_pmu_free() is missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 2e4842d8eac66..ebfbbb0af7368 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -11511,6 +11511,14 @@ static int perf_event_idx_default(struct perf_event *event)
 
 static void free_pmu_context(struct pmu *pmu)
 {
+	int cpu;
+
+	for_each_possible_cpu(cpu) {
+		struct perf_cpu_pmu_context *cpc;
+
+		cpc = per_cpu_ptr(pmu->cpu_pmu_context, cpu);
+		hrtimer_cancel(&cpc->hrtimer);
+	}
 	free_percpu(pmu->cpu_pmu_context);
 }
 
-- 
2.53.0

