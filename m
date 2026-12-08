Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753445;
	b=5GRJVzQpsUrwx++RDRcOLG5FgBlu85pLbcBxO8W22JeUD1N5/DvBpqn26OSdGcGIg4n7
	 CI55d7axZGNDcRWVW6Qjh+kWA9aQcn0/K0iiGgpzjc+nHj+gyNnmBA8dbvs0DfHe1GYOP
	 rUfi3IlEjo5goXKG0MFkusxhbuu+wzB1Js8Zmc/YRiY/jdC10cUckYYFbCYOIYx+oSw1Z
	 iwsfyodRecWLWAZkFImRSSLd0T0OCsQKs5xBfQ6QSLp++jy8vziU7IkGWuppXUcKZ/EfL
	 RTCvGPfR+aGr8kJCXoUZMQsoyXvHDp9rPk8Wxlx3jg/ESTPToaWcLeV7S4lN0O5x7AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
	b=yNtnzzdF2qKgfZ2gcMZrFt7j/Z7oXx0zhtNSNku4pAmbYIGXdmZp4b9/rbL0CupYA57U
	 bEM0W6v9kwFXvIVQKct2MWVFwmYbFLeeW/XzwusrXLw5Tfeux19ysBhN2TveXgw3Upirw
	 WSv9Md4FkIe2+sLdTQnk6uXp0ekxNAcj3EOJ5y4MPjDszrgqIrAyt+oxHOdDx6NzpuNPt
	 5uYOedRJapQ8j4u7XEDHmTcHIlwprwkbRmh83DXrNfz9hTZJSD3G3vtYD5csbYTKENZom
	 bRyFHYbsBCi6kCTBmg5MXdtt9f2tM/yM9Y6HBxC4sanrDW/jMZYg8yft67o1KKUWuSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ht9V0ajb;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F2B606A69A
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F2B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ht9V0ajb
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso321185e9.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753443; x=1797358243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
        b=Ht9V0ajbrBH8e5afwzcB7V9OeDyRxHgl3r/CO/I2U7xxz0JLD4wHKZKMIz08ln+VT1
         91GpLpMk9rVh/NPfwkvYqBpK4boTwbqQ05ABm/iGVIH8rRjknwb7gUl6KPA76bS3LC7J
         OdmVyZTgJNOFkU64HHnslwUC4VXGT3+Ztp6Hbd/q6vLKlsgzRanJzgUgk73Ifq3T3y7G
         YCcel7AEu27OrlIRb4x57v2/j1xovk6r3TzRDCu7uMQU1L71s13ZiuOb/vHCcUFc12wZ
         UrTqVJGFeO6Xq2u8ui65MBtZTO5ZG0gXDcWTBJeQdcCOdVGVxHrEzYEG2jjYkaTKZlwd
         Njfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753443; x=1797358243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
        b=scnOGwXXqkQ+OkQnQvQ7wpR60h3QZkMRoRQzqchSKbAvkrBi54taj6qV6CRxi8/qVY
         yhu823loKvLX9C9osoyLbfaDgmz9Hzx4AMc3KrJYF5Iajca/7XQSoD78g2QBthzIeT3C
         Tzquq1P0TdBWQ6uk4/e8A/bnAyPc6+WNzKNxXZ2atWKsVyV9VQfHrgrrnlS0nmdnNl5s
         DO10RGMMvRHLgdWL0usnDFp00pV5UUuX95LHH9lOPHgI5Rwqt8zASlg8IHF8KVNBTG8a
         5X0U221SPsh2sgkY7JoJzSPYo1pG4E8yUbW0yX/zo774CxbxbNoQgC20rBybuKTl4Vnx
         IZeA==
X-Forwarded-Encrypted: i=1; AL+hErETLefVs4ed1AJkMTIwk7WOt+fJnx0t3dX8WNwv2Bk1yJsgyD3+oH9qTiK0cBr8qWeho/9UimA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pDcUKm0vCXifjE6Np0o+c+YFDI+/kG78u5O9a+kJQEPIo+cHy
	ZI0x7wMBWmUW4NEGDEspRbQaPez3PVV8CC0bzGZke21Dh/hqJqGtAxJA
X-Gm-Gg: AZFdTZcqWUlgpRK2CcFRUlzpvUVpJjFuJPpZ1toZ+bsqs43X2rd1dxCSKSLz5nQqsmA
	TX12skguog9+qZKgdc9ZOIsuFXsADa0FDBbx3fsvxLnU+QeMaSMvaEKjFn00jV4wv7jLxioXtdI
	JA3vuz1jQva6P84O+n9BLHn33MIWO8OgPcdgy7ONFFk9NKxEw+rdcpMIoRAfV9w3uCytKOviDSt
	ZfJZe6Du2fiSO0M+V3Pm6IThQ8irxMc1OMnnUqTl4AjLqa682BijZXBySjDTXV46sRJhv03ROOT
	J3UhQiUwYUrSSZ0fh+/5NhDDlFxzOv3QPFvIVV0CRe2717MM01JgnndXjCS07+At37qT8OHsnuU
	UKRIRABKeJwT4MwOP6ZTK+ujW4fCSiQ1vErtKqpSqqHVrUGUF3K/WDhIdlvPoj+N7qwjx1DZaE3
	KOe+GjmvZ9DL5y/zAHo3Q/iUQ5MAPOl7JfGdu12WwDS9z4fKrcWKWqSsleF6yWbr6CAWDP1FBdJ
	kbCr6Yw1NeIu4K6b0Q4KasbOnKzdBWOegvuSSWLTMciVfZBBDsyGJsvq8Cu1WiXMqTJEk5dTmF1
	oJA6Zkltn3237EE3ZmfTw9F4D7evoTZuN5Gn+zd8mIcpTaQk7f2WaYut
X-Received: by 2002:a05:600c:138d:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bc0ed34bf1mr3091215e9.14.1796753443380;
        Tue, 08 Dec 2026 10:10:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:42 -0800 (PST)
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
Subject: [PATCH v4 3/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Tue,  8 Dec 2026 19:10:35 +0100
Message-ID: <20261208181036.1795541-4-mehmet.fide@gmail.com>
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

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d8b4b1df2fa8..fbfabceb29ac 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.56.0

