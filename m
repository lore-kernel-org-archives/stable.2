Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423120;
	b=e7ziAcOEXBAnAn7Hv/d9Iljus73xsEeh1tBYx3/4DZ1nC0MejCe2ZWNM6x/d8puKLEIZ
	 urtpOGTrhPAGkVFMUEvp1RuNKvVAM39Giig4vYAMAc2y0w4aUXUWWpPxVOBJwqWOLl5/E
	 239417TdJG2XHvvjI4DhoLyUvZZ0aTcTG4zwIsrtxaAEtcCF/w+N2T2glqbghXaxzxjto
	 4WhZJQm72XUNcPSEsVFHcYOcfIRCgu6xmIoH/I29BX31DVdpMCzjBmz/m6WG2j1lpwmwC
	 bRHAosIZAVC9PaQwZ9qPXT8xE17AsnTEbWqgSA0Q9/lL0Iq1adbladSGGvLUC8nJMjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fj9yHJP4zbh4kE+9hPZVm98kd/eX994Mcn4CzKhQP30=;
	b=fHqjxCuRcFy6fTssciK57lq5Z+z5ikBiqgQUeGvzBMVeCGa+shkBS8IfQvLWRpRqVw8j
	 rNHNMTvxiAGGoMZhLwFQ8BMAt/7SoAwtz4fGLcnRZK8Es3a1oUGq2e1JbeVSDnhJYG+7O
	 E/99VlOchhQWGfADslHxSTyEQWoVKf1R4DWPHKrD/5qo9bk1KWqhtjYsMax+bv+ssqHGj
	 iRz4k4Od2U186k9TnBQ/adJqEWDRYFzJB3vlghNMhyu1GwuknvIj4aRzpcnr0kU/ahNVs
	 DjgSq9qyj4wv4cSuFCpU+yLiPppJsJSdFnGeZog2V5ZdJ7v6CyMnYUUrKegbfRb3CyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVUK65IQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98AA606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVUK65IQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 113BC1F01565;
	Wed, 16 Dec 2026 12:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423120;
	bh=fj9yHJP4zbh4kE+9hPZVm98kd/eX994Mcn4CzKhQP30=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SVUK65IQFuuSuTL/svZBQqTLeFomBf2qMfS7t5QPY3qOtZJhvIPR4vUoYBRjXu9m+
	 xVNhCac19BjCDKMeSWzB0fCWrQ9YZmDUmvFRR7CFpp6AUk2ihwMxepyGDdixUm5GQb
	 xcB+dBhNJNRxC/cuCB40a8MGGXaRj/JvF7c3om+sGod53gzmmMYojoAtABaH64QB++
	 f1O7zyNyPNsAqnUZRTFjTL9Giy+2JT86zkCYjysU2aJlE3afzPJhv0/OQ8agM3ChFt
	 hlXx1F8TPLOuMSOZCBr1ix1MH9Mz7wnFYK1U2iyAxx28wg/WjygN2I0djYrTyocfMG
	 fYMSHzS8/vblw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mani Tofigh <mt4022@columbia.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 3/8] kprobes: Disarm disabled optprobe on forced unoptimization
Date: Wed, 16 Dec 2026 07:11:52 -0500
Message-ID: <20261216030904.1672893-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216030904.1672893-1-sashal@kernel.org>
References: <2026121509-shopper-crazed-3ea8@gregkh>
 <20261216030904.1672893-1-sashal@kernel.org>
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

[ Upstream commit 0be7a931c5e41dcfdaf297f5cd34def2696b0a7e ]

A disabled optimized probe can be freed with its int3 still in the
text.  It waits on the unoptimizing list for the optimizer to remove its
jump.  If another probe is armed on one of the bytes that jump replaced,
unoptimize_kprobe() forces the unoptimization and moves the disabled
probe straight to a cooling list without removing its int3:

  Task A (tracefs)                       Task B (optimizer)
  disable k1
    /* k1 queued to unoptimize */
                                         /* still on an earlier batch */
  enable k2 on a byte k1's jump replaced
    unoptimize_kprobe(k1, true)
      /* int3 back, k1 on a cooling list */
  remove k1
    /* k1 freed, int3 left in the text */

The next call into the function then oopses:

  [    9.924313] Oops: int3: 0000 [#1] SMP KASAN NOPTI
  [    9.925627] CPU: 0 UID: 0 PID: 68 Comm: kprobeopt Tainted: G        W            7.3.0-17087-gd865f2677c44 #1 PREEMPT
  [    9.930933] RIP: 0010:__do_sys_sysinfo+0x8/0xe0
  ...
  [    9.949348] Call Trace:
  [    9.949890]  <TASK>
  [    9.950404]  do_syscall_64+0xfb/0x590
  [    9.952027]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  ...
  [    9.966436]  </TASK>
  ...
  [    9.968009] Kernel panic - not syncing: Fatal exception in interrupt

Disarm a disabled probe on that path before it goes to the freeing or
cooling list, like do_unoptimize_kprobes() does.  With the fix, the int3
is gone by the time the probe is freed.

This bug was identified and confirmed with the help of a deterministic
hypervisor currently under development.  The C reproducer below however
hits it within about 10s.

Link: https://lore.kernel.org/all/20261105-kprobes-optprobe-state-v2-1-7a2f5290baa0@columbia.edu/

Fixes: 06e0d3b89da1 ("kprobes: Make optprobe optimizer multi-generational and asynchronous")
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 4fa83c0b9e5f ("kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 1fe08cb377339..250f659507e25 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -1002,9 +1002,10 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 				 * for cooling down (or freeing if unused).
 				 */
 				force_unoptimize_kprobe(op);
+				/* Disarm probes if marked disabled and not gone */
+				if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp))
+					arch_disarm_kprobe(&op->kp);
 				if (kprobe_unused(&op->kp)) {
-					if (!kprobe_gone(&op->kp))
-						arch_disarm_kprobe(&op->kp);
 					hlist_del_init_rcu(&op->kp.hlist);
 					list_move(&op->list, &cur->freeing_list);
 				} else {
-- 
2.53.0

