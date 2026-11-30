Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048901;
	b=bjQGrajcPwmQ9odbUw29x7v+iJEr0QQAI7i5pQ7UeFrIdQ4Ft0uMT9wqcODNvLlnmB+d
	 6Kw27fHQoBlmiKxLMD5hZdQkIC4chSWTgqTUcCckJDbxiWVGkKtNQPGfYIo22MtjheupG
	 g8QE8PH63W42OLexczv0cDOgS8pD+YMoFN4reqFguAAyngfO2EQGyKtdrZYXtyonlvhJr
	 rGk6iNPlmM2U5TZFlxWyTA+oP3YlAynCLy1dgwKlWm80A1R820ntt8PQ7uOjSuzckKWPG
	 hQQiKBtIsjbNAYgQvdqhzuZTDKbK3adjoTk+QL4YjLKYibBLmw6kyHeBuRbGbjqMGAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048901;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=lXwOCw1CrnTini5ZAZoAIyJF0XCxr7TGai8VtWViuJA=;
	b=XXstonq3EXgar3HMPyIV7I1FocA6EfTmH9jGSyFGqGaMccHYwc7WpUIgRCfg5S0CKrPK
	 s95KkeMyw+MTvsKCppAwVN8ekChLgttoOlSgQ7x1Z5Kzps+iiYUz5f3A+e7KAZRaTYFHL
	 JIH0KJe4alkQYs44CxpC1zHi/qj8zuIcTYkdKOyFWj1L4iu0IbH0TDGSEwpidgnSrajaz
	 1cjEhrjPbI2ERuJVZYqlb8YL/DzRcz9hqz8JUk6CfHEWTBH/WAsth2E7SmjrYSJ+1+4+F
	 jbw4V62+d/BeCVOu8XGTxojWcwRv9H3MXDBzwI5taG+B9zrYcoDEu6otyRaglFozpHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KEvfV77e;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD360606A327;
	Mon, 30 Nov 2026 14:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD360606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KEvfV77e
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1B4D41A1888;
	Mon, 30 Nov 2026 14:28:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DA6466007C;
	Mon, 30 Nov 2026 14:28:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4C6AF11EA02D8;
	Mon, 30 Nov 2026 15:28:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796048897; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=lXwOCw1CrnTini5ZAZoAIyJF0XCxr7TGai8VtWViuJA=;
	b=KEvfV77eJM2n/ttldgvj+ila7qD/fW7Ef35b1lO8T4STCDSZWLzF6KQfDpDxTw6qiGQASE
	jjs5skohQisk7s9V2QYrmkWNw4QeSj+Blwpp0dQ7Ur/yXM0eB/+7m2VF/K7yG3cyGliya8
	UlmMCzCXZPSvYq+PN7c01OnhjtbUZfJ6OWVojAksK7X907Tdf8PWgL/jOoyO3E+j0Tc5XP
	UQfF8NakD0ktu/ZwsYA3krv4AXgMxRctI+b2GKA5L28TXg7wwyIghqQPj56I/C0+IIYD3r
	H3pXRbcO+2lSMyE60m28OatkkrBIx7WHneREEmx8Pyy4l5h6spU14dzA1j0Zdw==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Subject: [PATCH v8 00/11] Congatec Board Controller: Add storage devices
 support
Date: Mon, 30 Nov 2026 15:28:08 +0100
Message-Id: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43S3UrEMBAF4FdZcm1kJmma1ivfQ7zIz2Q3oJvad
 ouy9N1Nd8EWK5jLMyHfyUCubKA+0sCeDlfW0xSHmM45NA8H5k7mfCQefc5MgKhBo+buaB2PwvF
 hTL3J5z7fcjTw4dJ1qR+5lUTakZFSAMtM11OIn7eKl9d77unjkpvGdXiKC/d1e8aEy/Te2ED1f
 +OEHHggLxuFUGt0zzal8S2eH116Zws/iQ2JWECKTEoKpm0bAgpqT8qVbItImUnVVlbJYJ0isye
 rHxIBRAFZZZJsJQgC+qDaPalWEkEWkCqTxiEGIYMhhXuy3pAlH2KqM2ktaDBeUmv+WFxvSFFC6
 kx6IA3BKd3oX4vP8/wNEMOFx9kCAAA=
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

This is the 8th version. I just fixed a Sashiko's comment in PATCH 7.
Instead of checking if data returned by the Board Controller is zero, we
check if the computed frequency is zero to prevent a division by zero.

Best Regards,
Thomas

Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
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
      i2c: cgbc: Use plateform data to get bus ID and adapter name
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
base-commit: 5a8fc2b762fdd22698dc10449a960a892e43192e
change-id: 20260717-cgbc-i2c-storage-devices-support-b3ee7cea3320

Best regards,
--  
Best Regards,
Thomas Richard

