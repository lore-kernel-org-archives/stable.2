Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420712;
	b=SmbUUgROpuQVCfzY4S8rOnSdKMv2gn6QImurkrJhUlh1Hkd2u1KE4CaLepQyUQ5Xc53I
	 +oYihknYAhbi/gXFyx9Qp7PKaErkbUBMnuSzA4zMQA9TNZ6BgjIWQP6cRnu9dhNKM8qSR
	 tatELnE/llzWOzoD/AI6/r1TQFtIHBwKN09CZ657atLndGz34sOKWWSNsgCQN+GOO6v9K
	 /x1wwWJBbO6LP3SNVnIih9+TJJS5dFLA+4Pau7X9x+zxkbwiIfIsHCyhD/z59VrfQ9ExK
	 7UXRuYD7TvAdmqLqDKwW+RoNrPYcqVptHf/6Zw1/3+gIyk7dJHOp4k/nwRVFdFNpoxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420712;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=onL2vHWmiPSY/eM/8mvhbYUyPgNslDNbGjW8S7sOUqo=;
	b=CWDcQzit4TejPLg0CvufjATYMqPP3dDLDQqGJ3CRsdM1PrMxQ4tpDhRIOfDDqcV703L8
	 nKFQETMAR8JRoqLY3ozJVnrqqXEXKy0aVuFr+r3ie+eoickc6yZp9LvlT6VxCdPjgLCR4
	 KOW7YM+qBRGuYUobU7WmavcKk2LMlLp4c91je6q3wKCpw3TUsD5Lw3WrgRLlX3veKSNWO
	 0fwk2P0Iiw5HG4p18JpviK8i8KUz1ALSo3NioZ+sZAoXpsUdor0JjYpjFexpLHA621ru+
	 vBcwhfcaO/IfRVvJp0UsR73Bt4zL0rPkoR7IkYgoolaTflqD7IT2x4iHO0SOvRJkUsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NzOB+QIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66838606A339
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NzOB+QIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38B61F00936;
	Wed, 16 Dec 2026 11:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420712;
	bh=onL2vHWmiPSY/eM/8mvhbYUyPgNslDNbGjW8S7sOUqo=;
	h=Subject:To:Cc:From:Date;
	b=NzOB+QIGfgOj1brtrxe8Z1ohGaF8kcEMOoIAtZX6feP2quidzcIQoGFmbVm2t2RZ/
	 zZn5+uhI9GSOaKd8Wh7h0z6dyHLrxBnyBFiKETfBT1DG2fFtsomATLMdYoOmF3Kak/
	 OYw8Z3uOjrwkoSLkq3pYkMXhnqhyja2aWE5+jvkQ=
Subject: FAILED: patch "[PATCH] perf/core: Fix perf_pmu_register() sysfs race" failed to apply to 6.1-stable tree
To: peterz@infradead.org,mingo@kernel.org,stable@vger.kernel.org,xuhx@hust.edu.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:54:12 +0100
Message-ID: <2026121612-slobbery-happiness-e871@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x dd1e556d9a5aef3e731fbe31ae43d9b4eaf05c1b
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121612-slobbery-happiness-e871@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

