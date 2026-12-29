Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583846;
	b=tEIDsBYg0+kb0CswrkbPQOEPAlNo4qlBBIzr3yomq/rTAuEK8WuXkyHZvcJpbiwOxvDz
	 3YMUeTCDss9HJ1b9TM/ZPAnpsjwoSMQy4H102/MbAjrEJ+vaHmn93zljw3qHMW8dH41lY
	 r5xHEqj6JPOjAgo3OQ+5SBgYSYekCe68cVFwko88pE0bRfcgWozVktkn5fAmsMvpXw3tg
	 qeNm2bytfId99AGpTdQClyIxRxXz/IJ+K/b3tzpdzhc+Q3YeXZtI+JRYnVpMVT/ohEQ2y
	 VsBs7HCDuTNU4WVPf7NEvhGvdUV0Z3KikDrh3cAfjiTNZ20Yi4VNulpKLqK0tx2nrGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=35d6IGPVqI80iZVfhN6KD0Iwg6iTBYFUD5IEN2IruWA=;
	b=Dne7TrMXRkOIqGPYh4ZvDQNLRrqYvBEHXGwix2WWK8x5tqRHfaNr6gbxIJ1pxznpJoZX
	 +3w9wtK7frDuhupNFAn/NA0cI4x5x9krv3L1SH18/Cv51dD+AQDGEtaRlR5fZ9RsTgXJb
	 pGiVnQyK6MouWNgEwdqG7hdb02zC7LqmATeq3h9LhMZpnGyXLrfFO568UBNdBU5eUj7Xb
	 N+3nIMiYBMT6JCa5nOjNez4JXIFLYP5DpkS9xTNjjDkljnYmN7MnAw1udTx8xrO/jxT/Z
	 oKUOBDkgYief1T/uFnRCMind41jki9CBnnG5mcRwHaRr6SNbbVSmcV86v4OcD4QZKPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNg6xFME;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AE3606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27AE3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNg6xFME
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c59fa9b695aso929654166b.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583845; x=1799188645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35d6IGPVqI80iZVfhN6KD0Iwg6iTBYFUD5IEN2IruWA=;
        b=vNg6xFMET4vwbA+bEc+jek5stL79v1sADXBh32WZh7fqRv6XU34611PKsEStlKZwaf
         xpf1p9xQQs0HDuw3sH3/Wh3uGbe7DnJVtNbmqdjZQ1gT2wYLNO+svap8DrhnPooYcZew
         317ROXP3t45O9DcKe8OhN1OhXiebOPtx3xKGxX9mcF++SdDcabcG+jUYQdzQUexVYDTN
         Q2/3Efj8s+Lnzc5WuNggl06cAR20Ts30Y8GUNQsY5z9t4csnf/fXIojJhbgEvPMdXaBD
         M/uK9zr5X4XhB52UkHIJ4amQ5q+78xL2oJ1HkC06M+jDKSjYDfKYC4QgPGKS7oh2pMqM
         pp/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583845; x=1799188645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=35d6IGPVqI80iZVfhN6KD0Iwg6iTBYFUD5IEN2IruWA=;
        b=yqcY0T/oByWF9KuaKv00mAOyiOWlz2KsccM5t2nPhPhxQQA1zCEcq/jCfxESH7Ql+z
         yOCVx434jun9zT1vccZX4z6gDdCUI/tBJayx/jYuh3QiSiqRlnyVIuiYyBr7arDHeQjq
         x401e2tvOl0afqumhF2mj6ayYD+WoHVRczzh3r3W1KtEF7jgFdBL5Cgkf4XfAy4EH4KW
         EzLTQZSvsM4PZnCDUpUVB8+R+DhzJrxrRAvIXqXb98JB9YlsRmWSjH2MltRRqQPRIF8S
         9LBMocW4fwJGwdbGZMMag9qg8LsxVpZd8/8BZGUwDOtp4MNAeq0ys9a7ghAWyGaG/EgT
         Bxwg==
X-Forwarded-Encrypted: i=1; AL+hErH4/p0eWV2YmQe0SacRkgg+mPezdM0jDC4eRbpcHbRf02TYWVJg5FwgBQDjJE5IZGX6n25UvEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+HQY3g4GLdweYirs0/RRckMR6oX4wtqdKaNMQi6I1Sl+i3iCi
	UvrwJIIe+aQFAkYciUxU2q4Q+2D16g2Sz+we/yLmhucRYy6paxRZuzc2
X-Gm-Gg: AZFdTZe38hu2ND6jPXA1A/CD9UXJbrs7KjLGAqyS+pJVsv5GNe8MnAwdPISwgD7RPh6
	w7vlb3gb8W4BeXr7U3FTRl7ddnV4PGKj+hdhbr72JvL8dqz0RCoLrs/ZR2aQFMHJoowypFWUZDS
	z0rIzOj0/FtmxXm6//Vgo7Ksk/TKnRZ35AnoFT9cjlToS3JMZjYszKTe3kIrdUpU5uKHb82CkNR
	2Gqr2BT/oUKcRPwxmvQvZ1ocyFN0kwS7A7So22iJzxabFDkDPqRH6bkZSPW4qHayDrASgyDG0Uc
	YT8hloL6krdxMKVW77UO3MnZRpTwt2AU1RXvpbJRA4OQvVdxgcYPeVWIa0rXZaG+UEkrHYW9oPY
	IUuX1yUrRbsr12wYxZDDQZ5OlIN+tL7y3eauIbqohd0XJWnhANB8ot+yWUKtIzrlVCXanRwISW8
	T7iLP/xl3pM1G+EKf8PK2SUihBdzL0AVdMdB8Zeby3UXk9xiw4GLUPFlWekCZfYTz4q0CK8k78P
	TY0iqlD3RnintOvdSFf9esASEFZQ1m4pQpzFX9PNi5FLcgniYcq7wSOLB/jsRvwsB4uOrKlJe+o
	czjBJGilPGpTtvfBRDqiZpDE32Hfl8f31lE9oIAV4fpzsowMkrvAKCZ52M/oiEqMjee9kcPAvda
	Kzm136d0mgD1+v5zc/b3oDKU+gFqXkK6YNkXi9rmmXBmPZPB/kIH3xP2juOwLIe2aVM/HjjbNVo
	rsBo4XN83agS7NOLz3wrjX8z2470xDNh/IaTynHA2U
X-Received: by 2002:a17:907:5190:b0:c55:8918:ef26 with SMTP id a640c23a62f3a-c59ea80ebf8mr1342155566b.36.1798583844474;
        Tue, 29 Dec 2026 14:37:24 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm919004166b.74.2026.12.29.14.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:24 -0800 (PST)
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
Subject: [PATCH bpf 2/2] bpf, mips: Use only the low 32 bits of the tail call index
Date: Wed, 30 Dec 2026 01:37:14 +0300
Message-Id: <20261229223714.1655609-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229223714.1655609-1-utkuerol71@gmail.com>
References: <20261229223714.1655609-1-utkuerol71@gmail.com>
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

The index of a tail call is a u32: the interpreter and most other JITs
ignore the high word of R3. The mips64 JIT compares the whole register with
max_entries, so a tail call with a valid index and a non-zero high word
falls through instead of reaching the target. An out-of-bounds access is
not possible.

Zero extend the index first. R3 is clobbered by the call anyway.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-mips64el
(malta) with BPF_JIT_ALWAYS_ON=n: with index 1 and a high word of 1 or
0xffffffff, the JIT did not reach the target before, and does after.

Fixes: fbc802de6b10 ("mips, bpf: Add new eBPF JIT for 64-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/mips/net/bpf_jit_comp64.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/net/bpf_jit_comp64.c b/arch/mips/net/bpf_jit_comp64.c
index b729e5cd438f..48181f9814ec 100644
--- a/arch/mips/net/bpf_jit_comp64.c
+++ b/arch/mips/net/bpf_jit_comp64.c
@@ -570,6 +570,7 @@ static int emit_tail_call(struct jit_context *ctx)
 	off = offsetof(struct bpf_array, map.max_entries);
 	if (off > 0x7fff)
 		return -1;
+	emit_zext(ctx, ind);                      /* The index is a u32      */
 	emit(ctx, lwu, tmp, off, ary);            /* tmp = ary->map.max_entrs*/
 	emit(ctx, sltu, tmp, ind, tmp);           /* tmp = ind < t1          */
 	emit(ctx, beqz, tmp, get_offset(ctx, 1)); /* PC += off(1) if tmp == 0*/
-- 
2.34.1

