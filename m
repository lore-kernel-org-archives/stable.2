Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442143;
	b=kwfDBw8vjksCp5OScpdNIUJnklue2PlyX9iuQ2I1uAZV1f4xKFXiP+wzL7ZljzvenlKI
	 +tt6TKKMf2HR5BSYx7Ee4n+cMkvuJF8lZUuIEUUAMFjc3yiW86Ir/FBoCDR3dhVtO6bAG
	 GubshxTTjQMPDhrnCvnA70Dd6E99BU6e0QSN6WBrDYm57p/gvD2V604j4qDE2AK8m2R2H
	 9nK1mY6vP06Bviq/BpwuvO3VAQiMEoRM30tk+g7O0SfXaC3T4UqlnD4wDfzKDdzuVfQCz
	 +bm7zPWLG3QbZNjXaJCgtxopS5lK/e1jlnWDbG1R3YQo+pKyJfOtHuxMb3liwTOOZmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KBIoc9sxfNuuN0QAhCWddeUBgOJo68lahxy1cgU5iJU=;
	b=R18UfEY2+4QpLm+SlRgPrTlr9H8JWmA/AJlzN9JSQ17T9Qxjq2LQvFXlWqhwncvNYqHh
	 AAIStEhuk2Q7VEjIzl7cpCTbRSU/wcPisGHrdOZz10pRQNu+UA11hF3ibloTSZXNmlnCV
	 dQvi3bY9s/lKWM8QJOpk14xQHncM8gdmmwWpni9llR+I+Bi11tPPsSlKRG8xwdwpwWzcw
	 1Kp99dpqWUYJ4vNAP7PNeLLmkaMFji/MU8wDY7kwOMrm/BmB2NWFdkA2BUvTRAn+n7uoP
	 CuH2OdNxOsAjndtgrB2Bv+3vKDPdu4tqCLEHLx9o78iMmo9qH0UieRlK2W9N73oTHug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVaIadAd;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCF3606A32D
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 03:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FCF3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVaIadAd
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db0791748so1720341d50.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 19:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442141; x=1797046941; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBIoc9sxfNuuN0QAhCWddeUBgOJo68lahxy1cgU5iJU=;
        b=NVaIadAdcb/C3fOQG1MWTeBltI6fCFzxmr1FJsdNkd9fLnA0Ggjeuz6KvYgS/FIUv5
         vNXKyg3zSHNohy7WKCZCT0AWnZl+mmoHA6wvy3CenRfKDfTwIkxO+FwROwV7YZBxpcC9
         4O4H0plhsjOQ/jXtjUdSFviCOyJD+jurWQ0tJKojhjPYS7XXoH0RB2GrfbMZ1JrGUm4q
         ZevLVSW1I3uEMnYpzwGU/US0VfcfJI6Ds5bIcx1fcNpjtzv2QF9fRkSoKaI80cgYEdQI
         //0GZB+/JIA/9yN8kb6QUUYPKAiLvZb4aZ8xjv2wZie59ELOg8Jzb7k41LdBN9fsW0al
         smmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442141; x=1797046941;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KBIoc9sxfNuuN0QAhCWddeUBgOJo68lahxy1cgU5iJU=;
        b=PWo6MRGPK2z8eb9EV6APZEZM5cpuQBWnwk0lmCTtUUEDH85FrTwZcrIIqXPBI18za0
         GLVaVCfUKNGRSnvuiMx+vTUbYLC4G3CvgJ5F/d1InJglvleDez887C9XKK+EN5hhf3AX
         gvUOK0PbIHbCeYBFf58kxWTUYjMnhuSeJAN4cm72TbzuYL8dT/bdDhLSM4C7T3GZGybh
         wvm4G0gylsvhscfB6drq8kvs2i8ADDp1ZRfsoGHnWhlTvsC+U8vUv1Zik4Dwk9kxxX8J
         lgi0821o7lP0ILCWdix9XGruZs7I5gsvHAKs+izkU+l8uU9eiNpbvIez1DZweH57aFhu
         A96g==
X-Forwarded-Encrypted: i=1; AL+hErHj3F65uh36J852Kj2dgCHvQXwm9fQRNRxuJRFFwy7XNGvePrxzxkvuJbYN4w0GGY77YMRyM6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCvSeWJ6tvHo+L2Vzt0HHkk8NuG3ryawTXIXQoIToww1jgi9It
	L9srN9Tr5JKi3GhhExG05OWsKvP+HYiuA13EjnXlQMgQ/aEMT9GuiW8P
X-Gm-Gg: AZFdTZeBaKMQ89PqFTyw9gxIdeG5iiR5511Oz5pa/PoyBxyECvVM5QSqkaQ3hpSXFMz
	iCGPRDWao2Y58zreuaxivB05Sa2TlMScWd53XMBbZDlWOpX9VDwOOzxIDj41bLsmQDoxA5Y7dk7
	Cf6qEE7hffJbTxRHbjOQCXew3Qv+nLFwIIPrf4wpH6oHfxjo1f871euhQqDzkaMe/4p+jK6huzD
	4CjqQJoIeyS9NCSJ/hhFByX40zr2/rgWi2aiAo+oJwswUmXVpBLhGLqD71tjvgIKo3PNc2AzE0z
	/CK0WKGL6f5sI9pv7GwssuE1f3aTRYEtqGRIbeSHgyzFffmuTcKfZr2s/SzRsr8V+FQAAa+0kKX
	8gWnqeic1jsGlFTW0ETsZdW7tSMrJXi/iShEczQba52hOt2YhuwQlBQM2JiPfuFZSvY/uhhLoT4
	rXP5zfKBeBU54RFCreUUT/WNbiwd7S2mD/GbWe6e+rB4IwrHO4i/nAa/Hy7Nr6PH9HhctQu2emL
	Juu6xw8/tWZnCT/DX6U/eab45e7GjZW6PbAaD1EoW0KGBZu7NbkHusKCiPLCmPCeL3x900++FBp
	6sqOTankvx6c8YXl9YInKk4OTmk/2ok9n1ZHr9HzqPkKj85jPU16TgxgEmDTJW4/LqAcVKPKTXT
	SY9bifTnpcCwRHX/JgVy9hGekdlVEq9xTsdXJAZPIOiKlVmzNTNM27mEd24JIeCD63I2qzfG8ts
	+3PXGuHkwna8Lyp8L72iA=
X-Received: by 2002:a05:690e:1918:b0:67d:ab84:3bc4 with SMTP id 956f58d0204a3-67f6a3a9000mr2165723d50.4.1796442140943;
        Fri, 04 Dec 2026 19:42:20 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0378dsm1963763d50.9.2026.12.04.19.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:20 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 04 Dec 2026 22:42:13 -0500
Subject: [PATCH 2/5] parisc: unwind: Stop at interruptions from user space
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
Message-Id: <20261204-parisc-lockdep-fixes-v1-2-6b0cdd3ead82@gmail.com>
References: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
In-Reply-To: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3189; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=Elup9cEp1RHs3BsgMYMToKFA5YF/5dOvVY0KUyBYibQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFO4RfmQkeOf/N7U/jQu1Ob0N2adXC/HBOpy19D74yS
 392tc7o+MjCIMbFMFNMkSVuvSLLrLYdS31OS/+CmcPKBDJEWqSBAQhYGPhyE/NKjXSM9Ey1DfUM
 gQwdo3iInB6DRmZxcWlqkW5aQZFDXn5JYklmfl6xXn5Bal5BeoFeWmZaSUZGflFxKtAIvbzUElN
 XRzcjQwMTS0cLMycLR1MTZ2cnQyc3R0dnVycjS3MTA2dLRxNXS3MGLk4BmGv2r2dk+GO+P5Dt8f
 +FAdn7nqgW3zjUsrqlMMso1fJCb5/77y9m7xgZ/t2cGS3MK/R468bCC6E35xpxnrWNlRVf3b/wa
 NGtjDPz2QA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

When the unwinder reaches handle_interruption() or intr_return, it
reads the interrupted context's sp and pc from the pt_regs just below
the frame. That only holds for an interruption from kernel space.
For one from user space, get_stack_use_cr30 saves the registers in
task->thread.regs and starts the kernel stack PT_SZ_ALGN bytes above
the base of the stack, so the unwinder reads whatever stale data is at
the base of the stack.

dump_stack() from such a trap then unwinds through a bogus frame into
stale frames left on the stack, and repeats them:

  Backtrace:
   ...
   handle_interruption+0x674/0x106c
   __cmpxchg_u64+0x118/0x170
   unwind_once+0x30/0x74
   do_show_stack+0x10c/0x170
   show_stack+0x68/0x80
   dump_stack_lvl+0x1a8/0x260
   dump_stack+0x34/0x48
   check_preemption_disabled+0x18c/0x194
   __this_cpu_preempt_check+0x38/0x4c
   handle_interruption+0x674/0x106c
   __cmpxchg_u64+0x118/0x170
   ...

On a C8000 with lockdep enabled, this left one CPU unwinding forever
and the other CPUs soft-locked in smp_call_function_many_cond().

End the unwind when the pt_regs would sit at the base of the stack.

Fixes: 05dc16d6a175 ("[PARISC] unwinder improvements")
Fixes: c8921d72e390 ("parisc: Fix and improve kernel stack unwinding")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/kernel/unwind.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/parisc/kernel/unwind.c b/arch/parisc/kernel/unwind.c
index fab9ae22191a..5f129c5d6e07 100644
--- a/arch/parisc/kernel/unwind.c
+++ b/arch/parisc/kernel/unwind.c
@@ -211,6 +211,19 @@ static bool pc_is_kernel_fn(unsigned long pc, void *fn)
 	return (unsigned long)dereference_kernel_function_descriptor(fn) == pc;
 }
 
+/*
+ * An interruption from user space saves its registers in the task struct
+ * and starts the kernel stack PT_SZ_ALGN bytes above the base of the
+ * stack, leaving stale data where a pt_regs would be. End the unwind there.
+ */
+static bool unwind_stop_at_user_regs(struct unwind_frame_info *info, struct pt_regs *regs)
+{
+	if ((unsigned long)regs != (unsigned long)task_stack_page(info->t))
+		return false;
+	info->prev_sp = info->prev_ip = 0;
+	return true;
+}
+
 static int unwind_special(struct unwind_frame_info *info, unsigned long pc, int frame_size)
 {
 	/*
@@ -231,6 +244,8 @@ static int unwind_special(struct unwind_frame_info *info, unsigned long pc, int
 	if (pc_is_kernel_fn(pc, handle_interruption)) {
 		struct pt_regs *regs = (struct pt_regs *)(info->sp - frame_size - PT_SZ_ALGN);
 		dbg("Unwinding through handle_interruption()\n");
+		if (unwind_stop_at_user_regs(info, regs))
+			return 1;
 		info->prev_sp = regs->gr[30];
 		info->prev_ip = regs->iaoq[0];
 		return 1;
@@ -247,6 +262,8 @@ static int unwind_special(struct unwind_frame_info *info, unsigned long pc, int
 
 		dbg("Found intr_return()\n");
 		regs = (struct pt_regs *)(info->sp - PT_SZ_ALGN);
+		if (unwind_stop_at_user_regs(info, regs))
+			return 1;
 		info->prev_sp = regs->gr[30];
 		info->prev_ip = regs->iaoq[0];
 		info->rp = regs->gr[2];

-- 
2.56.1

