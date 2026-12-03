Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326232;
	b=LxGHoOG6hodfcIx5CWG8Lqk1U5fEMcDM4wS4rZuf90UfTvn4JdhV+fBaW5fsaXyYbBgf
	 /TiVi+70t7b3iwH3gdTjg/jpLSZ8KIabyXySZ/z2Ff8Z9Vsg4sXbgt3nyNSMKbRUWttx9
	 kLGf/esE8aZLkDppBHio3VmXyhwL/oOE4RvX+77V62z79+HxUIJg+XFPbH7F3EVYOE1fR
	 Zwc789sFjBbwbb6/FUcHKIDX3ubeBLX2s5+kNj49FUI6OjANsXfAPjfPb/pyPkNwZG6Eu
	 ILr6kACGAnqIq8VAKWw7Kr5tN86yZUJJY3Rt8tqdG+VjHeTX0pJkmdVkBmTfM6Ww7Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hQL8Q8sD0DTXg4vr5IQ9fgfQ47qv/4T5GxBvhTl5w2o=;
	b=Y5zKvyz7/uZOwgRjpmM8LMJkmmo96ZgqqatkTc7Uq/zjK6sl7kJ6bSryn/4vXNXivIhV
	 NQsT9ycHDSArZ1o1s0QFmU/vadCMUoIMezbkh2ybQeQ7RSFdamVM4iwisOIeGatU8mcWH
	 SOWAQWf6AKz2/O353/vB5+31ABPJeqAqFGtzZuiKVqi7kAZeaaVGod5u/CGLags3C6p1q
	 c+V03oyEU4OyaLYz0wIig2d+P++kqMHToZ4aqoCkS/CshjJ7KSTSmysF/t+3DqDG7UxUK
	 99Si9D3BeWioNru8HdVfiOjT5tBCAuIG7XEO8OkWZoWd20N8aBEASV1UP4CihwSkwGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIXkp202;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A003606A334
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIXkp202
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7241F0092B;
	Thu,  3 Dec 2026 19:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326232;
	bh=hQL8Q8sD0DTXg4vr5IQ9fgfQ47qv/4T5GxBvhTl5w2o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AIXkp202e7bED9ZBv2Q+xAMnDBFVbAJdPdT6DxyLf2Gs0YioEIAi4rB1WgAA3ja/m
	 GmWcrISEYHiT0fjcW8bMaJSJNMNUUQcrWOpudWN0GdSlBvnEcWQap0liQ9QgLUmzkx
	 Aes6SGHLV9MNYDOOlttDhSc3VWqK7Ah4RpAiZ9surdVMt904zG524qdBo6V9jJ2pkS
	 bnqnAAavbDeXxo3brmxqsROTqVfyS1rSbA3wqKC0JieqvAL5SPZst19vBo6HwIkQoo
	 YAf3WRNZ4rEHOiMPriiI4o2xkZHUnJ6Lfuc/gh0xG4d3W9346zZAGafcyKnMIpwLrq
	 +rrRZz2nQpCag==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Sashiko <sashiko-bot@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 4/4] cpufreq: Skip inactive policies in cpufreq_driver_target()
Date: Thu,  3 Dec 2026 14:30:26 -0500
Message-ID: <20261203193010.628401-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203193010.628401-1-sashal@kernel.org>
References: <2026120247-residency-drab-33a4@gregkh>
 <20261203193010.628401-1-sashal@kernel.org>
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
index 18666cdf64d29..7a8c4628b4a9c 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2454,6 +2454,14 @@ int cpufreq_driver_target(struct cpufreq_policy *policy,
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

