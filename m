Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459276;
	b=I3KAZfaAUdZWzAypfaMWYAT58MtDucRDjVOCtLKslyN6qJ1TWXnYJBJTbetbM/S7mbFB
	 MOcS9Vb7gNbHFcr3/InV7yYcsAAX2BxM8hciCaYGYFcGVXfrtXBvl6aLQ7EccBI+RTAAd
	 Brw+p79Hh4Vtol6wi0J2BD/rKYdaRxQUR9pJyNr3gS2+elDpZ+pJ3f1YYmPZXW5Okie0i
	 w1s9RD5Xltx7bLFJV3UVhpVTdCTWfTyreF8JkFnDzSVN2NupSpd1uTTLDD+/clgz9im3Y
	 8qS6AsHMdRohFpNdPx22Z7GVAsvMPLsGN7x3nLTmAN9wy+6M1Lb3VPI09wAORDex/rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qoGpK6H2zOl1JEljbaxO5knFIADC0uKpiQigDPDjWJY=;
	b=YtIufnNGHfl9XJtd8qeS8/24tknggqF5gvdLalKD4xeWmfJSuSAry/0sFLYE1Dzq50J2
	 QsMkPtofMC9NiYMVhDyUeCHI3lMgT5fPL84Y5OFsdVxOqxpTaWk5EimE8hduQYcs27JeV
	 gs8ERhRpeCE6xcY1uXGa4G8RiNLLknLAti8VmZUnaIApjOj5pyAcekN1DuX/tRBm/Pbtj
	 e2xupcuoLPtWPsiFHUYzf4+GJEcufzDEEbr1iyCOxXBr0qeyGzIJaj3RHfU1WyzQDkGLN
	 St0sW1HyubaLdUtnLE1S1p2JZfXzzPZsZAvsoFHJnlvWLBIUN0qhETcrnPNwVKuh8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWtkNkb0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8E1606A687
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C8E1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWtkNkb0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so38346725e9.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459273; x=1799064073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qoGpK6H2zOl1JEljbaxO5knFIADC0uKpiQigDPDjWJY=;
        b=NWtkNkb0Yl2bn0NLZa2HyV2LHArZJiiU4ShNGmEV1sOBsbXkbx6C9tiF3IM8pkuQ1l
         LIoudHuahS3Pw2yHhg+BvzL8uAsKL/IKnpWqfOtO4DCvmCCAzcbrRF8hjktG4KxeEP7O
         IsUdXKNciswFOmAGXWOTKTxZy1ULlYpeZcPTSmkVdrHvW8asSaV7Sc6Yy3X0gzY49Hyj
         Oq8EVELfqh1aM+z6ftuIN/wVGKlTWiN6vC47Gqh6SY+An3VSBI+FIRBaQJVQc9IDRW1g
         Wwvkxkaww9H8XeM3oYIBpGApCxJwO5R9IyhpHs11epXNE9bbQAYifvDULYHu8NFIWlXS
         wBtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459273; x=1799064073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qoGpK6H2zOl1JEljbaxO5knFIADC0uKpiQigDPDjWJY=;
        b=U3kEZ6T5ryEO0roO2TuTzMBld3no5d5r1as2dfAUP97bPsZkqtAjVzySTuTOWH+Gvw
         ckjJ7lBQF0PVuaWcLuKdUJ/yM4duO6Cs/bleqlQ0/7ygeIxqURY2313MB9tDKmLB14Fw
         sPDopUAp5b3eNEEvLWLUY26S/Vilg54DzKp9HktHmqS+kH0z3TPAlRRRo8kOKL24+F0U
         F/azjq1EEknPDn8b+tlZi4SqGTymhYKVjymNQIexwJWbJQINGnbFL/Key003scuFo6dd
         wCItVmg1LDRCRyrNooMgrBMeBdgCt4K1rGU8SXO4uX6EpHeUx6F9NM6IIn6tPRNCQjSw
         C/RQ==
X-Forwarded-Encrypted: i=1; AL+hErGWte+s6gLmMPJBUyDZSOh2WRNgRknaiXoG2Lc7ahQZXnyZiiFDHH5scMNtqjdfSW5DiNYvBdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9SEWt6Cv0ykB0XZrjwke5BaFxTi7QbZYmLUnGvg9qdhEuRXj1
	GkKPHkbFU0HJCvWJu5RXJcd3c3wvQTfVHn6kGPub+k9MPMDkatwBIxCO
X-Gm-Gg: AZFdTZeZAPwZ20q2o5QjR20//oTvBCtsdsOSLzdK0F5fupZrelyEmKaaKfgdTjkq0t8
	yLX5uETT/WBq8bt0pvqGoB47G2wdYcqV9cTnWHAj6TQaTB8cLKTV+lfZvZsYEVXsKKfLFYnu9OY
	ho7lXcdVyXpS12fyAaU0XuUElI+dD+SQ7pEmZsdFHRZQK7FtDKrkQ7eTwgbSLTTMNR+09gvokF3
	tJM863s7xil0bKTu2rCnLUr7sTif2cEtaT+K4vvuRu5CG/omNOW15xKxfKFN4WsvvvYgAt1r4aV
	5fA/ZyEyq6994mfbdAuZkXup3LjoXTv8lMFFQ9Za31yOIRYEKEL+lCJA6UtbmeUsYfss+g4nLph
	fllX4De53c25R+3Q2Ety/ZxHFuJpnqYkCMAfxjn+JhA4RiS3x0e5yekiEEcOdme/Gu5amQCXMbR
	T12gag1tE/BNZ9qWkQZonkvOMmfPVJ+aT0G2Djj0CnPC5DVqLG8BmALHp4nwYlW2tNE4ELcExIv
	HDPLg0T2HVKXySkjfrx5U9kkoFnZRun42kwEhlOSexvEq4EKNYbTo2vwS7tJ/kpkqV0HBuurFFm
	YeaNCXiGtrXL26wn+x/M2PxmqLzKXiPey29PuFVqTAmkCeCtkg8cTdFoc5hbo0GyQ9ATWZth/eR
	xrfCTS7ap1nzQ290D/8v0QAdhnjoMQCBJdPhl74na6DFtJqLhTOBF/lryWCF110hot8AUlZ+ItJ
	pHegXFfcXbk79gTC4aOjkr9YC7/alUYKM9ilHYVS2/CVGae7BEolZ0SUhS0Gli4QYp98OrNlehI
	JM=
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id 5b1f17b1804b1-4bf341a0169mr65416725e9.28.1798459273461;
        Mon, 28 Dec 2026 04:01:13 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:13 -0800 (PST)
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
Subject: [PATCH 1/4] powerpc32/bpf: Always extend the sign in BPF_MEMSX loads
Date: Mon, 28 Dec 2026 13:01:07 +0100
Message-ID: <20261228120110.57898-2-pepe.schlehofer@gmail.com>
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

The JIT sets the upper half of the destination register only when the
verifier does not insert zero extensions. But BPF_MEMSX is a 64-bit load,
so the verifier never inserts anything for it and the upper half keeps
an old value.

Always extend the sign.

Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f5b9441cf46a..8b842642c05d 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1078,8 +1078,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 					EMIT(PPC_RAW_LWZ(dst_reg, src_reg, off));
 					break;
 				}
-				if (!fp->aux->verifier_zext)
-					EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
+				EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
 
 			} else {
 				switch (size) {
-- 
2.54.0 (Apple Git-157)

