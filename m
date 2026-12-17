Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533101;
	b=lI2txIrXKsFL4zUF6v+SE7Kbkg2+asnUBHMYti+JJ1qUtB2CihvGJFzin7qSPjQuApVH
	 uxvBHDdKbLKX6hVZzEbBR6rAFe+QK4N7V1U3eTs4jbyspCcc/yqhXkhdQpeZugnXbutAv
	 zVLrQOFH4Rd9ZyyKgDKZNIHGr/nIaS8FWO00FR4buPoMaPOxqzMzdi1x3eGXxEYIerwnw
	 UUqcSjMzZtUscrRcM9tIunm2BTD3/EGrj57VfJsVyjUm52Lc7AUIPg79weUOuIXXTOQrr
	 kXzb3YOTR+iB3rEQ4GgjorclB0kdq1d4LKzfYs73E8fwMYfUltsO7wYTUVAFpl6M/RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p1+dfU2tyiKS0g9O5ZZVaWTyyPe3Aher0qcK05jQcyE=;
	b=NccB9gLoLYRZQA045TiifPRA8P4oEr+AsAlEg9bl4rIujHhweVdFR4QD3woQ6xxSGNa+
	 lTn6KozEzGveoKK8JvlWlJtVjChLoL6yzzIADcTa18dz4co+EYp+nc9O6Cb+3yTr8Ja4O
	 kkGcY4uu/b+i2XKT5A7jahrQBfD0QWE7A2b3YJUBLPbFrxqWxKMhuLbGBsLr3zKJDcgvE
	 ALpNdWA+EFw7F7QoO3N/wKFTcOAwamava4HqvXs4jOFniRcxLgdCJC9oEE/R3GjC9AF2m
	 bvcO7y6Z/8PEZ1raNT/rOv22b14cNL1P0iqJCTVEDEaOhtMex8QWt6sgh5rU4H1pEow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1iBfz67;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C1D606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1iBfz67
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC4381F000DA;
	Thu, 17 Dec 2026 18:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533100;
	bh=p1+dfU2tyiKS0g9O5ZZVaWTyyPe3Aher0qcK05jQcyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g1iBfz678bgsn/FCFi9z8QK42WIiISqsCOlNhZuxTKs0OjmE32eBWhtepg2jnOuTu
	 Vc2iH0AIDK4Q+sRWS6mRROb6wJEZqIphmHQjb8TCQCfXEBbCiGBqXIJbNYqCANl3xs
	 eSsqx2cn3J+vXL95vCnGv3/C0QjSY9zt/RoemHkQetROu4v7dYowbc8RvxyyIBhHSk
	 hLWzbhJksTnSUsy56+5RVrXiBUMmOwzOxwcMHMGtCE8apVkXzY1CXvTMqtMxaFctpL
	 BwPkqQUR7kRcaHxZQmRnmNKfQEuP5rQxUUlTqq8mnRF5h5RCl4yyP764CxXUkElI92
	 w3PlbL+DfkFeA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Peter Zijlstra <peterz@infradead.org>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] perf/core: Cancel hrtimer on perf_pmu_unregister()
Date: Thu, 17 Dec 2026 13:44:58 -0500
Message-ID: <20261217184417.3596658-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121630-skewer-apple-5207@gregkh>
References: <2026121630-skewer-apple-5207@gregkh>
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
[ sashal: Added a per-CPU loop in free_pmu_context() because perf_pmu_free() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 3ccc9b2110f09..afd13c6279f22 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -11255,6 +11255,8 @@ static struct perf_cpu_context __percpu *find_pmu_context(int ctxn)
 
 static void free_pmu_context(struct pmu *pmu)
 {
+	int cpu;
+
 	/*
 	 * Static contexts such as perf_sw_context have a global lifetime
 	 * and may be shared between different PMUs. Avoid freeing them
@@ -11263,6 +11265,9 @@ static void free_pmu_context(struct pmu *pmu)
 	if (pmu->task_ctx_nr > perf_invalid_context)
 		return;
 
+	for_each_possible_cpu(cpu)
+		hrtimer_cancel(&per_cpu_ptr(pmu->pmu_cpu_context, cpu)->hrtimer);
+
 	free_percpu(pmu->pmu_cpu_context);
 }
 
-- 
2.53.0

