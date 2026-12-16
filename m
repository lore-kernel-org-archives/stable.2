Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423780;
	b=eOmzW0w1laKQNp2eGMbE0aOEulU2NK57TN15MZpjUjIdgyIuHFAF8AFb9aJicmTmxY/E
	 8Cf7eVos4AP9+kCd+RV3LYxgEKup89421TsLnAZVAT+4vnrHm1veUZpSyGsrqqDciDx3h
	 GpKt4blpb/vAraD3pGfExijps0t4L3/WLp3KFYbRXgHSCSS/Lvc8FGcG+48PacZU2Q5b0
	 YpcPWy+QtWKF45mgn2NcmFaP0DkLxyy1cigvvrDOlUm1CFJCIdbd/XnNLHPgfgVfVtV9f
	 UPU9Hk9F3SO59V/0B+WRuAeJmY/G689z1bJlvfxsLzW8yeBn8L0SPs5lj1b+/6W1OxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pQjqemgjPGJa8yaE16JCMEVJdc+H9cU0khG88n9Bt8E=;
	b=FkUv1zXCadTnY182qkzWuSUKC9/FlsXRETuzGLHAXDUxJgPusoZDZJJ7NyaTpV3QyAzS
	 kXKvzKGZxVc42tjFR2ezq8PKs0BVdDJs2Y07sJUmtlJxAS/xxRH8f3uNEgzAXas/SbJ1A
	 aMsbXHmaog4rtE0NtbeVpSq9fYbhVkyIJGzwYKVPTfavHfXFquyzdYWkrj6Y6rAbrEMbm
	 AjRbo/46jUIWjUEeljHq0iEnmS/7yaMoBdb/FCNtaieZKgbrA2dBqYrtvoCRd0bFa0nAE
	 3WfWAb507ckSWIkmDSrB3Ssgk+HyV5M6H2cqUAvWaXpDEEDlgQtPm8PF0MyIIMrn2DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2X4UaSq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832D5606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2X4UaSq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEA5E1F01566;
	Wed, 16 Dec 2026 12:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423780;
	bh=pQjqemgjPGJa8yaE16JCMEVJdc+H9cU0khG88n9Bt8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d2X4UaSqbWItHz8pnVJEVHBnFn6svbWvaDehy8e7ciqMieQtFaDKM4/fBYhi7efrP
	 vWX+1YSy4JFXBMGdqQxVvCsBC0qpwuAT4XFvFsxyKCHIYlJwCg9leSwhpJM7oYC8ce
	 oQqlWzHg1glr4ZPuhSKvUeFoYsNdfalOmSYSsoou2adDhL94/zpUODt/Zj9PeZX8cx
	 SxUw7fMCIFv5DHSsbN7O4/CRFuveZ3A3uOWs4/9LBS/MngWfcQk0dXw0+XQZij6gFO
	 H/ddDkxS+bAW9kQo2Y6Cm5yjq018s9sP47AZDWSPVTkSHz8Qto0rH0UEYsC7KFdgr1
	 S/j7xVkRserjw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mani Tofigh <mt4022@columbia.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/5] kprobes: Do not disarm unhashed optprobe on dispatch
Date: Wed, 16 Dec 2026 07:22:55 -0500
Message-ID: <20261216122135.2802764-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216122135.2802764-1-sashal@kernel.org>
References: <2026121522-defame-fancied-f824@gregkh>
 <20261216122135.2802764-1-sashal@kernel.org>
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

From: Mani Tofigh <mt4022@columbia.edu>

[ Upstream commit ce9bc14902d1c27b6c0eac25666e2516e13f2b19 ]

A new probe at the address of a force-unoptimized probe can stop
firing.  When unoptimize_kprobe() force-unoptimizes an unused probe it
disarms and unhashes it, but the next dispatch disarms it again.  If a
new probe was registered at the same address in the meantime, the
second disarm clears the new probe's int3.  For a module address the
same disarm would write to freed module text after rmmod.

Skip the disarm for unhashed probes since they're always disarmed before
they're unhashed.  With the fix, the new probe fires.

Link: https://lore.kernel.org/all/20261105-kprobes-optprobe-state-v2-2-7a2f5290baa0@columbia.edu/

Fixes: 06e0d3b89da1 ("kprobes: Make optprobe optimizer multi-generational and asynchronous")
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 60d7b31ffca3 ("kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 22736f7d1c861..34a81dd409b69 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -633,8 +633,12 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
 	list_for_each_entry_safe(op, tmp, free_list, list) {
 		/* Switching from detour code to origin */
 		op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
-		/* Disarm probes if marked disabled and not gone */
-		if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp))
+		/*
+		 * Disarm probes if marked disabled and not gone. Unhashed probes
+		 * were disarmed before they were unhashed.
+		 */
+		if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp) &&
+		    !hlist_unhashed(&op->kp.hlist))
 			arch_disarm_kprobe(&op->kp);
 		if (kprobe_unused(&op->kp)) {
 			/*
-- 
2.53.0

