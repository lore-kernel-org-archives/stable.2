Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748971;
	b=0s+/ciO2NcekVBLAOZuMmkT/NdSZYE6ynk5uckt+9zcw0Sgibm7GH9wxVYA90YyJj6yJ
	 OLYd1iwB85Xe482ilm8F9IIWjewTydWk/vv1EamlkmNCH2gu8/pz7EOc+A0i3EZpfhvnH
	 SWk3Jldaqstc+HErVTSnqi5PzLsDDgjiQXPN7fKCwp/csiLF9FycSi/ebBegXQ6pPtBu0
	 +L4ownJjB5ENAcHKGZU0IJBDIxwd2FqRD30LRXAuaU37pW+EP/fLBTqzyL3DszgIjRBNa
	 xx8Xl/v/WmGZXmqyj2wtq5oMHFsHlhTondUYarPmUlFLJEYlwuK71goEKnDTLzo0vjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGtwzRDfy1A4zbMoA501HbKPMqUau0KlLWF0obyap+s=;
	b=4YQcuOs3HqwsW37bjSPr9Q+fcIDz3tAMEE7FQXkCdpjY/zbfLRTAnGcxeSvYTBCikOoU
	 V1Pqb0HCoJfkxLvfx+lpqm20Q8TXknjJquSvO4QlyZn0vq/uRMuAnbn8W9wwFM3SXSocX
	 dtjJNM0zDTncdVQzv+7uMFjlecumXA1x4vNqbc75+qiobHd9AZwJsdk3Yh4M4xOCVoFP5
	 QKQshRimNA6sK/7yniPNdHqtck3geUyyHs+F3LjWLl3nVxRvVwMSyOJPqjRCt3XlgZUaU
	 CGHMFKxSl80Lm7Txd99SwaSf5oiD4/JB3qSJhYk55f9IfEyXzVTbkee8um0sbSqNaFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTnsxi9Q;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC53606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTnsxi9Q
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so13227460eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748971; x=1799353771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGtwzRDfy1A4zbMoA501HbKPMqUau0KlLWF0obyap+s=;
        b=PTnsxi9Q8hqgJe5F9sHnDXgn2Kgntnx5R2EHcNsVIDxVrToWT0S7JNlhVelCzy2NZ0
         wXJI03Cs+ySsxmmYDpKqcSJX8pSuM3NLFgzAQTupbIqjAWSSCV4MRWUhFu2NjUi0c5SZ
         zTUs8oyDcBnF7jbYq+GYYcVrDIGWam/mIEvrB6BYRI6bFjkPlQHwwlVaOVwOv+TG7Qqm
         AdQbP39E6/oncMY83FSqsDPsNsDUWqyYq2P30t5/MnaiahGLc9O1n5sqJWYhtEpRKfIr
         C/l4842mOeAIpkreqMbUoEfo1rPcaiQQteqI5CKPusERjke8O1Gqh4JFMb3zqAytBsCv
         sWHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748971; x=1799353771;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGtwzRDfy1A4zbMoA501HbKPMqUau0KlLWF0obyap+s=;
        b=QmDS+NRCVDDivzK04uWE1ClaKsbb1f2JjhsFmqzwB1mpAntvtUXwwc7+KQLKhbSPGC
         IbOJU6vDnMyXRSMsmBccnrlerM4tvy7y8ktPS+8j8XZnrqcIcLzgm1aEo4SF7x01inCy
         cyIosZn/r6hqjYrD+6lxxIQqLWouNLR4tpFik+HJZ8DuqhvGVj41j+IHA4WcLDTuUb+5
         zJxBJHgYIw9UE8L+niwpS/Xh8AkjAGUaEyOvcJc4wdgwg3ed6snHBZpNXQy56esxvHXr
         OAfx+7XFodrhddJHKucDPARcAJZO42JWZgDrpu7S/4TVbPK/0hOJCQn8+BuNBUJ+xf8L
         K4IQ==
X-Forwarded-Encrypted: i=1; AL+hErEcZJ+98Gbj3yn2VAxLgGlZ3yjjXSk9rf3D0x4H220uJB7bmpApXpVXKsCY6PAjAV3VruBI1Sk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDFem2kuGzwk7VKldntO7xJrQph0dB3dpTAtJUjhZDNqe+hUnj
	ZuC2Z3yeWNB0wLgU1ym2Z5QogXbL0u4KTp5YFqjYQqxaSWLXa/aCFSHELO/phpnYbvM=
X-Gm-Gg: AZFdTZcYIPrzzaaGnoqboJF4yRnUaHOeOJE0TC+OOaa+cFFgRNLl+2Ya2PWbhnBbKuz
	Mz99DzwvKJWJ7955FCpwfgazWg/MAvKrC10nbqzPIQOld4rArXCzOIURRV0CIUux5JdiXZD2GIq
	KlraPPTp4Khe5Nn8ZbupIrnvsGWpBjQjCxzipy1YyL7OdqZ16HA/P9avjf46DE5NzU/qUPmsioZ
	DdYfyEPu1ea/X2fo5DmI/AWY2rClMHZ5XZVN0Yo9D9T+Dfty+EI+LqxaUEUKL34qyefD1BrNHRx
	37LJ0IHJugsD1bJJbrTSUHokEAzp3VZK00b48KPUs5EZFfJe4CvBHOqql3Uouz64qPhrFLRocQj
	KEqXj1QRECp2eK9uUi9nvzoi9HWZQ2C8XZzifFuX9Zq/XYZCl3d86LV7zWWXuPH8UsxA9xBylou
	ckdYmd9BjVzUQ9dXDck/VRUQljQ4SKEBF5FE4RP1S4pbREoe95vDLPSCuZTptfdEXYWOqRahSt2
	l9MNIC/B/Z7HnW/GeevcwopqXPuXM3dVh0JwOuwasiry6x8L3OqhMzpwJ72HkJbA7xuShaGUSxy
	ITDd1K8uhaJqnIRPwVl555xEDLh2BFOh7cwc
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr42275504eec.11.1798748970554;
        Thu, 31 Dec 2026 12:29:30 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm50236763eec.17.2026.12.31.12.29.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:30 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Stanislav Yakovlev <stas.yakovlev@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ipw2100: fix sysfs remove vs rf_kill deadlock
Date: Fri,  1 Jan 2027 04:29:26 +0800
Message-ID: <20261231202926.3226037-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ipw2100_pci_remove_one() holds action_mutex while calling
sysfs_remove_group(), which waits for active sysfs callbacks to drain.
A concurrent rf_kill_store() holds the sysfs active reference and then
takes action_mutex in ipw_radio_kill_sw(), producing an AB-BA deadlock
between sysfs removal and the rf_kill writer.

Remove the sysfs group before taking action_mutex so active rf_kill
writers can complete and release their kernfs reference before the
remove path acquires the mutex.

Fixes: 2c86c275015c ("Add ipw2100 wireless driver.")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wireless/intel/ipw2x00/ipw2100.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/ipw2x00/ipw2100.c b/drivers/net/wireless/intel/ipw2x00/ipw2100.c
index 43b4e43..c907028 100644
--- a/drivers/net/wireless/intel/ipw2x00/ipw2100.c
+++ b/drivers/net/wireless/intel/ipw2x00/ipw2100.c
@@ -6323,12 +6323,12 @@ static void ipw2100_pci_remove_one(struct pci_dev *pci_dev)
 	struct ipw2100_priv *priv = pci_get_drvdata(pci_dev);
 	struct net_device *dev = priv->net_dev;
 
+	sysfs_remove_group(&pci_dev->dev.kobj, &ipw2100_attribute_group);
+
 	mutex_lock(&priv->action_mutex);
 
 	priv->status &= ~STATUS_INITIALIZED;
 
-	sysfs_remove_group(&pci_dev->dev.kobj, &ipw2100_attribute_group);
-
 #ifdef CONFIG_PM
 	if (ipw2100_firmware.version)
 		ipw2100_release_firmware(priv, &ipw2100_firmware);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

