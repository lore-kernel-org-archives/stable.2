Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384936;
	b=3b+TXQbYyVergAc4lTg0hXdatFwdjA0lL8y59/hq5zM+FCML2yfvv6d4TDBp4HMo+aMn
	 1t2JkuLefkBv5IOUJbQ4FuN6PifO7cTc/8a1EAGdhpAaydFaEfHLpEVG+Goswdr4CPAcw
	 c5I47n/hETon7j8umSaUoDEfFgDpfwgmpTo+sqIUGm8jjRAbd6PiywsyLhqp9II9xT9oc
	 Sy4GLmpaCk61jVoCnjdD7gLNxoFXT4VL36cJ7DxAtpCDLDHo1jM8c1286L8jn8lrZyNpM
	 RGgZ14D5byewGzXxqtDm0qeuBv/VUaIJuN8o4HFxNYcscidL1IzHZTI3bHC0e8lvbTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/qfSFvlX+/6354ZUcxjiMMD8/lyGWItF+yvcyIpxGHE=;
	b=G2IuvQ71eVD/DI1n0yhqIQoOEBhJUO+kBev0GF44j+Ds2sgzlPMTZbbx4QrabKKQJGzK
	 YbwWKpWiiZja41cfOixaCt3G+kOybY+K5vGjLnM4MUlKe/HgMykqhWzplzS7fv0ENJR6E
	 dp7BP1kYBrTluQ7GT5XiSCwMakpmhUsb7/IS3n5zkI96R0GiWmSNy6BKoiWpNOF6hGOZ6
	 wClNRaYgfxvM38CzpE9eHY6vJrd2pNKCyI2kIRGVCIwdQrFJJgPa8+JPXzD4dts2FvSlO
	 OJfE2+koELegKULBZUOCpBuPYLckJ/xRkGiMzyHllzmp3zfgubEXfR31jp1XxolE6CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9E5+G6Z;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F3C606A320
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 15:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F3C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9E5+G6Z
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso43058305e9.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 07:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384934; x=1798989734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qfSFvlX+/6354ZUcxjiMMD8/lyGWItF+yvcyIpxGHE=;
        b=x9E5+G6Z7pXGu7UakS23WXvCLFRCvV0UBjcvFDbshKllPyOUdMghQKzm9GP8VCI3u4
         nWA1ZEkctyHXbfSgEbF05yGy3mti/ogQRU7AvuwO9brRLzOiZ04VUwOzd6Ruu/Yf3s5N
         rWRh9l/mYPhjHgaI+L2EJYECo8+Y9bDftIeNWZbiI/AzSLbVdrBxPqEpPn3C9NZzk/KR
         2EEJ+sltMiDgq6swGEvB55a7jp/bujCxMzQtmOORzPu0UszxGV3e98Ye53m6kObaVdY7
         rD4XETLwmDD8e1ftpm6aH8EWVFAtU1dNfIX+tr4lxbUHNLP6PF/C35AzfgnugJILQ6/w
         0z4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384934; x=1798989734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qfSFvlX+/6354ZUcxjiMMD8/lyGWItF+yvcyIpxGHE=;
        b=EKqt2n1cQ+wh23eN53Uub5qcOlC8hXVjC6MWHxgCpHjAU/CGBOB/w3FphYtden2ufQ
         kdVJEuMfdN0GK3wY4cdQqPDB/Wn8iOaPnyp+FVPfWgaSwKs4pp9rJ3fikcpJLrXhaAwn
         5WctbQH9oqo2V16tGSL5U6K0YXEw99Cv3Xee4xgiwPFNEnAlam4ZitjmWXJoQncSSxRh
         B9ly5ld0ct6KNrd5UxyNd2aDv1DF33/Yc3mFF0Gmj5lAv4g2wLGwoppdQiNUmw2i3G/Z
         schf3fQk3x4r5f9wr8NhvfElWvMQuy4Gjv3PhaaDebqvYcWh3j0Tjc9ZuxXBYxn0eVmK
         GHUQ==
X-Forwarded-Encrypted: i=1; AL+hErFUhDmpOoGfKrDkcMtvmHIZUG7utWAqYprt9DNSUJzTUZZCTG8azN/0Eqk5Bkf3COONEv7GY48=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9z5lQbTq1GK6m5Ym+51aW1ts/whvgNoEL1EHLC+XQnOe+Ch7w
	HUt7bxeOsRY7IGH2I7g9+Utm3aPsG6ZYPkbOGf467tV0Sz9TCwRZcG+3
X-Gm-Gg: AZFdTZcbEd1UwhE/LF7fAJgIzC0UZuwb6hEisM8hiMCm3M/eIzjlnapv6oEwaBdAAdE
	Gk/Pv6S3WqCkO0i5enW0v+79IVbX5K4wY0Ome0ivgKJ0OmDIkiNAFCgEeKOnQdRbH2gmIvL9ZkG
	y+wX7EHZ7XftFqOrkKbaJfCSYog7jlOd1NakntHbh4c2V/1KwKohubkDZIQaa7FbSW6soAbACwl
	hFETNpqTMvgVqrGAFU0JackLreVxP9PAVcLFwyT6/JwoU041bbMD1gUOb7ueiywfQJia3DYj2lL
	H7l3IwzyMYok6eGfilaCaj0bA0mkk1TWhSJg5BoZCYXdL+w4w/oGCOZUKUgUeAoolIT5sxsxWzc
	AL4wcOgy4/lJ+H8aU4WIg8enMlgMxj3XxZh7D2O7/lx8H1fkGRdrzLunsZX1dTyQ+2TNgnZbs+S
	wDxH2crNW+vTcD7ZmBhuvlXojQUBSb0ALor5Vpr5N41FFtHxG3ri9Aa5gj9Oxho88RRMOp8ufV0
	SV4eTRo2Lma5z1mJdaXey3qikfXe79m68i9nUMA4it4VtPsBPjJYjuLVbsxkXnV8rH6c3KaWgAb
	X7CDNnE9Nu69Q7hOg07Jo17lWJgUkfBw4dLs1VhyoFCnKMy4He9g3IXuPHuEmyWBtXR+DSdpaVm
	OZmNgVN6GRgZxVD+P1R67iv5v3eXzeZOUWYie85sNdhv6f6M4/R3KjnWWb1QSLy4lt6tHiF9gHC
	M58c4HBSitevxwyOPMmfv5w/6yDledmayjWpUml/0g7VqVJ9Q8gGl+0IsBuBqZesnT1v7Afe6JQ
	Q==
X-Received: by 2002:a05:600c:e547:10b0:4bd:d033:5ba5 with SMTP id 5b1f17b1804b1-4bdd0335e38mr174777855e9.29.1798384933995;
        Sun, 27 Dec 2026 07:22:13 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm621942025e9.9.2026.12.27.07.22.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 07:22:13 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] powerpc/64e: Check for KUAP faults on e6500
Date: Sun, 27 Dec 2026 16:22:11 +0100
Message-ID: <20261227152212.24084-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
References: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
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

With KUAP, the kernel runs with PID 0 on 64-bit Book3E and the TLB miss
handlers refuse user addresses when MAS1[TID] is 0. The handler for the
e6500 has no such check. It writes an indirect entry with TID 0 instead,
and that entry is valid for every process.

Add the check there as well. Also correct the comment for cr2.eq, which
is set for user addresses.

Fixes: 57bc963837f5 ("powerpc/kuap: Wire-up KUAP on book3e/64")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/mm/nohash/tlb_low_64e.S | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/mm/nohash/tlb_low_64e.S b/arch/powerpc/mm/nohash/tlb_low_64e.S
index de568297d..a981a8220 100644
--- a/arch/powerpc/mm/nohash/tlb_low_64e.S
+++ b/arch/powerpc/mm/nohash/tlb_low_64e.S
@@ -289,7 +289,7 @@ itlb_miss_fault_bolted:
  * r7  = esel_next
  */
 tlb_miss_common_e6500:
-	crmove	cr2*4+2,cr0*4+2		/* cr2.eq != 0 if kernel address */
+	crmove	cr2*4+2,cr0*4+2		/* cr2.eq != 0 if user address */
 
 BEGIN_FTR_SECTION		/* CPU_FTR_SMT */
 	/*
@@ -374,7 +374,16 @@ ALT_FTR_SECTION_END_IFSET(CPU_FTR_SMT)
 	oris	r10,r10,MAS1_VALID@h
 	beq	cr2,4f
 	rlwinm	r10,r10,0,16,1		/* Clear TID */
-4:	mtspr	SPRN_MAS1,r10
+#ifdef CONFIG_PPC_KUAP
+	b	6f
+4:
+	rlwinm.	r15,r10,0,0x3fff0000
+	beq-	tlb_miss_fault_e6500	/* KUAP fault */
+6:
+#else
+4:
+#endif
+	mtspr	SPRN_MAS1,r10
 
 	/* Now, we need to walk the page tables. First check if we are in
 	 * range.
-- 
2.54.0 (Apple Git-157)

