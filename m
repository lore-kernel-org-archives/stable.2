Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442139;
	b=yoc/JXoSbOgiJ3LQ9iYFQhTEDG1plP11Qqpx5mAYZIpHKhTUPsar+tgLD+gtQQ7C29By
	 Qkw79PLjrz2KYGGLcLnYnn+MKeiYEEsQyBf75zbLeY1INGsQHU+AsEQy4EVMXlMoK3/yj
	 Obpoth8EkEWPZtfRVYzW2LiIGDqBRNyFDpuhbuegpWXTiC/mYrF7vsc6+7UvNehI1PXQs
	 JMLLHks/LWd4dwygfGsl7+iTcGDcN5/x4OuI9FRw4dF+3UwmraP0/7Eufezodkyhte4pq
	 1TyQ7KoMWerVTUISMG0+QBCJNWT22/bALR/vQG8O1SWX6oe67TBXdoIn7mHyHSkkZyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=V8TLdqgCGP7YAMDtmOYRrsVizyenfOrZPJfedKyJbnQ=;
	b=Hhp5tr+xWYVH/YoGiwjotDmNlr9u7VS4SEP6YYFwTjjsIhxbJG981DiQKA+uEGDyPsAE
	 HsWxC3rUPiqiCH/tZmeR2RKuevFv4AGMA0tKYNb3JJu80lSN9tXCEEjE7kCHUn4Kxq2Op
	 bzEEHN47oBw+scOvk8758Vy/31x4LyKBCIUs2E46nsgdsDT8u6IzDdHFLMS/8gBJdSlJd
	 I222FryHCjKmRRemga75mIm+w5ZQpDOKjsYxoOVg2SedkFGSxqRO5AULbWgWoLYW3Zva3
	 JWw0JQNhq+iSbaPNRw5fhhR4WawuvhI2eTgCYLMbOMQd/fsBqgWexCRBce9Nq7bEMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFWcdzk5;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D689606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 03:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D689606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFWcdzk5
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so1727271d50.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 19:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442138; x=1797046938; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8TLdqgCGP7YAMDtmOYRrsVizyenfOrZPJfedKyJbnQ=;
        b=rFWcdzk5pLD4sdAbi7AKJFRxY40uEJ53PGFPl3rScvKHjGolu1gMw7d/EnaTlAyLxe
         7uNlmw5if/G+KgVHq+PdGxfnx/u2+01rY6TDE1ZhmYtG0AlCJcyAzAj+c3UnwLcD50Rl
         gb47asO7QGyvujRio2mWvEOveiUdV2aTyTO/o7aO2sanyHL1H25nLDs4m/ngKWszUuT0
         zeD0PUeQ143ADhnFtf7+uU8dYn78NE/h8fmRAgZI5OXXVAQ6d/PNV0V9pebZM/2wGpRm
         Cgj5puYI0WpNo/MMX/66id2jkSjvivpIqUkBB0Sbls8oS3enzC6xuv6ULXipPgqwtBR7
         +RiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442138; x=1797046938;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V8TLdqgCGP7YAMDtmOYRrsVizyenfOrZPJfedKyJbnQ=;
        b=eo7tRG+HiqnhMVNxcFrLrc7idLrKymnXxcL+klHUAfAyr78kONXHLv5MmgFH2CBg2b
         wqWNdwlpaKR0xwoednxWMsSMUsygWCoD+zrMxQjJfyRj9YDAQ7EsnJiLgH9sYJvZ/GjL
         HbPW3sDNyiQOXbIa4Eefzh7Sb5ACCRZ0kiKtzPOJ3Z+tb+nArrdTe17stJEBVNM2QHL+
         F7B/7kXOnKa1ba0iQLNdstogDurVcEYB+gSsnOzAjnutHEzE1pYudxmM05b13j1bZJnv
         0Rh5tYy8wKwEh4+suYAzs74D1DwUM6wln0Pa4tV8hrH+uMd5U7dmsEi1ZMjoovIQ/nGV
         Uc/g==
X-Forwarded-Encrypted: i=1; AL+hErH4O7JAFu7g+yGd6QUfTb33H/rY3SBD9X6hkUEm+nyZ4ZbFOWeFrzHYiS6JBXEga3e3UfmW4mY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvMQJgoQHCDZdEwhOqJWlKnuRry3DjqwLfAUAN2K4TdqvfB5WK
	SWxFNez2TK4I5leuKDzmHO8j8PyT0abA/6VAvVxAeYH4kzxCNQ2IUYNS
X-Gm-Gg: AZFdTZdG0P8T0yI+SE9wb4yc/u97dkKYwInu/GyVzexBcePv0/5WEQjVvQe9iCk5gg8
	RkjVyZlXLXo+VbiWUM3oVFEefX03UbrMdXvFuAvlX8Y3372lA6yZSUyuQAXjbi2GHrTcWjSIHun
	PddAChcYFMyRhPlYbqE+0g6o2Qk08Bo3W0nNZXzMYPlvcpU2FP7QWOhDfLLaxhriZKY27HrlIyw
	6doXTzr9wfavrH02Rqdi5fml5M9vtaNs2dLxBx9DzXpP/ypgnqmKdYCPbaCvUPNKzIzi9po4Xy6
	8wiJkn/ZcF9DQZS7fX6Gm2yIRqiN1gUol62ckDHqSPFMxP7HdL+HMXNXuEeiAzpfjLplcSZL2OO
	FmLBW+H7mqPmREemHtFjgjHFVLpZZxv7jc+7+UPYBcg74X6oBVdUw4jjNMLGXwgGMyaou0Tjueg
	eaZoKLn8BzYgT9c2Isq2kp3wJYV8mk2Oaz2ZUZhLEy3jDfkotXiWZ3c+daCuAkeXKrGnFR3BuMe
	//OVT85ulLZ7xuN100UyS66LPUwia+k9xsYK9sxL4we19NcVdEK/bi8F455mXSJHc0tHQB7Fvwq
	+X3xdmbnuj8HplJxj/AYx5hc7lz2RFNar76XnyutzyaADiAGkeIZP3vAdFy8tGSbVJmDNp3weq9
	NBQI7d2NZ6Qw3QU0eIXdF0WOCTJ3n2QYJyQQpfnCAHV7fhc63Tt1y1VMVpHkrFl7Q7LHYYSPtH3
	A/Ad46NEy+SdhhGcNMoX4K+vF+4/qAfsLtJfkXLSI=
X-Received: by 2002:a05:690e:11c8:b0:67e:bb56:2529 with SMTP id 956f58d0204a3-67f6ec629ddmr1773205d50.37.1796442138264;
        Fri, 04 Dec 2026 19:42:18 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2c6fcsm1952726d50.22.2026.12.04.19.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:17 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 04 Dec 2026 22:42:12 -0500
Subject: [PATCH 1/5] parisc: Let RCU watch interrupts taken from idle
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-parisc-lockdep-fixes-v1-1-6b0cdd3ead82@gmail.com>
References: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
In-Reply-To: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2421; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=NW5eNyodjrBh9LTH+RH5TX93711DWUwB5bORwu+GOTw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFO4Tz7jvsVHB5Eb7qV82pU6+SZKQqMpom/tzE2LVvj
 8BW/qvqHR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHPNm0CGv4LHfKW3RS
 m4Zq3W/7Cyot7wk7q+0DWmjbzZ53pK5+8/tYiR4S/vj5WN4afd5unMXRi6jPk0f0LUrfnWcx8F8
 wbYt15w5AIA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Commit 73cb4a2d8d7e ("parisc: Use irq_enter_rcu() to fix warning at
kernel/context_tracking.c:367") switched do_cpu_irq_mask() from
irq_enter() to irq_enter_rcu() to silence a lockdep_assert_irqs_disabled()
in ct_irq_enter(). The irq_*_rcu() variants assume that the caller has
already told RCU about the interrupt, which nothing on parisc does. An
interrupt taken from the idle loop, where RCU is not watching, then runs
its handlers with RCU still not watching:

  RCU not watching for tracepoint
  WARNING: include/trace/events/lock.h:68 at lock_release+0x428/0x708, CPU#3: swapper/3/0
  ...
  Backtrace:
   ktime_get_update_offsets_now+0xf4/0x408
   hrtimer_run_queues+0xd0/0x2e4
   update_process_times+0xb0/0x2ac
   tick_periodic+0xac/0x284
   tick_handle_periodic+0x80/0x150
   timer_interrupt+0xc0/0xd8
   __handle_irq_event_percpu+0x10c/0x95c
   handle_irq_event_percpu+0x34/0xc8
   handle_percpu_irq+0x10c/0x154
   generic_handle_irq+0x64/0xb0
   call_on_stack+0x18/0x24
   execute_on_irq_stack+0xd4/0x100
   do_cpu_irq_mask+0x408/0x5c8
   intr_return+0x0/0xc
  hardirqs last  enabled at (112229): do_idle+0x158/0x584

That assertion fired only because lockdep did not know that interrupts
are disabled on entry to do_cpu_irq_mask(). Commit a739c9192173
("parisc: irq: Trace hardirq state in do_cpu_irq_mask()") fixed that by
calling trace_hardirqs_off() first, so go back to irq_enter() and
irq_exit().

Fixes: 73cb4a2d8d7e ("parisc: Use irq_enter_rcu() to fix warning at kernel/context_tracking.c:367")
Cc: stable@vger.kernel.org # v6.9+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/kernel/irq.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/parisc/kernel/irq.c b/arch/parisc/kernel/irq.c
index d9f6cb04e4bc..3b4562e67db1 100644
--- a/arch/parisc/kernel/irq.c
+++ b/arch/parisc/kernel/irq.c
@@ -498,7 +498,7 @@ asmlinkage void do_cpu_irq_mask(struct pt_regs *regs)
 
 	old_regs = set_irq_regs(regs);
 	trace_hardirqs_off();
-	irq_enter_rcu();
+	irq_enter();
 
 	eirr_val = mfctl(23) & cpu_eiem & per_cpu(local_ack_eiem, cpu);
 	if (!eirr_val)
@@ -533,7 +533,7 @@ asmlinkage void do_cpu_irq_mask(struct pt_regs *regs)
 #endif /* CONFIG_IRQSTACKS */
 
  out:
-	irq_exit_rcu();
+	irq_exit();
 	set_irq_regs(old_regs);
 	if (!irqs_disabled_flags(regs->gr[0]))
 		trace_hardirqs_on();

-- 
2.56.1

