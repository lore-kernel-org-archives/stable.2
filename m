Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420541;
	b=F2juOznpjEGbFIpfKya9MydsNMljiKkjr+J5fu80Q9dfaqSSS2ZwUqgE9yLV3VhDRuLA
	 UGZFwQuAntqCW8ihTPju5MpFBzhkFpr737lniwjG5UPS8UTjBACezO+4H+v8IGGALiLaw
	 LUEAapKAjC23sHodJeWK8XIQDOM7hGZ45C7kcSu7wFpRX+gRJzTGebA+6KMQKYn4sIK2j
	 27wJeAz7PDB1YPjQPoMnKMXZL2q+fCSaA+6sMc3e2fn1Pfdd5xNB9Bryyog9X3qYAxlqM
	 BQlz4uWyaDFm8dSn1fFoq36fR0Z7jHolp6lBmC/Um39711YbLlUXtT8HVKSkXdfFkBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420541;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8baYny0pZkm/2gol5qbesGAgz0pprT/VTj/eCWGO1fo=;
	b=EGaa4ZAUnbJzFbK1qnDv6WOoDe1GvZ1YU45eudkeDTSdPzOLvkiUU1/NkkAg8jkTCYsG
	 7/e4mf/C9gR9Sdn8cv9Bv7zDUuJxCZk/QU77QWz3QzfyWCwspJ42VTS8zyE0DAs+v7reO
	 AHQ1PkgSHuOKE2Ptbbj0zrayd8fU30qyMcQLZ8YmnqvP4ReJdr77VOe4z/HK9qDxL+YRl
	 8u7sxHi393Gl7o9ey3JW4XRKSIGqcQDgAHe/kCk2+9fGoonKLNP4vEsA7iRtR13ZaFP+4
	 DvUtwTWA5PsXFnBG6TMJ+5Hih42ygV9eowFtgUVvF3meU+01OBKfBHlAU1p/vcPZRSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LeINzqFM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1022606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LeINzqFM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F1491F0156B;
	Wed, 16 Dec 2026 11:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420541;
	bh=8baYny0pZkm/2gol5qbesGAgz0pprT/VTj/eCWGO1fo=;
	h=Subject:To:Cc:From:Date;
	b=LeINzqFMxQlroUnMW51xidRDiRWmhD0XQRLMO26S3J1fqkVV9tQ13Hlpa5tW3vrXP
	 7C8U8WnTTK6Ygd3Rk68JtikOsCM1fPd4r12MwRM5Xk1PDsHK5VvwNiV1IeeyigkFYi
	 koyqqDMaXU7viI4LsBUTMxWJs56cGkYyAykgOAf8=
Subject: FAILED: patch "[PATCH] parisc: Use inc_irq_stat() for the FP assist and unaligned" failed to apply to 6.12-stable tree
To: mattst88@gmail.com,deller@gmx.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:45:57 +0100
Message-ID: <2026121657-routine-tinkling-d492@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 6a923ca66ddd55f09b8005cd6968a715f0501015
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121657-routine-tinkling-d492@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 6a923ca66ddd55f09b8005cd6968a715f0501015 Mon Sep 17 00:00:00 2001
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 4 Dec 2026 22:42:14 -0500
Subject: [PATCH] parisc: Use inc_irq_stat() for the FP assist and unaligned
 counters

handle_interruption() enables interrupts when the trapping context had
them enabled, so the FP assist trap (code 14) and the unaligned access
handler can run preemptible. Both bump a per-CPU counter with
__inc_irq_stat(), which is only safe with preemption disabled. A task
can migrate in the middle of the read-modify-write and lose an update
to another CPU's count, and with CONFIG_DEBUG_PREEMPT it warns:

  BUG: using __this_cpu_add() in preemptible [00000000] code: systemd-timesyn/1338
  caller is __this_cpu_preempt_check+0x38/0x4c
  ...
  Backtrace:
   show_stack+0x68/0x80
   dump_stack_lvl+0x1a8/0x260
   dump_stack+0x34/0x48
   check_preemption_disabled+0x18c/0x194
   __this_cpu_preempt_check+0x38/0x4c
   handle_interruption+0x674/0x106c

(The rest of the trace is garbage from the unwinder bug fixed by
"parisc: unwind: Stop at interruptions from user space".)

Use inc_irq_stat() instead.

Fixes: d0c3be806a3f ("parisc: show number of FPE and unaligned access handler calls in /proc/interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>

diff --git a/arch/parisc/kernel/traps.c b/arch/parisc/kernel/traps.c
index 4c7c5df80bd0..b3528696e572 100644
--- a/arch/parisc/kernel/traps.c
+++ b/arch/parisc/kernel/traps.c
@@ -633,7 +633,7 @@ void notrace handle_interruption(int code, struct pt_regs *regs)
 	case 14:
 		/* Assist Exception Trap, i.e. floating point exception. */
 		die_if_kernel("Floating point exception", regs, 0); /* quiet */
-		__inc_irq_stat(irq_fpassist_count);
+		inc_irq_stat(irq_fpassist_count);
 		perf_sw_event(PERF_COUNT_SW_EMULATION_FAULTS, 1, regs, 0);
 		handle_fpe(regs);
 		return;
diff --git a/arch/parisc/kernel/unaligned.c b/arch/parisc/kernel/unaligned.c
index fb64d9ce0b17..454daf1f22d4 100644
--- a/arch/parisc/kernel/unaligned.c
+++ b/arch/parisc/kernel/unaligned.c
@@ -378,7 +378,7 @@ void handle_unaligned(struct pt_regs *regs)
 	int modify = 0;
 	int ret = ERR_NOTHANDLED;
 
-	__inc_irq_stat(irq_unaligned_count);
+	inc_irq_stat(irq_unaligned_count);
 	perf_sw_event(PERF_COUNT_SW_ALIGNMENT_FAULTS, 1, regs, regs->ior);
 
 	/* log a message with pacing */

