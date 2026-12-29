Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549171;
	b=EtV0v6ak5oDQ1ZIAIBDgOoYzgNXthDuN3U3MWO2radAUCI2/XIhXowsdcNMZgWuYC/Wm
	 2kfobWpjuQTH24AKe/Z1DcCqDrgD0sYeSXJeLl76o5glG6mraBgrg8yzZbhIVDRfV1BA7
	 Gf0em6x/SPPdQQs08ny08b2ZSmqkv+0aUvsrpCdMvdxmB7u6Iu/85HvoPQ5w5V/1ZDiPe
	 /Kc2wXSbV9IazBWVn+hnSlG6BckweUKhrK40sKwgjiotpc1wgwESYqDFXpRAH4v28qRzN
	 Mtdp3Vb3gCXIbohqqku7W9Ko5eGxrYNCuRqhKxTz5cODlQMYkpQhwtgCfHdZ56GVh2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CjctHkoU024FX2pieOCM5I9jO2Obhv7GvJQq0hswOJ4=;
	b=azgp5vHtURkmJkj+pHrCAstVHXTXMZdREmbHylzuv6CdluKaMmjXsq2bJaYvRKyHF8ID
	 Zmvpyig41efUXB38eZ+jO9te8rC2vhh/UUGjwf2qGDgGtY+aDK2x2F1ra6zddVHx7yvJ6
	 VxRlz38Q4ovqXLcCh1om5kq8opN0ndXlyUJwAILRf+t6e7PvtiZeYSB7esBXrSEcupC4S
	 ngE3/64dMozJS0NRW/Ilap7ypN6/TNL94HVE2WIosQI6vrPKcDfekLZhl5fgoVQMZLjQ4
	 E8U4HyaFUxEFo1OY0OfipPGQcWjmkmJftPqtBL7sJs2mBm5h7FxT4xjWCyz+6nt5fJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvfEHUhQ;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF94606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF94606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvfEHUhQ
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c526cd606f0so795283566b.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549169; x=1799153969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CjctHkoU024FX2pieOCM5I9jO2Obhv7GvJQq0hswOJ4=;
        b=JvfEHUhQfP3E2n6+7hhb66J/GMRa0lmdTXZ9I5htmvUtU0L8oGwCaydoUlAggm8yPO
         ae3Z0ugMxn5ifuk8BtvK5sx3CoRKeERaqPpVKgv4+Hc7mnShC7sb1i4ZHBt+1jcgW+qM
         Pu4JtbfaCdHYiHco5U8rU2t2kRBMInX07qEyyMJPV/5LJUY4gPun700Vq2yYuZtNwESz
         8BLd6btKp+ubzMkAS8ZuDo6ng/Igth8Ou1qNiH/8pWBlQfVG7MF+a5SXOSFq4Bokfyxp
         Y3pM75zTuT/Cvw8iESKKGpUC9a504Kvvi7i4rMJqh9MAn60rt9UJAKiU0Dz1jpHj2nA4
         /1MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549169; x=1799153969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CjctHkoU024FX2pieOCM5I9jO2Obhv7GvJQq0hswOJ4=;
        b=bSUvqRskpJ5bhhFjsnLEDYU69rvdqvyYkNzYqeUbl/SA+IN+T+RllEKGWE2OS/1HIi
         FswBpcpA+JzwhCvmIZdLeJq3qGJtQAc/2ahw2rToGLge+VSYiWVgux1FRldnMfSGt9t2
         boVO146OnJ3lyQ/ELBvq39P5FWoEWHPzawcFLYhdsfcjnLJwh0sz9AJsCYWy172YLQ0e
         KMZeszkVY0gyO/XL9wbYfa4rchyJPFVt+MW1ZN7vPvF+0+K2ddysqwf7ptnGlm4huObp
         HewlCmS9YPqG0qa58g90hNIkdsxTyzsqL82QksFf3aAwS5TImzK5OPGTJiE0zukcxLAN
         /VZw==
X-Forwarded-Encrypted: i=1; AL+hErH1aVz8UIoQUGxuqNXX7QJf0WpFcPrip1twwS5UBT5RK0Z1QHe0iEL/nEsdzmhQvWiBHTTSXLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBueEK/IOdo+secVBoghWJV6abtdV6O5nn/E1fNZ//eEGZUA5I
	UehagHoSbe6m+ZY8QUDlmwkx9Ycw076Hj8mk6kJo6Zs4O89xHIg+UV/d
X-Gm-Gg: AZFdTZevA3gDGuB0eRAimbLJ4cc2OPEhB9h21z0y92+dj8rC9YcgfvHMtwlUmVsyf24
	aPVR6i6F/Finp1vGyCqhxnvm9ADTbfZ10pkUxuOnxnYm+TdFwqPkn/0mxh04BxJ4w4Z3dZmQkDf
	jJX9fQom4ACjTqe6wDYMm6nQZU88c2WCMhPuc4OIt6KVxYo0aPB/nfyhZMs3Spxf/deTh7E/FUF
	UiJCoweQ+gLq10CmRJCcLtlR/KMrK1O1WrOefXd0GHFMJDNqw+FnKygdfYB41NH4jMt1dGm71aG
	qNAOLCzugUdqbIiH/Gd61j53q0pBW8gz0SqIux/TVHM8BjLYE/jI/OrM1v1w+0AtwYSYkLtakis
	MYfwzHfeJ9nLT8gNJxRLiQOpznbCi+futrxCvcSD81Ww0FU9JeRLWy30JegEPBo4iAdpGMPPGL+
	t0bvVf70bQGQ6aMT8OrDRaOW6ygxaURocM2+at1RvmtCbF/Xv2ycVLI1jUIoKCO7FpSfgmw7JR2
	tm1rRbCTKwHAz9r42e0CiuJcqGQ430WpSqJAzIZ96cZW7Ta8aTPeUha3TYYf1ojKQYL2HXOa+eH
	iFV5rZxYsD0Th5a6o63iv+F98Ebefxq6sKwRoIaYkIIHumVaCfaqkWLibu6kk4IY42Zf0xM2fwj
	5zE8780JV65miIAx+Xf2qlaDd0+Rdd9QtSwmFH0MLGtObnrgsy84JG4HF3/WkoVPK1dEP9PeaZG
	VjWIbEcWmjntz5JAPIX5dyvvnL/AVQtuOsH7bogsW0qLvnZhioVVAE/1zNdMmoAQ==
X-Received: by 2002:a17:907:3e84:b0:c51:3b09:f7f8 with SMTP id a640c23a62f3a-c59ea808329mr1321846066b.25.1798549168719;
        Tue, 29 Dec 2026 04:59:28 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3312sm881888466b.42.2026.12.29.04.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:59:28 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	netdev@vger.kernel.org,
	linux@armlinux.org.uk,
	puranjay@kernel.org,
	illusionist.neo@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v2] bpf, arm32: Mask the shift count for register shifts
Date: Tue, 29 Dec 2026 15:59:22 +0300
Message-Id: <20261229125922.860042-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229120758.854973-1-utkuerol71@gmail.com>
References: <20261229120758.854973-1-utkuerol71@gmail.com>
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

The ARM shift instructions take the count from Rs[7:0], so a count of 32
shifts everything out and a count of 64 shifts by 64, while BPF requires
the count to be masked with 31 for 32-bit and with 63 for 64-bit
operations. The JIT passes the count through unmasked, so the result
differs from the interpreter.

For example, with the classic socket filter

    ldi #1
    ldx #32
    lsh x
    ret a

the interpreter returns 1 and the JIT returns 0. The filter was attached
as uid 65534, so attaching it needs no privileges. ARSH leaks the sign
bit instead: 0x80000000 arsh 32 gives 0x80000000 in the interpreter and
0xffffffff on the JIT.

The upper half of a 32-bit result is already correct, bpf_jit_needs_zext()
is true and the verifier inserts the zero extension, so this is a wrong
value and not an out-of-bounds access.

Mask the count with 31 in the 32-bit path and with 63 in the 64-bit
helpers. The 64-bit helpers build the shift from two 32-bit shifts with
a split at a count of 32, so an unmasked count of 64 or more would take
the wrong branch; masking with 63 keeps the split correct.

The 32-bit register shifts reach emit_alu_r() through
emit_a32_alu_r64(); the 64-bit shifts have their own helpers. The mask
is applied in these callers rather than in emit_alu_r(), which has no
scratch register and would have to clobber the source, possibly a live
BPF register, to mask it there.

The same bug exists on powerpc64 and powerpc32; fixes for both are on the
list:

https://lore.kernel.org/bpf/20261228182723.664809-1-utkuerol71@gmail.com/
https://lore.kernel.org/bpf/20261229001500.742424-1-utkuerol71@gmail.com/

This was found by differential testing of the JIT against the interpreter
after the same problem was found on powerpc32 and powerpc64, and fixed
with the assistance of an AI coding tool (Claude Code). Tested under
qemu-system-arm with BPF_JIT=y and BPF_JIT_ALWAYS_ON=n, over three boots
each. On a battery of 1152 32-bit ALU programs, 31 differed before and
none after. On 6075 programs with 64-bit shifts by register, 954 differed
before and none after.

Fixes: 39c13c204bb1 ("arm: eBPF JIT compiler")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Changes in v2:
 - Drop the redundant ARM_MOV_R in the three 64-bit shift helpers.
   ARM_AND_I() takes a separate source register, so the move is not
   needed. Noted by the CI review.
 - Correct the commit message: emit_alu_r()'s shift cases are reached
   only for 32-bit shifts; the reason to mask in the callers is the lack
   of a scratch register in emit_alu_r(). Noted by the CI review.
 arch/arm/net/bpf_jit_32.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index 16ae9c435c61..c0d81ff2224f 100644
--- a/arch/arm/net/bpf_jit_32.c
+++ b/arch/arm/net/bpf_jit_32.c
@@ -829,6 +829,13 @@ static inline void emit_a32_alu_r64(const bool is64, const s8 dst[],
 
 		rs = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 
+		/* Rs[7:0] is the shift count, BPF requires count & 31 */
+		if (BPF_OP(op) == BPF_LSH || BPF_OP(op) == BPF_RSH ||
+		    BPF_OP(op) == BPF_ARSH) {
+			emit(ARM_AND_I(tmp2[0], rs, 0x1f), ctx);
+			rs = tmp2[0];
+		}
+
 		/* ALU operation */
 		emit_alu_r(rd[1], rs, true, false, op, ctx);
 		if (!ctx->prog->aux->verifier_zext)
@@ -984,6 +991,10 @@ static inline void emit_a32_lsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	emit(ARM_AND_I(tmp2[1], rt, 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do LSH operation */
 	emit(ARM_SUB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_RSB_I(tmp2[0], rt, 32), ctx);
@@ -1008,6 +1019,10 @@ static inline void emit_a32_arsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	emit(ARM_AND_I(tmp2[1], rt, 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do the ARSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);
@@ -1033,6 +1048,10 @@ static inline void emit_a32_rsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	emit(ARM_AND_I(tmp2[1], rt, 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do RSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.34.1

