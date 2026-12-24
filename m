Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126633;
	b=b+2dvea4H1BwFTc03ewIDdK9ZQTsVVqzZkdF2Hf/WNgjwfiHKfE/lSY57/ejhakEhS2i
	 mtqX8oRnwUhUabdETa/gmOLKS6ysoYeHdsyNaoWfSXVa5NyKs1EWroEEg6g6nAL8XGMwi
	 tUEbRtg4quy4Wcb88gFlA4vC4zvzhFIhvTZYQ7u/Jyb5wJBrb4C09xUFlUtu8imGyZUSQ
	 TxOYmtiuWRA0oeGiJTkPKkJlLhfH7HZFxHc4WSnQRpWr9PK7NnoEsBuH6dFO+ypUk7KSC
	 2T7s3lsSy6oM9Ej19+KKp+96+/jv4vyFlh+Wmqhwg6g0T+627aWCpRZkVLsXmU5kQdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Dj618/PH3CPPVMopnbV2QlGjfdaqLmdx90GMqVNbIwI=;
	b=BkmsyUomqy4IGOgHs8NfF9l4z1GanafFasV7JsFyLQO+6C4MWUkpipNhgKP4uAuceDuj
	 n7KYJ8J5pTFmRLmHYTZs0sAvFlW/0oXd/fegn6Yh39x7WdVApGi8vwUnTt73r08LVYKZ4
	 KCbTPiYBaIhYdMPzQUJ7jE8T//VhfTQAHqH8D51cFyR7yfE9lrcyrIhCncgLlqTeceOP7
	 0fpNIQ5qm50sYFFj4OPjNIvQY00SI9sIWoBmYLbyJ9pvYLPaGjlapchT7Tp0F543mPuf1
	 VRwAsi/F0ctsQvWD4gUJpNso0DrWzax/psfnPc/EZ46EPiE4doGBZrjHPCPOAnFvgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKDCBvaX;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2ED606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2ED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKDCBvaX
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so20318645e9.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126631; x=1798731431; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dj618/PH3CPPVMopnbV2QlGjfdaqLmdx90GMqVNbIwI=;
        b=BKDCBvaXNXJxulA6ZmEbr+5Mpae62UY0zWVwCd0x0gTq5ffMGkqISfLUICvfbtvcVE
         9XWHo+qg4TDlV7ztMZdJMe6fbgprO8TyKRAAY8Is7ud7p7iEQZIM0bTOz85FxdCCXlUe
         U4Ho0uV2ElcBlMF9HAxfsPc/WcO4Mn4XcXDKvPJNiEwjkKfApoCaAaV0Pmvz1ynU+Hnp
         OuVi5E5Gy/ZjkInpjDvbF87SDeJPdcrfAqb3wDpkAvdqlpUnoVpt8nayXlv+1l5/nVZS
         vLMz2XArHUNrcBP6Y5NQmD0O+6u203jOES/awoRcGV4F+ihSCezbOYIcUPh8xWI8GngR
         kaEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126631; x=1798731431;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Dj618/PH3CPPVMopnbV2QlGjfdaqLmdx90GMqVNbIwI=;
        b=wSOtpoc8KPdbzsq9AeolvxQp6nw807UGVXcJd9bz9eDa1dGF7CUP6yh2E+RqtABo1L
         upSDlUBu0wit9TdAnndSoHhWS9eMObAX2jTVaKw4rOnzeG1RJAkHveNOxFBkTtnW03Dp
         32DdbreG7XdHcKG7kMon3H0n1sUp801zlHycgYSmfmhIa25sK3H8wW99oHsxvUO7vtx6
         WtFy+vjB8QATJjUN1O3yWVPn53lkT3t5INQRkISWtY4MJwClZSvlorYQty1aKq4k3lcs
         YKzQj/5+kBB5a+eeJen15E/LWi7YWj2g1wb3FSRXVacNJns1GAC5cuPKPD8onxDLT5n6
         G/ng==
X-Forwarded-Encrypted: i=1; AL+hErFUAk2b9TnUsp7dbiR1Voo3QjSy2ksyja62q4Z1lk/9zC8wwa8YF0uhDJlMGZpAaS7KI86Y9HE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKSrRHNC0PxqvwguJDrJN+0lgaZpMvRBC5wTG+IM3hF172vWLX
	xKvuKEsx8On5iKFcdMT+X3TRh/8ujoDj5F5otiQgWkt3hEnaLnx21WAyn9lixw==
X-Gm-Gg: AZFdTZfPMrZcc3cnbJEnEeOTjAgRBiu6xShnVANZksWn51UTBGO7Ymevs9M1uCkPuOM
	iYcq4sKpbhd8oGsmZWy+8kcMI17eglaAWEMe8pZATPgf4Mdlml6BJjP53pXj8IExUwXS8xZjK9T
	g6EGhqm3M5dA1c6D6M2BzheSGlLcvlRqemU/MGDguaU6tPB1gTxMKsgEycg6fzO+Gz4DaVwqRue
	dmFnUqsutb1zqaYM3gua9JxRMswBdPEyZBiSpmF9AIsCNxix2Rgjvqa1a30w4Tgq2g/js6LLL5V
	/qYpvH2ZvC71UNgQAlGO0NmmpWIDpFCTkU6T2MlSlCuy/Qj+oo6+G0uN139OmNK6ndP5alOF6d4
	CSHag8LyzcHxV3EIp9mZVx7TuyjRqOGzF1iZoACqZn7fmSA46s4s+NlsEHMKAmw52c0t1TedXyR
	9POU8Qmtr+z1GBzKwQMwp6Ub0R+WJV+f94TZ9lvdNO4uQkKCOL/PYucCxn+Kh89Su4OjLvycNge
	elLXiAybnoqz4tTHUGnTDhk9c1ngAlFZOWas7/IBYNeCUsK+AXl/Qh77OGKQRxqTqUgjTbg5kdW
	dvDEmdoyqpmq9WeESUdNwUZZVtT4O+NV/VPCQxVBzrUWoHIRuPJQkmce/Y17ku3AE0gkbD8aOrE
	/YXxwUNlM0sevDCnOD+fact1nqg==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr154119795e9.30.1798126631198;
        Thu, 24 Dec 2026 07:37:11 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm417507335e9.14.2026.12.24.07.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:37:10 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Thu, 24 Dec 2026 16:37:00 +0100
Subject: [PATCH] MIPS: rb532: fix RAM base/size detection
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
Message-Id: <20261224-rb532-fix-mem-detect-v1-1-78cc15b01cde@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAIBAAvxJ7bsE269BXokPqWnvQQiMC6e9Jx
 4GZKZA5CWeYmgKJb8lyxApd24Dd17gxiqsMpGjsiDQmM/SEXh4MHNDxxfZC7bxRox2U9wQ1PRN
 X49/Oy/t+S0Y/LmYAAAA=
X-Change-ID: 20261224-rb532-fix-mem-detect-4dfb06c50ff2
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Phil Sutter <n0-1@freewrt.org>, Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The RB532 specific prom_init() function tries to determine the base
address and the size of the available RAM based on the actual value
of DDR controller registers configured by the bootloader. However
instead of using IO accessors for reading the DDR 'base' and the
'mask' registers, it simply casts the remapped IO address of those
registers to a 'phys_addr_t ' type and uses that for calculating the
RAM base and size.

As the result, it always registers a memory block starting at address
0xb8018400 with size of 0x47fe7ffc (1207861244) bytes which is simply
wrong.

Change the function to use the readl() IO accessor for reading the
actual register values, so it detects the configured base address and
memory size correctly.

Fixes: 73b4390fb234 ("[MIPS] Routerboard 532: Support for base system")
Cc: stable@vger.kernel.org
Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 arch/mips/rb532/prom.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/mips/rb532/prom.c b/arch/mips/rb532/prom.c
index 8c370eb180ef..e27622b097d2 100644
--- a/arch/mips/rb532/prom.c
+++ b/arch/mips/rb532/prom.c
@@ -113,8 +113,8 @@ void __init prom_init(void)
 		return;
 	}
 
-	ddrbase = (phys_addr_t)&ddr->ddrbase;
-	memsize = (phys_addr_t)&ddr->ddrmask;
+	ddrbase = readl(&ddr->ddrbase);
+	memsize = readl(&ddr->ddrmask);
 	memsize = 0 - memsize;
 
 	prom_setup_cmdline();

---
base-commit: 75a4086856ce8dfda60e09466f28820f7ac1070c
change-id: 20261224-rb532-fix-mem-detect-4dfb06c50ff2

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

