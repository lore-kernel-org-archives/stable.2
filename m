Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420698;
	b=mA+c1yPE+ylaUpbOLzLyxyrMc1XDTVHWBiAFSgpnp3QHfJEx9kj5Ij82Wd1MmQJqzaru
	 wRWQmrZyOU9a7+B5/GgugyDGGVlVi6U3X4yc+/iKqPyVBkvtsTCc8yMr2QiKqi2Iky04L
	 AXVOWYM2Tp6Bvcq5mvHbh34SilNCtC1W6K+Y1jmatwYq0altYOzmHxotYxoPOMsKXKQCh
	 0jalaLzB04Fce85KR7B3P1IPJzKNbDu6gfByTxYES+x803mb84qsbOPCzjP/l8Re5cDit
	 v9kQIysSAic+iApxDGyfdFcfMoCt8h1NMBlijuM2eg8daxTttLFll5K0csoaFSNeNjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420698;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jgkTepVp8Eh7Sn7BhlKsrKdc4u2x3ZCdHoTXZCDG52g=;
	b=toVcXAhMHBh9+9CHqwrZtadtFXcVslOLlPIz37xlJZ6tfuv6NZfykcTAwk58g8WIXyxv
	 jPZc9xmgIrHcw9Wj26BSDfrVk4xFbKd61mOJWDbXm1YbFOFjKiwP17NpTXa00J353Z8uH
	 1lVJGsCV+xPtJF/6MseWZsEK6wd4RCcDnjCz3h/inWsNeYfa8oOR/6jXR7qXsNZfZaFco
	 kkag/fKoW4w1Om+ALzkl/hgdpmc2F1LPVTzU1naWyUUr7+mrXiYbAsvqsUmUTwBi47Jfn
	 Wa7Piz0J/LWzZ1FYytyPzyR6c+FPPO/HDzLFLps+oN0jhmJYY2VNEZHN1QFLRJ1/GwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XpP2Y4w2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33437606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XpP2Y4w2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875241F01565;
	Wed, 16 Dec 2026 11:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420698;
	bh=jgkTepVp8Eh7Sn7BhlKsrKdc4u2x3ZCdHoTXZCDG52g=;
	h=Subject:To:Cc:From:Date;
	b=XpP2Y4w2oCOXwcsHHz3uoLcHC4ElCgeLXyXauA+JjA/Hy6B+rsA6Vy0uSE0EI5wFr
	 StWwNO7aOC6DA+zBVKSqCU5rBskyBqnE2B7kRRlCqLwW61nLpUbRCcNNZy8yibNDK8
	 6ewRmjllbpDpPlo/RLdLUsHaMw4mgbRHDdi/Bq94=
Subject: FAILED: patch "[PATCH] perf/core: Cancel hrtimer on perf_pmu_unregister()" failed to apply to 6.1-stable tree
To: peterz@infradead.org,mingo@kernel.org,stable@vger.kernel.org,xuhx@hust.edu.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:53:30 +0100
Message-ID: <2026121630-skewer-apple-5207@gregkh>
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
git cherry-pick -x 35fbc5a85891b2550425c7365ee3e011b505760b
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121630-skewer-apple-5207@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 35fbc5a85891b2550425c7365ee3e011b505760b Mon Sep 17 00:00:00 2001
From: Peter Zijlstra <peterz@infradead.org>
Date: Wed, 18 Nov 2026 14:14:46 +0100
Subject: [PATCH] perf/core: Cancel hrtimer on perf_pmu_unregister()

Since perf_pmu_register() initializes the hrtimer, make sure
perf_pmu_unregister() cancels the timer before freeing the memory
it lives in.

Fixes: 9e6302056f80 ("perf: Use hrtimers for event multiplexing")
Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..f424b72239b8 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12968,6 +12968,7 @@ static void perf_pmu_free(struct pmu *pmu)
 			struct perf_cpu_pmu_context *cpc;
 
 			cpc = *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
+			hrtimer_cancel(&cpc->hrtimer);
 			if (!cpc)
 				continue;
 			if (cpc->epc.embedded) {

