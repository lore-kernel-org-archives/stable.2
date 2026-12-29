Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503374;
	b=KbBPyldP2Qw76s9mrxABJC2iPGP/+T9gI28ggX7AR6RogtouVRJnk2mgJxYSZHtBWkcl
	 kFVf6UJwv86Ewl5VrlwyPeCdO48qIOf2p8cpvZfZay7RNRnG/iRU69ek67sDwZ5uHNYVA
	 KMlvb3CzOnBjZF0Xn3txUgHxrgWiyKfgAYRKYZK+lGmAB7D9LKqRnTDyNepzw+1PCWvD5
	 qCV1rnsl11A8qPNwWCL5mJPKgfyTvuDDDnljQWdx3VqTeojb2M668vi8O8IBZot+sF/Z/
	 b1sRZg7zFCspEAS+u+RbatSAdPeycIf7lsYpbTBvIhszCuZFRp14M19YviUt8em/jLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SMp6VV1uNKG5xjl9UOnn4LpsNf6qK1CuFju8KeNB7kE=;
	b=F/vi1SwRlNuB43ed4KL5z9q1FTcerCBxie5zYud1CXm283bDswOnuojiUT/ckxpoVsiP
	 bA0tYzDzeX4Fs2H6IuEKHeyBMgtKDQ+NlGG/UczXr0HAeKaMJVRRs0j4NG+rXv/hOjTwR
	 lMYWbM7/+5v6hlNwUnXOagG6Qm1rXt5wPKU+n5ZuKGADQEBL6uU9yPhg6WZvDtG34tP5h
	 kBUMVtSTyR+ODYLMcP8XpIP4sTMub2fCrD4TWxgjxxvcUIoArA4FNomCPiKZHO43VmQ4x
	 vFxLDwF4nPO1AgOb+NFR/Z9Uz2K1eHV1KbroEvVM+duEZuAh0k/DHoApnO+sACTf/mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQN9wgU4;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAC6606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 00:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DAC6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQN9wgU4
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so6539003a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 16:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503372; x=1799108172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMp6VV1uNKG5xjl9UOnn4LpsNf6qK1CuFju8KeNB7kE=;
        b=wQN9wgU4wkV5tMEyEcS1jsefQjo9kctKCJ+SF9qq628CTD3cIHK6olSnoIYsAgGEC3
         Y3IrFJLlkA4ONmKJy3ijsNY5q8XxcFm4iPBfp0Zb+7Lurvx1tPVaC+eZG8tom9o8DcMc
         Rmh8csT9t9QtQV1IAA8JlSK+U5fcybNcvqIj/i51qbDOFd9JvBD2FRf3KlrKJ61tkf81
         BOjpkEmyiswMnyHA/OdJGPd954/L9JEsHJOsEgd3pMetKRSyNyJpqXefYEyhAYJ0t6Aw
         waTVBMSm/UsSfhjASZwX8qdSZF8bcHvjK9VnB7SvSd1ulQ5Q+Zmrj0L48y5aq47aSAZK
         plsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503372; x=1799108172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMp6VV1uNKG5xjl9UOnn4LpsNf6qK1CuFju8KeNB7kE=;
        b=ACVeKgUPWwVZwxp4OVVKHU5QJGG0/lmsWay+9rjQgZ+EiO2ktWzHuqu62R/AsYbFZo
         34KpZa9sqymhMT86IW70DGcdRqb84BFqZi+8N6hTl0o2z4fZL1KqKVAflROSezjT55S1
         W3vu5UZQ5WgUpSVTbVRmwnxbcK6/OB1HO9W47RKn05PYr3JkUudnRzLfMKuXZzwF/UX3
         3R5n1jAYHOf2bcf/KnuwsEmp4JUYWq0vcnUZIb2P6RkLvHcrq6Y5ydExttOuUdPANJ7S
         SPbOAC9O6IvA8sk67+JoqSvDUujikZIsMx+nrji61jRrFbJX8Qja6SeLIc2XcUe0NVMS
         ZlFQ==
X-Forwarded-Encrypted: i=1; AL+hErEvhybzwSIWBh8z6zd+hTVs4RqcMu7nBZ9r4S5Bd1w24bQ5eM0hr3PKIz5kLAWQQ1yaV9Rigks=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs0lz854G4mC8lNvBJbMaGmVuXNuxNt/ezG7kDvYtQZhWPF2qR
	TdFuYgbJaJn3OgfJ4O9s0XGvZiNldz4PKZ8FuCihtb671GYfMpvExQs7
X-Gm-Gg: AZFdTZfUXEFEW7lJS91uMjhUylomAPfXID+Pgsbf+/SOmSSRbf5ezjlGYJIyxa2F0FP
	+9W7C6TPL4VckG5msnFumLtuLPr6xNAcGTqVgRFaQKYB3plsLMnM5+pFVMsZnOeNIDeiwfS5iM+
	cXeCy/qsJ+kCuUngIV2rhBBUGJShdT/duyX/L4xHW/ibzbLlNxBpoa/nxsFPd/FpDEA2jH9Cdst
	9p5hQra/F8EssDlswH2r4t6pYA4WdQmug2/L9dWLzy1gHtyaqXJ81ADTlCZjdNbGiQMBaq1Be+e
	0Fy93N2oMXqOdeBPNeqV/B1CiDiOrOJc6BBYaUH2Q7m22cp7Olw3O4CXieVl04crKSEWlSs8wWQ
	zyWXKxijn8lAlbPnYsKNxsx7bTBFW0UC7DOoE1+6vmKrhHx0s6avk7aA1KTwdTqCHnAPJZRtqOp
	Nri44UJHqy36Q52PGbgYtzTeEIAlBK8ldAF4N5+EYVm4p6B1Vq+edXL04w+lLvC1YHGjWFLgCqF
	J+uhg4yBkhIVopuTHyn2Y2c1IAoVFjJn7ruYkTd9gvQAEzBwG4TdgjJDFB4KUX82g3Px9fnJvBl
	Ki5mNA5JJ/FY/khgpo1qXXigzK8OKJdpEgnraAMEgxpxFaQCj0fuTtH75qaskp42mR2b7JGWMck
	PdKEGBPTjHfpdOcss/UAqmk4neGdeUircNqAl5XeaZaTJrk2o+agxkBiW1dQ+F8ruu+PYtGIpoW
	/7R8iU28d41hhNZuP3nlEf2FARbzYV0v4Aftr+kvkR
X-Received: by 2002:a05:6402:1953:b0:6d6:8888:f142 with SMTP id 4fb4d7f45d1cf-6d688983f53mr7000752a12.42.1798503371799;
        Mon, 28 Dec 2026 16:16:11 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm4989121a12.2.2026.12.28.16.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:10 -0800 (PST)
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
	stable@vger.kernel.org,
	Josef Schlehofer <pepe.schlehofer@gmail.com>
Subject: [PATCH bpf v3 2/2] bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32
Date: Tue, 29 Dec 2026 03:15:00 +0300
Message-Id: <20261229001500.742424-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229001500.742424-1-utkuerol71@gmail.com>
References: <20261228230655.733979-1-utkuerol71@gmail.com>
 <20261229001500.742424-1-utkuerol71@gmail.com>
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
Tested-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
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

