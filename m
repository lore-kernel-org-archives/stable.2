Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662348;
	b=RwFPpJgMfeHe/eVVm81d1XswhPRrMa8U6QyK73qyNHiGI8rO2oFsrIdFMhxZoy+MpQ1p
	 R3UiYzI1zFm1d4y84TWEGn+kyJSSDE9cjdun/1sZc63lSrWbY5H1jXMDG/YMrjeLugzJs
	 ZPYT1lJeNRYsWSX9dV6iSR0gVELqlpKqXdhoscDmZyoo1+p0KOrp8XLA1IAS6z0iyYa5G
	 OrTG/6o/RexM3VZ02kmLaq9UKLIf9kPer489PBL6Z06yueDm6t5Ywl/4jHd3xDoXc8sck
	 GJRY03qXsOWkWPX3uJrf90L8c87s5jm+AvYcrT+Kw40+q6Cj9HpQDWBWbre1pKcKlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662348;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=947nkW7h9Gj7fW9DicHniC3rMrTDAyZwCE0oZk2Ot7Y=;
	b=HABEtt+31ICps7PFKJGiw4En9NmUzpjyVh+aBZMXDtsl1KDKjhhXZD5FYwoCtASsV8OJ
	 txVgydr0E0pZGUXvoiEjVST+Eo/b1s9w2WP37ODBSsFimNc9uOHhrim1Vaj4I8HiMeUoe
	 KOekfsiq2Ih0ex7uMCyiw57VxB7JjdKFZNIxg9TSQMF+iLh8hn+FlKhhJ6xJ+GKX9nFmc
	 w61gzqEY/tgvBaBkPfxeECi1+sdjT/55GeXg3k7wEsBzXskYaq8atP1mNAK+Fw8Zb2B/R
	 pI83esIXMbKSp1LezjOVmHLJj77rCABvuni1xm4JlUpJhNRsLm1OkWB/OvyDr+nSrtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=w2cQon7R;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9098A606A31F;
	Mon,  7 Dec 2026 16:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9098A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=w2cQon7R
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 879ED1A19C0;
	Mon,  7 Dec 2026 16:52:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4C0FF60435;
	Mon,  7 Dec 2026 16:52:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8AB9511EA0C4F;
	Mon, 07 Dec 2026 17:52:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796662343; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=947nkW7h9Gj7fW9DicHniC3rMrTDAyZwCE0oZk2Ot7Y=;
	b=w2cQon7R2e8iohRNNzvBk/gK6vyApEXwFdC5NLvQ/smsUzML/2ePulaP9tKT8XV3FbIVaH
	kMQEBScuDKWkF/dUAcTM+JoWq+pixM/3siG1PoDPSQa28lJmPXO0aFI0cy27VPORRUd6o9
	Hg9Spv9QoBfNbE/lgyfOgqxbxLyL3cG5NasHrQkBjCNHCVqx043tSHXSgUP15Q4GCWtOeP
	5+TVU11yipirJFdammtbRc3wXBppEkdDpljJDcR11NszBR3BJfaKjUofm3oVGIBJJuurcx
	iAmyvHkmZO/F6h/KMoUuhWUwAVqDIycpuQu8DWOrAOxJN48xtIP64Yj4ZZlftw==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Subject: [PATCH v9 00/11] Congatec Board Controller: Add storage devices
 support
Date: Mon, 07 Dec 2026 17:51:57 +0100
Message-Id: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43SQW7DIBAF0KtUrEs1wxgDXfUeVReAhwSpjVPbs
 VpFuXtJIjWuHKks/yDeZySOYuQh8yieH45i4DmPud+V4B4fRNz63YZl7koWClQLBo2MmxBlVlG
 OUz/4ct6VW5FHOR72+36YZCBmE9kTKRCF2Q+c8tel4vXtmgf+PJSm6Tbc5jP3fXnGjOfptdFC8
 3/jjBJk4o6sRmgNxpfQ99N73j3F/kOc+VktSMQKUhWSOHnnLAMnvSbpRroqkgqpXRM0pRA1+zX
 Z/JIIoCrIppAcGsWQsEvarUl9IxGogtSF9BExKUqeNa7JdkHWfIi5LWQIYMB3xM7fWdwsSFVDm
 kJ2wAZS1MaaO4vbBUlQQdpCWjLU+La13tm/5Ol0+gGBbWL6LAMAAA==
X-Change-ID: 20260717-cgbc-i2c-storage-devices-support-b3ee7cea3320
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 Markus Haberlander <markus.haberlander@rosenberger.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

9th iteration, nothing fancy, I just added Andi's tags and fixed the
nitpick reported by Peter.

Best Regards,
Thomas

Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
Changes in v9:
- PATCH 5: Add Andi's RB tag and fix nitpick in commit title.
- PATCH 7/10/11: Add Andi's RB tag.
- Link to v8: https://patch.msgid.link/20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com

Changes in v8:
- PATCH 7: check if bus_frequency (instead of data) is zero. 
- Link to v7: https://patch.msgid.link/20261127-cgbc-i2c-storage-devices-support-v7-0-d0e70fc57879@bootlin.com

Changes in v7:
- Rebased on top of for-mfd-next.
- PATCH 2: add Andi's RB tag.
- PATCH 3: add Andi's AB tag, also remove Cc and Fixes tags.
- PATCH 7: initialize data to '0' and prevent potential division by '0'.
- PATCH 10: make the I2C bus probe fail if device instantiation fails.
- PATCH 11: add Markus' patch.
- Link to v6: https://patch.msgid.link/20261117-cgbc-i2c-storage-devices-support-v6-0-bb070ad3e9aa@bootlin.com

Changes in v6:
- rebased on top of next-20261116.
- add Lee's I2C patch (PATCH 2).
- Link to v5: https://patch.msgid.link/20261103-cgbc-i2c-storage-devices-support-v5-0-ac11f23fae51@bootlin.com

Changes in v5:
- mfd: fix error message in case we fail to get session handle.
- fix I2C bus names earlier in the series.
- Link to v4: https://patch.msgid.link/20261002-cgbc-i2c-storage-devices-support-v4-0-eb42e0f1df59@bootlin.com

Changes in v4:
- Fix struct cgbc_i2c_platform_data comment (kernel-doc warning)
- Move struct cgbc_i2c_platform_data from linux/platform_data/i2c-cgbc.h to
  linux/mfd/cgbc.h
- Use MFD_CELL_NAME macros.
- Link to v3: https://patch.msgid.link/20260911-cgbc-i2c-storage-devices-support-v3-0-594b53fbc5ea@bootlin.com

Changes in v3:
- rebased on v7.3-rc2
- use PLATFORM_DEVID_AUTO for child devices
- move I2C bus and I2C device definition in the MFD driver
- Link to v2: https://patch.msgid.link/20260811-cgbc-i2c-storage-devices-support-v2-0-3efa998e0ef5@bootlin.com

Changes in v2:
- i2c: fix typo in CGBC BIOS EEPROM label.
- mfd: make cgbc_devs const
- Link to v1: https://patch.msgid.link/20260804-cgbc-i2c-storage-devices-support-v1-0-fed38510671c@bootlin.com

To: Thomas Richard <thomas.richard@bootlin.com>
To: Lee Jones <lee@kernel.org>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Werner Gartner <Werner.Gartner@congatec.com>
Cc: mfd@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Cc: linux-i2c@vger.kernel.org

---
Lee Jones (1):
      i2c: cgbc: Propagate hardware errors when polling read status

Markus Haberlander (1):
      i2c: cgbc: Fetch the status of a write transfer

Thomas Richard (congatec GmbH) (9):
      mfd: cgbc: Fix use of negative error code as valid session handle
      i2c: cgbc: Use real I2C bus names
      mfd: cgbc: Add I2C platform data
      i2c: cgbc: Use platform data to get bus ID and adapter name
      mfd: cgbc: Use PLATFORM_DEVID_AUTO for child device registration
      i2c: cgbc: Add support for fixed frequency buses
      mfd: cgbc: Add virtual I2C bus support
      mfd: cgbc: Add virtual storage devices on the virtual I2C bus
      i2c: cgbc: Register known I2C devices on the bus

 drivers/i2c/busses/i2c-cgbc.c | 164 ++++++++++++++++++++++--------------
 drivers/mfd/cgbc-core.c       | 187 +++++++++++++++++++++++++++++++++++++++---
 include/linux/mfd/cgbc.h      |  16 ++++
 3 files changed, 294 insertions(+), 73 deletions(-)
---
base-commit: 93360adf279353f5518e4afdc79a67c256dd352a
change-id: 20260717-cgbc-i2c-storage-devices-support-b3ee7cea3320

Best regards,
--  
Best Regards,
Thomas Richard

