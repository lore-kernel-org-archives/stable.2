Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583853;
	b=phiwlocAK8Zixmfrl+EDGEXMCfeTT1Cob19+fqbePy/ru9t046o/0EFMzYBVEYc8/UdF
	 gbVJG/X11Q6dx4ktUDZZxVsImi6a709ZeRZ4JCt7haI6u8RuZHvynmOcSG9NM31LQEnel
	 BUrxzn7rQMXf6HJAobPKlGwTbi1UcndxDpWiHyJ5YinGj+CC/6Jo5VID/htnIWezDY3Pc
	 Kom4uR+LhwgBWTcgv7gJV6mWsIvBnGXdqWZE1ElxT2WrsMjUzdR+WLOuq80tyQrUBMHkd
	 r4+/o5t+eKrzxRyb0y8Oz5wJXrTqh78kXL+usMSOw+qK36AjrTXB/oo59whgUScncRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RLuBkxCjGnVY3h+Jb9e00/IzotqN6iPUgEpkEhufHUs=;
	b=mxshABimYfYMcSl445P3HzdcvKF9XeO+kwGPAzrGcA5BMhCHHJERx2IX8TBRS8NL7bMN
	 pKUQRs9fKYCRbVXsMU/oAqBZxJS/AG/lf1sPIoxBXUeXG/DCJM8V4nZE7ekjVFgTR7Y9H
	 4pLA92tKVPeBqMXrvvms11sv9+h5VJ7ssbESx0UqxKioOGDbMhfHsLH3OXbGUhO4WXTH4
	 EiEFKiUkYzgwLdMUVpaLA8LfCGub9p8iQFShGSWBvArJNubzxdQKV3dyZaVGs2h6oUGfY
	 RgTZSOXx6qOXmodbWU889bOFcGd/w3YT+vJFyH6O9WZvhnqKP68ZXO59Ga1Hlpa+agQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBA+63IC;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC0E606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBA+63IC
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso8119132a12.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583851; x=1799188651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLuBkxCjGnVY3h+Jb9e00/IzotqN6iPUgEpkEhufHUs=;
        b=EBA+63IC2C09VkWwOBbPYjY/qTj7rW8QBWm7NtO8QIdsUH7sxxH9VY+VX6ILFQ1vCv
         bRH1u8UHYmEw1ZkNcoLtVDtDfFFn2jwysohZNOGSkrg4xDVhnZu9oPLoSLrRHHPTM1lB
         qLGPUt3X/e/iqwAiPQlMwKSZ55AuZh87W664+oxZ0j3c+ypyZIyYCpzpZytXmwHV/LiE
         AYWWIvf3iLdizb9VI4QPBKgjhnsGQFNHzU8PXaEUFQsl2RW+jqaj0TFFEJrJBcTe1gs9
         kCHMieo6KXSfsTRSemfDXtwka2bMSv1uaPPrIHrRp3DaBUa07JhUGPyXlfI6zYigz06k
         1twg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583851; x=1799188651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLuBkxCjGnVY3h+Jb9e00/IzotqN6iPUgEpkEhufHUs=;
        b=ZAcPT9AV0XeRMVaahWtYoQsBPWzfP7LiDVixpsclFdOF3njMytrM0PyGOeYti8K3Nn
         SlqlJhUAbpfzqnZi7WdiOsrlGbNsdtAEUyubzkDEgFvhQO6D4XZnYJqidR5SUpC+M7kp
         P70zEcJu6oLdqmIxr0lIBzBwVAtrnmFpB7wCrLXb0KcFKCoi4O6f08RMiZ1D3rT3u/sY
         5Y+iE8oXoAl/PksjeO8C0qjemEzJk8FCBr4Z3wltvXtEIuyNipDaGJtdTeJ8KAZnAgHU
         D2OH/h1Lc+ZDY12lUoyu573B7okIkVNu5qJoAlB+zbmHDBDUD28Uha/s1jcLsrgXvwck
         /R5w==
X-Forwarded-Encrypted: i=1; AL+hErHkQGPgU6JljeEwYpkPtoJ8ppvnxq55fcQZ2RIGQETS4kxrfTRzrVwCf2oXXHJoyVTIQs7d9ws=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7NXxF/pGhyPK2OJPGQsNd96SlcC08ShsfXFiZSUKZNAIxERnY
	Psof8/wcUqSR86zOCJjljPoqXL7jVT3CUdSk8VgtNAQEG+sCvpeeR0jE
X-Gm-Gg: AZFdTZc5OEgvkNMh08pxpme4r2h59KYYiEwEAtz/NpZ+rh40lYHEQeA9qbxylkllvcb
	fqgh3oSNXitGf0vnlT4VwRwFP6jk0I1UFVtv46wG4FAteKj/jDEZAozbOUJxs54DUn7sDdcRYFj
	pfGw2mH/xTYQf832pG3vBATys6N2Ck0/VHzj4lBCP1FvCEpssICaYEncm98R4Z7/5SnTRYADZjl
	DHjwJkVOPf5tpBQN7pnpmbV96KbdOLpgmVfWAaycPVBkhfC4TL1ZR5pMF0FZODi3zH4ZLsCTgna
	K/knKi7OGAqTVO8L6Ocmm3bkamm9hsdyevVMkf03D71CO++Rr5TUDHZOtwPHdnNHV7vd7oAu5QG
	YWWLrb/SiZJ7kjXrjGetIe3wRZk67vnGCjwgAf7sYtIsnor1GQcbocr4hdF5SHMAzMnXaUGhIYJ
	bWp8bffXKRresJjlMNKt3OkRHnujY6bNSmW1Hc5i1MkjudvohwscOxFzCz0ATLOcQRNOnoqtWfV
	OyqYZt4kvB9HH02uUpJaPG2cumu9R+2A9MZK4ZQGBQP0MypwkhVZNMEAUas6pLVg1IdccPDHIsV
	VnrQ2hmp99jG4zJtZP4ITZF8gU4DPJslVw9MFVCBbM/aCys0zO/SkBFWvDlJ0LXF0dhrMJLblyC
	UVu89BmeguLeKjub+Y4IEfQ4XymAhvaV1BtL/vCfkpOa7gT0NycJJMoICym1cMDdqz9JqDTkwCp
	3+1tPnNQn3LCaNeQjLlK5IalywIuOHdb4MxHI+xUSP
X-Received: by 2002:a05:6402:916:b0:6d4:a781:15a4 with SMTP id 4fb4d7f45d1cf-6d4a7812077mr10654805a12.22.1798583850608;
        Tue, 29 Dec 2026 14:37:30 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm7205112a12.12.2026.12.29.14.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:29 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	linux@armlinux.org.uk,
	puranjay@kernel.org,
	illusionist.neo@gmail.com
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	linux-arm-kernel@lists.infradead.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf] bpf, arm32: Do not increment tailcall count when prog is NULL
Date: Wed, 30 Dec 2026 01:37:25 +0300
Message-Id: <20261229223725.1655672-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The JIT stores the incremented tail_call_cnt before it checks the prog
array slot for NULL, so a tail call to an empty slot uses up one of the
MAX_TAIL_CALL_CNT tail calls although nothing was called. The interpreter
stopped doing that in commit 3733f4be2870 ("bpf: Do not increment
tailcall count when prog is NULL").

As a result, a program that does 33 tail calls to an empty slot and then
one to a populated slot reaches the target in the interpreter, but falls
through on the JIT. The limit is reached too early, never too late.

Move the increment and the store after the NULL check. The counter now
stays live in TMP_REG_1 across the prog lookup, so do the lookup in
TMP_REG_2. That holds at most copies of the array pointer and the index,
which are not used after the prog pointer is loaded. The number of
emitted instructions does not change.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-arm
(cortex-a15) with BPF_JIT=y and BPF_JIT_ALWAYS_ON=n, over three boots each.
With 33, 34 and 40 tail calls to an empty slot before the valid one, the
JIT differed from the interpreter before and matches it after. The limit of
33 successful tail calls is unchanged. The path for CPUs older than ARMv5TE
was not tested.

Fixes: 39c13c204bb1 ("arm: eBPF JIT compiler")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/arm/net/bpf_jit_32.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index c0d81ff2224f..fe256f3578f5 100644
--- a/arch/arm/net/bpf_jit_32.c
+++ b/arch/arm/net/bpf_jit_32.c
@@ -1414,7 +1414,6 @@ static int emit_bpf_tail_call(struct jit_ctx *ctx)
 	/*
 	 * if (tail_call_cnt >= MAX_TAIL_CALL_CNT)
 	 *	goto out;
-	 * tail_call_cnt++;
 	 */
 	lo = (u32)MAX_TAIL_CALL_CNT;
 	hi = (u32)((u64)MAX_TAIL_CALL_CNT >> 32);
@@ -1422,9 +1421,6 @@ static int emit_bpf_tail_call(struct jit_ctx *ctx)
 	emit(ARM_CMP_I(tc[0], hi), ctx);
 	_emit(ARM_COND_EQ, ARM_CMP_I(tc[1], lo), ctx);
 	_emit(ARM_COND_CS, ARM_B(jmp_offset), ctx);
-	emit(ARM_ADDS_I(tc[1], tc[1], 1), ctx);
-	emit(ARM_ADC_I(tc[0], tc[0], 0), ctx);
-	arm_bpf_put_reg64(tcc, tmp, ctx);
 
 	/* prog = array->ptrs[index]
 	 * if (prog == NULL)
@@ -1432,18 +1428,23 @@ static int emit_bpf_tail_call(struct jit_ctx *ctx)
 	 */
 	BUILD_BUG_ON(imm8m(offsetof(struct bpf_array, ptrs)) < 0);
 	off = imm8m(offsetof(struct bpf_array, ptrs));
-	emit(ARM_ADD_I(tmp[1], r_array, off), ctx);
-	emit(ARM_LDR_R_SI(tmp[1], tmp[1], r_index, SRTYPE_ASL, 2), ctx);
-	emit(ARM_CMP_I(tmp[1], 0), ctx);
+	emit(ARM_ADD_I(tmp2[0], r_array, off), ctx);
+	emit(ARM_LDR_R_SI(tmp2[1], tmp2[0], r_index, SRTYPE_ASL, 2), ctx);
+	emit(ARM_CMP_I(tmp2[1], 0), ctx);
 	_emit(ARM_COND_EQ, ARM_B(jmp_offset), ctx);
 
+	/* tail_call_cnt++, only once the tail call is known to succeed */
+	emit(ARM_ADDS_I(tc[1], tc[1], 1), ctx);
+	emit(ARM_ADC_I(tc[0], tc[0], 0), ctx);
+	arm_bpf_put_reg64(tcc, tc, ctx);
+
 	/* goto *(prog->bpf_func + prologue_size); */
 	BUILD_BUG_ON(offsetof(struct bpf_prog, bpf_func) >
 		     ARM_INST_LDST__IMM12);
 	off = offsetof(struct bpf_prog, bpf_func);
-	emit(ARM_LDR_I(tmp[1], tmp[1], off), ctx);
-	emit(ARM_ADD_I(tmp[1], tmp[1], ctx->prologue_bytes), ctx);
-	emit_bx_r(tmp[1], ctx);
+	emit(ARM_LDR_I(tmp2[1], tmp2[1], off), ctx);
+	emit(ARM_ADD_I(tmp2[1], tmp2[1], ctx->prologue_bytes), ctx);
+	emit_bx_r(tmp2[1], ctx);
 
 	/* out: */
 	if (out_offset == -1)
-- 
2.34.1

