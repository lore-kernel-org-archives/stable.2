Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423136;
	b=WYoVtWUcVC+LsSLliFQxA50kOGXrLoo6CY/2Q6dbrcDSp9dp4uD6l1sCuWmbBk+KY5De
	 ua43bOiGM20tIFi+z9Xq0cbjHCFmOOvGmLAjWKOp8XYFx6hyu8b0pDCLfp/Zk3YH+AaKy
	 ZyMgQIjRHsHJTX92FpNvDUM/ZQR9clR7JrPOj02fRgMqBoEdTVTASQYQZ9XIEJ28028uI
	 FwlU0ozAm9xFIWy6FgWdG7GzwXq0cmaBsVsyaOggQhTwmerTQcG7eAJVsQSLExuJh90QA
	 vYvt7v6OSdjPtyLQSXV1TNXWhthyLiEI8ILfMFSaOmvv/o0AM4rSzE0ECUZUFTEERtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Uu7DYcr1RkIcxQyG9slGXhwxX4llVD16LXRYttHTTCY=;
	b=Pn58IXh9jr/Sc85z25b43Giu7GdAFzyc21+kdTo9wMwXROe7yXUvFf67cMwIG3DPSsIk
	 qIyIGhHbF6NX0lXyPEtbRyQP6QMbvq/JXIoWzZHIW08ydwCt03IqVtwdLeUfglL/WzumB
	 1l1QuU3FbOcK21cr9nUbQ7NuIYQFCvGuPp9crK7KPVKOBY023d9Ly8rUqdwTDy53QfaVX
	 4Hyru2+MYz5FvP6WTudPj0y8pRGG3Y7LSHDO/hfMv1qWVNeebuZQ8ELZGtDGTm9zD8b3v
	 U+52PwxjTbWN65HtXN6KTW5+tPxD2dyvZ1e5Ykch134r5iMgaonhs93Z1WBrOY51XGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g0bYRXb/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D5C606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0bYRXb/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BFB91F01565;
	Wed, 16 Dec 2026 12:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423135;
	bh=Uu7DYcr1RkIcxQyG9slGXhwxX4llVD16LXRYttHTTCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g0bYRXb/gDIgRuK6ipEECzREqduGlfYJzi+3VjmlVj21OUNcxFNYrv8QkIZroD+ni
	 Ei51s1KISqByZlEA2f4yVX5jOO0/v6Qyx3XZ6gtAz8wc8axhoGQdsaYna6YauAigaW
	 Xocx0Gohb1BiU+DKf/NYR2fP8sXMGBJ31u8MWSw2sCs0JjRnq/fjpBi6u+WNsuxB5I
	 EP9oRJBITxlUdmmY1LHjmTQ/wxyH/IzSJnumcEnGaNyb0tQPP3uSM4/3Wv0BL1pt28
	 UCFLMgR5KTP0IOAWkAZjt7Jkk/29DXeQLpyrUFT7zfkJYj3apgJ7UPu1G0TgzfAQfn
	 qY6+sqDJRoN/w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mani Tofigh <mt4022@columbia.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/6] kprobes: Disarm disabled optprobe on forced unoptimization
Date: Wed, 16 Dec 2026 07:12:09 -0500
Message-ID: <20261216030844.1741542-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216030844.1741542-1-sashal@kernel.org>
References: <2026121521-faculty-culinary-5824@gregkh>
 <20261216030844.1741542-1-sashal@kernel.org>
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
Stable-dep-of: 60d7b31ffca3 ("kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 75ffb7c6638bc..b253a98dbbd2f 100644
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

