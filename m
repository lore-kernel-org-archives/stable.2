Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521813;
	b=vbAdJwAxloXE8dvKASCXpjKHffqqC+ZNsxZeNswAgE7Bp8sFbT2UEtS/TBM+IRgc1jZv
	 cTFwBrhkvSC1SSaOSxjpB5OaWFhEj+2lEVsy8XDHHVHvZ7mdw1pnp9LC6hCr1iS6tRGz2
	 EBvXGBiFbnxEyz5fdNsrnCZaqIaYIYzz9tiondU4y7qhjmgSNKeP5SuqBHvYyEKyQ1mQD
	 D6Vm8Sp9plR/02V6YDbnPm6+GUMb1YPhBZFYPAYxr5zn+w5bDTPHvVuOEGV9TG4/FATq7
	 UyX2IzADxZtazPWva8funR7KXwtLEgsZ4ENqdzJy4BA8RF+4pCLkdUWl32U5Xd9dITw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y4UlGjgd7Vutn55dlxRSO2z2QdmZzKlIx5JqS0IuicA=;
	b=aumnxd/Ge56UveTouL7b1W/dZIKablP7BDGvBgBXmvDb/6cZzyWxXCO6RTDML0dcCBZw
	 vuGEYzBcSyOISRJiAmrvKu4LEfMDFhvVVrd7XgI5kINpMGBUBCkF4Zfv/xRgf5fh/XRW3
	 BGwCcohK95OSuq7JQrViwUL+YfpdlYMhw7/gZsegzLANwzyU3qcCV9W5RJwuMpN7mjxQp
	 8WAXHH1MVvrSFnQTClwSaBdKZJye8eFisgsGp9tiUOZ6Zk5zAS20C8qZcd4Rn685h8/13
	 GebIMuoIZ4eoW0e6b/50qwc3pW8lJCouL+yWEDaRWoo2B8+6Ah5Zkz8fkhHx3aCybLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LY9JyGMq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C8C606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LY9JyGMq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76A8D1F000D9;
	Thu, 17 Dec 2026 15:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521813;
	bh=Y4UlGjgd7Vutn55dlxRSO2z2QdmZzKlIx5JqS0IuicA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LY9JyGMqhA0ePuGPn5d8RKuofsfYT+ynZHL4mVuLTWKchQwCzWEsLaTJoYUvkDb42
	 dj/zU1nybuVtkk0Spwf9PQjeyLeTP51uTr87gHmppGCQH/38sYP02G+NHh4FNwmYGN
	 4c7fWw1tmGGSre6j7pDisKhAIjazvyiJJrn3gY3tIWFUfXhhSAgwBYp+SDmmV17bEt
	 5WzBjlXjRh5CF8xfTlLVLw/XVp/CQ1XX8qEb0E67R51jDA4TjNIjbG9cdrK0iPC9nn
	 xy4r+vSJDlD25YwG67vyUuIh8g/7MRKe8s3kP+KgyYOAzlcOvDuFxFuRUp1WHagUCW
	 YO9ojm9x3EjJg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] parisc: Use inc_irq_stat() for the FP assist and unaligned counters
Date: Thu, 17 Dec 2026 10:36:51 -0500
Message-ID: <20261217153614.3165434-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121657-routine-tinkling-d492@gregkh>
References: <2026121657-routine-tinkling-d492@gregkh>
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
[ sashal: adjusted context due to missing perf_sw_event() calls ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/parisc/kernel/traps.c     | 2 +-
 arch/parisc/kernel/unaligned.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/parisc/kernel/traps.c b/arch/parisc/kernel/traps.c
index b9b3d527bc906..952992f1e26d9 100644
--- a/arch/parisc/kernel/traps.c
+++ b/arch/parisc/kernel/traps.c
@@ -632,7 +632,7 @@ void notrace handle_interruption(int code, struct pt_regs *regs)
 	case 14:
 		/* Assist Exception Trap, i.e. floating point exception. */
 		die_if_kernel("Floating point exception", regs, 0); /* quiet */
-		__inc_irq_stat(irq_fpassist_count);
+		inc_irq_stat(irq_fpassist_count);
 		handle_fpe(regs);
 		return;
 
diff --git a/arch/parisc/kernel/unaligned.c b/arch/parisc/kernel/unaligned.c
index 00e97204783ed..eb4f9814e75d8 100644
--- a/arch/parisc/kernel/unaligned.c
+++ b/arch/parisc/kernel/unaligned.c
@@ -377,7 +377,7 @@ void handle_unaligned(struct pt_regs *regs)
 	int modify = 0;
 	int ret = ERR_NOTHANDLED;
 
-	__inc_irq_stat(irq_unaligned_count);
+	inc_irq_stat(irq_unaligned_count);
 
 	/* log a message with pacing */
 	if (user_mode(regs)) {
-- 
2.53.0

