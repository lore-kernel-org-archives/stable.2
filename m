Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885136;
	b=NS6cGGD1aLR7d2tZtsdk3Td7+Dhr2EmSbl8+NUrSipj8jMA+Qx43ckkBtl5JLmGtHaH9
	 IPWhPbrJbcTXYSBDN87iKYXZtM1jiMJUzxcjvpEEQF+uB4nOtC071hPa6epiaIG0qGPmV
	 FS6dofR22YK1iaVyIYsp9GpXqHRNgsh2B659R6uQ2iiYRxXKV+4AAzYgaFTwpI0YyPb6p
	 bNmMHX6Ll0GDNi9RV5A7oiJkXe6Z0QzCtTdT8A9q2KibFF659gi19h0UgDAmL420SYqvR
	 yphfn5GWIaFcxi+y48jD5/szBHjklBu+vzLZUNttnSpPNfzdY9H3XWlusMdP213wr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kQRCMtGdOH6CUbJcpV39bnR9ZWpkor1eoD6R88V9Sqo=;
	b=MlszrQ7YEVv1s3cmsSUCK2cx42KtMvSOjWneQ3zwIyd+5UnBY3sVnkaQplFthYqhAiiO
	 DLddexlRDcXq+vcNNu9FsSo3GNm9utfLMgmcZq6SWVreM1vH7nH0N+FEXpA0x4aeV7J5f
	 VQ0YPSHp/Xo7u3p8ULsooQES+yEvXv7ZSR8AmoR2rHTUS2Bl7vZRaJYAut+8jtGkNGFxY
	 eDCawW1VX2pwRHoe1usz1sNt524jc/qKv9soaXC0SDbsirdNvwBomLpmPUkYq5JV3pSNn
	 ghRSsoBJSG/45y909h5Dctq+44KrE4KjCWtsS6VvMPK/O5y+RfAjl/ej/QPhV/6D7Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOSeKKZR;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23476606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 20:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23476606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOSeKKZR
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso1336607b3.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 12:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797885135; x=1798489935; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kQRCMtGdOH6CUbJcpV39bnR9ZWpkor1eoD6R88V9Sqo=;
        b=hOSeKKZRvDOe/LQn1SR3hmTa6+l/aBbRuQb85YZ3hnVwGEtTQ4C+0gbJV+y9wJAAgI
         G2/zvumIcWRubFEXdvbGGaudEoKaboOb60H3Jj+7D0C+pMdMorAoi1pTAZ20EO9++dRv
         SNWxta+ziif9/hzaAaDNm1UXJPBX1bgHBtCSSfFamaWPcDLMBGygaLVMDnwbo/qAgrad
         8zAAoXzaTZ17laSlqZDq56HkdYYdlj00PaejukWy32hgsAU7U6DRyodRd8SNjlp7UsSQ
         GfZ2RFrAxa19Yuk4BrvgWEJBzDJm83PdROzHupVxiJEZS6xDQxw8xgb+cckNGPe8iW/v
         TB/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885135; x=1798489935;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kQRCMtGdOH6CUbJcpV39bnR9ZWpkor1eoD6R88V9Sqo=;
        b=CByAbrGSvRvqLaj8ibM7Rh9iRfD7SU6xcbwUwnEu8dtsy5pBJFttM4r6TARGxuOIsi
         DADNctU/SukcREEfrlCJUmes+6WSIz9rUK+W7phwd55fVWkzzs0KijoRKi63O7QKZLDV
         iiSqjg5I/pEOuS/xsOor3MlI6dLfiX7Dkr4qcs5/rJvPeu2SUJltPshE3rYaOWYWhnWe
         vKwfkNcNoUQ8Qiet7kmZJVFA2kWuDn4NvyCaorYWRu/PLGScCQl0Ip3BqwNg6EBqNeDM
         wtZzeLC6ldMO/o7RWw0lcbZ23Ahlbq/deHBZyWSLzkhffew1umJu0G81kVG1TaK55isk
         S3OA==
X-Forwarded-Encrypted: i=1; AL+hErF8WiyZ6Daiuls38SRRQJavX0Rw8LWdSImA912/S94arXTBrjrdxwWFd4zwKFcwvha2x2sPWPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDIVK88ZBiJgzpsl+6CLMMT8Q8EiNFwyfJxjGVniNmvvcAsWOV
	cA3c1AAeoOIgzyvjMWCG2WKOgc0FAsih2wSTJmpXcFQkwm692bwYu5/H
X-Gm-Gg: AZFdTZdn2t0hk6bD35f+KdCfTUUXUFVNzVZeuVIgDgksXAHutgcDPhSpXB3CQzZopeh
	pAlFrrG5seAjHFE+wSdM0dBV5JSOflpbqx/jR0rG/P7K7LyGXdwY5k77q0TGWND2K02qaJI9oeO
	h/ul+Klx0F101ikMaLhDZCPUsFpFt+3+JVB++BXuZ3dJYEhpIB3znJKv0ug6A4KhvwUwZARgyzj
	hFbY3XXmrco5tPLk0KTKIOtnvwyLUw4XUfEw02u1OBkkxaM5GGMXf1w9UV8E2PCxYSL+324GWdm
	EmEXVNvKOmZ8K1wg2rkpN61CZTUZ52OxeoxRUgxzSQTcYtn3g6r15LrNh9ZpwzLnE2+XergTuQF
	VJ8GK8RbXI+sNAnU/17Q2l4yIdJFfm3NXqLDd7w0r0vzlJEyO6vF0iiL6JVp1npbKuHTErV6J3G
	LE0Y/5HXa04eZDE4lbJ/VnhSlrxtEiDp/ilFVVyCxQCj/X47bkB6P+BKc9PY55nAifBWVxRt5wW
	FecYAPaNvJENlaNXrykuWgXd2N2Hqt5G27YHUkEk3uTYejScksYOwFXVZvT5XI7+NlJF72hTFot
	0pTZICltBmRZlHfcDWZDwo/j0YbmWq6pFfiFRaK92aFHr+tsVdAZmK6mJ7oWBNjwF/RlLlYMD8s
	GlxKtDesULsq7tkbMALHXnTX7jex2UKjns/rt/OwNg2XglMhnK92nD4RcPi/AJBs=
X-Received: by 2002:a05:690e:4092:b0:681:fc99:590a with SMTP id 956f58d0204a3-681fc9963e2mr1257761d50.66.1797885134924;
        Mon, 21 Dec 2026 12:32:14 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d6818sm3374522d50.16.2026.12.21.12.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:32:14 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Mon, 21 Dec 2026 15:32:13 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 21 Dec 2026 15:32:12 -0500
Subject: [PATCH] parisc: Drop csum_ipv6_magic() inline assembly
 implementation
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-b4-parisc-csum-v1-1-6c740bf00fd0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MPQqAMAxA4atIZgOaqohXEYeaRs3gDw2KIN7d4
 vgN7z1gElUMuuyBKJea7ltCmWfAi99mQQ3JQAU1JVGBY4WHj2qMbOeKnl1wbWh8zQQpOqJMev/
 DfnjfD0i88PxgAAAA
X-Change-ID: 20261220-b4-parisc-csum-ac3d38d6a5c2
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, stable@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3976; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=c1Kzu1SwatyowHl8Sm40NiQsvOM7dWUwb1g+/YOTqz4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLI1e86enxoy+VP4FuM163cL/u+STD/94aLj+dCcsIWvA
 tTvbGeI7ZjIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATPXeRoZ/+uni+kF3zWuT1O4pXo15XCP9Uumoya3LHx5xBT294vEvgOF/fM+VuvM
 tzGsKWpu7jFnlFrZsmO1XGX+G6cCmdPPXv7zYAQ==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

On 64-bit kernels, csum_ipv6_magic() loads the source and destination
addresses with ldd, but struct in6_addr is only 4-byte aligned, so
sending an IPv6 Neighbor Discovery packet traps on an HP C8000:

 Kernel: unaligned access to 0x690baaec in ndisc_send_skb+0xb4/0x5d4 (iir 0x0e7010f5)
 Kernel: unaligned access to 0x690baaf4 in ndisc_send_skb+0xc0/0x5d4 (iir 0x0e7010f7)

Use the generic implementation in net/ipv6/ip6_checksum.c, which only
does 4-byte loads, as commit 3dd31a370c1d ("parisc: Drop ip_fast_csum()
inline assembly implementation") did for ip_fast_csum(). The 32-bit
assembly does not have this problem, but is not worth keeping on its own.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Link: https://lore.kernel.org/all/Zc9XW-TxQKp84vMt@p100/
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/include/asm/checksum.h | 71 --------------------------------------
 1 file changed, 71 deletions(-)

diff --git a/arch/parisc/include/asm/checksum.h b/arch/parisc/include/asm/checksum.h
index 382758808726..cefdfa51dc77 100644
--- a/arch/parisc/include/asm/checksum.h
+++ b/arch/parisc/include/asm/checksum.h
@@ -2,8 +2,6 @@
 #ifndef _PARISC_CHECKSUM_H
 #define _PARISC_CHECKSUM_H
 
-#include <linux/in6.h>
-
 #define csum_tcpudp_nofold csum_tcpudp_nofold
 static inline __wsum csum_tcpudp_nofold(__be32 saddr, __be32 daddr,
 					__u32 len, __u8 proto,
@@ -21,74 +19,5 @@ static inline __wsum csum_tcpudp_nofold(__be32 saddr, __be32 daddr,
 
 #include <asm-generic/checksum.h>
 
-#define _HAVE_ARCH_IPV6_CSUM
-static __inline__ __sum16 csum_ipv6_magic(const struct in6_addr *saddr,
-					  const struct in6_addr *daddr,
-					  __u32 len, __u8 proto,
-					  __wsum sum)
-{
-	unsigned long t0, t1, t2, t3;
-
-	len += proto;	/* add 16-bit proto + len */
-
-	__asm__ __volatile__ (
-
-#if BITS_PER_LONG > 32
-
-	/*
-	** We can execute two loads and two adds per cycle on PA 8000.
-	** But add insn's get serialized waiting for the carry bit.
-	** Try to keep 4 registers with "live" values ahead of the ALU.
-	*/
-
-"	depdi		0, 31, 32, %0\n"/* clear upper half of incoming checksum */
-"	ldd,ma		8(%1), %4\n"	/* get 1st saddr word */
-"	ldd,ma		8(%2), %5\n"	/* get 1st daddr word */
-"	add		%4, %0, %0\n"
-"	ldd,ma		8(%1), %6\n"	/* 2nd saddr */
-"	ldd,ma		8(%2), %7\n"	/* 2nd daddr */
-"	add,dc		%5, %0, %0\n"
-"	add,dc		%6, %0, %0\n"
-"	add,dc		%7, %0, %0\n"
-"	add,dc		%3, %0, %0\n"  /* fold in proto+len | carry bit */
-"	extrd,u		%0, 31, 32, %4\n"/* copy upper half down */
-"	depdi		0, 31, 32, %0\n"/* clear upper half */
-"	add,dc		%4, %0, %0\n"	/* fold into 32-bits, plus carry */
-"	addc		0, %0, %0\n"	/* add final carry */
-
-#else
-
-	/*
-	** For PA 1.x, the insn order doesn't matter as much.
-	** Insn stream is serialized on the carry bit here too.
-	** result from the previous operation (eg r0 + x)
-	*/
-"	ldw,ma		4(%1), %4\n"	/* get 1st saddr word */
-"	ldw,ma		4(%2), %5\n"	/* get 1st daddr word */
-"	add		%4, %0, %0\n"
-"	ldw,ma		4(%1), %6\n"	/* 2nd saddr */
-"	addc		%5, %0, %0\n"
-"	ldw,ma		4(%2), %7\n"	/* 2nd daddr */
-"	addc		%6, %0, %0\n"
-"	ldw,ma		4(%1), %4\n"	/* 3rd saddr */
-"	addc		%7, %0, %0\n"
-"	ldw,ma		4(%2), %5\n"	/* 3rd daddr */
-"	addc		%4, %0, %0\n"
-"	ldw,ma		4(%1), %6\n"	/* 4th saddr */
-"	addc		%5, %0, %0\n"
-"	ldw,ma		4(%2), %7\n"	/* 4th daddr */
-"	addc		%6, %0, %0\n"
-"	addc		%7, %0, %0\n"
-"	addc		%3, %0, %0\n"	/* fold in proto+len */
-"	addc		0, %0, %0\n"	/* add carry */
-
-#endif
-	: "=r" (sum), "=r" (saddr), "=r" (daddr), "=r" (len),
-	  "=r" (t0), "=r" (t1), "=r" (t2), "=r" (t3)
-	: "0" (sum), "1" (saddr), "2" (daddr), "3" (len)
-	: "memory");
-	return csum_fold(sum);
-}
-
 #endif
 

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261220-b4-parisc-csum-ac3d38d6a5c2

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

