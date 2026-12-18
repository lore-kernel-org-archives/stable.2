Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573158;
	b=N1paBBDlWW/cEng1mQaHy/QojPCcvycxPWg4w/h8n1nEKYGoSv13hIHr+qJ5NRm1xmpC
	 VLwtcusGJ4rUdH/FTItFqIM64jSZ4zIpD7OTIFnRdRiJUeezFGpLPxZtlmqyCExomgFJS
	 5nzFAhjB2WLJ6fLRyzZq70jbARXammKvKziURbClYO2l6wzPWi5XihpcYxd8KsJ+i0dU+
	 VCbFeapiQPy2Vw82zgnXwJJId8+dArJgCmNYxVOE6sNDHPkBCpGriNufTuo45Od5AbeZ1
	 xVt77krSfA206rLNhtqphTSQgO9Io8eMTygmnrf5Kebj+Jwq2ywZU9DgnjQ+X1RTBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
	b=huxVVU8WtQ1mwvxYj1H5Ub9E3VbFERxC2z19NMdONGDPPpoaux6QMeqk6yGS8FQp2uAC
	 AZ59w5bI8ol0fMRCmIox04vY7IX/tRbj9NHRHTvlKKRRpF0rkyN2VMcjihmUoCyzuBY6D
	 WDwn9ssQvOiImG2bXLYyrQExRTAVPhPa57YlCjn/udo34Das8+0pCxzy8gE1MxxcJF01p
	 g1LW8p344+YvSLTnlEYJkwJG2YZ0xhpNokeYoGxQzsC8el1nKTFvyfX11+YJhsCDrd1Yq
	 SxHgXrDN/pGggOCbdnoi4kVPeZxYMn15CJt19UdO6sT6FVNuEK+LN5fVMzbXZQ3vz0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghvSKstt;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D2D606A32C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D2D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghvSKstt
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413997581so811765a91.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797573157; x=1798177957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
        b=ghvSKsttU2PZRFp0dK8EyBXUtOvpRBgZIvUJ1BIEp4xffUE8a9wKMETZlIfRoDOlCT
         WTJMZSnicq6lvjFNgWaf9JnQwbMaqaQaV0/+5xR0NyCkp9jxvio6bczgxopYwxoZm+xg
         BeKxdfJq4YYY3EWx4MVF4FvDlrcRSGTjHubt7YnnbBd6Re+dB/iAFsJKXTvOkUlZOQyZ
         YQhObOsUhrOWdgP9ZIFY4dpbtfZFsEJSh6vpc7Rdf4dlQrzH40dwRMwFxEyglZL0x2AN
         dOF96fsty8X0mOYSbnKDvmMaRbGa9jgRquviZRhCCdc5Dt2EQK4jDpICTGr3EWouL3CV
         aL4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573157; x=1798177957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
        b=eVxpN4Z4fEiQBJ3dwS4+v7Dt/dOd+XB843ioFR7sYoYk0sh/c6EWccF+mAWbuR3JTs
         UK10Ys/new80KKO2y0G54ktKgObfrm5DQXo7W7KGDE2zGfaeEMoZOi8cU+xe67yllkFq
         v1axKCUaf6sezYoSzA2m3cBYpvyDmCw6wEuK5K74M0ynOhSb96e8OTOpGxf1XlzA579G
         82M6Y/V/QeBNt687WNl/M/POuoiAEaZLwlM9ygdxDf7R7lSPD/T8O+H1oJthP8l5e9b4
         qcY/dsGfuI9ISZEm2WJfbYF3KGNty31zP38sL8r4RncaApC+2+/ydHYPoz4QHYMatZZy
         uoyg==
X-Forwarded-Encrypted: i=1; AL+hErHUuspxFZwf59O/9X2iWdmedrxE82RRhlG0Z3y1VYp3v2sPMzEi2C/pG59v9FASCAlJCOcPo8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAjzcJ3Hp9rAFKIRED1nd8vONi2uEpkavQlgDI3U9X1COZOUDU
	Q43QjTrR1jfOFPHxhhLEHRVdU9mx3m3f45CkOfBjaYwsf2w2Y4aqb5Vy
X-Gm-Gg: AZFdTZd6eqWLLGqEEl56rT+lGEesqAy2/6Lp7r0EICO26jZVxKPRyxkNSmUPpaCgNA3
	IzrtUzq7+XWaa7GDbinfxO8TicusztyGb27XApIk8NxIbwD228yx5bBHQN0fpHkI82bdWl3BApN
	MOPa2lgb0FHWkYUXUwBidN07bRUjfVrf0QXMBcp/mR5rH8y3R/rGj45/bSriK7VXdmWFZyiLCWm
	plVFb6DqgzEFIlloZwcqdyGu9FhOgDky+5CjRIvoELeHcDN4iucA6LW8ib7yqoL6swagCBd0A2G
	I67PZns2FLDnSvaRHiYv5AJkT7DjF6SlWH+FU09Sh8S1rMovkU1H5LfohW2c9MDs8kX2tNjWN66
	PpTb0s/mQ6EscRBJuzWx0kZiO+NSjorADULV97HBSh8pX4b9dcmOAWovItekTR8AB93YMkWnuec
	aD66YIqz5nfgEpjyhQ6UW8IgmIzr0iL6xzOVWdJ6+buk+TF372DHguQZ/6y2CM264KRakb7K4+3
	ke6DtEWLsDItK+jycI1bt+yhAoH1a36FIR+CsrzkXMvaRm179398K7G8wSm2LojDE3mXCfJ+HF/
	DpBF2W8KlXaDwzfzZlu3LjI0AjUWLxTDLrhfVz0AVfo+RLiXcRxIpKCEXeU=
X-Received: by 2002:a17:90b:4490:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b9701cd593mr3187467a91.8.1797573156689;
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm23032889a91.9.2026.12.17.21.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work outside mbhc->lock
Date: Fri, 18 Dec 2026 13:52:28 +0800
Message-Id: <20261218055228.47195-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

wcd_mbhc_deinit() holds mbhc->lock across
cancel_work_sync(&mbhc->mbhc_plug_detect_work), while the work callback
mbhc_plug_detect_fn() unconditionally acquires mbhc->lock, causing a
deadlock whenever plug-detection work is running during teardown.

All MBHC interrupts have already been freed via free_irq() prior to this
point, so the interrupt handler can no longer schedule
mbhc_plug_detect_work. Cancel mbhc_plug_detect_work before acquiring
mbhc->lock (and before cancelling correct_plug_swch, which
mbhc_plug_detect_fn() can schedule).

Fixes: 0c105997eefd ("ASoC: codec: wcd-mbhc-v2: add support when connected behind an USB-C audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 sound/soc/codecs/wcd-mbhc-v2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
index 111111111111..222222222222 100644
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1622,9 +1622,10 @@ void wcd_mbhc_deinit(struct wcd_mbhc *mbhc)
 	free_irq(mbhc->intr_ids->mbhc_btn_press_intr, mbhc);
 	free_irq(mbhc->intr_ids->mbhc_sw_intr, mbhc);
 
+	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
+
 	mutex_lock(&mbhc->lock);
 	wcd_cancel_hs_detect_plug(mbhc,	&mbhc->correct_plug_swch);
-	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_unlock(&mbhc->lock);
 
 	kfree(mbhc);
-- 
2.34.1

