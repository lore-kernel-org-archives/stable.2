Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378950;
	b=totpHUBbX2P8wxO9P7pFY/UA2eLW1lnDejyLvDJFDHLIAvHILoz74VQOSARG7Zh2i82t
	 y1Jv5ajxdediDKNI2Bs6BamKbinjWrY5xpm2izCL6CJoRT3PJ8icj94fkrfDDkrfSlBbM
	 YHZjVfjczQm6/QbHAkKFMQ+TMjQF3xiC7G6acEwB/BA8qsOlBW4J+b739LNDKlspVOrN3
	 7TzyoSovGO/mcMceA0yzcswQQKbs7zSm4KGQhRx/ibBxX+hJaXe+q0gwFeQfLNqV7zMIF
	 n3KLwm17Q0Mky+BTzGdgx0nDc5X7Ks0ubXlHI8fTor2pLpxtlmJ5qrUvaItjCmetyGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j0DZLXa8gzXwy/KIRZu/XTXM9BMoUaCyXQ+odhDjd8U=;
	b=Ql6iInZq6+zBkU9C6DgW5LijtMemYwMpX5NwVxfjqB5lDnYGLQfnshYyfe79KweVOHYV
	 D50lkwe/GWHlI++xaTEJjzfX47OAIsEqBSpnR1HYvS2NaeZSqxXQYveJ0Hk1UW0W6Y4x5
	 StdcVUQas7avR+p/jW9F5/F6l0yrl5iFesIhpLRUAxx5H9MAWqNIDfCaCiOkwTRb82ULe
	 uapoy8b+dYXTFrUthTTZiL2PmXwyBxdufdHgoNRU7gzX5sdtqVPJbt+6OahF4mEWB6bgt
	 EYMGfOo2fpFMmx2IJyEJHW1881B+SEgzXNs4G+SoQO6jaPmrPmt/tWZAWaIwp9RPdmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRjVTt3W;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AE6606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 10:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2AE6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRjVTt3W
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3866a784546so1080007eec.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 02:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378949; x=1796983749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j0DZLXa8gzXwy/KIRZu/XTXM9BMoUaCyXQ+odhDjd8U=;
        b=xRjVTt3WKCJZS5Ky82XVGSnx6oJD0jGYTC4B2ZkErXXpS6JHBFDk3jt86bhX2TvRVS
         aa9NZIqG2XkPi6KLSQ5eTOUvrfaT5x66gPxuMKzCqyhBpIVezBdEYlFeb3aEEf7W9Uc+
         wAk0xGZAgCGZnHWGU06YrGpTPdWK5EpJZpO5tKrO5aCXgaAULsAfyClT0wjttBHvBuLE
         kEnL67/qforS47VmWrxNc9wTax08VWQcMFFM2XlKPnsBTkmKK0ovkAt7iTqsW0E1p3p3
         NnaLLPuDxbURnSyGEnKctDqkdEBFx+C/iaXJC5ZpuaWOk48nE2yXlzp8wpbJO1Y+Yuh1
         kbuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378949; x=1796983749;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0DZLXa8gzXwy/KIRZu/XTXM9BMoUaCyXQ+odhDjd8U=;
        b=jS0zn5To8CtAfEpZgoPPJeYvo7HwblDmHP0DSEZoMRI7Sz0LGxOPSisQ+lkXMbtAxe
         IzJ83Z5Oo+hk1+mrUNE79acCAAyqDRWy/2/228/Jl5wIeXb6B6JiQBj0QkXLnZI4pq30
         frH9M0w418BwqHO3q1uf3NG/EYMHZC70iMLb2JCmG8TEbbosP5nbpoPNNSe4apeF3qbB
         XF9JqR5IwOXj1KFWVvM0mAnSeNE6XKZIjwsSyVE1FtQm2K2PDWaBSXonF1AoK6SIFow6
         lfjFh+dCJIK0Cv5J6Gy6HEZgC5qaxewrVEw7oDilaMp3J/tU6MxO50fVBKR1y93PMnMZ
         XLhg==
X-Forwarded-Encrypted: i=1; AL+hErFgh5A0iHDMT06uzObbQMXjR2vgZ52M1990h2+FBaTYt+fJwdjUxusVoxQroU1uWCo0X1siE/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ptFAGjLDTMGRyepLlfIeKFhIfYUJlWEMFEV/lhu+uuCuWm1+H
	VRADS+EDLq6YeQqWIxTq55phbURzmjTKDUaD+cyVFiid1510R5eCIyH7bVkEKg==
X-Gm-Gg: AZFdTZd8GbAMbTy5GWiJskWzN45mky/l7Eoq7EkbcxJQB9qaKdIZeMlt4dA2cbJadaq
	FhyqGZlLjTXM/eN0O2Wcfn/JZluEDe1gYc3ajamJKYOZ2EBUAYmGx/M4U+B1Oz+Ypz4m3cjFy7b
	twAX+niUwTtLR4aGCBsRH8QRwqSegFnK25sz/fodRCZd28lXpbDriGoePZ3p0GF5dymCLWVwQfQ
	wdF6UOw5a3ruyGmdct1OnhY0TYqdqhGlKF8kdHlMLpss8o0Q+BBjjbPoKGdfBss8RuO87cmanLB
	urFslP1rAqHtjJnIML8O5UumKI1Ms6HxQ5aeRVuU6TzOQB/LMedTCF+enhKj0RX6DMRb0N+KiIU
	VgrVDsau4ce+KzY8zf4kDTp6lJ4qZechL7MgAZeUVEyBOoiW/xSmu/V+PWYxL6jp5lz/JhyXOxC
	tPrdFrscJprTIjdfu+rIjqyFbI/qthd2ZHGDsJ0WApKPUjKt62WnVZSFdzuWvsS5bOZMKMbBjZD
	5yhoRXASwtfebXcYG9rQ8DDiJuq4Uha5MqkeO34pGl5O/m+1mowpZWo0SqozQXMEDmAoqSCT7xw
	svNslJim5o7ENNI/XXw7swOZWPNTbuJ4tAEtOV+Y8vA6zqTxrTEfT6OzVT6YqNM7dl1U5VhtSnh
	rL8q7sddircMxzv8uk3yQ7vqhzeUhY2/83lpatEI0HKaE0T4MIvKDfVlFDq1I00dFLY+Sfg==
X-Received: by 2002:a05:693c:881b:10b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-3875211c1a9mr1731377eec.24.1796378948852;
        Fri, 04 Dec 2026 02:09:08 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:8d94:d81a:c8e8:49d9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm6358648eec.15.2026.12.04.02.09.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:09:08 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: typec: tcpci_rt1711h: unmask alerts before registering the port
Date: Fri,  4 Dec 2026 07:08:47 -0300
Message-ID: <20261204100847.45323-1-vinicius.eduardo.pedrosa@gmail.com>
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

rt1711h_probe() masks all alerts before tcpci_register_port() and only
writes the real mask after devm_request_threaded_irq(). TCPM starts
looking for a partner several milliseconds after the registration
returns.

The ET7304 (RT1715 compatible) does not latch a CC status change in
TCPC_ALERT while its mask bit is clear, and setting the bit later does
not bring it back. If the partner shows up before the mask is written,
CC_STATUS has the Rd but no alert is pending. TCPM stays in
SRC_UNATTACHED and VBUS stays off until the cable is replugged.

On a Radxa Cubie A7Z (Allwinner A733) with PREEMPT_RT, a source-only
port and a sink attached at boot, 6 of 12 boots ended like that. In each
of them the mask write finished after TCPM started driving Rp, and in
each of the other six it finished before. With this change 0 of 12
failed.

Write the mask right before the registration, so the setup before it
still runs masked, and drop the write after the interrupt request. The
interrupt is still requested after the registration. It is level
triggered, so an alert raised in between is handled once it is requested.

Fixes: d6b82dafd17d ("usb: typec: tcpci_rt1711h: Unmask alert interrupts to fix functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
v2: rebase on usb-testing, as Greg asked. The context in probe() changed
    (cable_comm_capable); the diff is otherwise the same.
    v1: https://lore.kernel.org/r/20261126195059.1139494-1-vinicius.eduardo.pedrosa@gmail.com/

 drivers/usb/typec/tcpm/tcpci_rt1711h.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_rt1711h.c b/drivers/usb/typec/tcpm/tcpci_rt1711h.c
index 0fc583077078..a5688876a06a 100644
--- a/drivers/usb/typec/tcpm/tcpci_rt1711h.c
+++ b/drivers/usb/typec/tcpm/tcpci_rt1711h.c
@@ -338,6 +338,15 @@ static int rt1711h_probe(struct i2c_client *client)
 	chip->data.set_vconn = rt1711h_set_vconn;
 	chip->data.start_drp_toggling = rt1711h_start_drp_toggling;
 	chip->data.cable_comm_capable = true;
+
+	/*
+	 * Unmask alerts before TCPM starts looking for a partner. The ET7304
+	 * does not latch CC changes in ALERT while its mask bit is clear.
+	 */
+	ret = rt1711h_write16(chip, TCPC_ALERT_MASK, alert_mask);
+	if (ret < 0)
+		return ret;
+
 	chip->tcpci = tcpci_register_port(chip->dev, &chip->data);
 	if (IS_ERR_OR_NULL(chip->tcpci))
 		return PTR_ERR(chip->tcpci);
@@ -353,11 +362,6 @@ static int rt1711h_probe(struct i2c_client *client)
 	if (ret < 0)
 		return ret;
 
-	/* Enable alert interrupts */
-	ret = rt1711h_write16(chip, TCPC_ALERT_MASK, alert_mask);
-	if (ret < 0)
-		return ret;
-
 	enable_irq_wake(client->irq);
 
 	return 0;
-- 
2.43.0

