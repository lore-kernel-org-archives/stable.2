Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512949;
	b=E2Qpsr/4hi4r9BT4CUy/5D9peaKuAxrNEujzYWMvOxdUHu7XforfpZrtk73xuHHiQEA6
	 mOmg9DE+02zNMJnrX0F4GalFEtiOkLBEXJMXb1O60fTCbgFuu2X6coSaNcAAQbdBZTK1N
	 U+2fz9l9MW/xqQRD3m2QJ6GKgDF9kkACY3KaFNUNx1VbF4m3cayBgYBgozY91VdLvKOXX
	 tzrbYnSsGUkpSlJKTmzrHz3BSXkq/fONTXFEOYfIDnzfzzPwCWN4qNvlpfq2oR1BnIMdj
	 xUl/HNGoTUdfhynqSrUsMPDIvuN7SIwwtNwkhvHBfsUWBgqF13XU/Wy655gLYn69X9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VaqTPQ+bNsu92opZrqvqHmlxjIQPsPkrE31aaIA5898=;
	b=kfICo3nkWSqpvM1VQuR+mkcTezeJ66cz1tNNLcc2WIoS6z36JmRd5wBB4bKwA2s7fNcY
	 q5KjHk8OZMiX1BQAz65Sg0IavcaUinxJloW/Vv8sFke/BnntWKto4JHK74umt/g1GHU7W
	 o5oKe7JTZbF0GyseNSufayiM4BsAv3hH5xtiQyE3eQpymK8xCG+zr5dFFNjXF34mI3fc9
	 UcoEwNkyoaJrzTqrQL+Kfnr+7uv0t6SIjFovJFc5T6uUquLeKgOeEAm7qFLX+4M1EAXO7
	 uRKnkxVhv3rdn+QFrUA/sctLe1YtlTSgTasuiomeeWLewfycwoX73CPz2DCnJT7e4QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRZGn75r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AFC60A3803
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRZGn75r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AB211F01567;
	Thu, 17 Dec 2026 13:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512948;
	bh=VaqTPQ+bNsu92opZrqvqHmlxjIQPsPkrE31aaIA5898=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iRZGn75r4w2EWKO80ZfRaOt5EBxkXkK8mOFl+kUG1zch1l0KftDW8YY5Zlz2fzrjb
	 +Eljl4/1E9RjiiNihYO53wt+SWW9bTh5VbbcJt8jbJ0KqMWQ9LrsF8jh/jtA+HeLRF
	 CIOrUfOS7zOuihZEzCRBZjSX2FOmsUbARPBpl5BCou428wieS5vckZw/PSq40H9a5M
	 uN1x+flxbRbEapvDvn6Bkqy7QFoTWZoMLgp1pXJp5vARR+QmxTU39L2jnLKFNsnmfQ
	 jtm7CDLroou0L2W/nodrgItipQ8TpCfiXB72fONvXnd0UhnElry3jBlDohfakR0G4b
	 xK/YceQRSJvXg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] Input: goodix - switch to using cleanup functions in firmware code
Date: Thu, 17 Dec 2026 08:09:06 -0500
Message-ID: <20261217130855.2715747-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121658-favorable-subtitle-35a0@gregkh>
References: <2026121658-favorable-subtitle-35a0@gregkh>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit 777f5b42f895a1c3693ec4968023d02722acdd7c ]

Start using __free(firmware) to simplify the code and error handling.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Stable-dep-of: a74c1c7406d0 ("Input: goodix - sync the irq controller while starting firmware")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/goodix_fwupload.c | 29 +++++++++++----------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/drivers/input/touchscreen/goodix_fwupload.c b/drivers/input/touchscreen/goodix_fwupload.c
index 3c33e29c7c927..888da7538c065 100644
--- a/drivers/input/touchscreen/goodix_fwupload.c
+++ b/drivers/input/touchscreen/goodix_fwupload.c
@@ -188,13 +188,13 @@ static int goodix_start_firmware(struct i2c_client *client)
 
 static int goodix_firmware_upload(struct goodix_ts_data *ts)
 {
-	const struct firmware *fw;
 	char fw_name[64];
 	const u8 *data;
 	int error;
 
 	snprintf(fw_name, sizeof(fw_name), "goodix/%s", ts->firmware_name);
 
+	const struct firmware *fw __free(firmware) = NULL;
 	error = request_firmware(&fw, fw_name, &ts->client->dev);
 	if (error) {
 		dev_err(&ts->client->dev, "Firmware request error %d\n", error);
@@ -203,60 +203,61 @@ static int goodix_firmware_upload(struct goodix_ts_data *ts)
 
 	error = goodix_firmware_verify(&ts->client->dev, fw);
 	if (error)
-		goto release;
+		return error;
 
 	error = goodix_reset_no_int_sync(ts);
 	if (error)
-		goto release;
+		return error;
 
 	error = goodix_enter_upload_mode(ts->client);
 	if (error)
-		goto release;
+		return error;
 
 	/* Select SRAM bank 0 and upload section 1 & 2 */
 	error = goodix_i2c_write_u8(ts->client,
 				    GOODIX_REG_MISCTL_SRAM_BANK, 0x00);
 	if (error)
-		goto release;
+		return error;
 
 	data = fw->data + GOODIX_FW_HEADER_LENGTH;
 	error = goodix_i2c_write(ts->client, GOODIX_FW_UPLOAD_ADDRESS,
 				 data, 2 * GOODIX_FW_SECTION_LENGTH);
 	if (error)
-		goto release;
+		return error;
 
 	/* Select SRAM bank 1 and upload section 3 & 4 */
 	error = goodix_i2c_write_u8(ts->client,
 				    GOODIX_REG_MISCTL_SRAM_BANK, 0x01);
 	if (error)
-		goto release;
+		return error;
 
 	data += 2 * GOODIX_FW_SECTION_LENGTH;
 	error = goodix_i2c_write(ts->client, GOODIX_FW_UPLOAD_ADDRESS,
 				 data, 2 * GOODIX_FW_SECTION_LENGTH);
 	if (error)
-		goto release;
+		return error;
 
 	/* Select SRAM bank 2 and upload the DSP firmware */
 	error = goodix_i2c_write_u8(ts->client,
 				    GOODIX_REG_MISCTL_SRAM_BANK, 0x02);
 	if (error)
-		goto release;
+		return error;
 
 	data += 2 * GOODIX_FW_SECTION_LENGTH;
 	error = goodix_i2c_write(ts->client, GOODIX_FW_UPLOAD_ADDRESS,
 				 data, GOODIX_FW_DSP_LENGTH);
 	if (error)
-		goto release;
+		return error;
 
 	error = goodix_start_firmware(ts->client);
 	if (error)
-		goto release;
+		return error;
 
 	error = goodix_int_sync(ts);
-release:
-	release_firmware(fw);
-	return error;
+	if (error)
+		return error;
+
+	return 0;
 }
 
 static int goodix_prepare_bak_ref(struct goodix_ts_data *ts)
-- 
2.53.0

