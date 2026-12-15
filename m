Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353716;
	b=gFj19bZD+AaFhhDsyzlj1SPcrH3gEME0ll7XF9bfScGM/2jR3G7czXoXDgpqNfevqXUl
	 bPP0RdoG0rzoFzO9HsG079j4Zoruwgw6C4zPcbTJfWNFnjgdwknrJJBoS/zae5KjbI3/g
	 ROK4WuKqvKlh8GeOPlaIgeQhzd8n1Mtk+wfIG/pqYIKtGFbLICTBkj7g0PnWjeE9txsvl
	 cKhGVJWtSVs92Z1w4vA/GkyEkS1qycPm7lT/pacDWx40XU2rkAZ+3or+ADw+rCRHuR8ER
	 7uglPxri6ygLsd1TWI+Xk75hcXfkNqpzoZYCbTc7jSsJNUByvC7nZGFOl9v54yXVIEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353716;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2saTUiz2ZgCn4HwI+d20SPOLOyV8JMdO4LDXUQs68iA=;
	b=0B62Xvyjfsq3WMKsAaTsEklOPsbnlHngBVsS4rtYRnRBi9rYXp0iw3urGfVvnSLpbfL7
	 +vGfPAh8OCtOmGzEUJ/X+Ivsx9DhbIaTj9Pjbh2wfmOt0rWd5NNLRIiYuZJdwaBdE33Mc
	 v3VSc+MF39MrQIjOh/HDhVRZg9octpHvBHiTlMHlHZULS3IfCUaR8ss93LbIpME0fPtWC
	 ajoMv8NfvrJn41QORIHVbtDpdCjVWqyf6Qfku7+gGtciV69ywC1O2AvhCMgx3r0FR1Ap2
	 st4Sl2TMCm1ym6odnUDbLUmmit0aaDhKfPxV2yG+y4RTFF8f4fiTiJiqh6qGFQQidYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Sy3skPl0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74ADE606A322;
	Tue, 15 Dec 2026 16:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74ADE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Sy3skPl0
Received: from pengutronix.de (p20030102af17cb0001c2620096965fa7.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:1c2:6200:9696:5fa7])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 93E03205A9F;
	Tue, 15 Dec 2026 17:55:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797353709;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2saTUiz2ZgCn4HwI+d20SPOLOyV8JMdO4LDXUQs68iA=;
	b=Sy3skPl05hx/wgCm7dTsAo9Ple5TpE0anf4ktrMZzJxSk18I7YH3cSJ17zoL43ahzybsx5
	kOUVkfk88+NgNAefdEPAElSty+IQD9nmI27qcYXZvYhN7CLV54WYMdpd12cEVo3xysLkbI
	Ruc3hUMEBnJBL7HGAIeFn1kIC4iWn5peZojAcc82f5C/1DXMhwMf3gfBQ9Xeg5mzxS3dgc
	JychVz5PypLkN2gZ5hvl4Mx4tuIRNaVBo6N39xAC2hFnSB2+BfqqQ8eibm7bHqaVHYrV+j
	Ocj1g0C0iYaDSHMODOeXL2Ctf2aRcIdqpFMA0+Dx1NY4UFG7JfmPjMGEa9Na8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797353709;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2saTUiz2ZgCn4HwI+d20SPOLOyV8JMdO4LDXUQs68iA=;
	b=TZNV/RpzoQsaPgOKOZIpR6TfIVAfk/JBpaD5xpbreHlV3SdtOR8sfiKgPMDmA9K+Vzsp6x
	e991prfJWYRX20GpU6GnfBNKAY3z9q+fiiu/Qo2VXt01zGS//8Up3P7oAqN44nBwwKzgBO
	w7RMCsMpkgcG/uqvYB7xKe/C84uA3y6lo2S0LVynDa6hIxWn9tC/uQTPT53vJTziy+QDJ+
	Ya7KXFjmUunxNLi1xgWisFg0SW2RrkoM3+h7lz83j6PhFjRp1aQKWvRiacIoHCM4mIc86M
	wNKba8qi9H+beAQaPVtrwS3+iAyI8erIPK17qNgoercNqj2nxAgiY0yBgC3pSA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797353709; a=rsa-sha256;
	cv=none;
	b=er26VbqMfcRKwuWHFKM9mksNE2gkv+IddtQM1nYWOw3dYp1buTiE6eA5NFVhKWHbWXvETK
	EOMTEzpgbhy1+sQKVFYRQQn82uOs6U7Kq9xfBdZA28okjUjUYd+sQG89omEPNjalMZK5q3
	KLUdVTUrJAzMhGar+rkazMc7CZmnDC9GxpLimB9qnYmuc0Ho66R1GBN0WVzW1tvjODgucL
	4as3leNRE9QsyyFiaL5FO5vcwQDQb8E9vnVuCO+5yvEbmm187ncY/MEXQgXmJUzxuS4QB7
	t1GPLl1Zbd2pNB6NW5NmSKKWkx3iikmmte09z5qjo6yGsbcyqo8FgjEw0p1Psg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 17:54:53 +0100
Subject: [PATCH next 1/3] siox: siox_master_register(): fix master memory
 leak on registration failure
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-siox-fixes-v1-1-dd1090dfb875@pengutronix.de>
References: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
In-Reply-To: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
To: Thorsten Scherer <t.scherer@eckelmann.de>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@pengutronix.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Gavin Schenk <g.schenk@eckelmann.de>
Cc: kernel@pengutronix.de, linux-kernel@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, 
 Guangshuo Li <lgs201920130244@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2168; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=8AurJKI3dgMvcce1wsVwH3rdvtQyjCLZ3tdfoOsQMF0=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWLHii0Nd3ZkP/+fzAa5cT+l6VbdqXoHjRpOR6a+tMC
 X2xlzwqHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZjIT05GhsZnEZ3Z74QXWR+/
 u7b9uk/rLlO+RTIOl+Z+jrf8eJRZN5uR4XWQFXOiX2qv9MJEJ41XiQGXz9fc/Pszf++0B+udftw
 TYwMA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Guangshuo Li <lgs201920130244@gmail.com>

siox_master_register() takes an additional reference on the master
device with get_device() so that the SIOX core owns a reference until
siox_master_unregister() is called.

If kthread_run() fails, siox_master_register() returns without dropping
this reference. Similarly, if device_add() fails, the poll thread is
stopped but the reference acquired by siox_master_register() is not
released.

For devm-allocated masters, the devres cleanup only drops the original
allocation reference. The additional registration reference therefore
remains held, preventing siox_master_release() from being called and
leaking the siox_master allocation.

Drop the reference acquired by siox_master_register() on both failure
paths. On device_add() failure, kthread_stop() first lets the poll thread
drop its own reference before the registration reference is released.

The issue was identified by a static analysis tool I developed and
confirmed by manual review.

Fixes: 2c12932b8e65 ("siox: Don't pass the reference on a master in siox_master_register()")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/siox/siox-core.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/siox/siox-core.c b/drivers/siox/siox-core.c
index 3e8f3b6a4555..ea1ef0a5c991 100644
--- a/drivers/siox/siox-core.c
+++ b/drivers/siox/siox-core.c
@@ -753,14 +753,21 @@ int siox_master_register(struct siox_master *smaster)
 	smaster->poll_thread = kthread_run(siox_poll_thread, smaster,
 					   "siox-%d", smaster->busno);
 	if (IS_ERR(smaster->poll_thread)) {
+		ret = PTR_ERR(smaster->poll_thread);
 		smaster->active = 0;
-		return PTR_ERR(smaster->poll_thread);
+		goto err_put_device;
 	}
 
 	ret = device_add(&smaster->dev);
-	if (ret)
+	if (ret) {
 		kthread_stop(smaster->poll_thread);
+		goto err_put_device;
+	}
 
+	return 0;
+
+err_put_device:
+	put_device(&smaster->dev);
 	return ret;
 }
 EXPORT_SYMBOL_GPL(siox_master_register);

-- 
2.53.0

