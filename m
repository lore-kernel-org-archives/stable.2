Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513544;
	b=UXKGsWvhdtXac0uPjlMCH+lgPAF54s45RBQiDwNc+K9Fn5JdYC3A2FB7jQxusT17hYRN
	 4SBIZC6z27bLNIRUsjSkLLTypcgtPaomSW6873RqJh8sfETL/QNVRPOf7QnmqdvSi4YEL
	 xCGjuvekQ1dM2jn/Zlux/5iSEy+caa0PxvKO9jfRlR4KH6RkXJ5vE/GTdPiQde+rMWQ3M
	 r1oP4xWe7e7JcJUD9tYM7JMY5kmKcQQCjCU7nlLb21XduQEZq9bdmO5wdXKRSZ4aUawPT
	 ACwqXD4UpsJebYud+/1i2qBReeq5OIge4GdO5DZYZDkuBaD/sBmE7ZWZYgcsZAENC8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VaqTPQ+bNsu92opZrqvqHmlxjIQPsPkrE31aaIA5898=;
	b=IHlk/IMN2rEM5Q2kFGftLamON1Jg/U3qxMNHMyMjs6/3wH6TD1EeBLfes4kwtMI+tRHg
	 rCM6ZLJvCMoxWBglFKJDtq4ymks9wA4NhTaV60RH3/DoymUq0ojtdELUm/6zjp6i31/Nt
	 YfJV0UeouaZna4Y3AMb5iPK5JzRxKQ2fIIXLUYK5+dy6RCOe2Hs22UjjmhsVFZ0U5quYP
	 b891tYD61uYfgEaqBdZvPGYNU4PvZxHEMAWlZqnxEpoqGSEQ6t/BOfG9k/Cik4s9OxZHN
	 ONbccAY7iFXF/t6ySlbHJQcKevdBxDIl12dMztFDCxqb36lmrPEtdm+rZbCt4UUwA2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chlGMJum;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2600A606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chlGMJum
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 504BB1F01564;
	Thu, 17 Dec 2026 13:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513543;
	bh=VaqTPQ+bNsu92opZrqvqHmlxjIQPsPkrE31aaIA5898=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=chlGMJum4vot45LE3qQBsIZ3XnwjPDgCtHusxa6nVYrXBDPIvI5qO0/K+qlDr+WVF
	 PjnrQ4esEjMSmd02SI+p/EPZMeGZN2eF/+/9DTEHz2ZjmD0NGKtTvKwS5UXW9Jdl9i
	 +IUEcmzViijud912QHylKypcWno9RZ0iB8apA1VtXN3n0E6XpNLLC9P6AkVsemppkj
	 3sAzvDfssLnJ9P/EsjfMag4vw8wG4imJUuBeOxF59549PFb+TKHl1qom+xTcRtoHYc
	 S3gtaanMozWLFR74wUH4jxvCo+h8W02XEiskOpo87ZRuBk5//2ww713O0mH5fhYLPY
	 CkemIjQZraDGA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] Input: goodix - switch to using cleanup functions in firmware code
Date: Thu, 17 Dec 2026 08:19:01 -0500
Message-ID: <20261217131849.2756994-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121659-cabbage-fedora-0dce@gregkh>
References: <2026121659-cabbage-fedora-0dce@gregkh>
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

