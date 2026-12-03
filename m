Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326859;
	b=Vh/xxet6Akh7dz8MCbPsKBZTjXOSiFSsSQ2D4tAZBageNFq4Lnj0GiXTN9yo8fjLBjbX
	 zrg8c0tUFjIt25op5WUqvZjrqYOU47s1gbp0+QJ7KBYFaGw8xGyXOAqiBG72V0HZBMMqr
	 dwJQiHNeE2kIvHM9DnempMwDYLl3XscqHaMYLmFOa4d7KC5TPlec07NF9Ia4A+rkxiusm
	 5cQjGcB+J0mR0EKSM60NCNIChoHM4ELpiO5eKkCbamziGINH0FOYD+xiqCproNn2yCD1I
	 RMfaFqgilcCetAVPkGfSbO53INOs6MYyR9hfTHgx0uLnQpRfbaDZFR1NWonV237jenA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TAZQVwMBlO2nk1NqEkIAkiVoAtWM2Y4yWyKdLlDI/6Q=;
	b=PkVjEJEHooGYMSGf+kyMlkr/2rLzYnoqEAy+TyioTxOoFbkwj0uxTf/7bwIXbYzAFENo
	 CS4XV9UzWldwAVfYq4kshqxkwu0ByB+0LC0vV/3qyovQzbdH1xTfusZy2bRKrelEsZgJ4
	 jBXSLcAliBT492RkRSjImEDpONdW7QxXdLtgisHGdOa2yaWsp4sy+dgS67yh48NPiwyPA
	 FCitaP+9PaNlQ6I/rq3zPC6Ycqra/5oPDCGk14vKtY7JA/vORHxrTU+RJHdc0F7TPctYm
	 F9Oc6uAhYCVRMgSK0WTJxsW5MhhvyzsL+HOYycP5lR+6bxfibuT6DmoRTsPePGqVlwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBUX604w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B4260A3808
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBUX604w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90DB61F000CE;
	Thu,  3 Dec 2026 19:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326859;
	bh=TAZQVwMBlO2nk1NqEkIAkiVoAtWM2Y4yWyKdLlDI/6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JBUX604wNDhYqwUNTmeeOxmmWM7fPM3jLucBkix4Y4USfa2ZWfrKZP7zqQlbMTQOU
	 ZAnhaxQEGD/4lPk7ISkJmztOAKBqmQx+L3VECKp/V7GonOaDz09pCEXxeJltZIvYAL
	 iy9qErDcfdS3yQgG6WZ41BtsK8dNTAKAX2PjrE+Aj8V1F/MUoucbdLXQ9L5B47/drg
	 MGBPr4BZA5ifQDuYJs4RaQfQkAQa7KPlpCERhqm8YbmZx+qU9plovPk0qwXFksXFcO
	 CzZKoUZei77uC83/rjlBEene4BXQZMAIGIb7V5Tpvdy+Wo2E3TfbTVZtXRlELlLdya
	 8Qk8V+0FhHZfw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Sashiko <sashiko-bot@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 4/4] cpufreq: Skip inactive policies in cpufreq_driver_target()
Date: Thu,  3 Dec 2026 14:40:53 -0500
Message-ID: <20261203194041.666445-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203194041.666445-1-sashal@kernel.org>
References: <2026120248-concerned-system-eb91@gregkh>
 <20261203194041.666445-1-sashal@kernel.org>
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

From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

[ Upstream commit c5bdb87573726d3a10c58bb3ae09daf017be2297 ]

A policy obtained with cpufreq_cpu_get() may become inactive before
cpufreq_driver_target() acquires its rwsem, which may lead to a NULL
pointer dereference:

  CPU X                      CPU Y (last CPU in policy)
  cpufreq_cpu_get()
                             cpufreq_offline()
                               __cpufreq_offline()
                                 ->exit()  /* frees freq_table */
                                 policy->freq_table = NULL
  cpufreq_driver_target()
    __cpufreq_driver_target()
      __target_index()
        policy->freq_table[index]  /* NULL dereference */

Before commit 2372784542cb ("cpufreq: Drop 'freq_table' argument of
__target_index()"), __cpufreq_driver_target() returned an error if
policy->freq_table was NULL. Since the offline path clears it under the
policy rwsem, which cpufreq_driver_target() also holds, that check was
sufficient to prevent the crash.

The race has been reachable in-tree since commit c210063b40ac
("cpufreq: mediatek: Add opp notification support"), which added the
first caller of cpufreq_driver_target() that can run concurrently with
CPU offline.

Address this by making cpufreq_driver_target() return -EBUSY if the
policy is inactive after acquiring its rwsem, in analogy with the checks
in cpufreq_get(), refresh_frequency_limits() and the sysfs show() and
store() callbacks.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261104153042.3987338-1-zhongqiu.han%40oss.qualcomm.com
Fixes: 2372784542cb ("cpufreq: Drop 'freq_table' argument of __target_index()")
Fixes: c210063b40ac ("cpufreq: mediatek: Add opp notification support")
Cc: 5.19+ <stable@vger.kernel.org> # v5.19+
Signed-off-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Link: https://patch.msgid.link/20261110135814.621355-1-zhongqiu.han@oss.qualcomm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/cpufreq.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 8fda458d38bce..67de4897067d5 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2395,6 +2395,14 @@ int cpufreq_driver_target(struct cpufreq_policy *policy,
 {
 	guard(cpufreq_policy_write)(policy);
 
+	/*
+	 * The last CPU in the policy may have gone offline after the caller
+	 * obtained it, in which case the policy is inactive and must not be
+	 * used for changing the frequency.
+	 */
+	if (unlikely(policy_is_inactive(policy)))
+		return -EBUSY;
+
 	return __cpufreq_driver_target(policy, target_freq, relation);
 }
 EXPORT_SYMBOL_GPL(cpufreq_driver_target);
-- 
2.53.0

