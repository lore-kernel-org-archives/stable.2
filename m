Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442145;
	b=l6qt4DrPRvBrVFtF0Z+eTzepayLOH9yP17JoVE1gYM1BMw8fbnU/UqL7Y1HyGgmOdaht
	 noYTAM/LgaJpvcTVu1TIzD3Q5VZyxK47rlrn5S9t6Tp5FpbRvzAn1w72Cp2+bUsbHEnTn
	 XF7OzE+2B0BmcBz3rM+Q9ULLj9VT63wT18uSOrcKV0+9fXw9bBXvrffpGqd/AnkOlHkH6
	 1vwshhnAaq71ufohL1i+upRqnb1L2cREu8GETcy3eRfhFMMqaKudxvRBbWEZDPF3OdZIr
	 glsbbl3eY4Vdp+jUMY/mKPRruYb5NYCqBpECTjC+KGo8qNuw+TCZTlDiGXs1XzrTKtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Ltm3lO9UKJbOLXI36x9k965qTYaUxctFP9xoVuOeIFk=;
	b=0tqm+WE/CNa6B2ePqzAQJ7RNJfFzDmLoPuMgsR0zHbtLoVj7B+7XSqCUf0Q/kqzcIGKJ
	 Wk9Mv3Ykdhf6QnXfH2m6U8zPvFN+FhKxj0aCm+MjBBaNrfR5YbFMrcynoePCzKi1UTVNL
	 4zMWUndE+jtoX2AN8U1r4E0lHKhHT6G8cOXhtsBI3aSEUjVyoWTv1GayGAwD4BKe54xPZ
	 49YGuhj64TjvubUVLSM4KjHqV1542v+Aw0Mg8jeTmwt6neL+v35l2ZKemJJHkWZg4riUu
	 ii4wnWRrmJICLZ4GWYETteRtzi5bFWEkEwCJ2IseuwPGEcBzENX/xos+dDBFO2UxWtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUJmucln;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34DD606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 03:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D34DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUJmucln
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4e18369c8so10950867b3.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 19:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442144; x=1797046944; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ltm3lO9UKJbOLXI36x9k965qTYaUxctFP9xoVuOeIFk=;
        b=RUJmuclnbMGV4zb7ZkOYEE8oBpjWeVeCcGNYEDZsUo3kGoBzTj/DhD2Ow6zIFQakwp
         XfRhXljMNdUoeTNWIT8waPlkAEnVux90lC5v9EhAGq4QivBqvcHulAHIS4V5uSKOWeFq
         DiT0PKxeF7VPXVmnpU0txLvrRVpYc3ak7EqNp0MjdplUMILLsOXq993mwwKuVC1JlHAU
         jtWkSPXfawnZ6i8G1KuiQ213ivE19qlkJigE6ULtzMCVc/B8iQj4H7IP53cLmBQ7ahHA
         tRBm2awBstJzkBcs3laB3n9wODvZ+An96BzWUEu8nZ+j5KziyXaKsIzTH4ByE973z2HF
         wOUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442144; x=1797046944;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ltm3lO9UKJbOLXI36x9k965qTYaUxctFP9xoVuOeIFk=;
        b=e1/BKUFIahkIX7/Z3/39omi04TIkMlqM6UADAY2hMxZBfJARGJtL0Rn4aBGyeDDm6u
         s49rFrpbDWSREbE5OK2uaq+4cmFP+Yqm6K1K6ApDt1MnI1AQpeaFZNXLYxNVbHaObVo0
         wZhhLFgGmWvA53yh8aFrmH25lYIBEUEl3/gYAdTPrybLsoQyrSq4SYBX9z/aByqHjpwA
         hoNS/aaTRYIG+ogIOMBG/gEZ7OXapRzowXf6/pujLGp52DpngBW74wIQcP9aNUqkPYqz
         JogMCZ543E+4eCQAvCwdFrd3g26tT7AwcZImJIIOpvsHu/r0MOVGnyarvkqE/6zgAlDV
         Yj3Q==
X-Forwarded-Encrypted: i=1; AL+hErGO2kZth799UyKNn3EsJgN2hrwbX/dIqp6mwNhFgwke/DfgG8g6OOLWTmc/kuQ0qVbbK1gOZ30=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJmRpARkxyGA33zQB4atK9Rxn+c2rzdVnDRtt1Gsh3RbBO3zPQ
	7p05cxulGPA8L5JOB5Htn7/httl42mhsK20+FcYatzxy3V4bklq/DZdk
X-Gm-Gg: AZFdTZfAYQaTDLHxrQb6rxlVFHuKb8h8odWyNCQyExxuc1G53BxfXTC+P839z+H9hTy
	QTryVrgIJtwPQC9GwHNhe5BJZiiS0C2YPOrKaSMEGka9r5kFTQj2+hBhWAHxNgYqcQ7TNnAQBfy
	wlqJoTMKFzTx6MVzhe1pGN2UGr45FkeYCeJfkn8r2uQW0SNYmw1ufp7rMX5D7MLa6qOceuRZS3/
	P8Q0iZk62la+nd3NH/yrl+0XmUfhDX0KLHyMLDMGex/e5//MtN8Vy6bMa0dp/dD6Mzxvg4a5Xiz
	CA25FSpT41SIovh+2vuBSFONjRIg31WEUb2M53aKiGxudjYRM+KFEpEjE2tB1QP3kp/6bsKCLzN
	WOyyRm1b95H+o+z8UNJPuNCyA4MoEg8YkrUnP6zIOOvm4c68VybGtsR+2IU+o2wLAaKAzKQa5tc
	rFMQqjAtWpIJr/eOf05gQNaXO25rCs1rDAAkfO5J9zf/Tdvi2fJhXFrD7N3RImHLjfuo6bxfPvg
	wDTZxsIRb+AmCpFFD1ag2mY/AEAU/K7XvYssyZN9daUA6ReD1q9ki1fdKakOlOnip2NCQ9SCYcv
	HepsLWWwFoHvcLeG4weWPGhZ7U8EPJZ9wnndYDtWOQPc6Z8V+DwDjswALubRvLKf/yxShS4UR9H
	I0Uws4yWUC5EryPJEr9nOWplr87CQnnVLxDCP3K8uyVdDIJzkYd+c3vohB7F85d4NVwQsTeRoF+
	vnhNrkyAQzUWFaU4OWXg==
X-Received: by 2002:a05:690c:968a:b0:8b4:e794:87ff with SMTP id 00721157ae682-8b660627e9dmr18168897b3.23.1796442143851;
        Fri, 04 Dec 2026 19:42:23 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6f9873297sm59017b3.41.2026.12.04.19.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:22 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 04 Dec 2026 22:42:14 -0500
Subject: [PATCH 3/5] parisc: Use inc_irq_stat() for the FP assist and
 unaligned counters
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
Message-Id: <20261204-parisc-lockdep-fixes-v1-3-6b0cdd3ead82@gmail.com>
References: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
In-Reply-To: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2346; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=T/x6rXUhNl9KfL01ffOZPweD6YComeaiBJpPxUzeodA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFO4Rdd/8JS6la/4B1gnxIgLXp68n/qzblM4vK9dYLH
 ii9Urii4yMLgxgXw0wxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jOIhcnoMGpnFxaWpRbppBUUOefkliSWZ+XnFevkFqXkF6QV6aZlpJRkZ+UXFqUAj9PJSS0x
 dHd2MDA1MLB0tzJwsHE1NnJ2dDJ3cHB2dXZ2MLM1NDJwtHU1cLc0ZuDgFYK5xesDIMP9b3j7O1z
 ezj7xwP/Wm6fstljvy/bdXb2Je6vGvWSL+sC7DX3HRafcMrS8KaKh6BunafY22nl7x/PlKGZEJX
 0+VcDJYMQIA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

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
---
 arch/parisc/kernel/traps.c     | 2 +-
 arch/parisc/kernel/unaligned.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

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

-- 
2.56.1

