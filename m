Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753443;
	b=IESEiwPX5z+Frh3hwogFt2kkh+WefyUGxaNqt9jryS7djbP2ug8c7u9XmlhI6ff3GHHf
	 RwxsBwenUT8iLC4oAhrZuoQN2zpm3jFJ8bkHh7XJOhD9VedbSu4hgzJjCYtuw6kih79yl
	 Lbc7NsIMC7+NamSYyLfn+jfCtglpEere0mg/Ur3IMFPsQHfrY9OwCiz8Nywb8UiZVQocY
	 Fp6GJWK/UMyaMB6tEssBLWAzV5b36MLBbirrq9lZQemLu1UNV9fUgkLypwFjfXRzQRXtn
	 hig3d/i0d16vLpVqNCkX0zxljZMLWCys5rD8nPmIYbGMFHpTKoNXUDkI82dUzlOB03w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
	b=xKfCIkjIN2JOssWYfyAjmfCKgKuFHT13fuFczkWbB8wVhLqUy4QP26OGtRCsYo3XfRhp
	 bUttZxZN0Bjqo3cFyc74ff57yWfzFcGIqlilHwrB2OQRdmQ7l3rOeTlodcr+OxoaQprsq
	 cISD3/fed12E0XAdD32gymtjTaoZeBVscKXnP4H25nU/SWse7Gq1t4X18zMocTUtRkrAn
	 AnoZYJ9zG7ftSDZ4QTkrMaLrsBKpccZMKZqRoViRh3barq9mtvAnx/A78EJkosa1lL3To
	 BTXvdAsGu5cgtmaTAHYzPi5HAnJtUiXvB7AJ0/+vMvltKzZVyKgej42zOgdeTj3CFUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpxdtaer;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844BD606A33E
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844BD606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpxdtaer
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so49275e9.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753442; x=1797358242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
        b=vpxdtaerUE8Tf2cInd5HN4Bj5HUnls+5nrnbzxVo405qNZzbEwiQ74pHRV2UnM7yGw
         uiW0YTUX+76+DM0Ke04KS45Hsc+KPyeFpQCcra1PvaYaKM9QjFvHvjBBA9Uy96tuZ8HY
         EIpjl77cxA+i92gZlczH2KnSDVfg1sippD32D/N8OmfpmwBCAq2kuLMaeZBt5DNxSnDt
         9M3K9bMoM0l7jRWhSxm+Wrukwh5En5mLtQGcET0roHX0js4wK1o+8bZxmurNkYCRneSi
         pFtl5tEDO4Q37l+q0aH/itq84Y8jO3VAK99joUhdSYx5KtH2VduOidA0NoVOtjEDJeM6
         XPtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753442; x=1797358242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
        b=FHJ4v5o47eiWIqBtJwm3ObOjPVMe4mszlVBu0uI4oeKhcqQ5A4KunIbTVdZzDlZ5Za
         abTV5a1Jy6oWwv6vypPTKP8OWLkUOZNuiNNEuOzNJKnTt8rVJDV18C3mGbCBEP3SAoVi
         4/uePYVKzIdBuL6zbOnmfS39+ksxvJPeKPwldVvnUogr2XLyUjvcoLXqD5SrTreI8k1z
         PYS0rFjQVKmGxeW9ZdBOZU5I0gCPx7K3mDFkQ4pkFihCYIaKGs9hjsK7BrqXL8D+RxeF
         im3wkIg7O4tOkTrMH+FHbGjPC+oHywG3wuEIBJyVMgBjDaGsbHbyq112nK9iTlnDXSPs
         G60g==
X-Forwarded-Encrypted: i=1; AL+hErG7Cb6FWv7J9EbtGgXlR2xrKk2NvO8S8mvPMG06enA3XOHOm/oECuCOx12bk2CCQQMjWYBLZoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G5wEq37WbPtDnoXTKbaEVyY8KRMlPl2fspzr3XYTt3u4l0hm/
	h5kxtoWImicYO+kgJYha2qoQODDKwl/vVJVSFuyVsKAcZxg4rIO10Dwc
X-Gm-Gg: AZFdTZfejf8SQY9KVEZpWTd2pRh6dSH6OaMtftCXYqsEWqD3JxjwcJC+shfeMYWZmJW
	89gCTqX2Ur9OwvEUFIJZKpbcj0cK0/dDoy1issVzuP8nv0qss+3RkScWzMXQxdA9jO5YEMDxF+v
	pP7i/jdV8gbOgDOQuhQwYwLQomRG27X0jqoKT9GwyDrg0v4ErkgEEfw5fcOxTnd5QjUlX5VbWMx
	XFrMuSIQYFtOAAYB8lEMY59qHC62xyrZVCV4gqE40ESE9mFkWf1PKj+jkVo9DGEa7QnilzsGsgm
	D9tyCsYOjEeUB66QwLRVS+XcIEnosDVt5DxNpYUO6IG/SpdF0gnHOpUElSC/xSaNBDZ1zCt7Zhe
	KKV8bt9Jgfhd6w/1u/0wXOec3hpPipDwj4b4UobT6tXsiu8UoHmKdqQhuQtQumfrKRMCPQOHh6h
	9iizUlXdiqYNNEah2vYKpvsvC6m/x23xWMBaJWdGVFg3kzxEfgpFMw2AIYekcAAablYFipXDbKX
	NpoMKq6PMxs6NUO5IMFeIqKwl4aX0AipUjnZh8zcAs0U9GNLM0BAcOWSVhDhk3pvht68olnrdyH
	kUbgWE+rmkLmjhtgfOf78L21thZAQhGVuSDb7jxf6ZKnGURHsrJCy0ws
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc0ed2dfffmr3249465e9.24.1796753441633;
        Tue, 08 Dec 2026 10:10:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:41 -0800 (PST)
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
Subject: [PATCH v4 2/4] i2c: imx: wait for a DMA transfer in one helper
Date: Tue,  8 Dec 2026 19:10:34 +0100
Message-ID: <20261208181036.1795541-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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

Reviewed-by: Frank Li <Frank.Li@nxp.com>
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

