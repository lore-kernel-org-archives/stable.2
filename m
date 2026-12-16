Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407963;
	b=y29nCxAYYpuDNILsaU4oPAcZZuHT64GtSe1yKVOg4j5ANt7xe4U1iXzx5H14cYUUIZA3
	 5hUSGLEFZeZDDoXRC9H53d5z4SQKXj/+f85F/WKVt7+atRLGDu/hrOhtINW/ycYF+eub/
	 OrO1S9aS9Cht3gU76UYpU5B7r5JAYh8nb8GRLMOaXfGKrOPTf+hM/lPNLqsF2btqFt6B0
	 w9B0v5qwWClIddFdiymMvnhXLx6Fgq2LoZvm0qVUAKXtrkFc1N6hCgwhNtmROEHHbflAE
	 8C7ep8Kxl88Od+hL4Ffd/8S/GmEAtSZEZrHWiJQUj/fPLiyqTIDr0+gsk43WL7DSQ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407963;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7RVs3JrbO/LwbL8iTvHnlLmU2GJ3Q+uFi636dylSKl4=;
	b=oi/xUV1iyWv+ZxnEqpqDse9A71HUzhuZkzcztFhxl4zffFV5FVE2RhwzZZHn4hB7Rw/9
	 jV7PNn0EfeG9LGUtfVLAQA/RrU1kbyDiinpt1DsmQHmOnWDbM49oNTcvT851PrI7OEoej
	 68p4IR0F0CXhFhgBN+gRK37A/fItOpj98H9K+7+WDMXMNch72GSNtp24Y6jJzoQK4OGCf
	 xhalOzeJHsb/yXraWZtuS85LssBUoYa6+RSv3vn1+WdWQ3Wu85da4Wmii1kA3urwtrZdD
	 KiUou94ahyw/mo6OtYpkk1L13ZI7958nDsSmG+XLsyD06Qo7tPdHvJdZVoGCp0IJE6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PBTM5ZhT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D36A606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PBTM5ZhT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70DD31F00936;
	Wed, 16 Dec 2026 07:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797407963;
	bh=7RVs3JrbO/LwbL8iTvHnlLmU2GJ3Q+uFi636dylSKl4=;
	h=Subject:To:Cc:From:Date;
	b=PBTM5ZhTUPIHHCgYKVFSxRwvHKk+pM8vXfwewOEFtVaJlEUTLFVxWPwOKAuscGQEf
	 6rBg/LEagZzn2P+5lGCtCzGXtFRCzHYrguLyTi4hvuHvxkxmjKGTx9YWV71em69bBu
	 gVrP/DghxV9ZCmZhg2wSKMrEGsde/Ilai+FZbELk=
Subject: FAILED: patch "[PATCH] Input: ili210x - widen the firmware address types" failed to apply to 6.1-stable tree
To: chenaibing@cmss.chinamobile.com,dmitry.torokhov@gmail.com,lkp@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:55:26 +0100
Message-ID: <2026121626-fester-plenty-318c@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 08de403f0d57428e749f04ccaf08aa4c1ad8ffbf
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121626-fester-plenty-318c@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 08de403f0d57428e749f04ccaf08aa4c1ad8ffbf Mon Sep 17 00:00:00 2001
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
Date: Tue, 1 Dec 2026 11:52:12 +0800
Subject: [PATCH] Input: ili210x - widen the firmware address types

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

diff --git a/drivers/input/touchscreen/ili210x.c b/drivers/input/touchscreen/ili210x.c
index 3479698f55e3..03e74d9b1674 100644
--- a/drivers/input/touchscreen/ili210x.c
+++ b/drivers/input/touchscreen/ili210x.c
@@ -595,7 +595,7 @@ static ssize_t ili210x_calibrate(struct device *dev,
 static DEVICE_ATTR(calibrate, S_IWUSR, NULL, ili210x_calibrate);
 
 static const u8 *ili251x_firmware_to_buffer(const struct firmware *fw,
-					    u16 *ac_end, u16 *df_end)
+					    u32 *ac_end, u32 *df_end)
 {
 	const struct ihex_binrec *rec;
 	u32 fw_addr, fw_last_addr = 0;
@@ -696,14 +696,14 @@ static int ili251x_firmware_busy(struct i2c_client *client)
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
@@ -716,10 +716,11 @@ static int ili251x_firmware_write_to_ic(struct device *dev, const u8 *fwbuf,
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
@@ -781,7 +782,7 @@ static void ili210x_hardware_reset(struct gpio_desc *reset_gpio)
 }
 
 static int ili210x_do_firmware_update(struct ili210x *priv,
-				      const u8 *fwbuf, u16 ac_end, u16 df_end)
+				      const u8 *fwbuf, u32 ac_end, u32 df_end)
 {
 	struct i2c_client *client = priv->client;
 	struct device *dev = &client->dev;
@@ -842,7 +843,7 @@ static int ili210x_do_firmware_update(struct ili210x *priv,
 }
 
 static ssize_t ili210x_firmware_update(struct device *dev, const u8 *fwbuf,
-				       u16 ac_end, u16 df_end)
+				       u32 ac_end, u32 df_end)
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	struct ili210x *priv = i2c_get_clientdata(client);
@@ -868,7 +869,7 @@ static ssize_t ili210x_firmware_update_store(struct device *dev,
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	const char *fwname = ILI251X_FW_FILENAME;
-	u16 ac_end, df_end;
+	u32 ac_end, df_end;
 	int error;
 
 	const struct firmware *fw __free(firmware) = NULL;

