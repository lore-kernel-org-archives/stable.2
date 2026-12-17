Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514845;
	b=tWkLitrVJbcAaaMKMLVrpq10tkEk/leEueRgLOhs55L0tCefSjJUWd9HgYJGlSbL86+W
	 UJ+fcKlSXXGHJ1K2DudzSpsU/287pPwIbjuDYgy5NfFWbTmhJ/rVaOjMzAeh7Ni9M5o4S
	 F9Kb8t9iopLkwnbNwyRw4TeuTPtgizpEXNMCfkfiwu5gvs1Zf9/XfspRGG4n0HDzxeybS
	 u3DLFvdKHsWdDHa+JKYyRE7Tpl/I81YZVb/eKs+ZPqp4Q2d14nCyPILv/V7TVV2BIUb0H
	 5eLVzS/6lOh+wPbZ3TrXMCrLxryR+6+m1HS1s0s/1OWwWSrQKcbVkUbkpnjBAMMyJww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nT0rUA949PjmjqihDAhK2pqlNWq12fGjJ6OVr10FLWg=;
	b=gXjS1M56ImMbUKEUSyEQ/q7VJG25VxEe49YMqntxXFXnzxBASf2nAUPOSWh40QvB3nuw
	 rwFE+N5EKH30jJrSeNZSnbqG/gE3zC+JbFFVITAVia6TRR7Pr9upHAfWhw5MAuSYd1io1
	 m+ejeVC5P8GYyOWXcMU1ZqxmF2nGSvgvt/qXLHNj6MGrbTiDd2zj50nivrtAjYaL6pMfM
	 Wk3cJMJMiSA0HxwfHcTdrCJEkZCflwVYAIUBclmJriTaotzDFbH/1UOLtBNRj4jPauwjN
	 QSZVc1+OvCTfFG+tZ5ztm5ycqLJF7zTp6zjSZBVuhAzZ1H+389aHCrrvryoFyMDfg+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=figaQSxC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13848606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=figaQSxC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56FC51F01565;
	Thu, 17 Dec 2026 13:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514844;
	bh=nT0rUA949PjmjqihDAhK2pqlNWq12fGjJ6OVr10FLWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=figaQSxC6CNTKUK4jbUxZTTeAmh0J5tB64yAhWiYE5N6TjgU0lGOXAdiMk0x9aPMg
	 j5d68EObb9BZD9ws1VghZKlbZBKvfXUKf6wU2Gh9rzOAx3SBZDicLqFmmjJepkwPIL
	 JvWcbhUwL1DlV2LKFOl4nT0Y/vSFYEJlzJIkDHa7FIpKuaKieOM5YnBfZJTXwPq2PA
	 krhzK2I6kGqhyiRvz/NSaWcMzXrx/SWPHJfvOmOK7hKMA6aoQGzezqpmih+VUvhdFK
	 xxf+QnQ36/yH+DMHQb42qoJ5E337JyPmoXagG0/eTRkp5Ws4MD6h1ECurgGjWE1WgW
	 ZNhKsvd/BBYDg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Aibing Chen <chenaibing@cmss.chinamobile.com>,
	kernel test robot <lkp@intel.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 6/6] Input: ili210x - widen the firmware address types
Date: Thu, 17 Dec 2026 08:40:39 -0500
Message-ID: <20261217133856.2802590-6-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217133856.2802590-1-sashal@kernel.org>
References: <2026121625-compactor-unusual-9cc5@gregkh>
 <20261217133856.2802590-1-sashal@kernel.org>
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
[ sashal: Omitted the parameter type changes for the missing ili210x_firmware_update() wrapper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/ili210x.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/input/touchscreen/ili210x.c b/drivers/input/touchscreen/ili210x.c
index e41dff57b9242..851e21217ee3c 100644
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

