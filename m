Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=uZXFEgplnZLUkpC4cPXHDC6Iy0UANRwJOsxMOOOK0P9qrszLPwslB6whMdQ/UqFDC/Cv
	 Xn4DICpvfR03bGWGtU7VAET0O61cOsj5scg/cfXz5JtG691pJBK1LOOBCfhGuWYIXaEbC
	 25+TLANofWhnPDWGizn5bnbYjFr2pqgkc2LR8Dnv/8xdXBdXEFCbgr/YLdJpXaTerrKzt
	 mGofHOYHIuY9HhmadUTV52bNIP3CtPPM5uC9oeWtqbZVT4mwYHBHuCfOEoveifwjcrBTr
	 j3FvgID56muqJHO8aaA53oJImJoqt+rYMYAopiquh5Hny3MTT4xcFPvGGWHdgUEF3NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=inP/edxjbjK4nO0v7Eb21qXZIyn9eT70v7J1oylCYn0=;
	b=wGXQZqxRdO6jSTpq6IS0LMjeiYMk4LPQSCxyuNxJPc/i6DR0GTgyRnp4UL9pEcIv6+J8
	 /1n8DS1PyrZrcY8XyWIU6TBl5TFOGLikFNYApnZZA55uSAmlv5TE1heQDPc22wInvUUcy
	 RinC2PZ4+lTrqujH9wICElAKQjE4kf/o3SzZBKbI4+ZumXE8hkaBiKTV7uABfdbMZqt0R
	 ui/pHE7wY3XYbyucpm8qzYTa/lid+EXhgZbBmBxnpi+yV2djpe/atYNYsX0BsN83yaktT
	 thtjP3KTBmAc4U6klQjGD9WIVJ6Z6xPRdK79vT0tuQgcO+u4oRid4QCfFeit8kq+B5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hBx/eBQ5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDD1606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBx/eBQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3C71F031C7;
	Thu, 17 Dec 2026 16:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523460;
	bh=inP/edxjbjK4nO0v7Eb21qXZIyn9eT70v7J1oylCYn0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hBx/eBQ5otYiPBG2WYplp6nfv6/ODYyAA1ErQiEQInQcdNY+egjYDB6ZW101M6AMD
	 2z15kj2vbxI+NOyBsFTsqtWbMnkvE6Ld+bA+MaB6qt1YiJyTltn+CTmniveSr+xhfa
	 xn4Xx9RWn5YT4rCqw1bQjacsYHMAkGd0CELNlaKrm6+HoUl9h2OvOVYCHPNVhsWzDN
	 3f3FzTOm6nxZHqfBc2RK6YWC6Ov0uEKJqMqYXciU1wo4MfP4AoRKMuujBZIPyticRI
	 OUCFrhxebXuuZB+SuDYvWaY6mdS+K+MaJSmBAbWnqUwL+nOdAE4xzaVedRsuEWZ0w2
	 JNLBQ5EzBD5CQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] parisc: Use inc_irq_stat() for the FP assist and unaligned counters
Date: Thu, 17 Dec 2026 11:04:18 -0500
Message-ID: <20261217160340.3222615-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121659-broadness-tinwork-736e@gregkh>
References: <2026121659-broadness-tinwork-736e@gregkh>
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
[ sashal: Adjusted context for missing perf_sw_event() calls in both handlers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/parisc/kernel/traps.c     | 2 +-
 arch/parisc/kernel/unaligned.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/parisc/kernel/traps.c b/arch/parisc/kernel/traps.c
index 67b51841dc8b4..980f7945a66bb 100644
--- a/arch/parisc/kernel/traps.c
+++ b/arch/parisc/kernel/traps.c
@@ -623,7 +623,7 @@ void notrace handle_interruption(int code, struct pt_regs *regs)
 	case 14:
 		/* Assist Exception Trap, i.e. floating point exception. */
 		die_if_kernel("Floating point exception", regs, 0); /* quiet */
-		__inc_irq_stat(irq_fpassist_count);
+		inc_irq_stat(irq_fpassist_count);
 		handle_fpe(regs);
 		return;
 
diff --git a/arch/parisc/kernel/unaligned.c b/arch/parisc/kernel/unaligned.c
index 71b03db602010..d37763b89d571 100644
--- a/arch/parisc/kernel/unaligned.c
+++ b/arch/parisc/kernel/unaligned.c
@@ -374,7 +374,7 @@ void handle_unaligned(struct pt_regs *regs)
 	int modify = 0;
 	int ret = ERR_NOTHANDLED;
 
-	__inc_irq_stat(irq_unaligned_count);
+	inc_irq_stat(irq_unaligned_count);
 
 	/* log a message with pacing */
 	if (user_mode(regs)) {
-- 
2.53.0

