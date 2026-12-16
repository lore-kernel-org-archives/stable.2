Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420715;
	b=R0snNJvixlXIMPuxsVLMpFoWUxoZBo2wP8AJ+O+Cv59HXBz7vJMhwneBF3+492vWwK1L
	 gJAurih3IhOz6YLEmfE1txKH2O3lAhvVHsznoFGfL5dJfOFrTbMUvx+agUSKF/GJnDP2a
	 mkxHuMjKP39cH0+FQ9jfsueISqEgTZ6q0DltKVNZ2fJUuzXiZY/rqJOA21ChRFwx9wNDG
	 UsNoTofRphWjP48EY9F8ZdWONDdXND92s6OLJLWR/JENXYHr86ijArTXx8bYNQLt9r1hE
	 /to5mwALTPR3AHdOg5boqeiyM2H0R/fAF7d+jZjjntQM1t1yUMDkOUbCarIqed3Fwtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420715;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HiWHP3GmRIQEyaZ5hfLdsU3Bm6NO/8XoLMJCm6MIwII=;
	b=3cJThCOodwvL+wWaJUGOohPEkqNskxjHlP1pPHN4YqBILKhvl2RHXbfxPFWH3K3tSnK4
	 6YAQo6iA6dkhQRHCsvmjz7Jne3zrXGirF/jRn9SN0aRoadsNJx0weL4JLs8uhPlgUZ3LR
	 se9tfHOyEi0wQzGmawgXPJPFjmyeti0LWADJMFz4s9XOJF0lY/LFdGwqX/DmE7ttHzS7U
	 XYq1l8+tmmKNahT1MGZ/RzyktFgLZv3tJG/nC9PuTg22Gipr7CSydpUPS+iWa/oN4za5C
	 mj9gZgBcjM50YJHiZa0efrrmRDwjsDkm7uJn1XFcXYc3+nesK/uMHQuZHL/U17ruHsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A44AjuUh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC0A606A338
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A44AjuUh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 832AE1F00936;
	Wed, 16 Dec 2026 11:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420715;
	bh=HiWHP3GmRIQEyaZ5hfLdsU3Bm6NO/8XoLMJCm6MIwII=;
	h=Subject:To:Cc:From:Date;
	b=A44AjuUhkQy2LULokp7aXD5ATYht8hG3GwmF0LZfuggsjF79VQO9FGMhNIwkYSobj
	 8IRmw9iIguuk33kQZlC7pqszoVfySi7nO5B8HhwIBuNx9E21JY7N2T5TbImKm/ckC0
	 zop0+llK8WKdB8WSkTN4sh4Z2RlUSuO+0H0xiDew=
Subject: FAILED: patch "[PATCH] perf/core: Fix perf_pmu_register() sysfs race" failed to apply to 6.6-stable tree
To: peterz@infradead.org,mingo@kernel.org,stable@vger.kernel.org,xuhx@hust.edu.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:54:12 +0100
Message-ID: <2026121612-afford-perish-8bf7@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x dd1e556d9a5aef3e731fbe31ae43d9b4eaf05c1b
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121612-afford-perish-8bf7@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From dd1e556d9a5aef3e731fbe31ae43d9b4eaf05c1b Mon Sep 17 00:00:00 2001
From: Peter Zijlstra <peterz@infradead.org>
Date: Wed, 18 Nov 2026 14:15:11 +0100
Subject: [PATCH] perf/core: Fix perf_pmu_register() sysfs race

Only expose the sysfs files after fully initializing the data they expose.

Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>

diff --git a/kernel/events/core.c b/kernel/events/core.c
index f424b72239b8..a2e4b078f7e4 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -13012,12 +13012,6 @@ int perf_pmu_register(struct pmu *_pmu, const char *name, int type)
 	pmu->type = pmu_type.id;
 	atomic_set(&pmu->exclusive_cnt, 0);
 
-	if (pmu_bus_running && !pmu->dev) {
-		int ret = pmu_dev_alloc(pmu);
-		if (ret)
-			return ret;
-	}
-
 	pmu->cpu_pmu_context = alloc_percpu(struct perf_cpu_pmu_context *);
 	if (!pmu->cpu_pmu_context)
 		return -ENOMEM;
@@ -13036,6 +13030,12 @@ int perf_pmu_register(struct pmu *_pmu, const char *name, int type)
 		__perf_mux_hrtimer_init(cpc, cpu);
 	}
 
+	if (pmu_bus_running && !pmu->dev) {
+		int ret = pmu_dev_alloc(pmu);
+		if (ret)
+			return ret;
+	}
+
 	if (!pmu->start_txn) {
 		if (pmu->pmu_enable) {
 			/*

