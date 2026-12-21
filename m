Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869859;
	b=Gq6BAkurDFCBP9++s7Vh8Xys637k7uOBxHmKfzQQCSgjcPhjaa2uST3tMmQS0wkKdKOt
	 nlmwAuxNsYjHIeKFuD/NS+0UJZfzCqoxRul6mp59swLr/aZ5bM1N8krAR0JPloHyF93km
	 GcNYfsEfid1TT0UncFxpPwfIAEaYgxaWDFwJLSmpDM6ux3wRzwym5WQkZHHmF8BLDSGvT
	 m8TcdDTdktzBeh7CZlEFzI8f23RPZtVte0tVec0/CbW3SAhZ+UeKeXCRD5qWTTgdqSAZH
	 wJDOxhnJqN/jFygoMmyNJU9Lv0NHhsoc//6GoWripIa5zr5AGiLPgTsuwC3L6rDchdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lil2aWrqNdmyuLNynvCzgkPjhioUstUYKKjSYRH13l8=;
	b=QSJUBpuZ6MkHcojsyzJdmo/nHOYBfqjlOHMX5FSt1vgIHyD+bHkvxxolbyfM+z5mjIML
	 VTmUse1/FaJHDsrMxxV13gefkibNjblUgHYCczFhsekKBNAH/YqXvyqq5KUuXfHW6gA44
	 xxXr4N7ND0+kjWdeIdyhHTqOUE4QPR5VLyrzoRjZVcEnZcrbQgRwnTbLW8VCxAP9jlhfJ
	 usLAD/JimGWAs9ajCBeHm98XOw3zV4jtAPNvEmwj6L4Vi9e98xYcg5K9roktkPa7psPkN
	 KMptIXXtXDikuCla8ubfC8aBxKsGKZwICziqEuXrU/ejRwsIFyUy2aswHwblbaL/fWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=optictheory.com;
	spf=pass smtp.mailfrom=optictheory.com;
	dkim=pass header.d=optictheory.com header.i=@optictheory.com header.a=rsa-sha256 header.s=google header.b=a08qtLMu;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91688606A33B
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91688606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=optictheory.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=optictheory.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=optictheory.com header.i=@optictheory.com header.a=rsa-sha256 header.s=google header.b=a08qtLMu
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55f5dd35dd8so43307781cf.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=optictheory.com; s=google; t=1797869858; x=1798474658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lil2aWrqNdmyuLNynvCzgkPjhioUstUYKKjSYRH13l8=;
        b=a08qtLMuikFGQC87BKBPFMUW7qC6SXsyIdh2VVzP+8xkbXS44r4OhAdzO+o6VYVHFs
         MAIcNPXfrFBZUZkpKqw1Fz49a3Q0zZcFaQMxKTSz5X3pBz/V/5k6uVgSCcA671Pf64g2
         u/AbKWLc76T6MqMsFV0Ts6j/RbUVCVem8Bw7QU7tIRoU/Jxm9xBtT1Nb0lbnuB0tX/9d
         7tuOEb+uLvsR5IRVm0srDTe/Y91wOOEzj/Cc4EuwZnHrSoeGxuT74gz0f0ZG5AgZ930r
         OLe3aLEf2ChK2jPW3E/DJY94toJCPoHT/fsDhdfrDYMWQ2perc9bYn7uZs2kzFz2ITzw
         OPxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869858; x=1798474658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lil2aWrqNdmyuLNynvCzgkPjhioUstUYKKjSYRH13l8=;
        b=f0tmRtbqgRKyBQTYs/Xs3qi8ZLj4Bl+qhA3mvfJjHhDcxJ/09jAVkpeHmfMOD/Av7k
         eq0sG2OUqQCm75qUZ4ZyWGqqp5y3In3OBq63TqEFNUJcPv1tO7Azxco+BTBM7F1k6wak
         2DDtFq0jOADZtd7LyPB4iI8RbeUlqj/kOE1ILWn5dvVCb1IdixTvulDTUc+rWNlJHO7H
         hTxLZg59TSVJMOU0AdZ32S6DR13UEstsV3G5c/Y06nAqora10M/ohVbWsIXjHC1fGvhH
         +KS7ccnan8fUrVti6hXrdxb80iuenrI0XwdPCQp31KxmzDv42EPm/6Trih4CsXpOp1Qh
         CIrQ==
X-Forwarded-Encrypted: i=1; AL+hErEOxwTZN9KoEtB7isH2US78cpgKJ/9KyZ5GH1sT9qhR75wDXTcN3B8HH+yLh70mIs7F+kMGJJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrj4JZWgvGq4W3z0Jmag05ztA1MS/epxT+PxrNJ8CRiUHuHqz7
	TQeEUHYFdiscxeHnqFwETpGIthj9PeAaWzy7VuVUWJlvGflm/vd1UH1YMBnKBwG1TQ==
X-Gm-Gg: AZFdTZebvJprQBP9Aqd06L4/wpJObhC8jUOzBfpH7b02Wn/rGm4D7rCtWsLIr2xb9lV
	e882GV678dRsTm2558aiC9rtSe9UADwZ9Q/+q+Uib/e0VpWF+LO2TnaiyNW6Oau5vXFVzyKPKCP
	Ko7RlcU3MnUi2CJiXozgpl0oddu90eGvbbOozEHBXdMW3vQxa50d888HzgZ3G7hqGcLc+4+8TN5
	bl85mC8Y+2RiEbBdiDKTAQDNfamThPYDbGaUlx2Q094zJ/ys2JTxW/O5Oz3dVcLom9ZBJxOt195
	HWts60lgEYMGq+UwEsHU3QtSVQVt8OlaqHYVYLuSteH05TKtTAFsLsSDUL4sWb8tj0f4Ei6GhaZ
	V2soOSIsiEx73nncszV+AdFvWRKWjDK3KICF9ptb49dBu2L4bFDfJxtno2rzZ1xyQOAwl5DpBlm
	vR96s14ftUkZ8DSIfA9Vpyqlz6TBC3pEkaxu4oYvBDBUDctryofzABThMcarjPMlX3eHLgMIVrF
	fsuRgvmsXkTeHVVH4HTtc/62BY/ePme5sPEcykU/AwIqfyBVcTqC430avtYd7VqEhkZDZ62gu3A
	XR/af/oC3+iIFL/PihX/Og+t1leUxm38RTzEt1+hj5q01+oT3/ziHP/akCvgLVKHB7cFfOjdRLK
	yznzl/FcfXYP/QPDtonrM/QrpzYS56G9JqDxr4+4Umd9IXw==
X-Received: by 2002:a05:620a:198a:b0:954:cf2e:d001 with SMTP id af79cd13be357-954cf2ed20cmr404349885a.65.1797869858281;
        Mon, 21 Dec 2026 08:17:38 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5e4e:5600:30a1:49f1:d05b:711])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d568sm587684685a.23.2026.12.21.08.17.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 08:17:37 -0800 (PST)
From: John Beeler <cybom@optictheory.com>
To: toke@toke.dk
Cc: linux-wireless@vger.kernel.org,
	John Beeler <cybom@optictheory.com>,
	stable@vger.kernel.org
Subject: [PATCH ath-current 2/2] wifi: ath9k_htc: reset with the driver's own caldata on start
Date: Mon, 21 Dec 2026 11:17:17 -0500
Message-ID: <20261221161717.86975-3-cybom@optictheory.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221161717.86975-1-cybom@optictheory.com>
References: <20261221161717.86975-1-cybom@optictheory.com>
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

ath9k_htc_start() passes ah->caldata to ath9k_hw_reset(). That is whatever
the previous reset left there: NULL after an off-channel (fast channel
change) reset, or before any channel was ever set. ath9k_hw_reset() then
initialises and starts the calibrations with nowhere to store their
results. In AP mode, ath9k_htc_bss_info_changed() arms the ANI work to
run them 100 ms after beaconing is enabled; without the previous patch,
the first calibration to complete then oopses on the NULL.

ath9k_htc_reset() already passes &priv->caldata for the same call. Do the
same on start, so calibrations never run against a stale pointer.

Fixes: 20bd2a0952d0 ("ath9k_hw: clean up per-channel calibration data")
Cc: stable@vger.kernel.org
Signed-off-by: John Beeler <cybom@optictheory.com>
---
 drivers/net/wireless/ath/ath9k/htc_drv_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_main.c b/drivers/net/wireless/ath/ath9k/htc_drv_main.c
index 6578114a4..b81bfc213 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_main.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_main.c
@@ -929,7 +929,7 @@ static int ath9k_htc_start(struct ieee80211_hw *hw)
 	/* setup initial channel */
 	init_channel = ath9k_cmn_get_channel(hw, ah, &hw->conf.chandef);
 
-	ret = ath9k_hw_reset(ah, init_channel, ah->caldata, false);
+	ret = ath9k_hw_reset(ah, init_channel, &priv->caldata, false);
 	if (ret) {
 		ath_err(common,
 			"Unable to reset hardware; reset status %d (freq %u MHz)\n",
-- 
2.54.0 (Apple Git-157)

