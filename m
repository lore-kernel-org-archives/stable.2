Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513945;
	b=LPY1i170fon+5Vw/CrLcfub3LVouD+KWNXCCTX8SP0VaKt2/zYeI7vKpZjtYS4tUvRWb
	 anKP/f68NDguJEF1OsZaUjk6q1VwZE8LsFSl3gZpq87NOsc6t7gCWdsRUVICxqSVVNEWP
	 ZHCIksBERPIKObpoaMGxjfAqEHyiNomgiKPMM23m6xol/IOApYNQmuYWeE4LVTjOoBjLI
	 hsLnNuOOZuKacTBM3sMgkDCAYCmdORPnqk6NlFKu/aZ0a/BqGVEbhkYTEX3u2+xY1Qj8g
	 TjqAc6YoYgPTxJou+IC3g57amF24E59BrMtVNE5ak88hewzL2E/UvnkFcDG3lsJ0o2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nSHJ3JGAfZnYt+fmJDQfpJmfmniCFXw7uygRKX3qS4s=;
	b=gpTtDdgKCX1gyg9p+jn72ILrYxFEWGTT6AUJDBemu6ICWOBIuV7p5aAe98jIYKF+Cdio
	 XvkML8Rmma8SlAlW1ussU04YMmjjbqMvYnSkxFMjtB9U8NKTAyNhZjXu9jIeOoMRiTKSJ
	 LEf9q4/xweJ6lTB4rEtIJIeu0XMy78TU3N9yM4TdrxXwRrDn7DBnLrV85y+Y9Up7b+TQy
	 RWqoWBQxAhMP4bFYkEZhkVA6qcCgMUiDRJHGyonBQQ9In4pKcUESwhjfJR8oFceMM4Fe3
	 0kfEd+ta3AwKYgrz+1fzSxG1Grr4YD2LrXkqNXcq/V3m7aVjccLO5z0Y55gvV8osVjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkrvaI28;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FB2606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkrvaI28
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 950071F01565;
	Thu, 17 Dec 2026 13:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513945;
	bh=nSHJ3JGAfZnYt+fmJDQfpJmfmniCFXw7uygRKX3qS4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hkrvaI28twYOGowjbbxWD5jv4QAjZRlwRgEpp5ZUoT1dBbYm2DafXcud96XRrZtHH
	 UuN6sPHDuf+Q8WNXxQj0vHPrKiXD3llsD5eWZY70d6S9XiM4S8vRjm6oSvBHcOs1s4
	 B37DSsaFBKtN1jkj7q7MEueYXhtJJeOFm5gcffw7RFZM06no9ZDRuXVdq5ZFXkHPyU
	 w2jhmvaaDi5NSlZQ6FoSz2FEgRo/3K56RsQ5Gn9CyYS5MqOAI2R4cl09KF8msmcJMr
	 9h7WhGqXMbaa9NAxuKhEG/fv+JML5otmcIGYPcL9wL/hT0ZqGctU/jLm2VWxtY5o8D
	 daxHdpqclE7LA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Aibing Chen <chenaibing@cmss.chinamobile.com>,
	kernel test robot <lkp@intel.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] Input: ili210x - widen the firmware address types
Date: Thu, 17 Dec 2026 08:25:42 -0500
Message-ID: <20261217132450.2787385-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217132450.2787385-1-sashal@kernel.org>
References: <2026121625-aspect-bounding-4b64@gregkh>
 <20261217132450.2787385-1-sashal@kernel.org>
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
[ sashal: Omitted the parameter type changes for the missing ili210x_firmware_update() helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/ili210x.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/input/touchscreen/ili210x.c b/drivers/input/touchscreen/ili210x.c
index f09e3d3d1e660..3a053add24996 100644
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

