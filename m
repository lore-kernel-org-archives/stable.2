Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572797;
	b=FAlxNufQNj/iUInaSQIFAOyVysA2Ds+GK9EoRzfbNMmpq+742XRvrCdBPcOVZzzNVtH7
	 JsmAqEYs1FPO6VrAhvNW3B/SoxkMhvqqWqRPEEbTzzx/ZsU0lrR1e658ZlcLfTv2yV7li
	 eHJa0p3xPyCoL5qRikvyxKh0IGp4KzznPP/gtLp56lAPVjEux6qI4HyTMYlmXOJDtWQHH
	 dfBgs64QDLIZpzAnm9tJxCYNqtBz1TE8hZXRs1lyRrZzwMrLRNxtnnIYcg3shiTzHKlUm
	 /hehsBCIYc/LEhUr7HMnb7jma2g0Xz40+mfQ41sXPXb+BOmstZ/oZFW498j87v0MUBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CBNGvpdR8BftN/gxxVi3drt8w53xBAlPdTrMJOugmPk=;
	b=ZxipmMCSoNWAibWBps09KbGXplvTVNM01hk+RM55WqZ84juKCdBW6D1BgyzAcioCtCrh
	 Pl4o9q+2Ax2HBeR5DnVG2q/852Kbpb2tu8Pyymcw78OH+AjB65ZxHNBTnpB+PkDtvKjjY
	 +eEYJmYgd0dWSKkLAdGNqXnMekYm+xzlFCv1WISVg3+I1ndYtggk9JvHmFVK6OQToXAq0
	 ajNwcafJXsPEsB1J/q4FlduODWvWdENjPeSs6sKJ1OvwA1SbwR1eUkDXiaDORWlcwWLcw
	 n4UmWCtGVS+BWMsQQZmmtjQ26/RHFkK7vU9HgkXIohWf/XK3FYm8rRmUKP2AMM4FTlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jh9hBjTI;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52429606A685
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52429606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jh9hBjTI
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56ac34384bso932708366b.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572796; x=1799177596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBNGvpdR8BftN/gxxVi3drt8w53xBAlPdTrMJOugmPk=;
        b=Jh9hBjTI2a0MQRDpLqJxxAYjZE3sS3DYzsQu6KvDCsTSPO5VGT/vGbTWfUQenAhNFT
         eN03qwa9j49X3QWerM/+xoMpbBCiuSGh0nRlInOOffb0CUtrXNp25Unks5TplNqsq3co
         B1+NafEi1KCj4nK2aTBrKObAb61O8NdtUvtyHj3XfEQKRTRK4lfmRYCP0LdlCQ+CRqH6
         v6bV1LpiTDMyrkihwTeGY6wqnPh2nrOf1Gyw9qQtHZ3y8LLI4hVwd5vV6F78eOynuXw/
         Lj3xzBaTBZ50Ywyq5PVyZTS7VSotWzusg5cXXYvI9dnMyhhnwJUWwt5FmZMPMIYfaUkh
         8/kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572796; x=1799177596;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBNGvpdR8BftN/gxxVi3drt8w53xBAlPdTrMJOugmPk=;
        b=KVDngmN+IdkrDHYy3p9x4fCOH4p+h+2ltl7MaiB30pRlLeT1EltX/PPipOPC6tx+bI
         YbFK9uPgvDg+66dKY3a/VWpPlE95+YQcFAvJfzgJe6obuOvp6A+gorTI2MQzRRvLVC7U
         //Q/RISzon8NTmBBgyhlyqyKWdR+riETMdn64XM8fVYx1LPx3XOmownO6IQQ0tqhr8zM
         VpRyYdx99eI8X1QlfLLLI332757JSbSdY4fxxcU6U2UlBddWxEvOPvbj1EOyUhLrPuGo
         sdYFnxKUn54ecwgr95IOzdgwjOtvnDObwOg1Pk7LlNkyoAHgSSkn71B9VQewgLfHfL34
         rC1Q==
X-Forwarded-Encrypted: i=1; AL+hErHYZBRdtIEdYHnLOY3nKOIGkTRhlUIXvhXpQZuCbAyzi5eUT80W8lMICYwMA7PvNj8RDOLCVeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuugXPLsKgg/W157PD1KqiaqfHMCHr+zrY6LuX+2efJ4gsKpeR
	ospkVtuc4wnDNwdblVe4SCVTs8tOm6yyxenKQWl1Ukfa6Wc48P44/AHQ
X-Gm-Gg: AZFdTZeznbnRROfilLSKaragN7EaKn//EoM1nt5yvZzwtdVOPzUcs+UrmwqmtOz3gxV
	dN9r72GkKJznv8m0Ol4UXUqNpAxB4YMqI5/U+lHiNCXPvctMa4iBcYWvud71ylzfYTT4ZlW+vou
	DEonAOA11qFiIlIuoFRywZpVugxOEOlM1WXZ5JOmSMiiu5zys9HGgya9Lra+67PZCxTZhxJBfvG
	dlSaENowH1+zoBO6yc5IrJT5+CCMVr2YYFanoubfx7dFS4C8mNBHBDDOGKEWZtJ0Z6laNrJj0o2
	AJAma8PRS/x0IwS5/0rLL8AZT82Yk2GHeJpwNShMESVfTz4II/iAnYTMgmb5PYR3qF0R+V2m7/c
	7tO8G+17kjURgw//MM0Sz8TX0WhCbZvA8ejvc/IRipqM11piDhp5Mm/tB/Qv1Ba4xdaMwubreDS
	YqVnoIjwdwP9J+hHKZOV277POKk0kBW2mKTTzN2aacGj3j5fDNr9Y342futOsATYoXDt80kwtsM
	vKgJTSHqzfpESjOer12Ce8IyPYrs95WbHSKblPqXjnTIIsCcKKV7aW7EJE4y3pjNKNdgxFMJimy
	LLEp2FBnSzC4w5qJeQT0hIsUKjHFxM9JmNoVSYGDLq+Xb0VxVO2Cni2YUNhAu+lcJ4FyIA1tP+n
	sTaKCSoE8FH7cvyf/nIlFaKqDZK2WDMLbQHFBUfAzNG5fpsARqjAdzZIpV+ZmLOP6lE6nWz2DUW
	zAiLwVInWfDCXlfdJTxThKyD/FiwP0sVN7jdG54gAW
X-Received: by 2002:a17:907:ea8:b0:c55:a19e:e2b9 with SMTP id a640c23a62f3a-c59ea80cd38mr1489645266b.24.1798572795409;
        Tue, 29 Dec 2026 11:33:15 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbd64sm909261466b.21.2026.12.29.11.33.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:33:15 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	johan.almbladh@anyfinetworks.com,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf] mips, bpf: Do not count a NULL-slot tail call in the MIPS32 JIT
Date: Tue, 29 Dec 2026 22:33:12 +0300
Message-Id: <20261229193312.1130089-1-utkuerol71@gmail.com>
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

emit_tail_call() decrements the tail call counter before it checks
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

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Tested under QEMU (malta, 32-bit MIPS) with BPF_PROG_TEST_RUN,
comparing the JIT against the interpreter:

  M1     1 empty-slot tail call:
         interpreter 0xb1, JIT 0xb1
  M2     33 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, unfixed JIT 0xb2, fixed JIT 0xcc
  M2ctl  32 empty-slot tail calls, then a valid tail call:
         interpreter 0xcc, JIT 0xcc

M2 is the divergence: the interpreter runs the final valid tail call
while the unfixed JIT rejects it, because the JIT consumed the counter
on the 33 empty slots.  M2ctl (32 empty slots) runs the final call on
both, confirming the divergence appears exactly at the
MAX_TAIL_CALL_CNT (33) boundary.

A chain of 40 programs, each tail-calling the next, stops after 33 tail
calls on both the interpreter and the fixed JIT, so the limit itself is
unchanged.

 arch/mips/net/bpf_jit_comp32.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 01f1fec7d9b7..e1153a180922 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -1385,12 +1385,17 @@ static int emit_tail_call(struct jit_context *ctx)
 	emit(ctx, sltu, t1, ind, t1);            /* t1 = ind < t1            */
 	emit(ctx, beqz, t1, get_offset(ctx, 1)); /* PC += off(1) if t1 == 0  */
 						 /* (next insn delay slot)   */
-	/* if (TCC-- <= 0) goto out */
+	/*
+	 * if (TCC <= 0) goto out;
+	 *
+	 * Only check the counter here; it is decremented below once the
+	 * target program is known to be non-NULL, so that a tail call to an
+	 * empty slot does not consume the counter (matching the interpreter).
+	 */
 	emit(ctx, lw, t2, ctx->stack_size, MIPS_R_SP);  /* t2 = *(SP + size) */
 	emit_load_delay(ctx);                     /* Load delay slot         */
 	emit(ctx, blez, t2, get_offset(ctx, 1));  /* PC += off(1) if t2 <= 0 */
-	emit(ctx, addiu, t2, t2, -1);             /* t2-- (delay slot)       */
-	emit(ctx, sw, t2, ctx->stack_size, MIPS_R_SP);  /* *(SP + size) = t2 */
+	emit(ctx, nop);                           /* Delay slot              */
 
 	/* prog = ary->ptrs[ind] */
 	off = offsetof(struct bpf_array, ptrs);
@@ -1405,6 +1410,12 @@ static int emit_tail_call(struct jit_context *ctx)
 	emit(ctx, beqz, t2, get_offset(ctx, 1));  /* PC += off(1) if t2 == 0 */
 	emit(ctx, nop);                           /* Delay slot              */
 
+	/* The tail call will be taken, so consume one from the counter. */
+	emit(ctx, lw, t1, ctx->stack_size, MIPS_R_SP);  /* t1 = *(SP + size) */
+	emit_load_delay(ctx);                     /* Load delay slot         */
+	emit(ctx, addiu, t1, t1, -1);             /* t1--                    */
+	emit(ctx, sw, t1, ctx->stack_size, MIPS_R_SP);  /* *(SP + size) = t1 */
+
 	/* func = prog->bpf_func + 8 (prologue skip offset) */
 	off = offsetof(struct bpf_prog, bpf_func);
 	if (off > 0x7fff)
-- 
2.34.1

