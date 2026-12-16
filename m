Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423779;
	b=c96rL7yJyFi4sVRf4l56tV96lXJeY30f4O/Po32WxyKXPODJKP+MuUYoyMUNIPgypccZ
	 C4vyIdLjOWNZugAXvxE42zK1PP5cxoJMk6hNbClHhyGwPMZ+89Ys+pOVWXj8u9qtmgTW1
	 G1vr0ITMqhfLeBLv9y6Zln3b1VmBYsSpsEDgRgxlm9UzVsmWd80aVS9FtO84c/lgk7YVd
	 P7WHPj4xQD7032ShzWBOOJyMgqQCa33QxCIamd7yLSJURmauYc45iffZIUvMCu87adneU
	 6ZEmh0T9/nKluRaRtiLmDMcQHmk74rwi+NYucmkhQGSvo81+yIB1ISVvg3O+navzFMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VTg9ujGnNq79grMNHOQEwKE6pNDvUQEh9qC+q1JkMr4=;
	b=C2ejm28Az4mIk8pFXyDXOvwxOknptnUHQQ0okedxfCSFxrjaI+UVXrLcpkWy9ychWz60
	 dvNXgXYa3Ax2RgvY97cPtmAOu6BRaYfDn/7tZHVAKG1fS13v29tWpwMwnGH5h8Jnjhbll
	 od69qnaP/StDdKq+qo1botqfLi49KAVR161A118g8pZAfHK++2yRlP8ojNNwcF1etwbKB
	 AFm1zsdbVTqMZI8B/DVfe9ddQZHi+gj5u0YFK2My7xYZCxaAJ0sH7T4724qLvm6H6cRMZ
	 H7IkM0W4grn38EdFdmXiOZISukggyluNK2LtK8bTp9C15VN3HVYnAcBTz+v8AJXpWHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eB46WRMV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10A4606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eB46WRMV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AE4B1F00936;
	Wed, 16 Dec 2026 12:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423779;
	bh=VTg9ujGnNq79grMNHOQEwKE6pNDvUQEh9qC+q1JkMr4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eB46WRMVoDlsfoebFo/DxeeX0G4Bb+LMy+GBWSGWarENiBfn7ztgPeVqKpm5Fcq7B
	 lgy1/pbLTYHGZEdAlwioqU3oSp6KprJM/p9X0xxMMv52fJmQGv18G67LvGn3qrPRol
	 7fE2biu29+lSQx+86aexwD+L948ZAjlXLcJGU64Ek3PEJQ6B5FpAqhzLgDPfj2oWmM
	 kzIchmcWxmjjKqiMF2vukx8EoeOGs1W0hGP9ZJMMa4QH/Wf1oF3KdpPq7vS78uXMaW
	 4LV98q3vdr5icbVlQzS9PL6w6cfLBlQ3kKzmBKiIOjQwtRaZRuwmS4YtLqK1r7YOVf
	 7Yx8/8P6Rpr7Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mani Tofigh <mt4022@columbia.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/5] kprobes: Disarm disabled optprobe on forced unoptimization
Date: Wed, 16 Dec 2026 07:22:54 -0500
Message-ID: <20261216122135.2802764-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121522-defame-fancied-f824@gregkh>
References: <2026121522-defame-fancied-f824@gregkh>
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
Depends on <20261216031402.1749891-1-sashal@kernel.org>

 kernel/kprobes.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 3bb23001b729a..22736f7d1c861 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -1016,9 +1016,10 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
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

