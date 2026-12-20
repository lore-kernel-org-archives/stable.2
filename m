Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797736387;
	b=KcuXzlWKgfJ+7u809S9jjE9OpD5jp1tg4B8GlAADrptaULRhopEl1L8fr+4nDaua/9cO
	 uC+jJUUCKjRmLM98PnRV13U9YWXyM72BVGFmqzBG/vvOQ66mRq/c1OKZUwPyA9DdjJgtB
	 yQKo5ED5yB0U0wcFPdFpPvhVdeGrN1XMMElHsgeG09YGutTeVac3+/mke4VS7B30AsBbl
	 gnlnTJEvU7BWcKvdXpWw7ErM5BU/9aBv3SsXRzaJ2H16zNZ6wfVRwMCP75x9EhgDy+fZJ
	 PHg7si+45eMmuB0HtcqH/H+/6IZdKL+o4pc3BuYA8Dfp9V4LMWCbUUc3uVUAANTGqNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797736387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UvjJt1o92r64r+kxdruRB4UDpmJ9qTFR2tbhpJrN1pU=;
	b=hVUoHrqTB2Gbuc2l43bIZldGFwdHfITRAECWEDVcR/9e5nO5DSRMpo1ABnfww/lh3JLr
	 bnA0svIK1HD82qEFJeD5+xQGAxA52vAgdAJRz+PH6iZjhmKsTm8NjpW7wkZeUjYWWP05R
	 28yrF2td7hdYrIKK+w3AeCQu4KZ5hb0TpHK+2Z/ZokPOgOSL17TuOFxD4PMl7U6CrchTk
	 dqW3t67r1vExr0sFiwpjXfhG78Dz6x10d9XWn3RmHJMznJlspWlMjCATOjDsiZD8neLgJ
	 Qw6dMfBxJz+IA2AaxU7QT4YJAhHI4M4ooXUhZIHC6/t6H9bzimA1EIcMOoT+6Lj4qAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKby1tTL;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFB9606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 03:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAFB9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKby1tTL
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7dd7a49a38eso1262023137.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797736386; x=1798341186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvjJt1o92r64r+kxdruRB4UDpmJ9qTFR2tbhpJrN1pU=;
        b=jKby1tTLSNeXmG9N6F+VZZtj+mg3EmqQmWpvEYNX//q+A2VjnEBECejpn1e7zzMAwF
         bonhkwFat+luDhA0cmwa1uczQYjMu23kRZaApzlFWOJQaenJQH0KZl+flWxdVtWzlWIA
         JdBbO4R1YryDYeEsVX0Ob/T6WvzOIf4GC9RV2AJ3LGqJ/65i3fquoA1+PK39xnpInxkf
         G1aT2Aw3flj9hZiZ2RhbvJf2L5w5aSN2kaJaOP0meDytHLc7T3w/dobaBDNLz/0YUtkB
         mbAH4nIFo4aWPLXfVrBOccansjqjHqW0g008j+fjbVvUXe4eQCRVxudH+wydaueCruCh
         4/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797736386; x=1798341186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvjJt1o92r64r+kxdruRB4UDpmJ9qTFR2tbhpJrN1pU=;
        b=BYH5uezWa2JSLLcFAut/GbX2KUk+z3fhi3CvfBjA0ZLMS4zBfQzOzD46XJiND7xs0N
         i2uZTa09ok1/YVT0Lcu/3zlG1sOV0oGTkhOkmAUoHAPaVWmNvKoSLWVj9JMZxuj3tX4L
         PvWB2ohOM6JvmT2FkaRbU+eFutPNK4qjKLGUIPFWTfSunXlwLU4/8FljiOs1umyLbSrZ
         o4PfbZ44dzPqSz2f8zcwbPfWpeXfDC9VSE0du1Kmlie2js5RGG9jF/vJ3n3H4AH3Ealp
         kUMtbfF53GlhRvDp54Tv7HgfF6Ucs8BvKMxTrG6mx9w3YE/LUfcxMByRPk4HWC57i0zD
         M8+Q==
X-Forwarded-Encrypted: i=1; AL+hErEdvvhglzzmcz25S7N7gVTS8q9vNQn2iMwg1qbNXKW0Wb05q37LrjmiqJzQy9sFlvhDAUIf/s4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEUyTe7iGD0EiGdS9r0WdyzV2O5OVMmiUnoXQPakOBY78UQGZQ
	On+pIZswjQxQNEEXnyUwG3CR7WSBz/2j8vRBJIoR6pqxVdS8pzzZUANaelMc4OyT
X-Gm-Gg: AZFdTZdRJxyDWUQz+o4bTuR3aj0IJ5gi3dBDvuzMrsEuv0adi1yn9BkgHjeup4CPNyP
	pf+4258Y9/2NGL6HzWk8ZCWJzeYdMY4ROKFJ6PBFaQLO2q++Q4mRUJy6uNFfxJBYKnNB3CciC3n
	YTB2BmVwRtgpQdsZRdroiL58qzJYAkZ8OX2Dqgu1MEM5H6+XL4oPaNHbtvCfnD3/lC5CMWkatrE
	rLjAoJfr9cjVhGqqBTeI6+e4StfqW6bY+1Fq0aF95VODQ96y3kKSuKb0FDADV1vdqEjUOltemsw
	7n5MbmtShaGKfFK4dUeDDi08nps7oBWb8/DD/QAiemSDhe+Awe2kWgfjMmxTsDVg8+oNVLbZ5fs
	qwJgrhSlCsqbszYGEUzICGM5z5FQ0K8uqlvSSQPi9iBsToU+Bt+FFISly1QMZKX0Lb1EObCN8oW
	RcrLKhEpW8KELRNAioSCmg9B4ek/nyZXr9EcJxgEmL+r9c6a4Ktn6gQOhQ+XlPOeSJeON02vPZE
	PqxARwKVIL8rhmeFm8/OZ+IVFSzp8ZirF7Dfwvqq0BfhLUxi1twpFZM+jnph7jxcVlumscVy04y
	xadYWtcDO6hhNDfVtg2t8OrI9oUAnbEP0IWKv0gG6TkQRIxlVaeTSR0XFAmFskPqF+ObeoyNSJp
	ox8PGXDTpfIztCRmMfWDZhdkrOUc=
X-Received: by 2002:a05:6102:3ca6:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7dd908f8bc7mr968850137.16.1797736385713;
        Sat, 19 Dec 2026 19:13:05 -0800 (PST)
Received: from srne0-hpgaminglaptop15 ([179.19.24.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fd4sm755368241.10.2026.12.19.19.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:13:04 -0800 (PST)
From: Diego Medina <diegosistemas29@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Oleksij Rempel <linux@rempel-privat.de>,
	Diego Medina <diegosistemas29@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mmc: alcor: remove the host before shutting down the hardware
Date: Sat, 19 Dec 2026 22:12:31 -0500
Message-ID: <20261220031231.7594-1-diegosistemas29@gmail.com>
X-Mailer: git-send-email 2.56.1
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

alcor_pci_sdmmc_drv_remove() calls alcor_hw_uninit() before
mmc_remove_host(). alcor_hw_uninit() masks the interrupts, resets the
command and data state machines and powers the card off, but the MMC
core is still using the host at that point: mmc_remove_host() has to
remove the card (mmc_stop_host() -> bus_ops->remove() -> mmc_power_off()),
which sends commands and set_ios() calls to a controller that no longer
raises interrupts. Every request then has to wait for its timeout, and
unbinding the driver with a card inserted takes from tens of seconds to
minutes.

Reproduce by loading the alcor driver with an SD card inserted and
running "rmmod alcor" (or unbinding the alcor_sdmmc platform device).

Tested on an AU6625 (1aea:6625). On this machine (HP Pavilion Gaming
Laptop 15-cx0xxx), the chip does not work with the in-tree drivers (the
link drops with an AER/DPC event when the card is enumerated), so the
test used out-of-tree changes for the chip initialization. The remove
path was the only variable: both builds are identical except for the
order of the statements in alcor_pci_sdmmc_drv_remove(). The unfixed
build has the statement order shown above (plus the cancellation of an
out-of-tree delayed work for card detection, done first in both builds).
With an idle card, "rmmod alcor" took 40.9 seconds before the change
(four "Timeout waiting for hardware interrupt" errors, 10 seconds apart)
and 0.04 seconds after it, with no errors. With the old order, rmmod was
also seen to block for up to 267 seconds when a card initialization was
in progress (in mmc_stop_host(), waiting for the detect work).

Unregister the host first, so that the core is done with the hardware,
and only then cancel the timeout work and shut the controller down. After
mmc_remove_host() no new request can reach the driver, and a card detect
interrupt that arrives meanwhile only schedules a rescan, which the core
ignores because it has disabled rescanning.

Fixes: c5413ad815a6 ("mmc: add new Alcor Micro Cardreader SD/MMC driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude Code:claude-sonnet-5-5
Signed-off-by: Diego Medina <diegosistemas29@gmail.com>
---
 drivers/mmc/host/alcor.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/alcor.c b/drivers/mmc/host/alcor.c
index 892a62a19593..61ff2a1e3788 100644
--- a/drivers/mmc/host/alcor.c
+++ b/drivers/mmc/host/alcor.c
@@ -1121,11 +1121,12 @@ static void alcor_pci_sdmmc_drv_remove(struct platform_device *pdev)
 	struct alcor_sdmmc_host *host = dev_get_drvdata(&pdev->dev);
 	struct mmc_host *mmc = mmc_from_priv(host);
 
+	mmc_remove_host(mmc);
+
 	if (cancel_delayed_work_sync(&host->timeout_work))
 		alcor_request_complete(host, 0);
 
 	alcor_hw_uninit(host);
-	mmc_remove_host(mmc);
 }
 
 static int alcor_pci_sdmmc_suspend(struct device *dev)
-- 
2.56.1

