Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664231;
	b=BG9t5rFbbXg2uUSyaUl6NPeOhXceYdtOtwCBfWaP6AG8YMhZrHNveqxFKIcCKbWpfMk5
	 INmgFBwKFmz+88O0Oi357rYRtySl37yW9tsDEzojaay2nMm+xwxt24tAAsSLGnAcO1fHJ
	 YuWbenbxfseWsTpW6ih8Hw2sGNeNd2Lhqf6VMNKCe6iYMRESIJ/8nSnyfkPB/R0jLHler
	 wdLzoT52QXsJmiHMXJ8w15L0qI0ecZFDJ6l5ydge5SCFtaRuN7rbSsiShcr7mGdu4riqQ
	 HrUF4R5BOFzak0l0pdfXCjxOuV+pDH1FuksSYLhNHiGopU2Zj4oe4Z5iEvGHkLEPUYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
	b=gYantfGCNr4uiqg7I12Wv1Hu5eYLXYWHYJEu9gJiGQQHMxsdRD2wmKcnV6OnB7vX7dwg
	 tYTJfKp6xuMVcXDgKrt+nsJed4tjgXE7Ze8x0uT6ukLeaY0hQyDJsALTI4nu2Aq4+8Rf9
	 WOV2bxM8R1yBvrbigA1D98ISaFoBRVuJZopgLXxD/89YQ43Zy5XNe+1M9SYloPTcjKAz7
	 ilkn03erwvBUPEl/mo797QBnmEaUDjPQre69e9D/QsUqK4MOtIRFSUdkeyl+nLTw+LkMZ
	 Y/k+SETLdk+/2UhdAk77DjXNurBVVXXV7u3THTvzaq6QcHgy7iDRsg4AX4g1xHBkHEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aX50hc3G;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF92D606A698
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 17:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF92D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aX50hc3G
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so38115985e9.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 09:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664229; x=1797269029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
        b=aX50hc3GNx7t65LtsEB8lIr8/ilDdFv95rUqhIdy3ElF1Uw8G5XEz82VOIjC+V3Z4G
         Zu33uzMksCxXl7/uXIA704PRsWOm/48BWkPm4dOfhwPD82kxjZIofOqL6vzt9JsBjzBF
         OE1EaG80Dn3OeqdWDAtVtsDaZ0fa4AnxAuh+9CeTC8OpDJtRnqKMYEIx67A6+bYrEDiZ
         YXGZO4y8z1AS84aDoAS7jT2rudJjqXeywggBJV0F6VuHCbNEgiaDjba0enEbN+eb4jQc
         djFyRTuPfBQE44AoNkSm7+AZImEPlxevm9Bmxb73A0wICUU68boNZDyr3LqlZ45au4oR
         fGrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664229; x=1797269029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
        b=K2/rC6QdzBSmshmD+CS4AaQWgIsZtK1tW5c5Po/R7wU/2zHc//pNRZdIpN6qRQ1V6O
         kIFO+nUg1WXJLT2zIgGxcedJADlmubZCLnvQ1MIJqMkjyK4qK66kCvceevqA7qdg4gPX
         NwQUsgr4C1T/Rhl9T7wcDoqSe1b6ltQITWhk2onfMoY4naWfAXsIHRRSxjKzOtcu0cb8
         IIh1jPgvp5vZ9MFlxxFmGVFcqxkhl1bzD4eTsZ4UAXVRnlJjFIuRX5MG22KKG5bb7iFO
         HRmdbDNxx8lA3aU7dZrYAmzcCUPEvWLfn9diVJZr/DTb70Q/o/ESJxJQXxDzew5bOWjA
         mqag==
X-Forwarded-Encrypted: i=1; AL+hErFuJwb4WxvqO5olN+W0YxSeIEo7y4tGcj2EEgevMJ3pU24oe1aqPrKKzklhNlolCjMK4Ig1/wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9w+VHZl/mzhiYIIoMOql2j4IaQ0uWkUKBmTK9BoN86j2LS0Hli
	E4F+5q96NJMmVsUXrLp4pcZQfSVlwZIEKw88dyB5Xh++LgQBOlkTWx0G
X-Gm-Gg: AZFdTZcWmytVLVAHiilY6kridMOF5Ng5nE+6gzTDZt5giEteKHHwxolBdejOTxfy1Jp
	CP6CjgvnFX6JMR2bSzL0jhvOecpqrCll35SnE/R4mPv6ZBmOQU/jLbfM4pnAkR1HPPX3+c1i+nX
	jAoAHWbud5QqHdEKLz1w7/hihuSurVUycWgvUbIVe3+kslUp3spix3cN35e6DgYKzvwnFyPPE+a
	TkkyWc5E4JDC1c8NcDNCDCxpDKnBWF6qbH+oBh1Alwn7onscz14oFj0vvGa8MVm19n34BZOA1Nh
	LPWDvl9UtZoZ48aTxNpx+wtZosXf/ojBiGQ7SO6e2GDUFbVkeTAznLBn2lrEG9+EiEUPQXfhG96
	GkzpQwcyfoXoc1dhLGXMyn5UTfYQnEqT79btA3ZcXk4x0ZhTB9UP6IVX1cqhebBphstyKqk3Jx8
	UcdI5rTUoeneJTXP28OKY08J5Tp5fpPrLDNiIJ9hvHphy8GI6/5TH95BzYJoJeTkj4Rh2YNDwX3
	9KELFCGmV8Ra492hPAf0MyYlN66vloSmu0oZwMHQX0AGLNtUq52e6LgyfSrZTHQnf9aVJ3WxVnA
	clAUruXMIFbe9chIkVadn9ozraxmH9wmJ/E=
X-Received: by 2002:a05:600c:6994:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bbeb8d0a44mr212846745e9.26.1796664229126;
        Mon, 07 Dec 2026 09:23:49 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:48 -0800 (PST)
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
Subject: [PATCH v3 3/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon,  7 Dec 2026 18:23:43 +0100
Message-ID: <20261207172344.3616028-4-mehmet.fide@gmail.com>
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

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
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

