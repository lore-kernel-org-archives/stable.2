Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499536;
	b=vmdV1AUK3LsesgavyM/ozNflsVeXRu4E7ZaqV2dK26XEznG3lviiE6NxGfWB8x9Kvok2
	 vTkcxSQHG4u1NgOnmJqOhyEI5gnorGJWeS36Ldo+QTpND1K9uoptSq62bYcGgXQiofzhO
	 RY+tRfdHcJxImU5uO4utHV3FnHm8mkHZDXkVE5asqHh3qk2cIcix8hSPAb0kVAW/tIC+4
	 B3LWrkE8J2IYgPIwq1qtvrMCFMLzrq6S8v8hm1t4lAOniH+Q6eJ6tKA5GRXPTqDynNcgW
	 9u7Oz+JFyGL7q7xtpQ7hZfAApAEajrjwfXhtIdZaPhW+gzfo8t1DydY9+zNNnrCDfNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
	b=VFQPBILmXwbX0RNZPlp7ZeCul/fib/SEEFe1i/unXEbeXIZEeFg/+WSnuPNYxLOYhjUo
	 gzXRFXWm0bXhFvDYqHskISXfu9Tj7vnmVoIvCnNKV2zWTHHhJg4lIfwcgxPhjf8X0jsvL
	 jRgHENbAythI47RIWeaZb1WSaBXESK5KKhOtS0Ps4IdAPB5SWN7ozDlLUzZELy0gV6qNv
	 5GIHCpkDoBYDarUjkn9sNA4Usqt293biJ8yBEv18QMJYg9/kmGnwxNCnpnCWAlepdEkYh
	 ZiE/RsWLfePZzznmhUmXdiQeIso8vgBXf5fPQ5IEI8Okl/dLgrUzUy3t8wkkBVzoNeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtfeaSnA;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68263606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68263606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtfeaSnA
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c599178442fso843141966b.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 15:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499535; x=1799104335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=MtfeaSnAagBFQlwdnpTw6Pgs2z413nindVhhKYy8VbtakoCJgZezUeSM9brfOaCvxA
         IC8CXRuFbA/0j0/3DMEkSHQh3LnSjjIy6Dqfd/CjFhlcogtq5HNPfjRchFt23bMl1C4j
         ZZq5b4HgDoUKfs4Pm3ll0R66Wi1JTZni9bX4zqarOKgba7epXzYE92g/iln21Sjlf6+7
         06cO1haRyikLi27TYlRaIIT33M0b9BkHodGuSgCdGpDjvqR4Vo6UC7gwIrW2lsSvnnvx
         26pfW7OkVvmT4DVkIKWrjYHRosyBnSqzdHG+R/xAipGbhU8YEE0ZdQ7NI3NP1wtJJMXh
         6MfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499535; x=1799104335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=vc2LXjzb/9vBzBAVpP/UJV4sb2V1Uw26AMIic8AIt/8ypi2ABptybMt9gYnIz1spbJ
         8Qr3ZKV70Z/w+GUO12W6M9d+GXs6tUhI4WUuC59isJ0efja2gx2P9As5ri536G5jCKyp
         S78+RIdrDQqKuq0foFaZfavb+1+lgynGrgfNm6KLDaoatqX3Ao9zxjH7DfYOd7+ZPMVW
         vsOeNBQiWQUrYeRnx7z1yOVXkSGPMxt3nLWP5kYtZoM7dxJCT75bCVIMZTc2tKvV/ANz
         XDMC+2nM5TBb4VMoCoGMSCbHpaJ3yHEBizi5+kXwDN7tzF56w6KuK812GnGxUOWJPXlX
         xCzw==
X-Forwarded-Encrypted: i=1; AL+hErGXQ2LJhxEmBWUB6uItLZuNYtaGf5uXk5so4tjV32OPMu4WyWc/vxEh5RRyzQj1HdNj6AOVgDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Tavu1d1R0PMnDDiZMbXMb3FUoUfiuAPT15rthULhRQEkvS/B
	ortU4QHEafSbIm9yEkVZgM+R4ZewdyA0yFHQamVNrD5YFVklupEeBYnf
X-Gm-Gg: AZFdTZcIywzJxgSlfPLCHemVFkmUu6sHbWzTIf0FiKGc9DmZr4qbPwb5yag6QivgXfk
	vVDff7/BOrmrQ+bDnA/BHrwkWIidk8PwSUmTG+Tr8dwLqUiZFCE+bdhyQcfpt5Y3gxVY+zTZNo9
	XiPNVY1Vmi5wHiUkg9fKl93IKZn3yU+eAE32hhPgdq5hVCZBe/YjwSgI9mJXB6lcYseZS/W16DQ
	3SpebTCiVlymv0yYLFtFDMuKH5UATu+py2qjhNDniPa4b0WNVFaB2mfDEhCzEkOpLDCgYntnqZ1
	K3AVm38CiMFVp30zMxveTyJQRoJQ5fa+yPqbf2jWiri/tL+3zDGP6aMuMZqA7h4NcgwonpSi00N
	I7qdqMJhRzi7vztFzYaNtAfSlol5UfBut6iK4LHJQe+yXIN2FJv6HS5mynAe6uONIDXWF4WTcLo
	ckcmmL5t99Bxh7jkrSZHwuXA5JqjjKunf8zbel/d2bHr7XL1+8SK2OiyU2c/j+NRAsoQ6xd7lN3
	oLnrP8TppwbsgZyd/PwpTcKxgbH0teTKTE5u2cjJgHdf9r3TLwNigyIwU0NIXpeCQsuwg+7bju6
	zd2m5Dwi2ldvWmbvZofnl9MF3le1RFq8Psb4k+EL/boK0kaTX98hHHpof8M3O+Aan7b9WxqcbzA
	qzTNK6MqoKwPybzMpHLSi/uA/ePyBKODbwiSVc3jzKlhW40fWKnLcJPjmunoi5ppjmGjQviUggP
	vBgRBWHld8VkfC9oM/W27h6XkoXnRzOxsx2aqWQMuxMDVdmMjA7YPvTQhswcxQqw==
X-Received: by 2002:a17:907:8690:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c59ea818b89mr1357010966b.18.1798499534655;
        Mon, 28 Dec 2026 15:12:14 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a41ce89bfsm248350366b.75.2026.12.28.15.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:12:13 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v2 2/2] bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32
Date: Tue, 29 Dec 2026 02:11:50 +0300
Message-Id: <20261228231150.734223-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228231150.734223-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com>
 <20261228231150.734223-1-utkuerol71@gmail.com>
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

RFC 9669 masks the count of a shift by register with 0x1F for 32-bit
operations (Section 4.1), and the interpreter implements that.

The powerpc32 JIT emits a bare slw, srw or sraw for these. They take the
count from the low six bits of the register, so when bit 5 of the count
is set the result is zero (or filled with the sign for sraw) instead of
the value shifted by the count masked with 31. For example, with r1 = 32
and w0 = 1, w0 <<= w1 gives 1 in the interpreter and 0 in the JIT.

Mask the count into r0 before the shift. The source register is
preserved, and r0 is already used as a scratch register by the 64-bit
shifts.

The 64-bit shifts by register are not affected: they are built from word
shifts by count, 32 - count and count + 32, for which the 6-bit count
gives the same result as masking the count with 63.

This was found and fixed with the assistance of an AI coding tool
(Claude Code), as a follow-up to the same problem in the powerpc64 JIT.
Tested under qemu-system-ppc (mac99, G4) with pmac32_defconfig, BPF_JIT=y
and BPF_JIT_ALWAYS_ON=n, comparing the JIT with the interpreter for
LSH/RSH/ARSH by register with 13 counts from 0 to 127 on two values. Over
three boots each, 30 of 78 32-bit cases differed before and none after;
none of the 78 64-bit cases differed before or after.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 86adafddc372..b27e418b3b82 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -666,8 +666,14 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			if (IMM_H(imm))
 				EMIT(PPC_RAW_XORIS(dst_reg, src2_reg, IMM_H(imm)));
 			break;
+		/*
+		 * slw/srw/sraw take a 6-bit count, but the BPF ISA masks the
+		 * count of 32-bit shifts with 31, so mask it first. The 64-bit
+		 * shifts below rely on the 6-bit count and need no masking.
+		 */
 		case BPF_ALU | BPF_LSH | BPF_X: /* (u32) dst <<= (u32) src */
-			EMIT(PPC_RAW_SLW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SLW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_LSH | BPF_X: /* dst <<= src; */
 			bpf_set_seen_register(ctx, tmp_reg);
@@ -704,7 +710,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			break;
 		case BPF_ALU | BPF_RSH | BPF_X: /* (u32) dst >>= (u32) src */
-			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_RSH | BPF_X: /* dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
@@ -742,7 +749,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			break;
 		case BPF_ALU | BPF_ARSH | BPF_X: /* (s32) dst >>= src */
-			EMIT(PPC_RAW_SRAW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRAW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_ARSH | BPF_X: /* (s64) dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
-- 
2.34.1

