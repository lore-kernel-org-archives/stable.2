Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993335;
	b=ICw935ClQ6JXJX5xYHPRTNjB6egf/8Bu9vlMpLOa8Bm/W5oC4nPBMhHsd431ILfnEzAg
	 Dgf36wCu0qTNKSMI8UG9UWaXNbKTw/r1P8zpNkuyqRzIibKGYLLYsur8VlGA5bPaHogt8
	 pGP47U3Hol1Y013OpoPBWFXqc2+n+zrDeKcCqlLUsA8rXOi/ZJEEDOnEBHd1A7w0ZWq7C
	 ToYwdG4LA7EEYa+m36Ba/w+bObpIzlLdoAGvegtZrB5RzBGSNINXbbqIxRB5hZdXTUQug
	 yBdzBZtx3ipk7G1OJ0u/ghWkZ1JtXSkOt1jTeXEuey5EBUXMGiVLEzdhYoQmmrLcLuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AbU6BPIT2Hy55ZrCLD4vZ2IXOejBA0oUtGt6zfJX8Ig=;
	b=sbjsEzy29XP90t5gQzzYFfx3XuZxTJ7rZeRNuwAeqdGoAkHtOi3wYyD9uxNWHYfHlAm4
	 Gj+By/TDwwvBDd0dRiLRHNvfhshXnl4nyrKPHcmpU0X96Fnw5+s3MMgvy8y1EIgb4qpy4
	 Q1x4i0KPV6zRTrA0nDokmaOEvi311zd9IKEo4tW9z5S8sh1eC5Lsoh/2QJeXPCi40xR+W
	 giEv2eIGktMKt0jdJCBcrxotrvg/UqXp2XSfE4mLrfUpS81QVb2PdZcqudeHyVUGu/H0p
	 xBVv0JyPOhhZDzTeq/jcZrJJXKMyb1/leugkVjs34atFdhwzvfui4QN7xCvDqbOuVMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnMGlvZs;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ECF606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ECF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnMGlvZs
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-6820cdfc8dcso1421386d50.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 18:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993334; x=1798598134; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AbU6BPIT2Hy55ZrCLD4vZ2IXOejBA0oUtGt6zfJX8Ig=;
        b=YnMGlvZsayesdtps0JHeY4yP9JZsFrcQJ3F41sMbzk713l32k9ZJprqrb13jhzhrlY
         OgC6tCkWfNbzU6hSIGlNGnfzJAzBraXiQoFeGhg4wcqMNG7vY+NKPhRiJanMmpktM2GG
         YxlEtcaw/Awckark/qLv3NFIhPJDPDI7KlHXbDPufW4WDJf5bqn5Ewu5ez69pJdMy1TJ
         oMXvV4JXxdwhz8FdB5KxXK7/IfoaTxsXo4WaGXpi6Kkm0UYG1RC3qPu1CQFBfnXLR9TR
         GDRqI9t/rw+YFII+UnUtuQcgPpF7NrO/DWUH/VDLrN0WP+40wXXArhseP6JGASmH+/bX
         r8Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993334; x=1798598134;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AbU6BPIT2Hy55ZrCLD4vZ2IXOejBA0oUtGt6zfJX8Ig=;
        b=ZDpjDE2TEKL0ah8USCCCH7lIW1AwuixRFkgyPkENus/DJAfT+3HcGfV4AAO7yHJ7Wo
         Ok1rxJadDwYg4Et9e6RQgo8TQsy5b75u6/Dak5rOkOS3gAbHAP+hLmfSa3rjFQGfTYAn
         LPXwu86JYcGO4aNVhuBzDHzad8iLz+m84Ua84sqU3AMm/VUI2SxOL2FhM+MH1i+9vsxP
         ZKcCAnR0c84S7SXukNsyB52JRPeGMnNtdWSror5mZzNoxFFwk7IAJZp74a1HF8UcgpU/
         3wDD3VLS5HMu6DAY8VFFKklJhoY/43/hUHJvkwE/XWJ3Hol4gfuCeehDIdVy0YcviEEx
         myug==
X-Forwarded-Encrypted: i=1; AL+hErE8cofoaSHyiuh+tjBeCpBJOxJpgmN/MD3PTDiiVw6P0et7a/+u4CsNfGutLagkdjNH5eeGADE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbgqK5zGcUguWG6vbhfHHhs3/Xh7ybZwpj2HR2iXLm3gxP/q98
	t4aaWQAJNgLLbQ4t/DVaahxi6nudfD7SLnMsrsENgcBNQ1J07uR1k7Cu
X-Gm-Gg: AZFdTZc7BBA8s7BqxBA+FkNwxCSjHQmn3LXplJGyE42uk6dfw7n4SKnBddqqqNnMa5k
	bDjeuY83nL21Ed66Cm44fy7kApoGbo+ExtCLuGmBwh8ENyZa+wLxiY898NHY/aShyDESSecw+tw
	Q2lcOKphMZHDiU2rJy7izoWKhgWwwNUExftri/1CXlahpnFA2WoaDckRP+uQn6Ew1zbp1YtSqOK
	e6wQ22HXHAhwgF7D2kcpemZgrpiUu5UiNx1V8SY+RKLRNtk8XkD5RoDmWRtWz6QQUc5uPiPM6lw
	xvaKSmC6lcMCIicNfh3mg82Fiv9T6tj7tEptWkC5Qji7P3iaso+0f6FQTtS3X30pWeDjX7+FMa0
	14RUK2bq/l5o+T3WYY23LefyBxEhQfkIPB1q5fXBCxoGJfVndpb2/UNhjurSqEK0DPtyRZYBb1i
	LP/u27vBoWPFRhGueCnrj6OwDWM7uQfiqkx9Dtjm5RhnVX56GNY9eogIOZ4s/wCPzTsFIUXJcIo
	onRe9XvEIFjlwvGgtdz3nyFY3YDdJ1bR4IvdZTq8vkqHe+/3a3xBg1BKeHFkiGx3jTfGDPpIJPE
	WNw+Cz5XMynuTzLfcEIM46lWndDnUMTZ2hdazBGJ1w2+NMrPQzJ4p0R+tHghU3gN4Alq6JXd/jn
	CBuffzAEt0+YLj6b1IGgyThesGra3CCN1qN998APHifWxvUO2ymlCzhG64VvJ
X-Received: by 2002:a05:690e:11c3:b0:680:47ab:164d with SMTP id 956f58d0204a3-6820eb1e7dfmr1614871d50.28.1797993333599;
        Tue, 22 Dec 2026 18:35:33 -0800 (PST)
Received: from localhost ([208.104.138.160])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a5551sm4914164d50.6.2026.12.22.18.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:35:32 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 21:35:30 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 21:35:10 -0500
Subject: [PATCH v2] parisc: Drop 64-bit csum_ipv6_magic() inline assembly
 variant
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
Message-Id: <20261222-b4-parisc-csum-v2-1-7b68478af363@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/13MywrCMBCF4Vcps3YkSWsUV30P6SKdJO2AvZBoU
 Ere3Vhw4/I/cL4NogvsIlyrDYJLHHmZS6hDBTSaeXDItjQoobRUSmDf4GoCR0KKzwkN1ba+WG1
 OpKCc1uA8v3bw1pUeOT6W8N79JL/rj5L/VJIoUdO5Eb0XwlvRDpPh+5GWCbqc8wfi6wEQrAAAA
 A==
X-Change-ID: 20261220-b4-parisc-csum-ac3d38d6a5c2
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, stable@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3655; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=fGgbT4jkb3/1tty9WUKaJs+wdgB3q/WsOf1LSIMkw58=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1jQsnXBGdkK1d2cjxezrflkt5rScarj5X8bV4kr50p
 8+6+nv/OyayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU930npHhkDVnwtx7M9zWa4uLLsyepRpjxG3syKLt5uuvpZ3ExX6ckeH1vWB+BrU
 fefVRJ50OJ2p7+YSw6S1aHsY538lA82XpLzYA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

On 64-bit kernels, csum_ipv6_magic() loads the source and destination
addresses with ldd, but struct in6_addr is only 4-byte aligned. When a
packet such as a TCP RST triggers a Neighbor Solicitation, saddr points
into that packet's IPv6 header, which may not be 8-byte aligned, and the
loads trap on an HP C8000:

 Kernel: unaligned access to 0x690baaec in ndisc_send_skb+0xb4/0x5d4 (iir 0x0e7010f5)
 Kernel: unaligned access to 0x690baaf4 in ndisc_send_skb+0xc0/0x5d4 (iir 0x0e7010f7)

Use the 32-bit assembly on 64-bit kernels too. It only does 4-byte
loads, and add,c takes the carry out of the low word, so it does not
depend on the upper halves of the registers.

It is also faster than the generic C implementation, for which GCC does
not use the carry bit. On a PA8900 running a 64-bit kernel, perf counts
33 cycles per call for the inlined assembly and 53 for the generic
implementation, both including 13 cycles of benchmark loop overhead.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Link: https://lore.kernel.org/all/Zc9XW-TxQKp84vMt@p100/
Suggested-by: Helge Deller <deller@gmx.de>
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Changes in v2:
- Keep the 32-bit assembly and use it on 64-bit too, instead of switching
  to the generic implementation (Helge). It is faster than the generic C.
- Retitle and reword the commit message, with measurements.
- Link to v1: https://lore.kernel.org/r/20261221-b4-parisc-csum-v1-1-6c740bf00fd0@gmail.com
---
 arch/parisc/include/asm/checksum.h | 29 +++--------------------------
 1 file changed, 3 insertions(+), 26 deletions(-)

diff --git a/arch/parisc/include/asm/checksum.h b/arch/parisc/include/asm/checksum.h
index 382758808726..68344f3f325f 100644
--- a/arch/parisc/include/asm/checksum.h
+++ b/arch/parisc/include/asm/checksum.h
@@ -33,32 +33,10 @@ static __inline__ __sum16 csum_ipv6_magic(const struct in6_addr *saddr,
 
 	__asm__ __volatile__ (
 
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
 	/*
+	** struct in6_addr is only 4-byte aligned, so do not use ldd, even on
+	** 64-bit.
+	**
 	** For PA 1.x, the insn order doesn't matter as much.
 	** Insn stream is serialized on the carry bit here too.
 	** result from the previous operation (eg r0 + x)
@@ -82,7 +60,6 @@ static __inline__ __sum16 csum_ipv6_magic(const struct in6_addr *saddr,
 "	addc		%3, %0, %0\n"	/* fold in proto+len */
 "	addc		0, %0, %0\n"	/* add carry */
 
-#endif
 	: "=r" (sum), "=r" (saddr), "=r" (daddr), "=r" (len),
 	  "=r" (t0), "=r" (t1), "=r" (t2), "=r" (t3)
 	: "0" (sum), "1" (saddr), "2" (daddr), "3" (len)

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261220-b4-parisc-csum-ac3d38d6a5c2

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

