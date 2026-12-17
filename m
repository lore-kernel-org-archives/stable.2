Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522480;
	b=1Ah6elGU4ItS1yRBUlpN5oGX1jnn9m+OZ+FY8bOShrNcj2yaA9hFkkExMSxNj7Z+029k
	 3NZeRP6AxEbFFagualXmUZ5nfAzZPlSpBwj2OIs6TQFocCMxmkSMLaTMbfeFhTdwbhRDj
	 57xUbGZdf+UXKgAkk+joVAcmc/ooVwj1iyjLEvlekOU6Su1d2AN6XS57ZtpSwgieWSoIR
	 xOZ7Vm/B2TgF6mIBVjxNJBycEeHyKvojQx9Ixy8x/hihjkVaonUtWtov60J7Uoh6aEIei
	 ozyaLrghDjLxZCRZGL1om4fsIW8/I42LYtSm6M8zSjGCjP9S4xQ1qW1M635tte1jJsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TnW1DGzZNJlsSVZbNEcJz4A39MhcmTpBoniDo+KJF2Q=;
	b=eK7nTxHI4HVVi33DAz+2jI2l3p50Vs43BnvxBT0aw9j3hMLAkLUon5RK4NcOf4H896Wt
	 XB/vk1Wsfd2jtQPKyZoqYHwwiib0oqifEkBQ/nqYUzGOcEp8F63W7Fmt7Sf5me+hkHk+U
	 3Cxeg1mQgDQlHiv7e+0WTlZStsgBNxaY3A4rkhrA0gcZEjNa7tCGpdRq9MMxsrcj7ZVzl
	 jb1LyygBk0UWIy9m27nXZdXvTh3UawRLfoY9CQOEyF0OnKONADH9Q2Xe02ulbvs3QKDOZ
	 11IrARBOywAdqGme1AJOpJfghYuF/gxDIR3Wpkg2PjL4XfjmCBzB7ueAat7pIuEnTGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2JE+MLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAB7606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2JE+MLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CFA91F000D9;
	Thu, 17 Dec 2026 15:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522479;
	bh=TnW1DGzZNJlsSVZbNEcJz4A39MhcmTpBoniDo+KJF2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o2JE+MLIxYeKH++UMnbyganWrZpizM+tiNQKJXW6vknuwaELTJGC+8N1fbuFxUHwB
	 ktxS6g6Dbl6g2kG9sdCVjhncuSSb04ubFL2J0L07gtRGf8lD5SHVvr8dy3iVsQlWDy
	 H5BEZTRfOszROToKc8YOsRYK7lkxbzbpYFgFjB08US5vd0AelvojVqS1Cq3+GAn9Hh
	 iTgxERsB+oBMns+cfjIyr0a+g+wfPts0qKrpCIHm/fZpozUqSksUOA0k0jZPzpxPTl
	 yTUK+8eSwRp+4xRBJtiJ9LwCduRCUo0bBwkX2aEoZXC/EAPqD+0DkO1cKQODZNeuxv
	 f5T/SgTqkum3Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] parisc: Use inc_irq_stat() for the FP assist and unaligned counters
Date: Thu, 17 Dec 2026 10:47:58 -0500
Message-ID: <20261217154722.3192878-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121658-angriness-gosling-7b2a@gregkh>
References: <2026121658-angriness-gosling-7b2a@gregkh>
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

From: Matt Turner <mattst88@gmail.com>

[ Upstream commit 6a923ca66ddd55f09b8005cd6968a715f0501015 ]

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
[ sashal: adjusted context for missing perf_sw_event() calls in both handlers ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/parisc/kernel/traps.c     | 2 +-
 arch/parisc/kernel/unaligned.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/parisc/kernel/traps.c b/arch/parisc/kernel/traps.c
index 1107ca819ac8c..a236baacf6ddb 100644
--- a/arch/parisc/kernel/traps.c
+++ b/arch/parisc/kernel/traps.c
@@ -630,7 +630,7 @@ void notrace handle_interruption(int code, struct pt_regs *regs)
 	case 14:
 		/* Assist Exception Trap, i.e. floating point exception. */
 		die_if_kernel("Floating point exception", regs, 0); /* quiet */
-		__inc_irq_stat(irq_fpassist_count);
+		inc_irq_stat(irq_fpassist_count);
 		handle_fpe(regs);
 		return;
 
diff --git a/arch/parisc/kernel/unaligned.c b/arch/parisc/kernel/unaligned.c
index e673c71e16d97..fb247beb883c0 100644
--- a/arch/parisc/kernel/unaligned.c
+++ b/arch/parisc/kernel/unaligned.c
@@ -375,7 +375,7 @@ void handle_unaligned(struct pt_regs *regs)
 	int modify = 0;
 	int ret = ERR_NOTHANDLED;
 
-	__inc_irq_stat(irq_unaligned_count);
+	inc_irq_stat(irq_unaligned_count);
 
 	/* log a message with pacing */
 	if (user_mode(regs)) {
-- 
2.53.0

