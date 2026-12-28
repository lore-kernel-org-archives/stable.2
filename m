Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459279;
	b=Or+5brx4jX+xbC8v9Wiz0wv4VLToWmwGby9/QXeDPPz2adiBljnuod85FIlnepuvqQp3
	 v3qRb3yG+qoONAvqlKcGGoXSpkwuoOx6FLANjNSUyIK60iqqZVLD36kg5CaeXmJPCv0rP
	 s44xdMf+X2ldXjbYXg1HDXuKW1uws9R0tnm6qm/gUo7PLFQ2LHeDFxb5F/ztV8FJo3rAe
	 s2WCoSiDCWw33t5t65GZhZusea6kdInTJMcNLF9AmeCKz7WmDH9xNHS0WyRny9o5JKviX
	 K5dkq9sDP//b0bDOVciOVDAfscRhIqaHJC9ovhn/g/Dq+E8BorDPU2b9ayCw7enkrdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a7nZi3/fj7+/9qOVsAG40/m47mP6fgI/qqqUsVwmQvs=;
	b=Ax5sOFkmbCEvsrxZtuk7gPotbITyBE6fhicCqtWIur9rn8vLfv4bqZIzVVOvNdtaiCHJ
	 dIPgDfkDz0KV+JuK1HwTKe+W7kLw1Gph7YWUR2EopYdMZuvAp+HdO1gbdCoNVm9soS+Gv
	 hA78Da8lt8r+pF+6VGTk6sGI14Z5iUIliPBq9yBgQHX4kaVk6IdS9rp0rm3le9JlKI6Jo
	 9NckfrblTejX3sBnSmnhRynfM0ykX4oAvI4T716aAbQne1IMV2PA20zwLHbV7pl6Fj1Pg
	 gY6tvL0T12ps6t1XqBukb0TkWW52miAOMmv+FsCHrPdCJ2Vgn1V30Kqte64Mbhfeq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3fevgOq;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1EC606A68A
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E1EC606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3fevgOq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso51062735e9.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459277; x=1799064077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7nZi3/fj7+/9qOVsAG40/m47mP6fgI/qqqUsVwmQvs=;
        b=b3fevgOqOlFz74bQ2dMwc9bdO0eRk57FodcZ4+lFntXNJv9NVtoPviLS6Hz/mE5IAJ
         jQfl4XqSxWi0Ab5SyZH/RK0NEFPkGShkSMBXL7JRHz65Hw96Rbn0gdh+kySwAcmWasfO
         oUiGLgU1uqxnCoJEss3ZxUIV12RdwxUJmBBn78jeHSSp/3+13jtBQCu4e+v8IIfkF2Li
         pPnHVqKLzyRlSCKVDCwiPdOMohUB2FWeCO3erjmR1lEqDCzCvmkTbhcgEjLm8aawJ8Hb
         xH642JkjZV+y4j6hzfrYiJlIYgrgoY06Kn22josn/BKw4aeBfc2CK7yu+qN5dKwzWnS3
         1VTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459277; x=1799064077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a7nZi3/fj7+/9qOVsAG40/m47mP6fgI/qqqUsVwmQvs=;
        b=lzC7IClvKxSkXYhqT6VddbN8TvZ+0P7LH/ZioEjTGbUkVmg2hjqT1++I/wnIIRXQvg
         n82TfBKbzw9+4tvIhhgBQcjvEbD2QbjL79p31tJwMlQRF7vHg7g1gj/pS9ty2HJD+P1n
         u5HrQ5HzIDE5N9lhmacpPiT1CzHxJcsHwZxMGACLdkXLxE+zlw4eVrPNDEjH1hFOQ/uG
         wHgpOx3NjAUJW0ekRldIDma0DHt2rJN3cqKEAOgj3ly1LXo0jScSI0V8CLh9n1qindih
         Ke0tP34o/xf3q3MUlrIuQ0QDb+Lxp2WnqpRN58bLVQof2GH8342mHZv1xSjGrZ20hfjR
         AOYg==
X-Forwarded-Encrypted: i=1; AL+hErGNJrDyzwpomb5QWYf22xshB8kUZ/uQMTitHJFRGR7SdVl46dfs1FIzL2/1waigBQWH53o/qE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrM0eLtpUDADH3zhZ12Sa2mwB2Y1vUf/8GNw83cuNV1F+y/OTo
	3g4BFsinc0xl1a9nSz1ukh0KSAaX8cxvv8dCfa5BC5s2vFtGR0ku6DzG
X-Gm-Gg: AZFdTZcBIHmWUm2AT0KP/G2SAtk4R+sNdHLLvpXpaP9upTUF7HEz4OH+QpA5XtmC0+Z
	hmxODDUDTHMuQ3TMyxpNe5jZQE1ACmdfB+p0s5ubpugnhaWupxRM/jhVOpvlDzpW/Phak1qGjzk
	bDa7e1TdZLiGbJfTAnAKPM6epQJsWnGEW70RLHs07RQHpnp5uD4jv++NQf77v+rYoKqSTIKnXTV
	V5CYV+WnLLNKRtZ7xud+eTjhCzTh4CB78+Defj4U4OEF7N9qPoA1K3RiaMlwzezVXZ9RO6ateBP
	ggHKaeMGgoV205wR/mo6Kv4lmXNoVFx+raeq2oq++4hg+fM/5pAUO7J5vwUIbv4/CjnPONXHvYh
	6p7PUYoscNVVNmtnlA48i4Xr2JdS1i752Q/jUcUM9imBQeYpxbl6oCMWFVXX3pIZri2Tbxpz7S6
	BW1bY2dbj8WuHEEr+DtvRA8f5zUyEEGjElUGEhGOB4o1BhfUzfC9stx6hFsV8ak0NYVlJiHtyGf
	O/jjKch+a+I8vJjBU1In5Iteach1MmdiX7tvwuECtoswyhSA0VKXUheKVSLwemaKvIiKePURWnh
	vhqnEgF2qF2tXIxX0yQ9Airw7WgF1H/4fufS0ow2MgDY8uKMuTZc12hu0TYlfPiD4R9b8t5eKF/
	z0rQAisdhL+Xap5zRv44yyL1ggIHA9GSUXUDsNtWzhp0boUfGTwz+sQiFIedAZwOwF63Qdy9hgX
	8wLpIlHiYwxuVgst6CyJvgAEBWOQRJI66adPe5xUlvQ7pCR5dHe/HHEerLodSro/nK13xV+qg0t
	RyZ5+RlBW2olz1SbG1SM/XP
X-Received: by 2002:a05:600c:3485:b0:4bd:c354:3886 with SMTP id 5b1f17b1804b1-4bdcf8e79fcmr294531095e9.34.1798459276949;
        Mon, 28 Dec 2026 04:01:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lukas Stockner <lukas@lukasstockner.de>,
	linuxppc-dev@lists.ozlabs.org,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/4] powerpc32/bpf: Add exception table entries for BPF_PROBE_MEMSX loads
Date: Mon, 28 Dec 2026 13:01:10 +0100
Message-ID: <20261228120110.57898-5-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
References: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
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

BPF_PROBE_MEMSX is a BPF_PROBE_MEM load that extends the sign. When its
address is not mapped, the program should get 0 and continue. But the JIT
adds an exception table entry only for BPF_PROBE_MEM, so the kernel
crashes.

Add the entry for both.

Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index df11a67027fc..a29162d1e5ad 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1115,7 +1115,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 					EMIT(PPC_RAW_LI(dst_reg_h, 0));
 			}
 
-			if (BPF_MODE(code) == BPF_PROBE_MEM) {
+			if (BPF_MODE(code) == BPF_PROBE_MEM || BPF_MODE(code) == BPF_PROBE_MEMSX) {
 				int insn_idx = ctx->idx - 1;
 				int jmp_off = 4;
 
@@ -1129,8 +1129,16 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				 * emitted for BPF_B/H/W case. So, set ex->insn to the
 				 * instruction that could fault and skip over both
 				 * instructions.
+				 *
+				 * BPF_PROBE_MEMSX always needs a second instruction for
+				 * the higher 32-bit and BPF_B a third one.
 				 */
-				if (size == BPF_DW || !fp->aux->verifier_zext) {
+				if (size == BPF_DW || BPF_MODE(code) == BPF_PROBE_MEMSX ||
+				    !fp->aux->verifier_zext) {
+					insn_idx -= 1;
+					jmp_off += 4;
+				}
+				if (size == BPF_B && BPF_MODE(code) == BPF_PROBE_MEMSX) {
 					insn_idx -= 1;
 					jmp_off += 4;
 				}
-- 
2.54.0 (Apple Git-157)

