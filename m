Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529271;
	b=JvJ1egRylKEkThDG/W8RKRO2nAm6tj8OvtSes/4pljq0JgnDEzehA5xOpZZtuN2fLPDV
	 YKn3JYMZrdAqYeDBc9KDWoVhyxCGUrQjV/8oO40kN4nV+y4Z+svVu0WOB1d8/QN1onyJF
	 j3Zrv/ILm3FMg2vqCgAWV1ubtCxmIrI1iCGOoNNG/3aeoakCNqiajQhz3p/8vyu1kTKUD
	 GA7HGmCV1uvjrk+ardnj2ZJwkVw78oFlK3IERmnZtYTlCcCx1H0a5jWq0ryIWGcRlwaVo
	 X8/jP1UaZKB4gzV+ugqeTI2EyH0ITITbdtD+M3FPw2NgvHKL1EaPb4xV/zvRZ6xGDug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=krnFeNQbbYP8rQAr3nJxm4RO/IODEXZa6AvgFZF8D4g=;
	b=tGTsI27eC+jacvRkvHJyU2+XmTI9F8n1V9XSdVRSDpLI4tGFeQmmuB+bkJqkgxQ0oK+F
	 mikucxHDol6YGfPdNU9dHylXCg3euUp0WjfgI9t7EcXGD3bSwAWOuDmgpNLn1/LrPktea
	 vTGRQuZa4/qEkz4QF5y2Eli9KBKasM5I9ZkU8foXCwSPcPHwgl3l89QxYtmdNbP51NcVK
	 hzJVbgaCZFfcwEn6DKGP8Uen4mAPYKbjPHA3wpcOiergWHXiSatQ/jQvwcqE1bhv4ddg3
	 EYO0H9kH89ChqJONbE5aT5RSXU6dsD5v+GO2CIuZLGUMKyd75WI+Q93wof36wrHiaCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="awnYMD/S";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372B1606A339
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372B1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=awnYMD/S
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d28f75d62so164713566b.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797529269; x=1798134069; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krnFeNQbbYP8rQAr3nJxm4RO/IODEXZa6AvgFZF8D4g=;
        b=awnYMD/SFmDEDO48Jw0f7ful5aION68gS4/5W8KLHoRY451nXfYrhOWsg3YcUKN8QF
         YpmPgO7RdrdsFSoLWZuRi5QGWJuAV8eabdONbsoOp/SfO3cmg571W6wlvhIcvUCeZq4h
         yLjVg72M8kXJWQfEIed85s1tV7dKLUqnW/Zm5d1CFFmhc1VuwwUQzi7h496viN0pMr6n
         3Y1OvA/rBkprvTVyuRCyghuZgvhX4dCtel1rW+kmTuoMA5sDWoIup+t9zgknG3eAgezZ
         CXNbtkYgnXzKk0mblS7bvVJ1rrgIfVKBAwwP+kKyggpOmN9VSGErH98FXhLBkZOoy6+0
         fibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529269; x=1798134069;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krnFeNQbbYP8rQAr3nJxm4RO/IODEXZa6AvgFZF8D4g=;
        b=ZVNazEIC8Q0C3h4VoOiEa2S8fJe02KSpkfdEQjIM6fd5spQnh61uCAlm27FbKrkm3j
         e330Tf0waV+PwHQHj0NpW7dwIwnwWnqvvER2ChGY+p+qW/RuOZ3YHwW9lJmHNtQdqYWi
         zbwEWNAcwEzjBfsWOwjIOw1LGpwRnUS4ob2uTNcp25Xg3cL45bLvsb+PYJjRnrF+wpeb
         eAntc7vIJHhH3Ve/0cGY4vHU1z6Bgw9Z0yhQQYltcwMPWal5RfH89yG7ToGryneQzWuy
         CaZCzPYelm64lCDMqR3U8R3fTogX9+rfSxBHOjyccK5Gx2OvhetTst6gKir2WSlT92LE
         Yu/Q==
X-Forwarded-Encrypted: i=1; AL+hErEQswuKsvPaQ7ytZrxOvU2wfHRwUFDTcD9FC0tikBPBM4frxOBZkTvcxo6eE2zWCn4PBKf54ZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG81Ef/3qc1nDmQ56pp8FCAIHRQg2PpjiRJoX15Y21HTfhTKnG7
	tOPqIjOJi6J3ghgSv0/4tahYsHYu9my0d2VXE2OWFdGiod9OtU9qqMPmZ9iHhEVb6PU=
X-Gm-Gg: AZFdTZcvNTDgGK++IdQypGB5DNF1rBRhiY/a+4Ho+UNiEkQoO/4rADTbg7nZbxHBsmV
	7xBWtf5WEOYTAQ1VE37rHq96gx7QSGm/he7qEoownWch+YaWzgiq+J7I2z/pkj3xJJOwCFM20uE
	ZzA18nvYR7hzIKDmu0mjUEzEpKFfkBp+iB/dAcK4xHAYBXte7basKwFSA3rxtI87IWmuU++EFFx
	H7c7LyRUpe+VBxvdKHjDBu5o36Gm5MrV17okgxj57xlAY2ZJufzdgvsn76G2WDPCiMG6fk0GYiK
	4xWIgjbne842ziY8SV1v0SbYaTlmiS+KcXQ+0J1YCXG3159ZriMpvEXvSZ6PnlDb7tIf4QT2pz/
	SJZvWGx47uE6DlJ+QxQsLX/oVzhflofrvTKUC0Gwv7GTUTdlaZ8QG594kxLY8NkfcNWMbGLwQOy
	VdSL72W060CRzi3ohmOTQ+jB83YWrgi/A6xaW6nDOzII/W4UTI7/UkA8QZg1nRx+q9+1P7Gak4+
	6lnr54q3Vy4DraDQs1qSv8PnuIowGUmBaOl9MTZDPeHydJ4LVLJzLOp/4Y+zKasJ9S3/HQi1hOi
	Hshc9up2VVyMfFP/jVhD4zfET3h/8sl6IigxfbDnP0GVhrEbjN5fFG3TymyfzRAx278DuGxY1zt
	cTwAsBtZca0OrUxwUtYVkCi3jUCBVvlfed8SpMRc=
X-Received: by 2002:a17:907:8e87:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c56a35c5d66mr199249066b.30.1797529268620;
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm196325666b.9.2026.12.17.09.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 17:41:06 +0000
Subject: [PATCH 2/2] power: supply: core: freeze deferred_register_work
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
Message-Id: <20261217-b4-power-supply-freezable-wq-v1-2-bd9b8f95ec74@linaro.org>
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

power_supply_deferred_register_work() can fire during system suspend or
resume, contending with dpm_suspend()/dpm_resume() on
device_trylock(psy->dev.parent) and arming pm_stay_awake() via
power_supply_changed(), because __power_supply_register() queues
psy->deferred_register_work on the non-freezable
system_power_efficient_wq.

Queue psy->deferred_register_work on system_freezable_power_efficient_wq
instead so deferred registration stays paused across system sleep.

Fixes: 7f1a57fdd6cb ("power_supply: Fix possible NULL pointer dereference on early uevent")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/power/supply/power_supply_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index f0ddc799c5f1..c5dc2678c680 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1881,7 +1881,7 @@ __power_supply_register(struct device *parent,
 	atomic_inc(&psy->use_cnt);
 	psy->initialized = true;
 
-	queue_delayed_work(system_power_efficient_wq,
+	queue_delayed_work(system_freezable_power_efficient_wq,
 			   &psy->deferred_register_work,
 			   POWER_SUPPLY_DEFERRED_REGISTER_TIME);
 

-- 
2.98.0.rc1.299.g237ac43ce3-goog

