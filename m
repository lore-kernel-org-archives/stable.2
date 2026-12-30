Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588994;
	b=yhWKf6nbS1HWEWVoK1QoKQUVxghSFk08bChXUzHtfEelHIHuwbS84oEDChm2Zdv2RWSY
	 JEM2hfujc85T93jjy6qLwVuXWTTXO5bhFpKSNOh+cPQYJIJukTOPTM2VuGsbSXik9c7dq
	 DWYo519pB/I1EuN2hf45nLuWvcc+sSMetBRAZxirPajLUEmABVf1dzQ1mxQUEMmOtuJBh
	 0kKbgvmANL/hGaCrRBmG1owupUCoR0coykwbLUauQNxAZeWFLnrigXmJLDowvuFYZsmVY
	 KIbpG/K1PmqJaj+QN5/TXCXqG91PcRGxKaCNI22eiqt0Uwu2ExMIXrCH8WxQWPDeE/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pA7zIpBHipM9kmCM7IJWU0mWEVfJvVAJN66/VB1puEM=;
	b=ZM7GGtzCQfUZGp/fiqVul7ptlKCbNGPqnZzNdFBCbpveIbXnGlmSylAjgZeOUreUZeiz
	 96evc3IUDqM7qG+n0dLFdhf8jn9ucypIJGlseOGmDwtReYhP2ClI+iogb+VXXz/6D8iky
	 vkmN9xrwDHDdihX4t3+lXvuxKj2re7g+vB0fzE0zJlAmkvzh4RZpeoTswETVuw88OWJlr
	 s9yU0TOQUg/CMrU1pKhjRiFvIPNu0VZlRyAMGXo3ZEzppu29/8fYx0aQ5wgde+NpAsFHT
	 Z5yQtSs9ew3QKgkwb5H52L6ZtiWq4m0eyXWbLKxBC0vyLUuxvnbCCNliGoZlb+DNtAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=od+ZXKUi;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F23606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 00:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F23606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=od+ZXKUi
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56ac34384bso953723366b.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 16:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798588993; x=1799193793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pA7zIpBHipM9kmCM7IJWU0mWEVfJvVAJN66/VB1puEM=;
        b=od+ZXKUi6l0OtTGcc47IX2PC/7VYv+Dc9PQ3ievKjMkT5YzBrCBado06p+uR9XT1gd
         1OAemkTPpDEOMJHVIKfpe2jgkgZFt1p/1S3mf4jHVT4lZqNJfquThdbSHQljXPbosYeJ
         VtYi0Ykex3orGqGMkPXdG43X9b6kcrQjI0NR8CPWlyDTI8SovEJMQEPp/K9O9KdeVAGL
         +8jJaou1F/7p3RvRDrhsXnolwTSy+Bf7y0XdhfIth/T9EreMckyCYrie9kU0uUnyUxmO
         zKq+BEev4W0z9smLSA8KO6ojEuS5qQ31k7lfj/ACtL6DRo/Ir/S+jBLeaTYf9wPbcuyB
         KRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798588993; x=1799193793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pA7zIpBHipM9kmCM7IJWU0mWEVfJvVAJN66/VB1puEM=;
        b=Ccn7GQud7HqxNJUObY8FVSwV9dYYl9qAtj+UiLjhwY/AG6l0zVjFCxZwjmxLiWFoHa
         sfg15bJLtLgpIvneORmA6KH+bi+RxFS92hRYonpfHNSc8wL/I/amByBdWz6mdj5y9jPX
         Lf/F5UYQwHU0TfknGwXBc6TrvoB/ewN0AA2xR0Y1dGdtWsQtEDi86UWpbaFV2LUggbli
         TpXwy4XOVTMyaNlzuteZqJpMxGZuvUHCvKMcsqNLhDQsZ/cEybMLbpl9VMwejXuTIyS1
         u6hlaIFCAqwz+T2SzaHhGBuXorG4vlFRhne+mOUeKpDZlGhBfNMfDQ3fFXZ/bgQEh1D3
         qyHQ==
X-Forwarded-Encrypted: i=1; AL+hErHC1u7eUf8iOKtfkQW9JTROlsHdmyTpdAzbKVcXKoyOqy7EsiTCaXHM6NKG0JFyocXzc5PQWJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGofEblgPOgZf376GNiMzT1LcFL6vESO9vieiZ8isyRZ8zL0Bg2
	+cKJseP/kuDYeIczkMpRmPdfmfR5v8FQ7y6ny08WaUsYbljQlWytXj8W
X-Gm-Gg: AZFdTZfQPJMOfoVQyfbIOj48xFfbsiVkEIZp3oDDzGOpOK4+YFIGTdC0H4A6lg3EO6i
	214/3tiBZ0dWPxpvjueei020hci2ebF9AFK4OlDBE0hhE1MxTDHyXGFdNkkOK71oDSmtcqaBFAU
	WM19dkFcu8CACRKbmSYOyrvi/gHnRql/SqTejJYy+vf0TcPhb76N5t+5yhuk4LF4oAUuITS6IdJ
	7WgI1IDK9wgMOxxFjKkzs+NRT4OTPyFSy6Qa/zAGZUv2r3jGpYUP9rA+sqgtwgG91nnA9Y8dGvy
	oSGXHb7pu77dkgVGRjR/0lvW0gxfE+w4TM/lmrtMbCVIPTW/A2ITR1xl9tEHUzcRcs+cJi/df1U
	TbUmHyeImSQLVKgatcR9Z2HXCQYm5SZ+nSFw1y1h4fQhpi96UXVvCREfjYgoCgbNm3B7V9Z+zjI
	w0vnq1lEXgLl2snwu+nPKzQsThtKoo4pOqxiCe0H2KA6rNqis2nwcRgN2m/bBzPrDoO59fd+QdB
	LnSfvkqDvdptFSz6OBeJGWLzwNv/WQ+KoNtUorf6lAoWhr+iDjLIqa6dWZFeHydAH7NG4imjhG1
	vvsajpfTtHfyPFfObiA8wudhE6/9Tkh6fRzzNbnXkTxK1gv9JESdkgwA6mZ8vS7wsads6UEv2Ck
	1QCvzwIHkHHxs9K0HMGYtcPrqyiCewZOWo/Q0AAnqVZkIULKulxS9HPTLwjdiaWm1HH2gEcjyyi
	RWty6WOsuC+ns+WSCSYBPV8mEoUe8CwnJf0tThkXv9t5CPlYeMpdaASbDCTM7SPQ==
X-Received: by 2002:a17:907:3f9f:b0:c55:7123:77e3 with SMTP id a640c23a62f3a-c59ea80eb8amr1580593166b.22.1798588992482;
        Tue, 29 Dec 2026 16:03:12 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59db6310e9sm753721366b.70.2026.12.29.16.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:03:12 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Wang YanQing <udknight@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] bpf, x86_32: Do not increment tailcall count when prog is NULL
Date: Wed, 30 Dec 2026 03:03:01 +0300
Message-Id: <20261230000301.1772995-1-utkuerol71@gmail.com>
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

Move the increment and the store after the NULL check. The prog lookup
only uses EAX and EDX, so the counter stays live in ECX and EBX. The
emitted instructions are the same, only their order changes. Correct the
register names in the comments of the moved code.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-i386
with BPF_JIT=y and BPF_JIT_ALWAYS_ON=n, over three boots each. With 33, 34
and 40 tail calls to an empty slot before the valid one, the JIT differed
from the interpreter before and matches it after. The limit of 33
successful tail calls is unchanged.

Fixes: 03f5781be2c7 ("bpf, x86_32: add eBPF JIT compiler for ia32")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/x86/net/bpf_jit_comp32.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp32.c b/arch/x86/net/bpf_jit_comp32.c
index 852baf2..0bccc97 100644
--- a/arch/x86/net/bpf_jit_comp32.c
+++ b/arch/x86/net/bpf_jit_comp32.c
@@ -1323,7 +1323,7 @@ static void emit_bpf_tail_call(u8 **pprog, u8 *ip)
 	EMIT2(IA32_JBE, jmp_label(jmp_label1, 2));
 
 	/*
-	 * if (tail_call_cnt++ >= MAX_TAIL_CALL_CNT)
+	 * if (tail_call_cnt >= MAX_TAIL_CALL_CNT)
 	 *     goto out;
 	 */
 	lo = (u32)MAX_TAIL_CALL_CNT;
@@ -1340,16 +1340,6 @@ static void emit_bpf_tail_call(u8 **pprog, u8 *ip)
 	/* jae out */
 	EMIT2(IA32_JAE, jmp_label(jmp_label1, 2));
 
-	/* add eax,0x1 */
-	EMIT3(0x83, add_1reg(0xC0, IA32_ECX), 0x01);
-	/* adc ebx,0x0 */
-	EMIT3(0x83, add_1reg(0xD0, IA32_EBX), 0x00);
-
-	/* mov dword ptr [ebp+off],eax */
-	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_ECX), STACK_VAR(tcc[0]));
-	/* mov dword ptr [ebp+off],edx */
-	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_EBX), STACK_VAR(tcc[1]));
-
 	/* prog = array->ptrs[index]; */
 	/* mov edx, [eax + edx * 4 + offsetof(...)] */
 	EMIT3_off32(0x8B, 0x94, 0x90, offsetof(struct bpf_array, ptrs));
@@ -1363,6 +1353,17 @@ static void emit_bpf_tail_call(u8 **pprog, u8 *ip)
 	/* je out */
 	EMIT2(IA32_JE, jmp_label(jmp_label1, 2));
 
+	/* tail_call_cnt++, only once the tail call is known to succeed */
+	/* add ecx,0x1 */
+	EMIT3(0x83, add_1reg(0xC0, IA32_ECX), 0x01);
+	/* adc ebx,0x0 */
+	EMIT3(0x83, add_1reg(0xD0, IA32_EBX), 0x00);
+
+	/* mov dword ptr [ebp+off],ecx */
+	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_ECX), STACK_VAR(tcc[0]));
+	/* mov dword ptr [ebp+off],ebx */
+	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_EBX), STACK_VAR(tcc[1]));
+
 	/* goto *(prog->bpf_func + prologue_size); */
 	/* mov edx, dword ptr [edx + 32] */
 	EMIT3(0x8B, add_2reg(0x40, IA32_EDX, IA32_EDX),
-- 
2.34.1
