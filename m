Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609631;
	b=xA348bD+ef4X1FZdwpzEnBp+BSb5iKbuF4Xez2g3oZD1WPMy5N3z8VKEqowgaHKfiGb4
	 Qla1EtPjdqdfZKSR/HfXAgB5+KySpmT3TIl9HHY4BEqWCpPVOXwo4CcLT8xB39UKEfLAt
	 kOQhkIBUgtld5assa1U+92cADyxiZ2wTX4ThRD33EfjNcLcZJnPhHmExd2K0YM81117yT
	 3N7QBC5+hYWCR/lDIwEtIi8RgR+uOFmQeAzFP/A85uDf+aT7JnjC3iv6NUd8d+5uZfs88
	 MsVs39VTWYpe7A3zb+xZysKa6jgvB/9ETDLGhPep4oXwMqTADjcN77P0DFhTNOVoGbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
	b=m3gDvQQ7ZkkW0YJFflVxJUJgskXBQ405afnTUWGf3RXbLCVSch2C7VsQPe+DUTONjb+2
	 UoXVk21hN6X6u6UhtNura0wg1vM2j1pXVYfdTO//YHcdoqraE1UVvB/nUcuVDlnMVdPvZ
	 /N+OXD4L/SDEUlMBBGcyvKoy6TDEcvLRPDJJR4nBAfkAUlxCnXJsOkkXyF2AZcFppUQa+
	 yhxBlZH1taMZLtUn6+KyUNS3sqs2Zgl6vMwJg0uEh5DTSUoR9skUxo03DOdkWdfT9jySQ
	 gpviF0g9Id5mPxoDVK8hH825wZ5odYor67Oj3Qwqqj/kuV+Vir5VJRBICSFQdWOcVxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCkUTwis;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DDA606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41DDA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCkUTwis
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ccca948203aso961201a12.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609631; x=1798214431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
        b=eCkUTwisjsVvswdNep6uTZsENZ2Zfgpee8T4K5VNO+Phgpv02txK1jz68Qhq2lWkz/
         xDPDaM9tmwbd8tKKbjEX1AtdXtDMYXbTeHy2WG/kujYslkwoc8TSf6hnTNj2xZ/lDdtf
         GNrkpZHnwZGTsGA2ijWI/cY1zB42fJpUxJ4fzIHKxezncFocry5fkowBZF2LTPiGg/r+
         Z3M5BZZSIITv/+JzRV6amvagte/tY2O/J6KY0YgfrRJai8Pc8m1t6mSN87O7jUu/wToB
         pdvRBqYxLDFhWG6NyBXfL3MC5Fk/pvnMwvvmt3zAuwaTmxhCZz7Z6tCwaI9BVvxN3C4t
         yM2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609631; x=1798214431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
        b=zxUjgduCEVOrpnaqI4gLAo/ZesCMX5BFnm4kCC2Zjqjj/nNerJ1/0y9/4gFfQ6WPNa
         UedGPt621WhXejnIaN3nFVhLXDXta3y29fxsN+exoD2YyBCFlYnXJ14Me2qW7z6MDLpY
         NpFp9DsTyfvCOxWqKkB3l7zvKgSMvaHOP9kAX1buypudLk4No5Wr92hsagTy3Xa9OLzl
         o4mWzcNyOrW5gUkYtrVEUs5/YH9UAQ09eARfGvH7sYbw+kwXywYL0BgLmAiCgwh5C003
         ECcvRFJjIiwsdbBp09FGRc00vqQYkaYNQ5PieEV9XP0r5EhKIo5JE9VsFk3zbO8dPPGW
         QmqA==
X-Forwarded-Encrypted: i=1; AL+hErG1+BwMQD6zHnbPM1fivOEpmMpFyC2/OXBpQb3LMMKcE9D2nuXDjNmY2UKscHYpZzTeODtmkoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwV/eRpru/MUe3wLULZGAmdPJd2xOdywI6bybImFV4EdwwJjWm
	O36Yo532Sb9cZWvHQ5T4E3MHhoNN8WpcFl+YMWHjT9HRrXj0KXXAQTZi
X-Gm-Gg: AZFdTZeIAtPz1LmWK904WtaGqJ7JZPxiOLsxFF4SWsTlhmUVrbzJdPNXtqUZPwkOiOB
	NuUcmCFn8uD6RZLvpa2nhI9OsskrwarybYgyUZLOlXK7TLfv9E7frk2xMwEqxwgihlIsVqN+Q1P
	MNR3NuA8jqECxO0gF6sCwvS5TG9jrUBDPRQgFQoAHJDwu3kp9LC2WkENi6/a/iktxBTOk64ID1W
	sQ9IZHUb7HFFvSsJhLAtcZasC8VEJZRyOO1eO/XM8R/1jziHOfCpoS5PJDrjSObQIM9ZUnfqVS7
	dDZXtFIyhf0aQSMv1+0RVIaZuBm02iTeJZLf4P8hAt/KRH+D+2yH2VKVs5NMKljjJ9B+wuYRNyV
	Z5KIuSPJUqbu37EGGWp7SOXVuzmzKjxG6/qmTf2NGbD7XdtaMgPI44zO80P/knVdJmaaMx+ojVS
	bX8xXExZVLYfE0v7kkInuLyGuY8QnHJxeiNP+JbCrkBVIdt2bhyMjUpBTQBcPl68S9woePQGbLY
	+e286/lvHonR3zv0bV8RqkiEs/x9Xz55vJgToh7HEs76agwx2Nrnu6mjoPvhwMjiw8HGqtdfi9C
	0zdrO8b6BPixh4km2ero2L7Zibqe6//vGg5NoOOianKX4gd2lAkIKBhfwEU9yuYrk/k21TmsWHN
	bUBI+
X-Received: by 2002:a05:6a20:a105:b0:423:e406:8b1c with SMTP id adf61e73a8af0-429e97aa69dmr6186557637.18.1797609630164;
        Fri, 18 Dec 2026 08:00:30 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f239ef0fd9sm1435654b3a.25.2026.12.18.08.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:00:29 -0800 (PST)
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
Subject: [PATCH v2] ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work outside mbhc->lock
Date: Sat, 19 Dec 2026 00:00:16 +0800
Message-Id: <20261218160016.250254-1-xyangxi5@gmail.com>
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
mbhc->lock (and before wcd_mbhc_cancel_pending_work(), since
mbhc_plug_detect_fn() can schedule correct_plug_swch).

Fixes: 0c105997eefd ("ASoC: codec: wcd-mbhc-v2: add support when connected behind an USB-C audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
v2:
- Rebase onto ASoC for-next (wcd_mbhc_cancel_pending_work() in
  wcd_mbhc_deinit()).

 sound/soc/codecs/wcd-mbhc-v2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
index 6bd7cf1..2235c13 100644
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1622,9 +1622,10 @@ void wcd_mbhc_deinit(struct wcd_mbhc *mbhc)
 	free_irq(mbhc->intr_ids->mbhc_btn_press_intr, mbhc);
 	free_irq(mbhc->intr_ids->mbhc_sw_intr, mbhc);
 
+	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
+
 	mutex_lock(&mbhc->lock);
 	wcd_mbhc_cancel_pending_work(mbhc);
-	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_unlock(&mbhc->lock);
 
 	kfree(mbhc);
-- 
2.34.1


