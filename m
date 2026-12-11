Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953805;
	b=TEIcexOAmiEOtE43sxM4CdArj+brfK0Vmy3+xhwWY99u7JRiGSZe59b5eYUH3sNUgsAz
	 0A5x02IYW1/jTO0BV/6cF6GUH5J77IRbxYiBEHSLo/D5WrpqEFaofeAKocvSTBWvuFYRv
	 D1uwM0LCxI8edUWLCdWE9XB2H9XZclf7mXJ5IHWyX51e1he4R6mIp/E9lgK1tLlkYXxkY
	 0FAOpP0R3DAgeg8iDVaRq6bfFPoWrwrfnhzwSO7/rHcddebLfEUZwz5cM4byjER6mnxfe
	 aCrUHsqrbtTuutFCbVHLYTXfzR3FvDLROort9MfsvdFOwzKJmN0Sxh3bOogjKNOVIyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=clSmTHyQ6aHCbsxqOOGCLDyzVJ25nhHDCkeiHkcanUo=;
	b=mUoe/BrmFqeLPgB0CShaJiMeX+yTjoa4MGoKeX3QanSd25cE00pakqhF0XUfiMvevhZu
	 NLSD6Vg6IMzF5LxB/FI8SEmuWJHu2Ap+0Or2rKhEWvwjUR0H3/gziofPQOHq5KJRQQHCV
	 W4j9uGqt0llA2NVqA9nuVSziXsl7A2pQ8FWUGCMwj0Ks7nPXL5t5SA/QOGuzcyzoQZ5Rq
	 wROofEJjLKStHdqCt/lqZvfUNINA+2FCnxdoGuh6bnbQ9SlZsLy+rCfLOq66XvkmU9fPw
	 pO45+L7Kagdp/2iQtYe+2kKrJ/DKaLbBCx73I1yRYjkYIkplkJmku2VYdU2rRluZ8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZLwX6+A;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6F0606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6F0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZLwX6+A
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so210326c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953805; x=1797558605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=clSmTHyQ6aHCbsxqOOGCLDyzVJ25nhHDCkeiHkcanUo=;
        b=ZZLwX6+ArhSXSxGSY/CqoqYNiWxRaXGIp11cF8UxUvJX42ikAygVp1l9q0eEQhXwPx
         Lg1gLfC3RyaYWQdOJCzDz67ZpnpZB8lOWSTkjsNqbC7loeQofrZqlDczwOHvoHuFmSnK
         rsCMaZIm1menb5W0i5hVaXG4n7fvqZeEyr9LYd2Uszlapx6euFEu/t7V79hFeWwbGTkD
         EAFMUMadhbQfkEz9qtmm8nnFgtMfOLvzY94VUQDmn9dwe1KcTEUBRkalYe9fTIayt7T8
         qGmmNGalRg/5mu/0+uPs82kON+QRNM0H59lrXxdQrvjVw/zgFOn+UHJ97BAL/AzPGgXB
         dDJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953805; x=1797558605;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clSmTHyQ6aHCbsxqOOGCLDyzVJ25nhHDCkeiHkcanUo=;
        b=2A0RAA1sAcF4mZjO5r5FpM+flFEYUQKz51xv2hx690lyruTBdgsoOpgt/T5O7u5KFz
         13Fbohiv6uBygyc3unsKD1wKUP8rsODXSHA7HcTKrsZu7kKaK1Ot+05XfCPHTMA6+LAP
         B4Tn6nsACoAekpkzYoOSNOiGVSIMQxA/FZAaRkbXGSyZxkKBJNSw31sIbAPUAZ06PzxN
         h+XV1deaVLnTxeQmqRvcV2JWcf3AbgzqwzQx3ffxZYeywrz0H0l97PeEuIb0OzvhvyPq
         yDejXeDYUGhex8cDTocGvnE1gT4rkfFWhlXtAyAfL4t8s2cfTddrDL4QHNW45mnIvkBX
         s/Sw==
X-Forwarded-Encrypted: i=1; AL+hErGmRViKSJWF7nYeun277Pxw6q8NNVCD7yap6BXd22H1KzBq65gii97gQ/ZFNtIhTfvBX3kxOnk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VCN9BhB6xkWfGOQE/CUh0KrN4v9aFq0EHNCv2+6Ts1CJqhXVG
	Zt6aoQYIghG8XEBwwxm0yE6Tt6/muYBgR35aib4TghshOL5n41iZYYxt
X-Gm-Gg: AZFdTZdBPvwPCCXJp1UY6SLcwMtkSRtmo9FrxHf33/6qCKifQJWeyRfBGwThNUJczBB
	g+c18VJOSufbRnct0aX0rHLCxUKHqPjJso7U03zcsEK2n01ngzfhAONbLWNRp6BFTpZ1mbhOwT9
	jYzs3RL7QYTJWN/1RC3zoFtPFjh4vZSx/0x8f3HwcCYXzNDEuAw/Xu4EuA2oLjXdb+urrpqaS11
	5Rs/G5XPR8pE3tVu7iU63aTfFPzKtemvaPvpTeW2VM8Tup88PMrWoHNFLMk0ldlpooktkUoM0i8
	IVP2kbdpmhagU1iVtyRhjXgyYrc6Y87Yj7EL2XrG8vs3Qz59LmXqYVo1UXyTzZtPmqz5nryFael
	0ViafNz/BHTjXB/AJZ/Uu7fcu7ElZKa6nb62W3bOCh4N1iO6feE7rqKrOu8p+Q+q9dNWvmszLZu
	V8d5SzBsq7+N0lsecQokAO7E/pYFNz3a8k5a5lw+o7YF1nIiDdKSadXOx3rMd+to+awujiU61Td
	9Vl21bo4MhYHAxyW+GxTRxzfkqh1ZwLYKbQhj6UktRTSmNYymMu+z1zAKofscSV1rhd2njoGdIN
	tqAO2S83q5wmqNVdBnvaRLO/CcY+emE9+D6Q
X-Received: by 2002:a05:701b:4306:10b0:1b3:b833:6565 with SMTP id a92af1059eb24-1b614e33126mr1051969c88.20.1796953804556;
        Thu, 10 Dec 2026 17:50:04 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm364498c88.14.2026.12.10.17.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:04 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: mt7996: cancel init_work in mt7996_unregister_device()
Date: Thu, 10 Dec 2026 17:49:58 -0800
Message-ID: <20261211014958.2958969-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mt7996_register_device() queues dev->init_work on mac80211's workqueue
and cancels it on its own error unwind path, but
mt7996_unregister_device() omits cancel_work_sync(&dev->init_work). A
still-running cold-init worker can therefore overlap PHY, thermal, and
hardware teardown when the device is removed shortly after probe.

Cancel dev->init_work synchronously in mt7996_unregister_device().

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/init.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index 9632ceb..3f4ac5e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -1874,6 +1874,7 @@ void mt7996_unregister_device(struct mt7996_dev *dev)
 	cancel_work_sync(&dev->dump_work);
 	cancel_work_sync(&dev->wed_rro.work);
 	cancel_work_sync(&dev->reset_work);
+	cancel_work_sync(&dev->init_work);
 	cancel_work_sync(&dev->rc_work);
 	mt7996_unregister_phy(mt7996_phy3(dev));
 	mt7996_unregister_phy(mt7996_phy2(dev));
-- 
2.43.0

