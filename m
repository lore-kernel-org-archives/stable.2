Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529274;
	b=LTTApyIHSyiW/EGoOkwwUi/lttxRJGBhvPJGeEIn4nRBb/l8q1eyADntxhawhNrZqhzE
	 v9VEmnKsvc7MQhiClmpgm2FxgkE0iD4NukIZyC6ImNViFKBgdfZig5bDwRuF7dwMdBaL9
	 2WNOTxpNQiVD0fK93HBZ4qLd2lIFk+Sm3QKTwBOwRiVpvtke4UHhpVGLwoqBKqmqZnZRF
	 61wn2KFao7ilcbboFK5D/xpg07AgW41Q1UnnCKMJ5L4Icj5ei48rs4wVI0NUvBIRzgb8P
	 lQriySJMN2hD7wlgGhPE/qEWWmxBZNYunh+IuXIXSUSEDzEYLhoEeoCVzsROpowa2IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cINlWrL6OlgvKnG9S35ZsXbfiVCnH0Aa09SLfmWiFZM=;
	b=EIBAeEZ1+28JiL6j3XfMH62msdj4qugEplqlAiDiOonaZVcHcaBRnibvhMeC1cJevNUF
	 gC/BAkcpdkSVX2eMYbZs1FdswFN0trggtfraCQUOl9X3iuLY0xe0jLj1YEFKTCkRjI8g0
	 1Se8YuyifYPG5p7vHfcMKQH5WO8s2cTJktCJkPkb15O7HR2tAezBM+nzH5KfRvmcdAOZf
	 0UgGmwyKcV/E3egO8n4zHEf7vaesgvi7she+Pw0J4AhLbaR8r7Ga52iM4+zyAHDH6viH7
	 leMBojh08lWPGb8w4XEjambLPnKs18vbGmR/PU0na44tv5h3T3Muq/i5Rx6z6j6TjXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XL+XxoCQ;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F84606A69D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F84606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XL+XxoCQ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5678b92ac1so160789566b.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797529268; x=1798134068; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cINlWrL6OlgvKnG9S35ZsXbfiVCnH0Aa09SLfmWiFZM=;
        b=XL+XxoCQGgG1xTY9y1RU9Xvi7ozHNcaxLeEBhk1l1ThGY86wtkUVeOuqhzLyWxNoUD
         tx5vfZg/RYk6PsSOHM0maLuhE/BtHWLEj5gLbxYp+/bVq0WIVyQ0rEKnx6Em7Mb5x5q+
         GISPJgb7wwevdSf+MFDYKXRrhP4zi2vBoNDeN5WfYRcebt0vbgi3pWJy/Ygc7rS6VNe0
         H0kS+1T56o/h1WiFO/Scwo627YK0H69uFKTB/Cmw09AXvrCza2SeGkTmR2iabVDmqqBz
         b9Ki7hb4hJBSJF0HrkmA3PQ1pYPJcMFtxtQyMs8RKHI5gNenXDlQKJKQ2bz9pSUai95n
         BVAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529268; x=1798134068;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cINlWrL6OlgvKnG9S35ZsXbfiVCnH0Aa09SLfmWiFZM=;
        b=c3gF/CVSLw2ZFBdWt3a2zLX5jeQZM+peEX4kYH2OlngMfKWBdgfBYk2l/F7o3SEYSW
         Nr4rIdvsTycbuaXfN8/2JzzBixNm+kOXTd5hjcY0QIuHupGDZ/Mm5F9D0Fet5/5c4MSP
         9J5zuepYrPr7nBxBZjpbcvT3qicR5ew3bH4hNfieBoCh1PweuqCHnjCr/uNeZydyQfRj
         tI+AOYtTIFmeOe6vssnxygz538JTkUy0/nXH0DF7TgOVP+Clr9a9ZPlW5tPMnXylMqy0
         //b33w8R/QHsIuR4ccn19n76v9ldLX38jbPQXiXL9/vbIGA8Vi04zeic2ouASyX/ReGz
         eAGA==
X-Forwarded-Encrypted: i=1; AL+hErHxrUXD9RyB6c4UkvMey6Zqqm+8l9dCvqSGqFxSNb6jiYT6rzjX+hB+Eol1y1HFjZ/oiPUGo8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uExIBFXRkyrSohxlMs+RwZNDzpD2pXPGAO6wtv18Fre6iWmetO6
	vheAAqik30CRIMwWWWIAkY9ORJ86qwv6wNXoKTD+T7rEPoTOI58/TyWXG91sUuB/zC8=
X-Gm-Gg: AZFdTZdE69rAEhYfkD2XsYSLoC8lbAodjarU7wsBFvphSSTJsKoJ6FI+/5iG6K1H/RO
	MSRpINERoZBEZ2PnIfNPFMXtSQaUmOeEMjGwh8qA8afZD21K5K2o5U8v9KDFL7MTS35fLnrzb+T
	VgD44BDLnoU/4vhOCE6y5sbEMmo+jp/x/4xPACxWaas7yYtZHQbcudKIYDDH72F7yktTJFcFDhW
	Z7loeEK+WDRtGof6c4b4Qx/kccQapSOHgVhJVPVvobAitbAyj5B+1AmNV6jzGlGNX8yIdcWHaVE
	SYoE7raNshNoVF1pAEC2zOVuyPJ3ck5it2nWp84cJDcK8B92i2AY2c4JwHftTLMRsluWYZZNb0k
	/Eenq3Ev5iAH0iq9hgIosq+k9ZnYAz/x44ytzgGst2PXsfzuBYaqe/hTXpqEmLZoqUTsIbNEta4
	v7qMuk6J4rivm4/6shD16T6QgkxsxVBOBGuRa+G8IRnUAzoYfzOBYOZGPqPBTICOzckL1ITDOzQ
	uiB17hYVktKSGM7rs8AKtFxeLsTEHfnW7eUb027Hs0D6/2/wINg0RuorTl1qLlFstmK9KGFFx/s
	dMewXx5USMMF+S3iBX0v3DpzYI0eCAZTNAg4OmQMpwHfw1Edp69YRufZfPtsdfJR5XZoGuubmI2
	GK4Dd+D9t/qFRJRe9YFF4WTMa0AGRHPCFH1k28dU=
X-Received: by 2002:a17:907:d489:b0:c50:e9b4:3c9f with SMTP id a640c23a62f3a-c56a36dec34mr192202966b.14.1797529268111;
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm196325666b.9.2026.12.17.09.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:41:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 17:41:05 +0000
Subject: [PATCH 1/2] power: supply: core: use freezable wq for changed_work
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-b4-power-supply-freezable-wq-v1-1-bd9b8f95ec74@linaro.org>
References: <20261217-b4-power-supply-freezable-wq-v1-0-bd9b8f95ec74@linaro.org>
In-Reply-To: <20261217-b4-power-supply-freezable-wq-v1-0-bd9b8f95ec74@linaro.org>
To: Sebastian Reichel <sre@kernel.org>, Anton Vorontsov <cbou@mail.ru>, 
 David Woodhouse <dwmw2@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

During system suspend, power_supply_changed_work() can access suspended
buses and fail with -ESHUTDOWN, e.g. on Pixel 6 (Oriole):

    i2c i2c-1: Transfer while suspended
    WARNING: drivers/i2c/i2c-core.h:57 at __i2c_transfer
    Workqueue: events power_supply_changed_work
    Call trace:
     __i2c_transfer
     i2c_transfer
     regmap_read
     max77759_charger_get_property [max77759_charger]
     power_supply_get_property
     power_supply_uevent
     kobject_uevent
     power_supply_changed_work

power_supply_changed() queues psy->changed_work on the non-freezable
system_wq, so work triggered before suspend_device_irqs(), cascaded to a
supplicant via external_power_changed(), or queued from .resume() can
run while a bus controller or supplicant is suspended.

Queue psy->changed_work on system_freezable_wq instead, so in-flight
work drains before devices suspend and new notifications wait until
thaw_processes() after all devices have resumed, while keeping
pm_stay_awake() abort semantics intact.

Fixes: 4a11b59d8283 ("[BATTERY] Universal power supply class (was: battery class)")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/power/supply/power_supply_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06bd0..f0ddc799c5f1 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -157,7 +157,7 @@ void power_supply_changed(struct power_supply *psy)
 	psy->changed = true;
 	pm_stay_awake(&psy->dev);
 	spin_unlock_irqrestore(&psy->changed_lock, flags);
-	schedule_work(&psy->changed_work);
+	queue_work(system_freezable_wq, &psy->changed_work);
 }
 EXPORT_SYMBOL_GPL(power_supply_changed);
 

-- 
2.98.0.rc1.299.g237ac43ce3-goog

