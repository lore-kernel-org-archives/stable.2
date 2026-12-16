Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420544;
	b=CpeILrRyNRQO6GbMgX9Q54lNEn29GxkKnBwjIzL0rjSsefTzfWrrmAaV7uVfTKnX6YSr
	 x402VlFnO0qxCqLtmoO4a6HTaQJDUSQ4Q0Ab29TTEaL/eymPvpTfVco1HrFH6LXj83JN6
	 KjvzYt4b9jgzrdj9gSsBpfSaj6Bi9nYhbLxGyZ81LNdusyvdWZ6IMo8ZMTHlKG3jALCeP
	 lmVcuz8LcIAmijoKbk2bGSntUtkch2CEkmTPlLYsMpjtpLsZii0hhQECn5XVZbQO3UBjd
	 eH8iedZzyS/bkprI7cD0P046b2OGMkKv30Hj5tYGP3xD7HHcbRbWX6loBuc7zvw9ehQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420544;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xhwS//rDcis/tEWRgFE0n3l+25/DeVKFQ9J1mZxjB4w=;
	b=VCo+YQrwrfGrlpbPKAxW+cIWO1boFjPAZik4FMCiRuTCiX8dtp6sKYMvOmDJej6gz7/W
	 O6N0r/48eouLeVvhQHx9MAEm01eU8Gz0hNgGHTYwu0E0omhYjrmMykey0Bbrb0fOKyywr
	 z8+oKlS2YqRTAjqecN/xxQxueSryGC7Df/QL69UFhFh5hwKxOAlGRwEXHLCm3gvt+hHaf
	 aPosMdGnBl4XvNfqO+s1Uf8FIwpAWpj3uZsGV1gS0RdIUXkMRlWxZhvVI0NADRavLT0CA
	 0S8pRgD9mNRvRrSFsmENBPKLGiyr9EPKy0B5CqUMbzij4IMlfi6oJaDcUP+ooSDsdHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zrONZj5L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97391606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zrONZj5L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC5F91F01562;
	Wed, 16 Dec 2026 11:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420544;
	bh=xhwS//rDcis/tEWRgFE0n3l+25/DeVKFQ9J1mZxjB4w=;
	h=Subject:To:Cc:From:Date;
	b=zrONZj5LrjlOdCpYgHWy2LCLRAi0MDkAQKKzHWLQ9TPD3DWGUoXe/SmCqUpZPFmxJ
	 NFDkxVbbjvN0q8SM8g8mjXyFMclrkdfKlSEunJigaoY7IhxlOYBCrJjer8TIRVXm7J
	 V/NW5930E/wTYDYW/8F3+xYQOIeWmgsRdFRyW3NI=
Subject: FAILED: patch "[PATCH] parisc: Use inc_irq_stat() for the FP assist and unaligned" failed to apply to 6.6-stable tree
To: mattst88@gmail.com,deller@gmx.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:45:58 +0100
Message-ID: <2026121658-angriness-gosling-7b2a@gregkh>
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
git cherry-pick -x 6a923ca66ddd55f09b8005cd6968a715f0501015
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121658-angriness-gosling-7b2a@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

