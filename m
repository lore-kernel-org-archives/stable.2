Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584219;
	b=kCNIYIZuT65h3PIMF2Kze35ZDWFGQ3joEHPjGuPvF6BOP/6B+pIzf8vSb6oFbCKNhySa
	 PKWt3dOUwcUKfEnck4frT0OkYbN2AMuUnXnLFNHJdB92NQKzdZlK+z9dNA+S+JZ/pvJoA
	 Hq4ytd0yXsYhKHXr8JTD9LES5a2X/O9nZ1+IodHVcdv/E4qlF0TuDt9Dx8ZC+td4RTylC
	 KViQbUWTAQPQ1AlG63AfPBK/AEamRTd7Etnz2Rk1xVOu5rJ1EV0HIx/A2/5B4gAFBOg+o
	 LNtU2FIDDZuYSuHEyEn5OVHI1Z7a2L7f7EiO4rB+QxOfqt64SlBxN+NXQEB0kFlNZoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CybHvfCMPK3bDZ28ERAzxArnM1pzWKNlCjJXb7sf/3k=;
	b=R6ELHAiQTCndkeCaqwUc+gG+hzEqdFv+iUtIDdaF3y7EJdgdRVJ7qVM/d3pmU9YCpNvg
	 z+S6z+pgYVSUYm+I+KPT9LZah5InmuhW1oX1qIg7HDwMpAFLKxnBemgXhqzITSzPoDQCx
	 3KhFzUCvm2RCF+FWnZS2DT+JWf+5Jhk7SkD3qrdyvi1whJC+MRmILZMBgV7mM7Hp0vMaG
	 wQAWXbtXcNmJAkHR/JNmQblHuvWH9S+J9OVvc+hCrs67IQ0WjR5v3PzqHdERPtY3h0cZU
	 VzvTdsvrNbG8AyB/nA9foBQnYdf+mBXOebWl0nX3s3dNU57bndrsxLdURYrF27RLxZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2Cnx8TO;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E0D606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E0D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2Cnx8TO
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c599178442fso978324866b.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584217; x=1799189017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CybHvfCMPK3bDZ28ERAzxArnM1pzWKNlCjJXb7sf/3k=;
        b=x2Cnx8TOusy4iW67ln+2eoGKIA9fxq3jkkre2sRb0oLosRt0Oi/JwPcURWGGWwt85L
         cUOxo9dSxKRDbYe1CiGi0iu5oe0vQ1FBIRyzVizRgThcxC04mZuBsKmze19XMf/3ywDZ
         qnfiSDytTTPediuFnLascLPu4HzzROhdhtUi4E7jpjx1oU1PnDvNfMLtCAKqVRZrrBdS
         2b0sGKoAwFk6vXcae65wWSplKx/AGh5+eSQKQs+XI0iFYQVmmABMcuATktRhir9X5/a9
         /vt56ufmtPmIQF9qN83LiibBlaNHMRTxT+0apt5uuG1OLh4r6+CgsgW3S0MA8BpNkRgx
         fs6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584217; x=1799189017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CybHvfCMPK3bDZ28ERAzxArnM1pzWKNlCjJXb7sf/3k=;
        b=AOg2oRTApAdSaO5EeWn1w1qsnMGXESTAcC/0iz2wbrK3nOhfmmXkNncA3m25aI/7Gg
         dSpiRNrnBoK3WYwA6U+L7wDSx+fU0kv9j7A2/DtS6dCYOn+5jDrt8VSskA3rZ/E2ZqQ8
         BZ56JK0R6avxIsQgoXSNJeQG+09Ybm2YnQsiwYBnLvJaS0PLmnBZlvLa2F7oTvPSGSZ7
         Umx5RwGHa/Qd4P+GvlWkvui5MS323I/Bzfdmt7u7wJwYxmb+MicqB7yWNcaTpu5u7GVr
         XBwFyRf3T8y9TB/oRx3GYwF7KVefzZnrHp4VxY7+rC51On/qyZHpIhT21N1Oyfg6iv2G
         4OHw==
X-Forwarded-Encrypted: i=1; AL+hErEVNREfID7L+RhmqsufiaWndW5gbIHTALVJc/i92lOME7yKd4JSYcGSut18v0xpCowiWTD2AXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1zJVRtQjMK+kW9vd/peihXlQWEQiJi/nHT+HHqk/UGLX90m2u
	pPxQ01AolOmWQm8jKiihz8CRRM7HhlOPyQE+cu22+wU2BgQ/CDKd6hwI
X-Gm-Gg: AZFdTZdVkHE4lTugYqRvgpVoBLfMKapD5kjMDBD86BdWqWmdG2893rpowsOXw3nOsNZ
	sYOJI9cGAW4mRU5g9r6zdFSa5EhtiMsjy5lrh91/snB3viQI4fWBTlG2reWBN6SLgl9Qvya5zZ9
	Gh3HoIGXrqG9jjpJtvnV5to2Ijksn5hAWn6zoXaGdvSdsbxDfd0lkS53Qs164aFpAnsn361UZVz
	81q11vxgNGqaprwpNM79+JUfUvgplV/HJ5NhbMip1aLZwwA9JHNT7uPcKADllGhCd44azC3FL0S
	GxYqXMe8/Lz0Prwl93IMbN6FaO7wXvo3YD5YlUVvUbhksN/6RteVX5gso+koj2qP2Ed97oBIo0K
	d4fdUF8vswpUuk7cnQY/am4S4BfwIUVvIBhLp0YQhlpbnyTr9xPlqaJQ0JKw7hIVD2A9vpirdg9
	+W+DhzHelNjdOb3qfZBHWFANZCSwt8xK39kZ0n2ZbZS9a0Sp3TK8f9SrEbQodgFiEwtNy8gYusA
	B+3kTqqkVyJjZFB7MCrMaAGiig7ZJOP57kHQnBjPRg9wM1EtZcii2NLPEKQopjybkvy9gdKiw3j
	qt64vs1Ags/oafUQS7jojbYStt8rTEd7CkdzmzSZTABY4zSmM8XlNc+/cdvyLjfelLOdOkrSsws
	tJvOHnabsMB80rb6CYmuYWaey7i7AFM4cFTI2k/I8txVGRt8lWnrJgQkrOuk4Vmhcf8tNWVNrlq
	9MPKH41VX7kcY6fJXw0ea4MhuhkaSPG+aBoenovsFs
X-Received: by 2002:a17:907:7904:b0:c52:590f:5919 with SMTP id a640c23a62f3a-c59ea803c29mr1518967366b.13.1798584217237;
        Tue, 29 Dec 2026 14:43:37 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm8084924a12.25.2026.12.29.14.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:36 -0800 (PST)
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
Subject: [PATCH bpf 3/3] bpf, powerpc: Always sign extend BPF_MEMSX loads on PPC32
Date: Wed, 30 Dec 2026 01:43:23 +0300
Message-Id: <20261229224323.1656722-4-utkuerol71@gmail.com>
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

The JIT writes the high word of the destination of a sign-extending load
only if the verifier does not insert zero extensions. But BPF_MEMSX
defines a 64-bit register, so the verifier never inserts anything for it,
and the high word keeps its old value.

Always write the high word.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-ppc
(mac99) with BPF_JIT_ALWAYS_ON=n, over three boots each: 240 test cases
gave a different result than the interpreter before, and none after.
BPF_PROBE_MEMSX was not tested.

Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 3acef5dac17c..856727bf97d1 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1099,8 +1099,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 					EMIT(PPC_RAW_LWZ(dst_reg, src_reg, off));
 					break;
 				}
-				if (!fp->aux->verifier_zext)
-					EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
+				/* A 64-bit result: the verifier does not extend it */
+				EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
 
 			} else {
 				switch (size) {
-- 
2.34.1

