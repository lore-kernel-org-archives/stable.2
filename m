Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533448;
	b=psB0FK1quYu2XP2U6kYo3JeE2zQEw2zVob3hkUp6KAZNdgXS2vbMKvYiJvj9yyRXbOyP
	 +yOq67FlR/9+M2YhKsMZ2+SxK3jfAXWjRbiPnj7KsoR/2XSLcvUhl8sgBC/7TCqQvg/j2
	 vF5Zs93MeaNBMuujm2Q1sOVYYitGkqGCf/EuGAezlwfiPmzMXvyhZwgcFdy/1Qv3mkB5x
	 /W2DD4vQw8aXVlwIEbH15OQ5Hyz+3WEw9umrsfJbIKG2kqgSXds60zyJoDWp5fNnOM2Wt
	 8CskKv9Z0V/yu5tKm6+XH1DQsT3cyU95Zm4tqe1Z4yk6iQhnf89A6/FpNX3HRw5RdXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OejO2ikK2GwZOZOZkicoW5gFY0GNi6Bm4QPGW0oMn40=;
	b=OVVos8cAN/+beAEQYM66PrB3YGoybPVQi8WD+D5aB1pIaOMd3bRKp2J9ER/qIzVCcTrC
	 OzMZb/1BjDiwgLwopXsCdozWVt7ONK1pfZues9SkMz8tiw/drO0dhaFhVZXGVDDBbUgpe
	 J1icKdQjPFIgLdda0BP+MU0DzjaLuoUSgOEcyYPyDIKznVR3P6WkLNzGldzCw1AZ+4Eae
	 OyZq+OAlnRw1fuPBQdzJcPrRIbp++EuaoM12erw12vZtB5GL+numKhXu1pGZN3rUwet1n
	 iwNnZCcFTZKQ9tLlU01MlF2yH6jmD9zx5u8fagLy2P5TxWnJ9gk37fif12bohKXHYag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="odu5h/1Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D70606B795
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odu5h/1Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2C4A1F000DA;
	Thu, 17 Dec 2026 18:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533448;
	bh=OejO2ikK2GwZOZOZkicoW5gFY0GNi6Bm4QPGW0oMn40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=odu5h/1QHefIstke9QzmBMCbSUOWWr17gfyWTCNOlaacJXu8GwUHOMZge39Ik9b3T
	 zPbFZKOo0ARCBEL+5f4SRSkQ2RGC3Tm0d2UQioOWmqzZid4Zfp8Wp1IPJIt6QjM0XU
	 LsGsvD82LiXSDOvBoJcdkpwrpuO3oawAF5dVbQK1HyTbip/q5WdasNoTsm0NCpR1oO
	 SE/7UmnGk94JKUwf1txojDgFr/VTlOQN7kMETPGH6k2brvZO514f9g529UUi6CmYCR
	 KhO6jkT7TwViQ0M+RT8BINnNJh5ZWHoBEbWb0MqnPq9kK8bRRbfMwW4UFIDNgu9boL
	 LosSuxn9PzetA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Peter Zijlstra <peterz@infradead.org>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] perf/core: Fix perf_pmu_register() sysfs race
Date: Thu, 17 Dec 2026 13:50:46 -0500
Message-ID: <20261217185016.3622888-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121612-afford-perish-8bf7@gregkh>
References: <2026121612-afford-perish-8bf7@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Peter Zijlstra <peterz@infradead.org>

[ Upstream commit dd1e556d9a5aef3e731fbe31ae43d9b4eaf05c1b ]

Only expose the sysfs files after fully initializing the data they expose.

Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
[ sashal: Adapted upstream’s automatic cleanup to use explicit error labels in reverse allocation order. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 2e4842d8eac66..3b6dda1ee5cfe 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -11712,16 +11712,10 @@ int perf_pmu_register(struct pmu *pmu, const char *name, int type)
 	pmu->type = type;
 	atomic_set(&pmu->exclusive_cnt, 0);
 
-	if (pmu_bus_running && !pmu->dev) {
-		ret = pmu_dev_alloc(pmu);
-		if (ret)
-			goto free_idr;
-	}
-
 	ret = -ENOMEM;
 	pmu->cpu_pmu_context = alloc_percpu(struct perf_cpu_pmu_context);
 	if (!pmu->cpu_pmu_context)
-		goto free_dev;
+		goto free_idr;
 
 	for_each_possible_cpu(cpu) {
 		struct perf_cpu_pmu_context *cpc;
@@ -11731,6 +11725,12 @@ int perf_pmu_register(struct pmu *pmu, const char *name, int type)
 		__perf_mux_hrtimer_init(cpc, cpu);
 	}
 
+	if (pmu_bus_running && !pmu->dev) {
+		ret = pmu_dev_alloc(pmu);
+		if (ret)
+			goto free_context;
+	}
+
 	if (!pmu->start_txn) {
 		if (pmu->pmu_enable) {
 			/*
@@ -11762,8 +11762,9 @@ int perf_pmu_register(struct pmu *pmu, const char *name, int type)
 	/*
 	 * Now that the PMU is complete, make it visible to perf_try_init_event().
 	 */
+	ret = -ENOMEM;
 	if (!idr_cmpxchg(&pmu_idr, pmu->type, NULL, pmu))
-		goto free_context;
+		goto free_dev;
 	list_add_rcu(&pmu->entry, &pmus);
 
 	ret = 0;
@@ -11772,15 +11773,15 @@ int perf_pmu_register(struct pmu *pmu, const char *name, int type)
 
 	return ret;
 
-free_context:
-	free_percpu(pmu->cpu_pmu_context);
-
 free_dev:
 	if (pmu->dev && pmu->dev != PMU_NULL_DEV) {
 		device_del(pmu->dev);
 		put_device(pmu->dev);
 	}
 
+free_context:
+	free_percpu(pmu->cpu_pmu_context);
+
 free_idr:
 	idr_remove(&pmu_idr, pmu->type);
 
-- 
2.53.0

