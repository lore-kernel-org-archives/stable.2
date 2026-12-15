Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331718;
	b=IHkAWOgVBWo88V3U6IddiHeG9H5sWAZ6W0SNtyu8aK1KWzX13J1yvx1hmjFSWE2w8kIu
	 rCMwFger0+nBpF3eVMgg/wuYJbrF8CngQi+U4zbZUb79dDStDnLyRqliGvRWv4KZMQIHZ
	 V14lYr9J/pyECJW9q8rGCCqTBAeDlzmHyebf0i2goOpBhsdRESJMcaX49U9AixWC+l6Rc
	 0o7LgGSCYsaR07h4M4bj3cg9Epfixjv7WNkZ8vxmhT8/elb/xcnxKjzuFwJa/lldqfokX
	 mdiPVevqIFxJte5aVWHp/Ta75MHhkB0o/VgR4bEc39HaYMF70+B0XqnPWqNgxNGe/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7vdDufq0rc5+zQXAeoezTqPNXTioNez0esBLGaR6TgY=;
	b=XGBhWAEXbTaXqNUBXc6bZaymFiE/Psx0IcLwtMXL7exQm1nTexzhqsYmOMsFhGrTHDBz
	 Jmik1DkdH6SrazKOrIt/pCfs4v29OjXHojQErF1YXQe2W98M0c0RIiMv6cjwNfQ4EtJXu
	 xl2XjrmGJXSLGMTEODiTCGOO4NCjBcY3H+hm0Lp2V+Z+rYCS6whwHdozifrrW5C84yDKB
	 vxy6OghgTN00CkkM7gFB97WhuW+FpGhwm4A3LheErbSnwrRxCQAU7leRnAPs9+nl3360T
	 vqmO/5CSC4+hpNJ0NAAmIs+rqcIRnNecrcSmV3iS6JWPrKI/+KvQl8n/X2geZ4rIQvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J29KduBo;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEDC606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEDC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J29KduBo
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so318174e87.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331716; x=1797936516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vdDufq0rc5+zQXAeoezTqPNXTioNez0esBLGaR6TgY=;
        b=J29KduBoOgvgTUhtTAiMycdSfBZP4ANKG3t2r1OXwJxJcSRoLbfoPNR3ZxHQFAYX0S
         dbdOjFSgPBaP+TGS1P7eyIn7BxdAc5+6O3VGJr1NB52jSJ6t/3p2kzH+RXRzbFb2He9s
         /GccpEWrTwzSvtaSLz4e9q3UNHfY2x1v3z2+kD8GhlrntN/MVUx0QlMPLH71ar9Eg+Xl
         95LwMMdKSEiW7AAuvFxiDyRn7T5y6J5XDovs4nSTX4nrf2lllSj8m/lIhZ3LAxIvfJ6+
         ZttUQXvmcU8OdunvoX03zfb67pfSSXQRdN3kHwmpeChWLXaVrj8oy7WLZqY6twMiARtd
         7cPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331717; x=1797936517;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vdDufq0rc5+zQXAeoezTqPNXTioNez0esBLGaR6TgY=;
        b=0LvF6/I3l0DAI0SXftXmGHi7aunjtNuMx5Cl3cSruwaNVxn5xMSO029dk8/Cxk4YMP
         TwWHjXaVigCWg45etrXIUjUEtUIu+2sRUItTwiTPPJ0yO1jee/YMTHwI8JT/6rE+yhDE
         T8lQI/cXsoXaFFVdpx7ZtB+/Jb/IH9Yg7fGlGNHJwbGrNYUqBf08sgq+1L00Tr8/dLse
         RxED5BR658RZMDRYGctRNz4SLPzwuSK6rpRCJNLpaLY58efSSNXlOfQiGHehJYYvsyrD
         LtVx/9lXSwgNJO9p54vS8ifvY44LQr7v5Gn2YDUQRj1XU1rAgUl8mDmbgx3gHEKwgpmu
         eyOQ==
X-Forwarded-Encrypted: i=1; AL+hErE7lJHFBpAZAWTYXkghd+4VkYm2cVgQUqQIol8vWP+n53aoF6+kNEmGfElH5WvJpRuD5kAX5DI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXnRB4Q4DhgmkVjxhg9hDwjLip309+W5KcQJxIRhiOnN/SWKGw
	Z4yvVKzorQxpg02lVEv7FXSuYOPuy8jppPfuJRHFy8KsRG57+bfcwzwV
X-Gm-Gg: AZFdTZefIjACQUax20n4U3isP2QD3aMyhLVp/WvKayr7kquI3exHcCVLS3kR1olTBfo
	18uZk9II51NGRwod/Wh5yEovt30MyKn+8iA4NOAxcENj51fBOb68t6RIfiIzpQa6Z8eDHjcmo9N
	7PPi/vO5hrgUAMamrrinksKe6A+BtCpz07mvQiZ6Hksw0N8JuhAbD+JT3sEOSgcFCyrV2VNxiRV
	eHawc5LSlw0GNWsc26ccd7f/RvQAt/KisoykEmlM6tHmGdDpO6UmfCk+qjT38LLt8TNmJvUtRb3
	bgyvsKoRSU7yCRZcb/lCuJNkfF87SseaYNdRldzIvkXGFdj/00qgnKB/MrmaEGlXCxgeAch4C0s
	S3Lm2yDh7GLYuUFGrQeQzfnHn+4EhlTnBvtg1jqCOZPOvD1rWA8e+SF62J9WUXhYku6TvXVknAq
	xrqiPuG5f9BQrRfq+KyIlyYV7kgvePA2iFDNqCC9jl+ZrUHiSN7LMA9/7Hw4orRflVnXl4KRbPZ
	F+X44PT8S/y/RbsuOE6ymJhxMrNhrNHhlySx8354nMBHlfjXheua4xGPCY2eOKM9J3LmSJGX/TO
	XiexUSSEDJK5huIMzAZMeBgxNE9JRyMquMPgXIxVNtkmdtnfPAPj02a/UhbUx2ZaA9joZi5RRQk
	d/uhuaTbKVkQ21AFOBMUGdA==
X-Received: by 2002:a05:6512:3b1e:b0:5c5:4010:1233 with SMTP id 2adb3069b0e04-5c540101372mr553320e87.64.1797331716364;
        Tue, 15 Dec 2026 02:48:36 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm372237e87.28.2026.12.15.02.48.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:48:36 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Mark Brown <broonie@kernel.org>,
	Dave Martin <Dave.Martin@arm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] arm64: probes: Reset BTYPE when simulating an instruction
Date: Tue, 15 Dec 2026 11:47:25 +0100
Message-ID: <20261215104727.74721-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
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

A simulated instruction leaves PSTATE.BTYPE unchanged. If it was
reached by an indirect branch and passes control to a guarded page at
an instruction that isn't a landing pad, the task gets SIGILL. For
example, a uprobe on an empty atexit() handler in a program built
without BTI kills it in exit() if libc is built with BTI.

Reset BTYPE where the simulate_*() handlers set the PC, as
arm64_skip_faulting_instruction() has done since commit 0537c4cd71e3
("arm64: BTI: Reset BTYPE when skipping emulated instructions").
kprobes shares the handlers, but has no known trigger: with
CONFIG_ARM64_BTI_KERNEL, every indirect branch target is a BTI or
PACIxSP, which kprobes steps.

Fixes: 8ef8f360cf30 ("arm64: Basic Branch Target Identification support")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20261214184053.7427-1-od.bjerke@gmail.com/
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
Changes in v2 (v1 was the report, at the Link: above):
- Reset BTYPE in the handlers, not in arch_uprobe_skip_sstep(), so a
  failed GCS check leaves it (Sashiko).

Sashiko also asked [1] whether the BRK is taken instead of a Branch
Target exception. It is, as BRK is compatible with any BTYPE, so a
uprobe hides the exception whether the instruction is stepped (the XOL
slot isn't guarded) or simulated. Without this patch, the next
instruction raises it instead, also after legal branches.

[1] https://sashiko.dev/#/patchset/20261214184053.7427-1-od.bjerke@gmail.com?part=1

 arch/arm64/kernel/probes/simulate-insn.c | 29 ++++++++++++++++--------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kernel/probes/simulate-insn.c b/arch/arm64/kernel/probes/simulate-insn.c
index 89fbeb32107e..8375c04d36e9 100644
--- a/arch/arm64/kernel/probes/simulate-insn.c
+++ b/arch/arm64/kernel/probes/simulate-insn.c
@@ -65,6 +65,17 @@ static inline int update_lr(struct pt_regs *regs, long addr)
 	return err;
 }
 
+/*
+ * Set the PC once the simulated instruction has completed, and reset
+ * PSTATE.BTYPE as executing it would have (BR and BLR would set it, which
+ * is not emulated).
+ */
+static inline void update_pc(struct pt_regs *regs, unsigned long pc)
+{
+	instruction_pointer_set(regs, pc);
+	regs->pstate &= ~PSR_BTYPE_MASK;
+}
+
 static bool __kprobes check_cbz(u32 opcode, struct pt_regs *regs)
 {
 	int xn = opcode & 0x1f;
@@ -115,7 +126,7 @@ simulate_adr_adrp(u32 opcode, long addr, struct pt_regs *regs)
 
 	set_x_reg(regs, xn, val);
 
-	instruction_pointer_set(regs, instruction_pointer(regs) + 4);
+	update_pc(regs, instruction_pointer(regs) + 4);
 }
 
 void __kprobes
@@ -127,7 +138,7 @@ simulate_b_bl(u32 opcode, long addr, struct pt_regs *regs)
 		if (update_lr(regs, addr + 4))
 			return;
 
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -138,7 +149,7 @@ simulate_b_cond(u32 opcode, long addr, struct pt_regs *regs)
 	if (aarch32_opcode_cond_checks[opcode & 0xf](regs->pstate & 0xffffffff))
 		disp = bcond_displacement(opcode);
 
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -151,7 +162,7 @@ simulate_br_blr(u32 opcode, long addr, struct pt_regs *regs)
 		if (update_lr(regs, addr + 4))
 			return;
 
-	instruction_pointer_set(regs, b_target);
+	update_pc(regs, b_target);
 }
 
 void __kprobes
@@ -169,7 +180,7 @@ simulate_ret(u32 opcode, long addr, struct pt_regs *regs)
 			return;
 		}
 	}
-	instruction_pointer_set(regs, r_target);
+	update_pc(regs, r_target);
 }
 
 void __kprobes
@@ -184,7 +195,7 @@ simulate_cbz_cbnz(u32 opcode, long addr, struct pt_regs *regs)
 		if (check_cbz(opcode, regs))
 			disp = cbz_displacement(opcode);
 	}
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -199,7 +210,7 @@ simulate_tbz_tbnz(u32 opcode, long addr, struct pt_regs *regs)
 		if (check_tbz(opcode, regs))
 			disp = tbz_displacement(opcode);
 	}
-	instruction_pointer_set(regs, addr + disp);
+	update_pc(regs, addr + disp);
 }
 
 void __kprobes
@@ -215,7 +226,7 @@ simulate_ldr_literal(u32 opcode, long addr, struct pt_regs *regs)
 	else			/* w0-w30 */
 		set_w_reg(regs, xn, READ_ONCE(*(u32 *)load_addr));
 
-	instruction_pointer_set(regs, instruction_pointer(regs) + 4);
+	update_pc(regs, instruction_pointer(regs) + 4);
 }
 
 void __kprobes
@@ -228,7 +239,7 @@ simulate_ldrsw_literal(u32 opcode, long addr, struct pt_regs *regs)
 
 	set_x_reg(regs, xn, READ_ONCE(*(s32 *)load_addr));
 
-	instruction_pointer_set(regs, instruction_pointer(regs) + 4);
+	update_pc(regs, instruction_pointer(regs) + 4);
 }
 
 void __kprobes
