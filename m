Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195298;
	b=gVUHGcpeP/5ntrMfDq/ZHOozrjbjjdee+dfPOsUuwt0oEw1ql9zzHCFGmwwOGvR2E0NB
	 97KnN1NyvV9i4Je6JVA1Mdwd/fTLBBapfie+NTadmlpPuJ1Q5T76nTU4u29GrMAdCjPiE
	 68NpsQRWops8aofiHvAAqPmlYj02wd/VSSPsqpH9gTy6E9vev1AJxuxDheA4AoTNWyRie
	 fvK/3v4PSL2/DjCtHzEZe4qd5NJMtYtXRN+IVqeK0qM/5R2+bf+waNUbUfB65+6yGoe7L
	 JraCf7IZlVvQkKt3Q/6d2d2W1vwvVlYYLCf90M1oiG/Wuw+0F3lmucMVNf7mdYk1HRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
	b=QH+1Y9/Q/15YbFJBse/RQapOzMg/EqsVzq8ncswBx6uXgwi1w99WUhOy9Wfd6Gl/1dRK
	 EFBg7z/CNY02i/R7m44WSGqNkA28iuvZupeuhO9tFX726aSOksNVwT3XQHvudJUFNNMVN
	 bK+ngW6um4asIgBTZ5EPvAJn0+U9ggPUxqyM9SHvEXS4pXi/PWSJ/lmmnwOqxBTNxXoE3
	 xFvD//sj8JpHSc1af3CLKkZG/GmsW5yyibNHXzgB6OuKZAranidjrzU0Dx0NSAc23FqMt
	 9M6E1JalDqLkRfgsPVT6WuOyIhW9QHZ/2Er7Hr3dZ/EoS/87M2KY3S5LowNW1SpDnKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZ7VsK4u;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E874606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E874606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZ7VsK4u
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1925193f8f.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195295; x=1798800095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
        b=jZ7VsK4uO6qxLe6bTqnKuHFQld5ZbMckfqtLDZ3lYfQgUNOEI+F+nE93koYICh9xNC
         yxpoYeqrZzNZkhZ1fJTRCLn5zQSrd3/Yp+t/KKwQ4b6ioa8tapSwjw4u0S0LTICQpBgp
         nZqz+Y0cCfVJkYJhJpUw+ZZRWt/lrpYLudZfiFOhClnoDGfTz8dSnxEWp0VNU75gFEFv
         yU/SoLU9bQiMPNq9EyvQ0LLLKABjsV9uvcoK0iLY27FVELDi98aAXPbU8wgjMbkriFus
         I338u5Zzujy5PesHrzKCKRfQRRSEmEBd+i1Z6J6Nz7pjyiUuYrTbc1liUhsgslCSvm5/
         2GUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195295; x=1798800095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
        b=He4XxYMyKQIVo5aVAUY97fpUmuRZe2MLTzfsF8Lb8/sx4RQXqzuOgZX9xgXsxNzGRJ
         HfMAicBSf+3RD7rEVWmycT+ZM/D9bZzKdlp6598Pj8ryw19lDj4ZEI8fwh/MmacxG/xN
         VPi1YitCbpSoEwt5NZqSbdNATcQ68CPzJ1HzwtJca/7Sx4WubevINrsqVa/ZsmfOQutN
         emMO+QE1dYIifQjm5s4OooTItb7ngdtYyVPtcThfgXAzSepvRezfTAJ1UAklghVaWFPb
         VnREb1xZqemf6JTlXKV1dK6dYW4R4EWWvgvIYXFzDID2jgv2bTARUYiHFUVzXPIlFd+4
         YFWw==
X-Forwarded-Encrypted: i=1; AL+hErFXiks9F2TmrM+ezt0ghHsD257yQhLCRTYpiN1ZEpzH6vxu2MSx0DlengfZW/BWiV6skIPn4w0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLKHTyWm49BezTSc41PsuT071Ew5ZipxLYonsKDPpeInRIsSkU
	pqeMPhKJzD6WshgEWIvtACmW+u/hfAcU1NRUs1hS1aRYQLPfHbZK1C5g
X-Gm-Gg: AZFdTZcK1mj+FmpCImnLCX+Janvnu0UMpB5lBj4077JEUauILMyoARLcOsQP/prgyV5
	xnBeZlvubkiEAh2ki//TUI8jp6WYRN61he5dXBJS74YFmRMAML0GCeF8BkJKvX4EZwG6N+4Y2A5
	AV8T3fm41CwcRr3VWeWLum+WGUSztM88U9Vt3pa6hx3HAKz4dDRStwG2hMgthfI4aRqWJSPBCW2
	BZQEnUHfQiseA9nkgjDFcxQrBekfIeKzovsLlbOl/oWwdoFolVIAnU5rvjailiAGHpvW1B46KPt
	QnHaPYYYzL6KnvQpBNon1UuAihD2XotqfNQyzWM5cuaNHQOg986aI0svmZVHEDGHyZ6ak26MkqN
	Kjyvx5pEUyCWjPhMsodgXqwYOBxEBJxKNz0E1q6tWyrRcUW/fwGwJnZ8LTpCwWq40HlAJLgyDoA
	sZQGO1JLrl1BybAP21+WQVQDDGWjJdY4vn1/PPXoN8c5Jg8eDvaKyvf2f59CxIBpWweM580dC88
	ClF9/H0NaZRPJHOmLGBMAOCZf/wG4jA+VOvBhCV6/zU9kjV2cLtzY6GZ3yHhvWoDf7DJk0QxsM9
	cmyMS//pun0h4KM3bxmrG1W11QPBBchTxSYlDud7ODHYgzzg5eIrM3Edyw+DLxbmLSqTg97kpfz
	P0w==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr200767375e9.24.1798195295167;
        Fri, 25 Dec 2026 02:41:35 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:34 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v7 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Fri, 25 Dec 2026 11:41:31 +0100
Message-ID: <20261225104133.1249134-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v7:
- 1/2: start leaves the state idle and clears I2SR_IIF (Sashiko)
- 2/2: keep the NACK in the state instead of i2csr (Sashiko)

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 75 +++++++++++++++++++++++++++---------
 1 file changed, 57 insertions(+), 18 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

