Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584213;
	b=0rC2Wwj7/2Z41v6e4gcf4bitcMWUlIUPZMAtnPgICp61gMGu0jovFHonXfMy6Va+guEY
	 /Xk9/soL8dADPRfcQnqchdlq9MTugIwNSgHdR8XP5k8fzupPdNp2JgOdRUj21g2PGERnG
	 bROK/KAbbU9zehC+pWyJPkRSSR3EjH5wrXcGcrsBSNv/sGGZU/u2sYxMGRvGkPAZP9q0G
	 xwlc0+c0rNXhBee6udjeLoUdX9tssCiY9btbUSFL0zYtdFKH5L084BLlb37BaVt0/UXRT
	 DQCzZBqaKkI9jm0NVURfBT/R5FNZHaq5oNZfHWu5pmimywZHurmmxFX7NbyHLCqbVBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g0vb0DyKsBqrgwcWIipqL3NK7voUaqs7AEmVWeR0Vh0=;
	b=iOO0e4ZmFjiLhctZcZhtubCW0sxtG3k04mhU1yDSh61+Bp1fkCHIBNcAfGl7ho5TCQym
	 /xzgcJaLR9wAuBdBGXWdHXaij7GsmMuvU2V2Jiwx6J5VseUoeldRVI0rpnQT0Fy9QMGxw
	 Xi8wwFMngoSP4wQusshT8CWuDtoO6NgvMOCWGrAeVihadZL6/0B53ydUjW3LF6qoGtGvQ
	 qfXSYRVlmZIHVDxk/EBxULo4tuG0HOIHoz1c++8lpNe8s4Gn0qbcUYypm3bTS8OQKmRdJ
	 JKc6dpSeFgOI4qemkAV0HRmQGp5UboU58N7VlCCd2OwpxYonQniAHZkCZP0KTF9cVtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSBwIwfw;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEDD606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BEDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSBwIwfw
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso8982191a12.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584212; x=1799189012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g0vb0DyKsBqrgwcWIipqL3NK7voUaqs7AEmVWeR0Vh0=;
        b=TSBwIwfwlc8J7Mdnw7hi/BjnaKWTCoNNqf3RCwvggmKVoCZ5yR2FD+ZIaSe45BLvK7
         J/Z7hpctuyGnNwXeVcckFs2W75PQVOPkp0pdtl6+xHDcc6i4O5vS21PQ0h9s3csfr64w
         rHZheIMa8MCbo3Lt3gChewiiON3en1KamiZFLKpH3wJHr53CQpQBtWEsu+/8evK+IPa2
         FHtbpkRa4IBVHrxHFhrFm5WUDQNKw3jCGN/5Oe616EwCor/SlleBbhr0LYQF62qO/Rty
         YCRqfUV3oFzjHguj0Wjcj2b+XT4iT4DxkMrk+HQak3ujtMB5ekUvMIKAFCc04qMwOTLY
         YEqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584212; x=1799189012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g0vb0DyKsBqrgwcWIipqL3NK7voUaqs7AEmVWeR0Vh0=;
        b=XjrzOo5pbF/ZKzTft5UXaDYDl/5ud/VBnJEik2Idd6pvSff58Dx3ZuPiZwaCTUo2Ii
         9VlvfbnQkwEn+HzNBaep0rMqyhLNlBpr6l9Mn2DGVgDp901cVBFbVnKbVkYDRQ2fD5cx
         gstr0ya4I3Qjg3XgQpDoc5dOWSlmnpg9KZOQB8Gm97ezzS6+81pc6iJjURXL/1EumN3p
         91Kd4xmEafoQYqKGYjNbPJe2qLiwH82jkB5SD96KnnDtvAfORx07XLwdZydtn8hcmodQ
         JxhbRIYViurieO8wIT/Iy6L7XFHURHDGZonOrYedquBIjued5RViLBuMwdEajV+GgJz9
         YgPg==
X-Forwarded-Encrypted: i=1; AL+hErHL4Lr1yWizFfBCdYx3cLVhtUat6GReoDhUw+Fzm/xvsY2o+QGFHIRu2Ozn5Os7CVJsItqtUHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJDrMbwZMYR2ibYllKFieNutbJYmGAePAJ21eJ92Wu1XIyIzpq
	R+tXwTBIxaUpZHSZImSrP4UyK1Xc7TR4XuD+iD+7ZtmyDNBaK9EaWveX
X-Gm-Gg: AZFdTZeo8CJ5mJ/iBGTLdHirpI86YeRdnMYSCj4y3u3Kk/E0eYyuBYlUhG1F2V0ky9K
	6yfXaTjR+cNqzShaK2vSLYF0y1c4OXypFAOh6bnZHZl9hUOSGW5zntwSbW8F6VgbCmzZsHCz5nM
	G/xjkr4jzxNq2ZVaaFpcLsSSkfjMbVfNG++ZMc7tuUAH6uPb9SCoLMGd1m+GAajpq4GtIS71sj5
	tNexAdimHsI1ZP+j9kkCVuMMQ7iRY/oYa4um6Sb3ZYDWhl/XB7FdmPSmBhU6AzOhx6YeRxicYxS
	J4IZqNdMwxS7xDYY9c+rkyH4+Wr7/YhG6d47uDuHRlmNwi5a+SzKeSirIuKI2WnOfR209ms6tmQ
	VEKAMyeG8QkgUnGMvC5rjXHGWNfpkB+KM9XM9OmBd08q5FzbS06xcxbgjfKgCIPDE1cI0mpqsdn
	5LC/qQHnD6VxD5qH0LWk+4jdvvmJfF4pKpBOnSdnMtwOU/iasDpnJAjmR/HsgvcSuHm2565007I
	rXnTG/osCjOsBDaRJSRqB+SknpcteHzKr9pJBrKrAv6sd1Gb4r+f6m3RhW5PLwYyyPvXhpU6n7a
	nOv+v9gf/q30K3zogEBd+QAORcmoga0jwZCW57Czgl8D+abJupiPNHhBs3GomWoYsS9rGBjv7SD
	RlXOInB1yreTnJLV88oxH/jJPry3pukektj3AXeDy1aRn2dl5Wm2xpknRGpwQrdVXeP2eCsNelm
	LOa90Avpt5FRN0BlS2m6d46TUf1tg5Mzev3ElxMSTqqNQZZMFXrzD8pBpZn4Cg4g==
X-Received: by 2002:a05:6402:1a2f:b0:6d0:8094:f19e with SMTP id 4fb4d7f45d1cf-6d25b63beecmr9606068a12.0.1798584211405;
        Tue, 29 Dec 2026 14:43:31 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm8084924a12.25.2026.12.29.14.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:30 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	hbathini@linux.ibm.com,
	chleroy@kernel.org,
	naveen@kernel.org
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 1/3] bpf, powerpc: Fix division and modulo by a constant on PPC32
Date: Wed, 30 Dec 2026 01:43:21 +0300
Message-Id: <20261229224323.1656722-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229224323.1656722-1-utkuerol71@gmail.com>
References: <20261229224323.1656722-1-utkuerol71@gmail.com>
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

BPF_ALU64 | BPF_DIV | BPF_K by a power of two always shifts the high word
with srawi, and negates the dividend for a negative immediate. That is
neither of the two divisions BPF defines:

 - The unsigned division (off == 0) needs a logical shift, and a negative
   immediate is a divisor close to 2^64.
 - The signed division (off == 1) must round towards zero, not down.

For the unsigned division of a value loaded from a map:

  r6 = 0x37486f8a0000000f; r6 /= -128
    verifier: 0 or 1               JIT: 0xff916f20ebffffff
  r6 = 0xffff800000007fff; r6 /= 0x40000000
    verifier: 0 to 0x3ffffffff     JIT: 0xfffffffffffe0000

So the result can leave the range the verifier computed, and a dependent
access can be out of bounds. This was not demonstrated with an
out-of-bounds access yet.

BPF_ALU64 | BPF_MOD | BPF_K has the same problem with a negative immediate
when unsigned, and the 32-bit signed division by a power of two also
rounds down.

Use a logical shift for the unsigned division, and add the rounding bias
for the signed ones. Leave the unsigned 64-bit operations with a negative
immediate to the interpreter, like the other 64-bit divisions which the
JIT does not support. Do not use a shift for a 32-bit signed division by
INT_MIN.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-ppc
(mac99) with BPF_JIT_ALWAYS_ON=n: 2405 test cases for these operations gave
a different result before, and none after, in each of three boots.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 46 ++++++++++++++++++++++---------
 1 file changed, 33 insertions(+), 13 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index b27e418b3b82..f83787234474 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -501,11 +501,13 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				return -EINVAL;
 			if (imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
-			} else if (is_power_of_2((u32)imm)) {
-				if (off)
+			} else if (is_power_of_2((u32)imm) && !(off && imm < 0)) {
+				if (off) {
 					EMIT(PPC_RAW_SRAWI(dst_reg, src2_reg, ilog2(imm)));
-				else
-					EMIT(PPC_RAW_SRWI(dst_reg, src2_reg, ilog2(imm)));
+					EMIT(PPC_RAW_ADDZE(dst_reg, dst_reg));
+				} else {
+					EMIT(PPC_RAW_SRWI(dst_reg, src2_reg, ilog2((u32)imm)));
+				}
 			} else {
 				PPC_LI32(_R0, imm);
 				if (off)
@@ -542,9 +544,12 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_MOD | BPF_K: /* dst %= imm */
 			if (!imm)
 				return -EINVAL;
+			/* Unsigned: a negative imm is a divisor close to 2^64 */
+			if (!off && imm < 0)
+				return -EOPNOTSUPP;
 			if (imm < 0)
 				imm = -imm;
-			if (!is_power_of_2(imm))
+			if (!is_power_of_2((u32)imm))
 				return -EOPNOTSUPP;
 			if (imm == 1) {
 				EMIT(PPC_RAW_LI(dst_reg, 0));
@@ -565,23 +570,38 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_DIV | BPF_K: /* dst /= imm */
 			if (!imm)
 				return -EINVAL;
-			if (!is_power_of_2(abs(imm)))
+			/* Unsigned: a negative imm is a divisor close to 2^64 */
+			if (!off && imm < 0)
+				return -EOPNOTSUPP;
+			if (!is_power_of_2((u32)abs(imm)))
 				return -EOPNOTSUPP;
 
-			if (imm < 0) {
-				EMIT(PPC_RAW_SUBFIC(dst_reg, src2_reg, 0));
-				EMIT(PPC_RAW_SUBFZE(dst_reg_h, src2_reg_h));
-				imm = -imm;
-				src2_reg = dst_reg;
-			}
 			if (imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 				EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
+			} else if (imm == -1) {
+				EMIT(PPC_RAW_SUBFIC(dst_reg, src2_reg, 0));
+				EMIT(PPC_RAW_SUBFZE(dst_reg_h, src2_reg_h));
+			} else if (off) {
+				int shift = ilog2((u32)abs(imm));
+
+				/* Add 2^shift - 1 to a negative dividend to round to zero */
+				EMIT(PPC_RAW_SRAWI(_R0, src2_reg_h, 31));
+				EMIT(PPC_RAW_SRWI(_R0, _R0, 32 - shift));
+				EMIT(PPC_RAW_ADDC(dst_reg, src2_reg, _R0));
+				EMIT(PPC_RAW_ADDZE(dst_reg_h, src2_reg_h));
+				EMIT(PPC_RAW_SRWI(dst_reg, dst_reg, shift));
+				EMIT(PPC_RAW_RLWIMI(dst_reg, dst_reg_h, 32 - shift, 0, shift - 1));
+				EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg_h, shift));
+				if (imm < 0) {
+					EMIT(PPC_RAW_SUBFIC(dst_reg, dst_reg, 0));
+					EMIT(PPC_RAW_SUBFZE(dst_reg_h, dst_reg_h));
+				}
 			} else {
 				imm = ilog2(imm);
 				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 32 - imm, imm, 31));
 				EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg_h, 32 - imm, 0, imm - 1));
-				EMIT(PPC_RAW_SRAWI(dst_reg_h, src2_reg_h, imm));
+				EMIT(PPC_RAW_SRWI(dst_reg_h, src2_reg_h, imm));
 			}
 			break;
 		case BPF_ALU | BPF_NEG: /* (u32) dst = -dst */
-- 
2.34.1

