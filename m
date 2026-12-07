Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664230;
	b=rEUcau+4+oSRlp5IziA7BpQEZ3+jscKTQXtPsfd9qbjHuzdaVQ+8sqQ7guWXqsDQDdRV
	 g9JcrGHBcn1aLxhh0iGwt9TLxWAvdvoGeevXupw+4BdkIfEjk+E++Jb2LSVXqk5qsQbkf
	 RZTbUGXX2a7FBFuQhbu4fewoOFbV9PpBxACBQqZjk8d5EAbSnvMb9vvhqCoddYW/uRH9R
	 JN9Etn6o8bqB3nLuVBZ5tRrUbdf3PJtrzhwq9o6kLOKSXP8kqieWaFiR3ogdnapMI7b+u
	 pSzXCZxVBnk9/2yQAiscHAjMTNxHHtaX40ko2uIdUj7vmLK1sUALQfDfWhK5lMIYguQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
	b=f1EObSbERgdTXG4VxdmGiX1zBJc9AxnXsShAEphyCuDz5sIv5y4bOfteudNxAHHNX6JE
	 cTxgBkAFR03litOfPf4pmWV58oZlCMTBPtVYh/0hvW6sThlwMVtqIaMJ8+WBBB52ciFPy
	 jTFaouKse7lREHuRJ9oadcRk6X7l6hoBGpy9v94Te/OYJ2yq2RJypsYBu/2B7YxAmrO2p
	 n8a2NE9qoqjGx19LOxs0jLZQVrkZI56AYa0NAfkb99TCYPbqqcbW+YznFyO9moTVjUQWi
	 mFOoWqYnJDYYW+dpiOONNJ+WGHsZlhG6CjyMfWEOSxdc08KVvSRxkpDLvV8tgrCE+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdVE8Jrs;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA85A606A685
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 17:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA85A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdVE8Jrs
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3722370f8f.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 09:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664228; x=1797269028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
        b=IdVE8Jrs3X+pY7RPy2apXCxhT9cF22uE5A9689pQPDTdZaNwIXcEk9x7c8MdOaBC42
         gwfSImjUBMGlPlBs5CdyMeQDZoCUkTOgpQ29g7R8OaHPDQ+TbH4sq34QP1iZ1K8iLUbj
         +13+1ro/qKrZPJ4pM/sNZxivHAuAf6VUxy9U3gkKFzRIZCDkLTWHukAEk0BandIQA+HR
         wM6hzKlvZZGngAROhAPV2VNmZV7TtJLk/+RK8x+TaLhlG8GUOH69ywivPmKfpFphKzHf
         KJpyA/mX1Mu7eoYsLED1Ob3Yo7v2X9IdUN+9qHjWa3O2K4gYU/lyqxGdTuSGFF5vQCKm
         GBeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664228; x=1797269028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
        b=rx9oMlsEljbdswjf62hmgkuKCyc7NL7RlXuzLxrKSfbAsmRiqizViAjm9O8tVcmBTD
         Jxig4BW/HV+9Vg/TRdEMIJPLu3QNOagjuLTLE/R/ZVPx46HePC+UwNdvsWXydpKNavkn
         us96M1oPu0V7vs6vT8qTt8WDJauPbz5tzehRqd0Fzqgvym7OY7f7aXaMD+lo+CYZrPAd
         LeeOUcYWtBlxgPHGE7vGCZZ4HbEheQKej5IM8MO8y1aC5LuZx5hVa5ZrMyLtf6y1ITm6
         CHuNVXC9ON5Apk7IpNYELDLfNzB6esO9mket71E3d3woeEh0Ge7WATWN5umkQ/wDtB+9
         Yr0g==
X-Forwarded-Encrypted: i=1; AL+hErHDCkhP/K1h/JthaZxfPn5N9N7EK6eQDDvKm9mk/QNXUjMROTvm+iYRHFhDaIBs0l6Qr2imhqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAE9Db7aeMfEWwmVCkemYLJA33epuciYXE3MmmI8s/Ah+le8cH
	aqWWW7K/eiE/OsckWk4iAeVLvTI7qbJGcy0QSNVZj+eI5E5psJjokk/m
X-Gm-Gg: AZFdTZcGSlqVFBGeAKh+By2mTphy5jwtTv3P5wYLLyQskGaUGznP9N8UiSfJYhLy0PR
	EFhjZLHKABGxht0+4d+J4WgcEZYGsNoKs5iREzVwHIrE0zVEIGqGI4XRBz0esj/DRqI8+mtYIG9
	IOsLnXvbEjK3u3qAm/KbQiGqXFtD5C31Vgdi+SiehNMvrEg3fFN6Nv93Uf4h4JKMn0+XNei0wvN
	p97VRWhnWdwvCxmZE8CIMAJm5yiknrdyBHDtirWXgBiVQXqOdxXMAnJ6yCQcZPJyMkJTNp+f0rV
	+RnG+1/Ivtvz8Yeu++2gQmFsm5WjMsQSLI3e794+hVOZXhhP+ptBrjVsipSrJmXoeo71rtpt01V
	6AH/mZFQIFV3ZuqpIk13bSv5zQb6r3osnYYWjm0USV09JAmsR2C8m6NrKu3KqMzoXwC69HQGFZC
	sVjcP9vyM9ez9IyVY0qsu2XnDH6Ql+9xSInyzU/FS5pUkjdZ+/Ei6WyrxV9jP504gUlJegzCSvI
	BjA9gqaatNsrK9NyLgNP1hp3RnumNlyJ0wLKc/8jqjU8Ls6YJ7FLIoBYheWWKA1nPyd3bZZSqmc
	Fqouxv6ha31AhJmBtyDiYHJrzFsaaUscJbE=
X-Received: by 2002:a05:6000:98c:b0:4d1:45e4:6e12 with SMTP id ffacd0b85a97d-4d1e291c48emr22273126f8f.3.1796664228167;
        Mon, 07 Dec 2026 09:23:48 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:47 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 2/4] i2c: imx: wait for a DMA transfer in one helper
Date: Mon,  7 Dec 2026 18:23:42 +0100
Message-ID: <20261207172344.3616028-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The DMA read and the DMA write wait for the completion of their
transfer in the same way and terminate it on a timeout. Move this into
i2c_imx_dma_wait(). No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 37 ++++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index f20727ffb5ce..d8b4b1df2fa8 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -474,6 +474,21 @@ static void i2c_imx_dma_callback(void *arg)
 	complete(&dma->cmd_complete);
 }
 
+static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
+{
+	struct imx_i2c_dma *dma = i2c_imx->dma;
+	int result = 0;
+
+	if (!wait_for_completion_timeout(&dma->cmd_complete,
+					 msecs_to_jiffies(DMA_TIMEOUT)))
+		result = -ETIMEDOUT;
+
+	if (result)
+		dmaengine_terminate_sync(dma->chan_using);
+
+	return result;
+}
+
 static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
@@ -1192,7 +1207,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1217,13 +1231,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	 * The first byte must be transmitted by the CPU.
 	 */
 	imx_i2c_write_reg(i2c_imx_addr_byte(msgs), i2c_imx, IMX_I2C_I2DR);
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1298,7 +1308,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1321,13 +1330,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.56.0

