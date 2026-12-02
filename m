Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239881;
	b=DJb8KFzgZ2sVDet24up5bIpbJ1Buel+spxjOmlxsPQBspFL3mGFL8WeBFZtJJ9Mg/LGH
	 fLFDqMVNHocAPRBBw7NdahWFU+EAzR+zUH9OQb8vcFXAu72vSKe0CFlqF2bOoV2rZWAib
	 DmZV1QL/QTdGkRHkn2iqs5JnbKZAYPbWu7a2g0UmGTkisorj0RSnXYiyvixYS2+T9ezvJ
	 s71063WgF9uirfa/EBQMfrnjI2a+7Sz2WR1bm9dUS7XJEQc5XjEl7Wqb+AsY/sZ7F0q5m
	 azt7sRBDb5VGBjv5qhDeJuSC8LxTILl8k+riBSKmHXBq+Pp6R5ykC0BA2mt+Aj87/Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tR2CAhuBSOobvVSZedH6LDtOptsCFj9icKt8MuvxTd4=;
	b=k4oS1fZGxBpRMPLmZ6xrwRTETrznVPWJE5vlnCw6iPd0EpdCqOp1TQi54f/oskeIYkP/
	 KSt/dnjYmGYVuCUZ40hQe6tu/6eyAAXKG0q4yyQUQbr/CJjkmJg+zZWq3GAC0qjZFu8Jl
	 ur0Y5EUhpPwtJHnga2xO35s8zPcAtPJlqobejjJM/IQKrNLUbeiFmftuCkKPQeDyGOHcH
	 B7B3nLoO6r74MH2mCCaJ3x/L3jFWOxXn9NFH8CbL9JdPZ02YgO3iM/IIyCSrLNfg4P7ss
	 O1bCDr3PCGdhBs9Py6yxw4BniKIeAc63CINNq8bl0zNd1kVH2EFxPgsqx8ZUZfc4dRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="RAee/AOO";
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB49606A32D
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 19:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB49606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RAee/AOO
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5bbedcdafso7217715c88.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 11:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796239880; x=1796844680; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tR2CAhuBSOobvVSZedH6LDtOptsCFj9icKt8MuvxTd4=;
        b=RAee/AOOMor/jdZ6Ui+r1nU7P9OTaUjyxGrzx5DHTcgGNf04KuX8Fr3RNaVhBdE24V
         xkO3cZ+0amRz3OwXliT6XVykBZwU6LnjLQuN363Dqbbp1KZ5HySYNWTJ4VE8itz0+Q16
         DZNsQ9H7eZ7d1ck4agmnh5iWM4ruvyt9X6LMfifm/0Yfw/F16EOflvGjS1A0v5grmO/2
         +l1WzqhrqojYvR1aGapFYCRK204jN3kFPQn6aKTVzvUKXrShHemy0bHL1H9U4btRgpPR
         Hrm01CQWXxSFLiK/UU1BEe4gwkoQpZW4UvTl5JjkiKCokcpB5H0AbJ0eiTcSAPv4eoTA
         Uq6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239880; x=1796844680;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tR2CAhuBSOobvVSZedH6LDtOptsCFj9icKt8MuvxTd4=;
        b=ZHXrItb4d0rATjFK8jEmt8gU5iWnpPqzqtiMr+kBFpM9ePmg9lZymmaayH1n+Ng3+/
         Bnzxomg6iiy0X3CaOOU6jIv0MEGC0krO5/BSQsBFkJlgmKywIHUdNHr7hWQJZtyKmtvI
         DHgM1daP5/ctTiqRmj+OizP3D/j9Gz50DSlszPmy6asEbqEQHU8pAoUtgXHdZM9Kqwno
         JcC2nX0jvoDo/BzPyP3l97FTMPhH/sOSOQSFI5nlGyvp4oUQAHajNaS2MLzBvGhSQ0HD
         Ml32kRgRp9hQJibrPPNcGyazppqIIzOrtqvy0qtfNuy2T591Io9VTEODuMumYxPDvHOH
         REFg==
X-Forwarded-Encrypted: i=1; AL+hErFB7dJW2d5+XicvsuByTR91hsFJpeQiW0rV1Id5RvRgt0WxFyfDQebh0P0P94v1uV7jgRzRrjM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K0r31c7jT0cIaHaGxq9jqMTGEcdQkm5misYcs87Gez47MoW9X
	NLTfpqzJUdIC0LHGCcOqX6ZZO8pwStXz+5Fn8uiHMa7kIcZwfrHtAoxJXbV6g6fDkoa0qU98UPt
	Oe/A27A==
X-Received: from dlae21.prod.google.com ([2002:a05:701b:2315:b0:1b5:aa96:54c7])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:42d1:20b0:1af:d88f:fc51
 with SMTP id a92af1059eb24-1b5568edb1dmr44717549c88.30.1796239879761; Wed, 02
 Dec 2026 11:31:19 -0800 (PST)
Date: Wed,  2 Dec 2026 19:31:15 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202193116.982004-1-weihsu@google.com>
Subject: [PATCH v2] ARM: stacktrace: Fix Clang frame pointer upper bound and
 alignment check
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Nick Desaulniers <ndesaulniers@google.com>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When built with Clang (CONFIG_CC_IS_CLANG) and frame pointers
(CONFIG_FRAME_POINTER), unwind_frame() reads two 32-bit words starting
at fp: *(unsigned long *)(fp) and *(unsigned long *)(fp + 4), i.e. 8
bytes [fp, fp + 7].

However, frame_pointer_check() copied the GCC upper-bound check
(fp > high - 4), which assumes accesses stay below fp (fp - 12 .. fp - 4).
It also does not verify 4-byte alignment of fp.

With CONFIG_VMAP_STACK=y, if an interrupt or lockdep trace_hardirqs_on()
unwinds through hand-written assembly that uses r11 (fp) as a scratch
pointer (such as __aes_arm_encrypt / __aes_arm_decrypt), an unaligned or
top-of-stack fp value in (high - 8, high - 4] (e.g. 0xf554bffb or
0xf6733ff9, 5-7 bytes below high) passes frame_pointer_check(), and the
subsequent read of *(unsigned long *)(fp + 4) faults into the unmapped
VMAP_STACK guard page:

  Unable to handle kernel paging request at virtual address f554c000
  Internal error: Oops: 207 [#1] SMP ARM
  PC is at walk_stackframe+0x11c/0x17c
   walk_stackframe from return_address+0x6c/0xa8
   return_address from trace_hardirqs_on+0x158/0x1e8
   trace_hardirqs_on from __aes_arm_encrypt+0x4b8/0x500

Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) before the
call_with_stack() pc check (call_with_stack() always keeps fp 4-byte
aligned on both Clang and GCC), and tighten the Clang upper bound to
fp > high - 8 so both *(fp) and *(fp + 4) stay strictly within
[low, high).

Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kernels")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v2:
- Move the !IS_ALIGNED(fp, 4) check before the call_with_stack() pc check
  with its own comment (per Nick Desaulniers). Dropped Prasanna's v1
  Reviewed-by due to the control-flow reorder.
- Add Cc: stable@vger.kernel.org (per Nick Desaulniers).
- Verified call_with_stack() in arch/arm/lib/call_with_stack.S maintains
  4-byte fp alignment on both Clang and GCC.
- Will submit to Russell King's ARM patch tracker after list review.

Link to v1: https://lore.kernel.org/all/20261130232454.176395-1-weihsu@google.com/

 arch/arm/kernel/stacktrace.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
index 620aa82e3..dae8ac614 100644
--- a/arch/arm/kernel/stacktrace.c
+++ b/arch/arm/kernel/stacktrace.c
@@ -50,6 +50,10 @@ static int frame_pointer_check(struct stackframe *frame)
 	unsigned long fp = frame->fp;
 	unsigned long pc = frame->pc;
 
+	/* check current frame pointer is 4-byte aligned */
+	if (!IS_ALIGNED(fp, 4))
+		return -EINVAL;
+
 	/*
 	 * call_with_stack() is the only place we allow SP to jump from one
 	 * stack to another, with FP and SP pointing to different stacks,
@@ -65,7 +69,7 @@ static int frame_pointer_check(struct stackframe *frame)
 
 	/* check current frame pointer is within bounds */
 #ifdef CONFIG_CC_IS_CLANG
-	if (fp < low + 4 || fp > high - 4)
+	if (fp < low + 4 || fp > high - 8)
 		return -EINVAL;
 #else
 	if (fp < low + 12 || fp > high - 4)
-- 
2.56.1.915.g69d5ec7298-goog

