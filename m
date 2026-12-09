Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812466;
	b=etVa35L4ElpFO3cVL9alaTAvIWAzcfCRin+S2ajpo18xTqIN6f4wqSGJIiXjrKhuTx+Q
	 JQCk40DqTlFZv2oR+Qm4MWDKXOvNIChaNschcR4T9tH5blQGZ2Ssa0bDF6nTPFdVUSttq
	 QsFZigFXSOefjtZp4XeQXobfahFp/jdCJ8/hUe2TlMz8VZzTmOuDw9O06NhEy5kj6Nd46
	 reYlaOPCNpueaRYXrA5k2hSrxtR5SCUFcX6EahmzddpwrYdL6XaffNwvAVtRTJ79EmiRq
	 QQcvSugMEO48isnxb1diP79qL4tKPCpliZZhItahp/q2fPn9qWaR7tXBxX0Tpp5oG0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=;
	b=KX7+65Ar/ZC8v88Lbfh4tlbl1QsNAisD9mqnyZnkjHZ/v9XX9vVDY5rLvOaIlaUzD9gq
	 YrtefSVw9GQSqO5FZS5kbGQnLlkHlgtO7N6733VcyLeH//H5hfrBT2OOJkHzkWK63B0D0
	 04/pId5jRI+iOrAJek7JxlAAQz7KO1z1eedQ+J5czN2p43WJsQJOF3BnMv5UK6FfvytDi
	 GiLkaWzyJEiTi+4548cecOyj9qMGOpauEKihTIlxULp5ijkupQlXT9/zmBw/NpTgWgAPs
	 oUMjL4bd5htIKGsaUO8i1wvB4+X3Btlm+T4Hhu9g8zo64EBHvmVz7hmb7GEmk5KlozQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exein.io;
	spf=pass smtp.mailfrom=exein.io;
	dkim=pass header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=hfCuYRyY;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C73606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C73606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exein.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=exein.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=hfCuYRyY
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so4843225e9.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=exein.io; s=google; t=1796812464; x=1797417264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=;
        b=hfCuYRyYlS8VqwGBB/MJctB4U6g+sEQp0+uP4/2yayRjveL2HD62HxD1KgAxVOFQis
         blsBMesRU21C/GVNo37iLA4TpBxlfO5Mwx4DAfz7wF8tGHVVeXGuVAJGc5G6yskhvlAx
         02g5rWjGQWztne31TCWxcY64XZf/Zn7J1+EJQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812464; x=1797417264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=;
        b=cCZlFch5RBmB3oTwZqOZFnGxlM7lLba59G0DU1NTBJCxT5RJ0TnGR4a+GJZ+6NP7QI
         a87F6NzKHnoRX69SeSCyy+RPRrTmZEygtc4o5XylITFgx1bBzyOqTY3e2IxebPHj6t0E
         eCLPSI4aY9NFkQwkI7UwnhpnuUGhPVppv4SqVwelZwhz/ukseh4qvl9GXaX5WhAj31ED
         +mK/KWbytldYOhsCPDDdIz+C0kux1d9y2rVP+5vC9DuI8A8x/+4faLKyzHxyXuZiKf2U
         JQ4CFBAdUt4bM5ZzbZOjpbLtm7wOiCzbpicuJ2duHYAGH9YkJIHlBjbvKrHtPXwGpDeH
         E2Zw==
X-Forwarded-Encrypted: i=1; AL+hErGBDHhfpkOqKOLt1Nv6eRvgN+N/8IoJuAyLU14LTRJ7PSBbpXfi1Qm+pA4Br53dgKgSLyKQxm8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OCLrAcAEIjYtQFB2ZVOFpzOmFRU+Sl4OQM+bWdISJ4NFy5eoG
	tU8pOIgoGKIDT9s8meFUgF6cvbGjBouLLCpwBBxlApwMe6treheg5++735nJwwJtJgg=
X-Gm-Gg: AZFdTZcnOQw359UjPcRQ0BmtyOIc318NBJXtBj9WTs8u2MsT9UfpCxvaECDUkh0H03u
	tNIDfFXuvPD3rGob8aSadHBbDMEtlYua8+VvqECRNlz31PbRFugdbRgYofIyKdWfCvNaDgZz0df
	IqXS+f4yHBFvzDDt+m1pAr471fg3ugo3J1t76rA0JCyfNp2mK7fk+GJkZ2EYLhyk45wpGhdIyXs
	u6MwqNBrD4r1UvbQhUzr2x+ajKCRO3fDSDuLuxVtytkF6vQFK2LVPgc03Hsa30ZCwwYaplBSKlP
	nqM1lXU0yD6jMZkwquw1ds4Bp5NeuRfWbwTI4iFPjS4UJvwYP32l+Ih1AYTn78eYk0N4gAaFYEK
	cAKlEXrB7qxJUPWRG3ikHS0JwdPvYHPSGmI/vmgfC/ww2iWkUJCWXmWDwZqEv5ed91t1VSma+wT
	qQQc8c6xHp8fL3EVYB8a7QooswlUUETgADfDjtNjLRJCPjQss7Cy2wGOEII4a4E/dwEBdvkPmMb
	gElnqjWKEjQaZylolZDmsPmxJncrbzQRqR9ENQwkM0IOaE9ryVUXd2lNHYmZaiZQIgeU6DuS4Hp
	h4VlWWmDxFfV4DtdYYAJtkp7648N/3CjjYv6rwMe3Ju1CYSqIQ==
X-Received: by 2002:a05:600c:45c3:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc0ed3bff5mr38543825e9.33.1796812463885;
        Wed, 09 Dec 2026 02:34:23 -0800 (PST)
Received: from fedora ([213.233.3.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cfa356sm22195955e9.10.2026.12.09.02.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:34:23 -0800 (PST)
From: Lorenzo Colombini <lorenzo@exein.io>
To: Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Richard Weinberger <richard@nod.at>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lorenzo Colombini <lorenzo@exein.io>,
	stable@vger.kernel.org
Subject: [PATCH] ARM: ftrace: fix frame pointer slot in return_to_handler for Thumb-2
Date: Wed,  9 Dec 2026 11:33:15 +0100
Message-ID: <20261209103315.792266-1-lorenzo@exein.io>
X-Mailer: git-send-email 2.56.1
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

Since commit 9aa791c8d7bf ("ARM: 9457/1: ftrace: Implement
HAVE_FUNCTION_GRAPH_FREGS"), return_to_handler stores the stack pointer
at function exit in the ARM_fp slot of the pt_regs regardless of the
assembly dialect. Whenever the function returns, it gets the value back
with ftrace_regs_get_frame_pointer() which then calls
frame_pointer(regs), and on Thumb-2 kernels that macro reads ARM_r7,
because GCC uses r7 as the frame pointer in Thumb-2 code. The code puts
it in the FP register slot thus the return_to_handler reads whatever
uninitialized garbage is found in the R7 slot. Compiling the kernel with
the FTRACE_STARTUP_TEST and booting makes the tracer go through the
integrity checks for ftrace, one of which being
HAVE_FUNCTION_GRAPH_FP_TEST which detects the stale frame pointer and
returns into this panic():

  WARNING: kernel/trace/fgraph.c:747 at ftrace_return_to_handler+0x23a/0x378, CPU#0: swapper/0/1
  Bad frame pointer: expected f0825e38, received 0
    from func mutex_unlock return to c041edc1
  Call trace:
    warn_slowpath_fmt from ftrace_return_to_handler+0x23a/0x378
    ftrace_return_to_handler from return_to_handler+0x16/0x24
  ...
  Kernel panic - not syncing:

Store the value in the slot that frame_pointer() reads which is
CONFIG_THUMB2_KERNEL dependent. ARM (non-Thumb-2) kernels are not
affected, as frame_pointer() is ARM_fp there like before.

Reproduced on v7.4-rc5 with multi_v7_defconfig + THUMB2_KERNEL +
FUNCTION_GRAPH_TRACER + FTRACE_STARTUP_TEST, booted in QEMU (virt,
cortex-a15): the function_graph selftest panics as above without this
patch and passes with it.

Fixes: 9aa791c8d7bf ("ARM: 9457/1: ftrace: Implement HAVE_FUNCTION_GRAPH_FREGS")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Colombini <lorenzo@exein.io>
---
I hit this while working on DYNAMIC_FTRACE_WITH_ARGS support for
32-bit ARM (using -fpatchable-function-entry); that series will
follow separately.
---
 arch/arm/kernel/entry-ftrace.S | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm/kernel/entry-ftrace.S b/arch/arm/kernel/entry-ftrace.S
index e24ee559af81..90b9e8be033b 100644
--- a/arch/arm/kernel/entry-ftrace.S
+++ b/arch/arm/kernel/entry-ftrace.S
@@ -263,7 +263,11 @@ ENTRY(return_to_handler)
 	str	r1, [sp, #S_R1]
 	str	r2, [sp, #S_R2]
 	str	r3, [sp, #S_R3]
+#ifdef CONFIG_THUMB2_KERNEL
+	str	ip, [sp, #S_R7] @ frame pointer is r7 on Thumb-2
+#else
 	str	ip, [sp, #S_FP]
+#endif
 	mov	r0, sp
 	bl	ftrace_return_to_handler
 	mov	lr, r0				@ r0 has real ret addr
-- 
2.56.1

