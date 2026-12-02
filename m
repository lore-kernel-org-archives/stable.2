Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220997;
	b=RKtZNQD9hIr6LC5vzzau5rxyWX2N5Ji+rdNYRVLiVcXMdkjiUJ1FHp99t2vnxiJtObxq
	 l6zFweTqh+JrNfaFtkTBYFVxS5Yj/XUNTt9Qz+WHGBUtfZhc9SbmQrKEwQ4tE+V4atKvh
	 svswbC8foYcrsIhqUBNvY4sZNgLzQM/L0d+fES9uRMhca50dm1HglEI0kdqiS1Y/ta4kF
	 KxC87YEI0wYjz17sXoZ+QWa7NReN63DsYTPXLtiz5fexWTjW+Lx76iUui+kMKWrz5YUTI
	 snFwKol5f+4ANiXPneMPhjO8Cu3KJKIAhIZh3u+U2nF/f/beVdggTQ+0hq5knB8dseQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220997;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yxr/S7je019o9DvcCkSepthEQJAVIXTtN3vf0qzGCi0=;
	b=sVyFL1dZPaUDPfkJJFzHK6LC5pwkdEY97a2gWXgOLSwtJavf7r3NkXSUR9ELloDFbc9e
	 oAFwaO6YIm49OFK2yEQTJ0AHctyfw3Qunp/YiG3aucCyPewfyQJymEJh8tWait04baMIP
	 jAn10KIWN26EMa52SeL1VLJpJkb8fMPkPi6wEG9O0G32+HAncGD7SYq86iAXUsYdmN7sI
	 Qy/CcKOci37CfejLkDf1wdkR/tSfFrDFXYy0zAR0TOJTKZmzoLXyDjlyjesnoHjQlLxCK
	 4UzCPux+Qk1E5FlinbHJu0WbXTv4xsfyzhH0twxqaSF1Wbcj0pKNFNa8H7ljILJeZKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HRQWLRkb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B177606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HRQWLRkb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815071F000C1;
	Wed,  2 Dec 2026 14:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796220996;
	bh=yxr/S7je019o9DvcCkSepthEQJAVIXTtN3vf0qzGCi0=;
	h=Subject:To:Cc:From:Date;
	b=HRQWLRkbDF9qXYJb946FKVpNJsHtWA1x6fv7vW3XhtAiHZzyunNhXN8hTFGa2k91H
	 K190/dWC7hzjkixwH2SmGfxN2rEtz1vkrjp6Oi3XJVEuELjt6yvxGiPUw6Qg9fhJdW
	 aR+oU9z43DHBph6ZtLQffFDHfs7oXdSHU82uked8=
Subject: FAILED: patch "[PATCH] cpufreq: Skip inactive policies in cpufreq_driver_target()" failed to apply to 6.1-stable tree
To: zhongqiu.han@oss.qualcomm.com,rafael.j.wysocki@intel.com,sashiko-bot@kernel.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 13:59:48 +0100
Message-ID: <2026120248-concerned-system-eb91@gregkh>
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
git cherry-pick -x c5bdb87573726d3a10c58bb3ae09daf017be2297
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120248-concerned-system-eb91@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c5bdb87573726d3a10c58bb3ae09daf017be2297 Mon Sep 17 00:00:00 2001
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Date: Tue, 10 Nov 2026 21:58:14 +0800
Subject: [PATCH] cpufreq: Skip inactive policies in cpufreq_driver_target()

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

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 24319b214d7b..4332cb114070 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2452,6 +2452,14 @@ int cpufreq_driver_target(struct cpufreq_policy *policy,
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

