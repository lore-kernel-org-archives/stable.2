Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534010;
	b=OQz5IrtjDtpqPCGFxRZ5FjKHD8zCzdktKFISLnxcoQnROU3fgLIGsWW3zlBhIpEoLtAE
	 a7+CxAz8Ts2wvNKV63r08BEdKu6NMDzpFqOXkSwXeWQ20EYPNcciT36iYJPtJK6Efi/s1
	 Mg1AR9gVk617R716eSzHEt6V/UfwY99FMMqhe/BqPk5gTb7l2JlFLSl0BSKl+0QUEM4/R
	 fBFQGoxr6bhczxLEqVLHqr4TcxMK0Y9ls5iVWVe8f5j855tuiq0xzBIOaxoQOLSv2Upi7
	 0U4R+RgtMVL6vJNeK7jvwFmXruWJPCpqSBHSnGTfxa961qCqiBUBAnANm3LAXAwAoMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534010;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=w2DCt6S4sNR7Sp/6BHQS8Qxd+79ANLOZy3p+DKxpQrs=;
	b=2yL1679ffx2ATwS/Hq3gsFirRIVP5sXSqpeGV3012EaKDZzRIsXOLBBcVAIopShVBXug
	 S3E0r8SYr2CaWfZBfayLXi7joxcmEAYGgpVAANm0Og+yLqpQhh/o9fwrxL8s1LDfpBlIb
	 Xs6v8M7BDjkOUU9bE1DvcfDntWAkOG/nfvUs96NPTKLAD2xfoTuNy+sFnZ9beIIRc8Pjr
	 WdT0u0GDDXxQWDE5MvZg+cC1vIkakVgK9zztC+PuO0LyPMXK+i+NlKJ/8VTVggNrHxK1j
	 0JWslzgxa2DRFuUk0x8REmPTsBEpJMdWz9/DhAGya0YR/HeGwJcW4Pfen9Ve8ZyauAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEewpGYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783DA606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEewpGYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6AF1F000DD;
	Thu, 17 Dec 2026 19:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534010;
	bh=w2DCt6S4sNR7Sp/6BHQS8Qxd+79ANLOZy3p+DKxpQrs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eEewpGYgtRBgxflSK3tENHWWLYQXT3QA/8DS7LlMQzTTWlfgDFm8mu49mu68sQRch
	 xa0/5JhGVdmLRaTjxrDxz7NqNd8XZJCfE9vS9ZXVk9U2VYizoC4xSl6yAomBv58B9i
	 qg70Anrp7LQJmNJhBk9jcyoueFcoe9QiAjWBUv8oO+b5z61okHj6j9ZZ7iv04LMqGi
	 eJPgHSiZPOau/OsU/UuhTw1scLPBK7WtKRn6ZUGB5ru3d+MgGIUtpWCE73ApSEW/XH
	 Q34YdCuX3vqmKeufDAkx48G8DBVPWerebOcFf59bFw20fgknhoSB3/YN78CiJlq+w+
	 YvYdfj2gXs2lw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Peter Zijlstra <peterz@infradead.org>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] perf/core: Fix perf_pmu_register() sysfs race
Date: Thu, 17 Dec 2026 14:00:08 -0500
Message-ID: <20261217185905.3652983-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121612-slobbery-happiness-e871@gregkh>
References: <2026121612-slobbery-happiness-e871@gregkh>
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

[ Upstream commit dd1e556d9a5aef3e731fbe31ae43d9b4eaf05c1b ]

Only expose the sysfs files after fully initializing the data they expose.

Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
[ sashal: Placed pmu_dev_alloc() after the got_cpu_context label to accommodate shared PMU contexts. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 3ccc9b2110f09..e29617efa157e 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -11419,6 +11419,8 @@ static struct lock_class_key cpuctx_lock;
 
 int perf_pmu_register(struct pmu *pmu, const char *name, int type)
 {
+	static int hw_context_taken;
+	struct perf_cpu_context __percpu *new_context = NULL;
 	int cpu, ret, max = PERF_TYPE_MAX;
 
 	mutex_lock(&pmus_lock);
@@ -11446,16 +11448,8 @@ int perf_pmu_register(struct pmu *pmu, const char *name, int type)
 	}
 	pmu->type = type;
 
-	if (pmu_bus_running) {
-		ret = pmu_dev_alloc(pmu);
-		if (ret)
-			goto free_idr;
-	}
-
 skip_type:
 	if (pmu->task_ctx_nr == perf_hw_context) {
-		static int hw_context_taken = 0;
-
 		/*
 		 * Other than systems with heterogeneous CPUs, it never makes
 		 * sense for two PMUs to share perf_hw_context. PMUs which are
@@ -11464,8 +11458,6 @@ int perf_pmu_register(struct pmu *pmu, const char *name, int type)
 		if (WARN_ON_ONCE(hw_context_taken &&
 		    !(pmu->capabilities & PERF_PMU_CAP_HETEROGENEOUS_CPUS)))
 			pmu->task_ctx_nr = perf_invalid_context;
-
-		hw_context_taken = 1;
 	}
 
 	pmu->pmu_cpu_context = find_pmu_context(pmu->task_ctx_nr);
@@ -11475,7 +11467,8 @@ int perf_pmu_register(struct pmu *pmu, const char *name, int type)
 	ret = -ENOMEM;
 	pmu->pmu_cpu_context = alloc_percpu(struct perf_cpu_context);
 	if (!pmu->pmu_cpu_context)
-		goto free_dev;
+		goto free_idr;
+	new_context = pmu->pmu_cpu_context;
 
 	for_each_possible_cpu(cpu) {
 		struct perf_cpu_context *cpuctx;
@@ -11494,6 +11487,15 @@ int perf_pmu_register(struct pmu *pmu, const char *name, int type)
 	}
 
 got_cpu_context:
+	if (pmu_bus_running && name) {
+		ret = pmu_dev_alloc(pmu);
+		if (ret)
+			goto free_context;
+	}
+
+	if (pmu->task_ctx_nr == perf_hw_context)
+		hw_context_taken = 1;
+
 	if (!pmu->start_txn) {
 		if (pmu->pmu_enable) {
 			/*
@@ -11539,12 +11541,15 @@ int perf_pmu_register(struct pmu *pmu, const char *name, int type)
 
 	return ret;
 
-free_dev:
-	device_del(pmu->dev);
-	put_device(pmu->dev);
+free_context:
+	if (new_context && pmu->task_ctx_nr != perf_sw_context) {
+		for_each_possible_cpu(cpu)
+			hrtimer_cancel(&per_cpu_ptr(new_context, cpu)->hrtimer);
+	}
+	free_percpu(new_context);
 
 free_idr:
-	if (pmu->type != PERF_TYPE_SOFTWARE)
+	if (name && pmu->type != PERF_TYPE_SOFTWARE)
 		idr_remove(&pmu_idr, pmu->type);
 
 free_pdc:
-- 
2.53.0

