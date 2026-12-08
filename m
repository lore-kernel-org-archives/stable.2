Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706673;
	b=X0ifOCUuOspYTU3hPsDj3YTmGMhdYTPcc1d0weLuRLpKVMipkdvens/FmGwD51AxZBjT
	 MezHkuvOueM5/cRR2TkXY+qT+8LUuqaro9pQOLWaXBSr6AAua41nAfsCxXphwxojzL2c1
	 4kqPKsJcmxBJSLsa/hik7lf/st24Tyt+r9bwUy8ebUlnhxItTiagWkitb6nRLCQG1SnXQ
	 Kupa4IIEQKDdXuE7tza9fpvHcbl8kRmUtUtJOY2sadmB3l9qUhCjvPtMIqzKfaUJA0I3V
	 awps+DOsJr9Ms/C2s3VHncXXdu/WW95zMWq6KA+EXELNyXBEBH3kGIdIBsHXOeZZUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G1x+AcLL04rTwD7IuHo7+pVaXlUSKpPWQJUDpmy8o6I=;
	b=DvMGUh+jDE96xqhHndR/nJdxPOWbiRFcrK7hMV/sS0Wr15sTxFlLiW0NdekBDDZyKE2s
	 8SJaEC/RMDmR6DsXYwq0l9fIOg8mE+S19el+IK/fSsjvbk08/ONW5cl//5m2uHarsYm8G
	 EOyOIEFds4MbAdvmUuMjTxkM9OId6SrqTSy6ocRRLrxx3nsvXVSKWx6LxRUsT5NudMYF0
	 B4I8cbJJuEeiWAzifs12FxDMe6aeEXsGqPIBjD+kXW+wi8GWNmYdJaTBTir1QNGlNzGxz
	 I5n2gTqqanJkyPC9WVXqbkZkh7fbmcltU8gp252exX+zMgOLIMl5JT8tK2bMse9QUag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vfp2b290;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E190B606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E190B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vfp2b290
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so172764b3a.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 21:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706672; x=1797311472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1x+AcLL04rTwD7IuHo7+pVaXlUSKpPWQJUDpmy8o6I=;
        b=Vfp2b290qMxinWm0cqvRkFPZ10IuheYu++A3krNGXcQD6XwZOTMydCvNeHloiemvnW
         /4msrf2NGrYFtRTvfBOJsyBq/D1HHYgSR4pkOzhkzvNsA3RjPJVr8t4/VtYDMyu3OWuh
         FClxxuBT6CO2z+LAPU5e35lCbby0dLLuyFOr38aW8sucPdkrwCVytn2oDUYMtNloeTw5
         uJKiEkV4nQRng+AjavGUsKEXk2hN9ethx08maoNU2SHn1owEG1fjB/so46Tq4+D0HeiS
         jczwDOuoEYO3zIK3NN/LBsg57sU+N4Gd38xlt7e0mHmOKl3dzNltqiz5Ur3G0r8QpvLt
         S0TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706672; x=1797311472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1x+AcLL04rTwD7IuHo7+pVaXlUSKpPWQJUDpmy8o6I=;
        b=xPKMBdG67j+buQMUjrZYSnIKURdKUoRQzEs0TZHJPfmQD0QpjSQzETBkqB2II8O9GC
         HlDXtCLdIjSXDOLll9YNAMZShoW+JC8tz7S2iDg1YiUehdYw2W+XGjw+H4GLV9hgTl9F
         yXDeIkxoG5akGIFBUgfShCZOrMGfPkeVf3SDFmXOeYRJaxsJ3SgA/wb+ApkmwE8WXkwV
         Sm4vAPr7k/CTxgaWdKSN5HDr+gtK+J8cjkQRFtPiItqADKXpNHBibwmtTQLPTbK8qE8y
         CvzjrmIUjz8es3RAgncGIqDWGm9y21neGx8U4/6/Sen2TA+xFV6iWuNOqcN0DmaYY4Ku
         RtJQ==
X-Forwarded-Encrypted: i=1; AL+hErEKiumbHVfFEKmsTrWEdgfCOU9Us4U+/K+YZUego332riEbYJCaPhzObomd3/iXLjFUwN3G3sM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Vfo0Ijou2BEyHI6EU1vbftxLn06Rvz9ZHn0d/RJ0TZUT8lgbs
	lI31QPDaB/KjKgPk4Tq9XBGuhqc0tKotJnyNTw9bDga2yHD+kKhLjRY=
X-Gm-Gg: AZFdTZdoUNH7bwsMRs/nTbsXKaUMC/Z6S01Hct/n+qoO8HjymL6AoIvGpNC/vkJyczx
	0kG4SQSQi+SDmkxwQkqeEh4sjtEt3+ynsuOUi0kornwj5uM119zuh+lVeaI92BidACRBQdpvukN
	Z4kXSG2CzIsfWcCqeY6MP0pUqIoZTOT7CFGaavnPcnsHf6R2Nt6KYeOq17mOUeB/zN/47hzRBvO
	69iyVvfxsHwAUqCA7udCSfE25rDFTwAtdcSuBZtBPfpzmZAgq0XhE194wl6Va2EvqNprdmpOT9U
	hMN5FdkmNqogOhvN6YUIZWZ/xE2KnTd2ER5VNdMZUUp+NC0PuP5aVk1FhgNrUXb2oIB9RBVKayJ
	GnF4opbCeezesH22kOFY30URSSDR+wB3YbfXSp0B0QuMCldr0v4UJDEJXUlpXDcyOSGkYR4MHdq
	rI7InpFKmCvGkOKVXLP/VQ+Oi8BJO6hRA9OFCP3X9S+dfKVLxxvyp8KaQ/mvIvU15tAmW4Ncul9
	EsgqcOsJJNs4CCojmAKZe+fFIdKHEj93piZrX/e43+W+8W7tXxaQSaVdmgZ5Dr/0GrhgoIUU37B
	M1hwQhospX95AcyzEzXCnSbv8ggWXztJKOVzVdzYZU66UDjptGxQuVrmBFZ2Shlr+D7x
X-Received: by 2002:a05:6a00:428a:b0:8a0:3336:4b45 with SMTP id d2e1a72fcca58-8de2cd40f3bmr12622394b3a.12.1796706672144;
        Mon, 07 Dec 2026 21:11:12 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e227c88afdsm2612051b3a.32.2026.12.07.21.11.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:11:11 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Maciej Strozek <mstrozek@opensource.cirrus.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: SDCA: keep runtime PM balanced in fdl_owner_handler()
Date: Tue,  8 Dec 2026 13:11:05 +0800
Message-ID: <20261208051105.18560-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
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

fdl_owner_handler() takes a runtime PM reference only when no system PM
transition is in progress, so that file download can also run from the
system resume path. It evaluates no_pm_in_progress() once before
pm_runtime_get_sync() and again before pm_runtime_put(), with
sdca_fdl_process(), which can block for a long time, in between. If a
system suspend starts, or a system resume completes, while
sdca_fdl_process() is running, the two checks disagree: the reference is
either leaked, or dropped without having been taken, releasing a
reference the handler does not own.

Evaluate the condition once and use the result for both the get and the
put.

This was found by an LLM-assisted static analysis tool under
development. The race was not reproduced, as no SDCA hardware was
available; the change was only compile-tested.

Fixes: ffd7e8a10111 ("ASoC: SDCA: Device boot into the system suspend process")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed them.
    
    Testing: compile-tested on arm64 against v7.4-rc6 (292ac9b693fa) with
    W=1, no new warnings. Not run on hardware.

 sound/soc/sdca/sdca_interrupts.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/soc/sdca/sdca_interrupts.c b/sound/soc/sdca/sdca_interrupts.c
index 2c3f16093969..698538ee0de9 100644
--- a/sound/soc/sdca/sdca_interrupts.c
+++ b/sound/soc/sdca/sdca_interrupts.c
@@ -223,13 +223,17 @@ static irqreturn_t fdl_owner_handler(int irq, void *data)
 	struct sdca_interrupt *interrupt = data;
 	struct device *dev = interrupt->dev;
 	irqreturn_t irqret = IRQ_NONE;
+	bool pm_get;
 	int ret;
 
 	/*
 	 * FDL has to run from the system resume handler, at which point
-	 * we can't wait for the pm runtime.
+	 * we can't wait for the pm runtime. Decide once, so that the put
+	 * below matches the get even if a system PM transition starts or
+	 * ends while the download is running.
 	 */
-	if (no_pm_in_progress(dev)) {
+	pm_get = no_pm_in_progress(dev);
+	if (pm_get) {
 		ret = pm_runtime_get_sync(dev);
 		if (ret < 0) {
 			dev_err(dev, "failed to resume for fdl: %d\n", ret);
@@ -243,7 +247,7 @@ static irqreturn_t fdl_owner_handler(int irq, void *data)
 
 	irqret = IRQ_HANDLED;
 error:
-	if (no_pm_in_progress(dev))
+	if (pm_get)
 		pm_runtime_put(dev);
 	return irqret;
 }

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

