Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420701;
	b=iIGQIvGegx/rnNaE1Y2Y3VPgmQDlJMkq4VNf6icL/x5Y9Si40CUF6uL+lIBg87iMNFQy
	 68nuUdPwnwt4WM60x6hML56oVZWw3PtUs0kutMuJ6jO1QJipcEN1+rNhovYDRZW1zUdWD
	 NKMRCwY6CrcsSTEn2zoedV+fNU9e6+3tyFH2rGaSSU4wwKk7dnl3Ov6NAKMbjRMKRq73/
	 Y4uX0mnXH4otXXrPcEB8mn7AKit26uJAybH0FGm+ojsUA13ndfIwq5TJrZPmZ0cTe3Cz/
	 U4HiYmlzIPyK+eD7dhCqprpMPNlxTBBVuSw8slLoZ25P8vdhZvY/xUFRpQFaDQl/Tjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420701;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=D2gv6dz4xr9bDhx2tpb+Xp0kXwOpOscnYEWT3r4iSTI=;
	b=VWxzms3m/h2jG4kRvN2/y0aQL0hi8bFzFmVxPXCdzHk+HA9Jgy/9GhONiOyUvu3eChHC
	 l0ZemFIjldH2p8AaqIOaIR0OAyNWv5ZLRXiD+2FCgTqfwqoWgPoYsikjEeNksUROeXeWn
	 dqdZH3Df1d/F/D84IWp6Sx92SzqsEhs737v9/hNQsFKrShdpGzK6Hzmsc0K3hrjlFS/Lp
	 i4XkTw9AlzoRghFU2B13K5mhrkI4GUKMOeb88bqA2HzjjXdYdsI2ut/jsGd9KBe33CLM0
	 mC+nyZzRO8peZcXWsrhXH+RqLNVi4vOzFyqTr9hT3SloQsg6GXn+PTrcM16T2Jc8qYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fgm5ukMU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D39606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fgm5ukMU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57BB71F00936;
	Wed, 16 Dec 2026 11:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420700;
	bh=D2gv6dz4xr9bDhx2tpb+Xp0kXwOpOscnYEWT3r4iSTI=;
	h=Subject:To:Cc:From:Date;
	b=Fgm5ukMU6kAXudIYVrxHaXdjaWq5rD3eOmNUky1tym41O/nn+OGKZNgf3pXfd2I6t
	 35dagfjc/P9THawRZQstGjETNTkKHu4RvevEqobrlaKZ+qcycp65C9Fkxd1t427K1N
	 VA0/4GaJVpP3AG9BhTSDifkzEt16fx7qsDCne/MU=
Subject: FAILED: patch "[PATCH] perf/core: Cancel hrtimer on perf_pmu_unregister()" failed to apply to 6.6-stable tree
To: peterz@infradead.org,mingo@kernel.org,stable@vger.kernel.org,xuhx@hust.edu.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:53:30 +0100
Message-ID: <2026121630-trance-unpopular-531b@gregkh>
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
git cherry-pick -x 35fbc5a85891b2550425c7365ee3e011b505760b
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121630-trance-unpopular-531b@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

