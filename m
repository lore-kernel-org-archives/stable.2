Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513511;
	b=Cra1CPchRD1o4WtnX50/LFXnvyAQHHLV1lqSocTCVrxwpmNfyuuAGzbaqKvy2mjy46uO
	 HXCIrBCnJOWBNFeFvSj9i7toKaLusXck8oRFxGTbuTTCUJxeVkSrlUQ4s7s2IgCpp/3s8
	 o95LEqkAO4w2VjT8fgmdEI9E/OofBISHI/jcD0JcA4E3s3XLxpojP8zJcsf1/z5haDgEc
	 u4VKuAsxnmOHI5WPS63B8YGVQ6MATugw70cWvHU1o/I3mWXBe7s4Z7VarqO01MLdNuUVv
	 E8hyFiqKY0dkAUl8x14ftY0TpCazWHmTrAHzW+UsTNX4ITbGcMJEukF2cZY37e1J6qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9FM3NGozvnGsj9SzKYSrAzdz/vb8aNxAr1yV6RRvtSQ=;
	b=EhmZ7WhAE2q1VyOhvIoslo2+8/I33r8F0JVXzADsPi0YKCLGRujKrIuBVeujX9E+/krn
	 cI1XVTnlUk0Ctt4pWCw33qy2ixRKbR3GuCZ9j9v/aGp9g5p6FNppVenMN1Wurvj5qQ45E
	 JcMWFqweDsLXSfLKwX0xrEj+/XYHC1Jqs2DEPHv52yAfj7FLRA0IjksrTx2PGFwh5rgbD
	 +xe8RMM26i7AbYvQVJCfwo6Q4GnUnmkCrzJaX0TCjvsJ2Tg9YQtjkKGeyo6BzCba3opSq
	 B23iFMMWbGcG/kE6lqh8qdpcGT1Rk9mGIkHBxqTDT0q2ZgD7LqQnzO9rYTmCUPw9ZEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmXILe9O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED169606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmXILe9O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8351F01564;
	Thu, 17 Dec 2026 13:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513510;
	bh=9FM3NGozvnGsj9SzKYSrAzdz/vb8aNxAr1yV6RRvtSQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UmXILe9O3ah/EMEtxG7rTXBNbUAUTPeQI4Cd7EhdP1ckJvqsk0q62J9ez+oV+7D20
	 4hF2rMqPWABj/Kllr5IF5H6f3vuCvvr/po3K4gdEeswT73r6cXCAccC+p+MlvU/RGE
	 ho1eRIBDkRSGYEmxGmkWUALa2EXPfiT48jrDRA6D9DFhmzcuBNEik9P5Mvsk6xcz3h
	 G5NDLa1qwfFtTvaMfEtkqKx3AWC96l57ii0wDEyXeao4SyNLDsl4EwXNNiCKjaH4/P
	 Kux+ZFV5LonlUcTpc+ip63lf6w2n9QT5XT+uejqBxmuYERNFI5PhvAtEOWauZ1MHlG
	 cgrwLm9dKeqhQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Aibing Chen <chenaibing@cmss.chinamobile.com>,
	kernel test robot <lkp@intel.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] Input: ili210x - widen the firmware address types
Date: Thu, 17 Dec 2026 08:18:28 -0500
Message-ID: <20261217131739.2748302-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217131739.2748302-1-sashal@kernel.org>
References: <2026121624-pushiness-edginess-33ff@gregkh>
 <20261217131739.2748302-1-sashal@kernel.org>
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

From: Aibing Chen <chenaibing@cmss.chinamobile.com>

[ Upstream commit 08de403f0d57428e749f04ccaf08aa4c1ad8ffbf ]

The firmware write command carries a 3-byte address, but the address
variables are all u16, so an address of 0x10000 is truncated to 0.  The
firmware blob validation explicitly allows the last block to end at
SZ_64K, so df_end can reach 0x10000 and the dataflash area is then never
written.

Widen end, start, fw_addr, ac_end and df_end to u32, from the ihex parser
down to ili210x_firmware_update(), so that the full 3-byte address range
reaches the command.  Use put_unaligned_be24() for the address and for
the CRC instead of the open-coded byte shifts; the CRC is 16 bit, so its
upper byte is the constant zero.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/all/202112071130.VjoibOrG-lkp@intel.com/
Fixes: c6ac8f0b4ca9 ("Input: ili210x - add ili251x firmware update support")
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261201035212.105-1-chenaibing@cmss.chinamobile.com
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
[ sashal: Omitted the signature change for the missing ili210x_firmware_update() wrapper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/ili210x.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/input/touchscreen/ili210x.c b/drivers/input/touchscreen/ili210x.c
index 264eee3e61d0a..8d21eb34b12db 100644
--- a/drivers/input/touchscreen/ili210x.c
+++ b/drivers/input/touchscreen/ili210x.c
@@ -583,7 +583,7 @@ static ssize_t ili210x_calibrate(struct device *dev,
 static DEVICE_ATTR(calibrate, S_IWUSR, NULL, ili210x_calibrate);
 
 static const u8 *ili251x_firmware_to_buffer(const struct firmware *fw,
-					    u16 *ac_end, u16 *df_end)
+					    u32 *ac_end, u32 *df_end)
 {
 	const struct ihex_binrec *rec;
 	u32 fw_addr, fw_last_addr = 0;
@@ -684,14 +684,14 @@ static int ili251x_firmware_busy(struct i2c_client *client)
 }
 
 static int ili251x_firmware_write_to_ic(struct device *dev, const u8 *fwbuf,
-					u16 start, u16 end, u8 dataflash)
+					u32 start, u32 end, u8 dataflash)
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	struct ili210x *priv = i2c_get_clientdata(client);
 	u8 cmd_crc = REG_READ_DATA_CRC;
 	u8 crcrb[4] = { 0 };
 	u8 fw_data[33];
-	u16 fw_addr;
+	u32 fw_addr;
 	int error;
 
 	/*
@@ -704,10 +704,11 @@ static int ili251x_firmware_write_to_ic(struct device *dev, const u8 *fwbuf,
 	/* Unlock write to either AC (application) or DF (dataflash) area */
 	u8 cmd_wr[10] = {
 		REG_WRITE_ENABLE, 0x5a, 0xa5, dataflash,
-		(end >> 16) & 0xff, (end >> 8) & 0xff, end & 0xff,
-		(crc >> 16) & 0xff, (crc >> 8) & 0xff, crc & 0xff
 	};
 
+	put_unaligned_be24(end, &cmd_wr[4]);
+	put_unaligned_be24(crc, &cmd_wr[7]);
+
 	error = i2c_master_send(client, cmd_wr, sizeof(cmd_wr));
 	if (error != sizeof(cmd_wr))
 		return -EINVAL;
@@ -769,7 +770,7 @@ static void ili210x_hardware_reset(struct gpio_desc *reset_gpio)
 }
 
 static int ili210x_do_firmware_update(struct ili210x *priv,
-				      const u8 *fwbuf, u16 ac_end, u16 df_end)
+				      const u8 *fwbuf, u32 ac_end, u32 df_end)
 {
 	struct i2c_client *client = priv->client;
 	struct device *dev = &client->dev;
@@ -836,7 +837,7 @@ static ssize_t ili210x_firmware_update_store(struct device *dev,
 	struct i2c_client *client = to_i2c_client(dev);
 	struct ili210x *priv = i2c_get_clientdata(client);
 	const char *fwname = ILI251X_FW_FILENAME;
-	u16 ac_end, df_end;
+	u32 ac_end, df_end;
 	int error;
 
 	const struct firmware *fw __free(firmware) = NULL;
-- 
2.53.0

