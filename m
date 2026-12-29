Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572793;
	b=CQuaO31j9Wdi8X5E5Y/14aezTj7Kj6HYgQvtC+w/vW7quAdWZxuPh75jvzcEyS04Z6KS
	 T6M7XYVhmjc4L16nGl5QvU5Xzg4VRXuYnkHeh9N5iiVRosrXoHUMSijIWzXqRT/edGf3b
	 wdeI/uA/A4myiCkqXv1ZpI/t8Yura5KhliwMQudDPpBi42jNoc/YOboo629zUOk8+CDw+
	 4KN81E6YXYLKBi5fBY+05xK1HOG8IE09kpxt/Q8/LYW16hhtaeS3KzO5/c8V47ey6YBP6
	 rFKsxtj1Mm47kDQ8Y+Owlf11oTsWl2PcsyEfIQrJBdoIndtGlK2nGkISz2REt2m0qjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XNoeLc0KL97B2oMUn+4/MPPhzO+m7PIOQSAe7c07an8=;
	b=C2v1COVUNcEZfL6btT+hFGIxNptu3n8RZaQrw27tQSDBeYQZm1EWmOSDdj3XrsjA4LUj
	 bOzEx4Z4AGhD7/yHmQdUfsxqEeeGYIEYtNlhcAY6keUIqklj+StHUIVLLhJ+NTEejtz+C
	 mTsoGDPtVFuMxuwzFWgKT8/HM/E1R3xsfZmPRlJTcB1H6v7RPHt1wTCUx16pKC0Ny+piN
	 bW5ZlfRIi2XbTeCqYxYV4dQi/GqSCA9MgkfLYI1MkIV51VtZBqlY/vCLiamStaNvJz9la
	 ZgJDKUHb5TKJheliBh0tVpmW40LQ1YRWIAbnE4QIdn0Bochx0NKOObf09h8V/IGwfow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs2d7Hjg;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F95A606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F95A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs2d7Hjg
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso7964477a12.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572791; x=1799177591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XNoeLc0KL97B2oMUn+4/MPPhzO+m7PIOQSAe7c07an8=;
        b=xs2d7Hjg3A5GRMdebSevj6Zcz6nua/mXsvsij1h4trf9fukR/hUAMiP2nGnsz3X6di
         m83IfkNYcPJJncLw0lLmOBoarQYjbaXMe4sfk+e9y9xabx/9kZyyeTaSm0BIt2LObYTp
         C421tIbFDM+2ed6L8S1Rgyxo+1CQXBPg9KbcTqjcrkkSbcYC/TJu2vtPIEl4rAU/ErTq
         8KHYl8PvYJhC1d3UHzZNRc32aqplblv/abAPu5KfJ6k1Jh7UAmItWDJuCub1GzhymCiP
         dVbdgMSxJYaUBL+E1sh7bV0elx6iDsyQ4Oinlct/JD415TEuoIJg3S0B2HKS6ZHB9izh
         UCxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572791; x=1799177591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XNoeLc0KL97B2oMUn+4/MPPhzO+m7PIOQSAe7c07an8=;
        b=bQzMg2cjlsCnN8Yh8G6fbSp2lwF3n4wyZ3IHrJixj4ArpBE7s/L7fn4YEsG0oONqWD
         rrovyAbjjuZeIcwbzHDlok/nvSP1NIZG2Sl/Cw6sFi1jOt9Sqpg79LsULYx5ps29l1tZ
         mmyYyiX9fnICeTJHVIfq5vVytbpTHGvBRqiFs8LvmGuUkdpLReRNNI58NyoN1HI6r3u1
         +JbtMFmsBnnelcj4VWjVzmApYSoT6TONQ9ulcMryHm+hrNgxdc2KLgTEPLlKxwCUg0rY
         hko4//odQ9msD7yPZDJLAt6PcN4Jx5vTwpWHWsidHzwg2GZdtXbj4uMH/bZWIR/AuYFx
         vy6Q==
X-Forwarded-Encrypted: i=1; AL+hErHuhVgRbNArHWchXlfPxvZvicjRSVdewXOtl9XqPBUek+SkIvUSf8U/u/64ngrYuqwrtnYelKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJgogbgFL2i9mVekpxV1481hVKGOS/EJkUYoIvfEojCS2ZHTjP
	oQbPkoLGvc/yUyCY/NL7k1vxNUfIbYZ1PyS6HVsqwlEr0TGl2CdFRvxI
X-Gm-Gg: AZFdTZcplV0NMwuc5AG+UFLyb8EZquQ8QfAlLhzH4834r8viAiKo2zqGynX/mKJA9bn
	/WiJaVnLUpehUnGmzYG2YkNXMDi3wujIZ2o8bYh6dEHLM8kqJ0PALE8U0PvM5iWXI9KbchoN9ZV
	HDA4FWrJWyFDtw+spl6/DfpUnGJ2GCdfmmNU5J+o5/v2/RWshKxabXF93Ax0UaqNqU+HXWEEEde
	XEDE9nZM1zHoHX0Iu4n40uiIPS/uRDg0WrgspsHPeWLtlPc7ihwsrY8HEoKioE1N+E0RvjcqeLi
	USKOs1Syi+18neY3jKXFH93byDaNR8xI10mRGoG8Kz77PD68BlIM7YgqV+in/sPMm8R7153th2u
	SU4bA6uwvZu3ryWJ/BPVrXWBApVYUdmd/e4L2NLj1jKoVDMhQbM7qIpFnQHnb/DgzHmrWbbTG3N
	L5y2IMIC6/U6UysduxYbMoqhmZP1thZhbroJvp/FfXbNtuPdANumJcuj9bPKXoM1zlAn1er+L+9
	vpxdKALbb2CnjV4IIuZZvIPkBWG1ZvED/JpVrpsaz6/fnT7r6Lr2V918Ug0CorG0B3gja0ElU4y
	4eEyRjIw+W2U2VFYoYkftXuZo2xb3mlDf0wuGUFRD0nb1X8PKkl7uzEfZErElUwhziqzIR5fWk+
	c4BVAItc9xIvEXbqH0za09ugcmtFR9TMXp+4ZNleOqYmVnAWGK7LJx1znUt9yXZgoH+CpK8OlCE
	xDc2K/Xc6j2xnlaXj6VPC2IZZdN7HERrLdyjclqxhCAIOdFyU2woGhaoR/EzrD8Q==
X-Received: by 2002:a05:6402:c4db:20b0:6d4:e9d2:31f1 with SMTP id 4fb4d7f45d1cf-6d4e9d2389dmr6054887a12.0.1798572791221;
        Tue, 29 Dec 2026 11:33:11 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm7966090a12.25.2026.12.29.11.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:33:10 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: luke.r.nels@gmail.com,
	xi.wang@gmail.com,
	pulehui@huawei.com
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bjorn@kernel.org,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v3] riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT
Date: Tue, 29 Dec 2026 22:33:03 +0300
Message-Id: <20261229193303.1130041-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229170450.1029249-1-utkuerol71@gmail.com>
References: <20261229170450.1029249-1-utkuerol71@gmail.com>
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

emit_bpf_tail_call() decrements the tail call counter before it checks
whether the target slot is populated, so a tail call to an empty slot
still consumes one of MAX_TAIL_CALL_CNT.  The interpreter checks the
limit first but only counts a tail call once the target program is known
to be non-NULL (see commit 3733f4be2870 ("bpf: Do not increment
tailcall count when prog is NULL")).

As a result, after MAX_TAIL_CALL_CNT tail calls to empty slots the JIT
refuses a subsequent valid tail call that the interpreter still runs.

Check the counter without consuming it before the NULL-slot test, and
decrement it only once the target program is known to be non-NULL, so
the counter matches the interpreter.  The same fix was applied to the
s390 JIT in commit e4094d56c559 ("s390/bpf: Do not increment tailcall
count when prog is NULL") and to the powerpc64 JIT in
commit 521bd39d9d28 ("powerpc64/bpf: do not increment tailcall count
when prog is NULL").

The buggy in-place decrement before the NULL check was introduced when
the counter was changed to use RV_REG_TCC directly; the original RV32
JIT committed the decrement only after the NULL check.

Fixes: ebf7f6f0a6cd ("bpf: Change value of MAX_TAIL_CALL_CNT from 32 to 33")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Changes in v3:
 - Drop the stale "tcc = temp_tcc;" line from the comment above the
   epilogue jump; there is no temp_tcc any more and the new comment on
   the decrement already describes the counter update.  Comment only;
   the generated code is unchanged.  Spotted by the CI review.

Changes in v2:
 - Correct the Fixes tag.  The in-place decrement before the NULL check
   was introduced by ebf7f6f0a6cd, not by the original RV32 JIT commit
   5f316b65e99f (which committed the counter only after the NULL check),
   so citing the latter could misdirect stable backports.  Add Cc
   stable.  Spotted by the CI review.

 arch/riscv/net/bpf_jit_comp32.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
index 46a06ade30ea..3931adf5f78f 100644
--- a/arch/riscv/net/bpf_jit_comp32.c
+++ b/arch/riscv/net/bpf_jit_comp32.c
@@ -811,12 +811,16 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	emit_bcc(BPF_JGE, lo(idx_reg), RV_REG_T1, off, ctx);
 
 	/*
-	 * if (--tcc < 0)
+	 * if (tcc == 0)
 	 *   goto out;
+	 *
+	 * Only check the counter here; it is decremented below once the
+	 * target program is known to be non-NULL, so that a tail call to
+	 * an empty slot does not consume the counter (matching the
+	 * interpreter).
 	 */
-	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
 	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
-	emit_bcc(BPF_JSLT, RV_REG_TCC, RV_REG_ZERO, off, ctx);
+	emit_bcc(BPF_JEQ, RV_REG_TCC, RV_REG_ZERO, off, ctx);
 
 	/*
 	 * prog = array->ptrs[index];
@@ -831,10 +835,10 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
 	emit_bcc(BPF_JEQ, RV_REG_T0, RV_REG_ZERO, off, ctx);
 
-	/*
-	 * tcc = temp_tcc;
-	 * goto *(prog->bpf_func + 4);
-	 */
+	/* The tail call will be taken, so consume one from the counter. */
+	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
+
+	/* goto *(prog->bpf_func + 4); */
 	off = offsetof(struct bpf_prog, bpf_func);
 	if (is_12b_check(off, insn))
 		return -1;
-- 
2.34.1

