Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160340;
	b=KcoEYPDZLEVuDeIIfmrqfHMkq7id+2mNQLcDFE8WH+qGGR5zAJenCG5zKeTeqVP1qMlA
	 4oJvolfj/68Y2+s7Bt9fVus2YXI2G1x4dCBOYIPf36H2znOWmgC+8HU8aNdhioAdrdP5h
	 enh3bYQNIb3Xr2QzxLX2hY7kY3OmIRpI4zZNR3GzfDoa+j8/wHenYZNHvqB5INhG7fnu4
	 Veh1PeP85re2HvH/44b/x+P99ILEhLPdHfXZ3avFvMb4Tm50R7tz6yDV8yf415Mu7zcot
	 rdJURqtG/v8QiEui9+0s8tY4ZCOO2Zx2EaT7YMCFTwTuiaPDbsfdanShJts46e8ldLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
	b=oNYNqsFgCq/RW3Jm7qtqXWnPUORLjKK1MLixTTzQdkNtNdvdgX9B0JsfuYc0R54+Z9sU
	 FGzMe1kumDkzkh1woZn80N72pbD5EQwKRG2BnpJ/MaTiQH27HA1vLVWgh7N+itc/YUk1C
	 6+FgNSV8YZvr7oAwXgwmENamB3ztv26JAd8fygZ/JW0z+y/mjUcY5b/oDvxQPB5tkuDz5
	 f5JPaVsmJi5F+SvxRPAdm05vH33FlIsFYb5n/JWHz2La3lTg1cJKznA2pxcBeIOUc5oKh
	 yMn/rGxmJcmOqPeFBjPj0P6ZEsjEh+ANocAKyklsDqrrpxy+IkDjwyGLRh1tnf+oLNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7dAnXmM;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFCA606A686
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 00:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFCA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7dAnXmM
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso29850495e9.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160338; x=1798765138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=m7dAnXmMb7OVuJJ+6wQL/rXWz71m1mH/LRK0Qa2WfYJrNhUzhXXpCexBHDjiHOhlV9
         g+I19du+GcBE1o8M67S0uTJvy/4J2YnXdrF2pMeRh5wJiGLbECoGOTcU+rzrg1pmMprB
         T6e//lXPgjQS10/GiESnlLr+hiEeuHpGF+pmL3APEyJLRb4FQglDPKF3rmVV2++iFXg/
         YzcLcMaqSJk2DsurhJJQZMkRFOtzUPwMSDOG/F4S3XUHe514QkemMhs+0tj6/XXoAx3k
         lQNrf557d7pbWwDw5Wmpr+ZKphaZZAUmZP/gLAE+Ad7hezQd5SWoTC2i3F2drG6NKZWp
         ydXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160338; x=1798765138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=IiJFtEmy7uzzXKLbk0y+ROPsqWwdKM6BQR27Fe/g5wsABy2Hbu43dwuLx1GlrnhKSB
         mbh1G6/qZKC4g12hkeSY+yJ6ixPtXAL5I34C2etaypvpQvik7lvtLChzNx5L0DNKo1f1
         zkv5P/k+IeI86SCv2xqrLwU6mWkJF536NzGQMK3ZI26MNXrXl54JbpkrL07ubbInOY5A
         gM0u1RcU/7WeXoHLr4Et7OMz+s2RL+ylbKuVaf6QYn09uOH7ETjKn1rcRF4Y6oN71cFe
         zQHzNjz8v1hVI7KSAPZCACdudPWGjfN68S7DuAbu37P1tgDbATLamvf/zqXbOYOQZ0d3
         UEew==
X-Forwarded-Encrypted: i=1; AL+hErEC3fsJTUWnCBvn6efvdoxRgeRoQXCFEx5S8ZOzROSHS7RQMVefcURCTNe+W7m9+q8dtiGjwa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFs2Bt+xQECbYqtC44hXP1aRSDjdvAihAnpKb7+AzlUT8Ahkbl
	WTkVG/m+uumsI5Vt+6xoVcJ85u0dJHS/Z9zYL9Dya/9rGteG54bSMYxR
X-Gm-Gg: AZFdTZdNBGihl/FEJVdZtsSzwG8AdI+4pRxJZ4HXkfzP+cgJ6sxPm/TjyLpaLR9XEpR
	G7kpPkltUDFl7lJCHHBxt6fV0MHEbOMxN4pB3C9YjTqduPAd8wlTYaSnQS7qACL6MGHuc2gojdq
	tYORHvWuFBib7/3WfBFfe7KgI3XNKmrH+ahA02RbxrKJ0W30DIv9bkIi5FF4LbCb6U+O1zayLgG
	eXmhLpaY12K5K7Q/hu1Jy1SfDJYvgSnBq0IiltprZP6f+XwVmyXu128pJnJVPC9dSsy72bmuf0A
	rgnkNTVl3x6fTbmf1Ynzsli2Rt6K8LIxCs6SqyRYEFexQvHNnn8Z1c0A5AksRVqCHu+UnzZLN8r
	Eaw87Kf24vE1MJAQruZgHuXrEHLygJG40fTEbrxpBeGBsCpb4Xeu3+s01+2hy08Ro4G7/MdhG9X
	uq6hV3iFaS+iPdoVK7BJ707eF+BTACcPgp4q2J1lhe3u1nRCYxIsKd4d0NmqJrftvme/QThUk6W
	XJ5BCfAvSimwbh3u23y80+kjmJmFU/k3x8z88Frnzr+eUPbi59zJ/vLSo/KU0eJaAEUWvesIHj8
	hXUEh38eHRXPcH7hDBcmRo4QC3KSmAoSzzhdTWF6P8B13jkV6ZIvxD/Ru5+OT52iHRdsal/Yxff
	X3g11lsPUPO0QM/3Bj720A2ej3761mRW7Xz4Y5QwDYdoqtE8LFGclI6keRmmt0cZq1CotX6U6wK
	5KtL9pAcjKY+J+RBy5OVGGXy2f1EbJOlC0hqzR93piRr/9t3T8bODNjYYR9h8kc1kHXc8ckS2mE
	do=
X-Received: by 2002:a05:600c:1f95:b0:4bd:c97c:c886 with SMTP id 5b1f17b1804b1-4bdcf8dba74mr184944005e9.27.1798160338228;
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
Date: Fri, 25 Dec 2026 01:58:52 +0100
Message-ID: <20261225005854.61216-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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

The LLVM assembler does not accept cmpi, cmpli and cmp with three
arguments:

  arch/powerpc/kernel/head_85xx.S:909:9: error: invalid operand for instruction
   cmpi 0,%r5,0
          ^

Use cmpwi, cmplwi and cmpw in the six places that are left, like commit
fef071be57dc ("powerpc/dcr: Use cmplwi instead of 3-argument cmpli") did.
With GNU as, the object files do not change.

Cc: stable@vger.kernel.org # 6.1.x
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/head_85xx.S              | 2 +-
 arch/powerpc/kernel/head_8xx.S               | 2 +-
 arch/powerpc/kvm/booke_interrupts.S          | 4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S | 2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/kernel/head_85xx.S b/arch/powerpc/kernel/head_85xx.S
index 8e17c8642..029f1d868 100644
--- a/arch/powerpc/kernel/head_85xx.S
+++ b/arch/powerpc/kernel/head_85xx.S
@@ -906,7 +906,7 @@ _GLOBAL(__setup_ehv_ivors)
 _GLOBAL(__giveup_spe)
 	addi	r3,r3,THREAD		/* want THREAD of task */
 	lwz	r5,PT_REGS(r3)
-	cmpi	0,r5,0
+	cmpwi	r5,0
 	SAVE_32EVRS(0, r4, r3, THREAD_EVR0)
 	evxor	evr6, evr6, evr6	/* clear out evr6 */
 	evmwumiaa evr6, evr6, evr6	/* evr6 <- ACC = 0 * 0 + ACC */
diff --git a/arch/powerpc/kernel/head_8xx.S b/arch/powerpc/kernel/head_8xx.S
index 393e19ee1..93b065be2 100644
--- a/arch/powerpc/kernel/head_8xx.S
+++ b/arch/powerpc/kernel/head_8xx.S
@@ -397,7 +397,7 @@ FixupDAR:/* Entry point for dcbx workaround. */
 	mfspr	r10, SPRN_SRR0
 	mtspr	SPRN_MD_EPN, r10
 	rlwinm	r11, r10, 16, 0xfff8
-	cmpli	cr1, r11, TASK_SIZE@h
+	cmplwi	cr1, r11, TASK_SIZE@h
 	mfspr	r11, SPRN_M_TWB	/* Get level 1 table */
 	blt+	cr1, 3f
 
diff --git a/arch/powerpc/kvm/booke_interrupts.S b/arch/powerpc/kvm/booke_interrupts.S
index 205545d82..ec468ff05 100644
--- a/arch/powerpc/kvm/booke_interrupts.S
+++ b/arch/powerpc/kvm/booke_interrupts.S
@@ -515,7 +515,7 @@ KVM_HANDLER_END /*Always keep this in end*/
 
 #ifdef CONFIG_SPE
 _GLOBAL(kvmppc_save_guest_spe)
-	cmpi	0,r3,0
+	cmpwi	r3,0
 	beqlr-
 	SAVE_32EVRS(0, r4, r3, VCPU_EVR)
 	evxor   evr6, evr6, evr6
@@ -525,7 +525,7 @@ _GLOBAL(kvmppc_save_guest_spe)
 	blr
 
 _GLOBAL(kvmppc_load_guest_spe)
-	cmpi	0,r3,0
+	cmpwi	r3,0
 	beqlr-
 	li      r4,VCPU_ACC
 	evlddx  evr6,r4,r3
diff --git a/arch/powerpc/platforms/52xx/lite5200_sleep.S b/arch/powerpc/platforms/52xx/lite5200_sleep.S
index 0ec2522ee..d6d3e871e 100644
--- a/arch/powerpc/platforms/52xx/lite5200_sleep.S
+++ b/arch/powerpc/platforms/52xx/lite5200_sleep.S
@@ -187,7 +187,7 @@ SYM_FUNC_START_LOCAL(udelay)
 	add	r12, r13, r12 /* end */
     1:
 	mftb	r13	/* current */
-	cmp	cr0, r13, r12
+	cmpw	cr0, r13, r12
 	blt	1b
 	blr
 SYM_FUNC_END(udelay)
diff --git a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
index a66eb311b..c87f0ec51 100644
--- a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
+++ b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
@@ -31,7 +31,7 @@ mpc52xx_deep_sleep: /* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
 
 	/* wait for it to happen */
 1:
-	cmpi	cr0, r10, 1
+	cmpwi	cr0, r10, 1
 	bne	cr0, 1b
 
 	/* lock icache */
-- 
2.54.0 (Apple Git-157)

