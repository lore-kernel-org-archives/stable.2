Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529280;
	b=HTnYJ4CTsQP2VmB8+HOlAf7TmlIHPOfBdPioptEkS3kA+IEqj5Z/IeJYQXp9olb2EcJL
	 kW7zT+Dcl3N/rztkMW32Jmhd+Xdn5tS6FS70XM5cGGzXiQVjmbsiMi7UehfjFN/ajJTpm
	 wwIinHluiYo3K3/5bHXiG+3NEk1mdJkOV3yRKpg6AAmoRBmJNZx30Hz2uqbFZsL9ueLCk
	 91NXD+wWx7jSEzB1bWeS/V4Eb/RHXWtpBVR6ebKApNcLQbVoQWGmAOwRfm6o4Cox4zNgP
	 FRojDWBpckijlLwW2FoxdKHrIPdbgoEZIivm8Wgv1GxygvtRcN0nKiheLWObx414Flg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WKR3apMBGCMGcbU/mBfxQsTxXu2yAiVHc8b/s09FgBM=;
	b=KiYStgTF4BpqjQGwOYZU2VDshyDAT5R2uTqq5KdiyPdePFPNxTzpIjb3RsQc3RfXLX1V
	 6uPlUFyMXRXbVkyQO+xocb5L1cf8FOe+rY2lmh109agCi85Zxs6Y2esjRxLg6jiZ/Y76I
	 mE4Ln6ij4LyoW00K4VB7T8oxfjUEEVOzjLG6AGhq9qG9nlP3LQHq1OjHlKErsWTlwYF6o
	 8H31nWH36HJGdZtDN8l4f/Hm1EgJAMBLS+IwNMeCbY4scxoDm7IwSPj4HLqk1GqslBoCo
	 YKyLyYbCBD4WkBIFxtvbHhr0LgaE8Xx9uDSZmv6gPR1mC3lTCAkKbOhqvSB1GgKESzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QL7WuEDa;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B41606A693
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B41606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QL7WuEDa
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55ceef2408so152612966b.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797529267; x=1798134067; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WKR3apMBGCMGcbU/mBfxQsTxXu2yAiVHc8b/s09FgBM=;
        b=QL7WuEDakftZYHt9MKNMO+aKoUxAipE3CJNjakae8rpxOZ5IuxkNNFy53fQRwY+21u
         D7zmOzJj2dsh01Jn+FgwykNMwvpOTFpTOdOto7+ZAsZPrTDtUA5yFvAsNQ4zvsHlX9Bo
         eLCBMCDUkPU6xmQ8lZ+mC9LDN+UJq8iW5vVl6/BvQ1cqk28YW6HDA7dPppXTagFn/Gw8
         ApTKBJkPz3BqoDcxtFnRg3nyCjWdFnBOTMYHQV9wvzvm7UyInjtqH3Rntc4Rg+0kpQux
         skCMHS/LTV5Vh9LcNc+O8CQIFnldf1xjHLukVodED4xufrvom5zTr2YnRl3zxuhbDsZ0
         +GOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529267; x=1798134067;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WKR3apMBGCMGcbU/mBfxQsTxXu2yAiVHc8b/s09FgBM=;
        b=O9aQ94H7rci9CLRtTny4Z41+1I0lx3kZB/hDuF3OyFRwk33eWFU/OwTH2HzsPiWo5S
         Q/4qTuWWzpFNuIqzMKMzmKqjOQJ/joPpHIB7nTPp/v19GA+zjd5GFYvtlEwqlj0zxUii
         aSrQsqEuTuSzNnC0Nr/M8VuJZD7ZDqPdv6IqPPVDq8/1MwLRZjYz1RdisAThEIXdYk/3
         e9KJe0LsYIm/RH/LBL4JKPSinvb6+6imXYvlGc3oBipmiqXLCt+gtGE0CDxMvDT3s1Q6
         y3S+N8eQWqwXHVHk5RckcBJ1T1w+t2+aP+IqjMZYWF+YYOyWdVP+mjLRFe/5it5dpynh
         QyiQ==
X-Forwarded-Encrypted: i=1; AL+hErFabPx7T+Ah7f6HI+vP6x7EBu3Esfzw9ArlaGFd340e/8rh1I2JZ8Mg3jTChlTaRLEWenpPf7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJYq0OvvSWVBItd488Jwg1tQts2HZ5DrdPnmj/sHiBPHx5NqWN
	aMBX3Hbobapq5ZZxl8zKeG3zxLipuagDvAkLGL6/IjY13DdmJuLWtpo+wBD1BANgpSM=
X-Gm-Gg: AZFdTZfTlkfdqXxFvjXCV4TtTU16M/3GLA3/WpPpU3Ypfxzxbv8DiGgu9FEcNIrnNJO
	DzB7qBplL3/ovjFb2DczB3fNYP9xlUEOWiQTpCl3UpBis91bEWUCWrZ6ALS/sr8wXYGbJmp3FPR
	G7GfruqvCCBs0gT7Sc/v07UwnPOhgodkrGGS6uhvLDZbL0NA+D7ROe1Qh8dXbPGgeCaGKAN9/uP
	nn4ik8/DX2/rUKNIy1AfnQKFUB+dVi7dmUGG+/CjwvfxaJi9fkXK0Yqmln2g9tQI7d7Pxuon6ha
	dpShKtNCTCzoyK7GYot18Qs/B3/R9GkVhb9KfcmtRgBIATJBPoHg4z9CocfolWT1iAVDfIoKU4h
	vPSrfNbFjyRhbWWKNrkmPY5yYK3BW28qouRmHeBa3/ELF7gTlmqOfUvPHAJxwx7Nu6h8Vap4N6O
	IYIk1s2Ejf+xcFqjQJQ/w9XHLn86WucuOH1ggXSd8Uss411oK9DgzAkEPA7kGIgF1DtNZZPri5U
	FHBnUj6WLekxdllxVb6Gp6bA7+TICv6sOUJRbMAlXGTVH8luLR6G1laPzquKQk7/KXEybiwmWhu
	HPuwoLbAoDU5ccwtLQp1OiD7lfoZzjs99EMbpreHtZnx/WVe9vJgnRaikPTSd3GPZ/7ll4zor77
	SHovpBp7bAkdOzmw2WbRCFrYHCRaZ4w5LUSYnFKA=
X-Received: by 2002:a17:907:3d0e:b0:c53:8d44:8acf with SMTP id a640c23a62f3a-c56a3758d24mr194144466b.27.1797529267543;
        Thu, 17 Dec 2026 09:41:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm196325666b.9.2026.12.17.09.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:41:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 0/2] power: supply: core: freeze async work during system
 sleep
Date: Thu, 17 Dec 2026 17:41:04 +0000
Message-Id: <20261217-b4-power-supply-freezable-wq-v1-0-bd9b8f95ec74@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIALAeJGsC/yXMQQ7CIBAF0Ks0s3YSwaKJVzEuAD86pmmRsVZte
 ndRl2/zZlIUgdK+mangISpDX2FWDcWL789gOVWTXdutsWbHoeU8TCisY87di1MB3j504OnG3nl
 noott2jiqRS5I8vz1h+PfOoYr4v170rJ8AAuL+E+AAAAA
X-Change-ID: 20261217-b4-power-supply-freezable-wq-a5a51c5c4f35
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

Both patches switch power_supply core work items to freezable
workqueues so they do not run while devices and buses are suspended;
both carry Fixes: and Cc: stable@vger.kernel.org.

  * Patch 1 stops power_supply_changed_work() from running while bus
    controllers or supplicants are suspended.
  * Patch 2 prevents deferred registration from contending with PM
    suspend/resume locks or arming wakeup sources during sleep entry.

Problem
-------
power_supply_changed() queues psy->changed_work on the non-freezable
system_wq, and power_supply_class has no PM callbacks. Any event raised
before suspend_device_irqs() (or cascaded into a supplicant via
external_power_changed()) can run into dpm_suspend_noirq() and hit a
suspended bus ("i2c: Transfer while suspended" / -ESHUTDOWN). The
reverse happens on resume when drivers call power_supply_changed() in
.resume() before supplicants or their buses have resumed. Per-driver
disable_irq() cannot close this race because synchronize_irq() does not
wait for psy->changed_work and drivers cannot synchronize against a
supplier's changed_work.

Edge cases checked
------------------
  * Wakeup sources: pm_stay_awake() still aborts suspend when
    wakeup_count/autosleep checks are active, then relaxes on thaw; on
    manual suspend, changed_work runs and relaxes after
    thaw_processes().
  * Cascading & unregistration: freeze_workqueues_busy() drains
    in-flight changed_work before dpm_suspend(); any work queued once
    frozen stays inactive until thaw, so cancel_work_sync() in
    power_supply_unregister() removes it without deadlocking.
  * PM callers: no in-tree driver calls power_supply_changed() in
    .suspend(); the six drivers calling it in .resume() benefit from
    waiting until all devices and buses have resumed.
  * Hibernation & CONFIG_FREEZER: hibernation freezes/thaws kernel
    threads around dpm_suspend()/dpm_complete() identically, and
    system_freezable_wq is always defined.

Tested on Pixel 6 (Oriole) with max77759-charger and max170xx_battery
on i2c-1: a brief CPU load before rtcwake -m freeze reproduces the I2C
warning on iteration 1 unpatched; 20 consecutive cycles (+40 charger
IRQs) plus a /sys/power/wakeup_count cycle pass with zero warnings and
all wakeup sources relaxed.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (2):
      power: supply: core: use freezable wq for changed_work
      power: supply: core: freeze deferred_register_work

 drivers/power/supply/power_supply_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261217-b4-power-supply-freezable-wq-a5a51c5c4f35

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

