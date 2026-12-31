Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749083;
	b=rAGJ3ypD4CTXyIqlNVDlW8GP2NCV/MzeSrcHGGom27NZn3VG5y/HlDKpnFJ3NCePi5wC
	 KOgy5/tGCtFPFH07b9mfg+9CuQuWQHzwFrx/SFwL4vDlJVic2dvC0N9/H36Z04ghbuGe7
	 3pGzyODdRrQUq724BnlLfQDwWkX9/3BZNUP+OD93fksR5qfLquu+nTbPNQl5yd02c46FA
	 oYhe7HtN/CPAQKMt0rLx452hvetDeaMyg9ymMhLEiD4XdzHgvO2UBE1a0GnrHv0enn9TA
	 nc4IcHpEcrkiJQMr/+4/tO/o1h+8Y7UZllYRKgzZYcMEUIh7jxX8rIg3Eq+jM4bZYiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=16akgkR3U2Cjd0+fuwH8SnIpngY6bdfjkdvpTsxYwlM=;
	b=pGyFHMoYT+Pll4pGS8H/+9AaqOXRcv+DQl79UKFULd2bMEsGiuZaz4jQGHH0RIoJSAli
	 NYmHrXsGCIQ7ltSP14sKP/gmTbiwGMYIvg+4pRSgweyK2vjG0jUrZzNN1dqhDOweZp1JL
	 RoLRREVMw0RWRpdQeFqJtSGgZ2HDzhWx71c1CpjEndBgcVUQzVmxAKw6gxD2/Tdcg7h8P
	 xeDSt/lX/aKM3SZyqmErv0BqU0+ft2THVmQKJWzjo2D6EFGY/+aBXhUisAu6rTvrcNkIM
	 0tG9iRWSyKF6v33TLQqN4ypFs9qloOOro6Bw5uLkApEGgGNteke0tSlPaLO1Rj/EaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygVeFS56;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EEC606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7EEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygVeFS56
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so19531496eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749082; x=1799353882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=16akgkR3U2Cjd0+fuwH8SnIpngY6bdfjkdvpTsxYwlM=;
        b=ygVeFS56Lku3879Q4S+czjefNxN3PrYwbmNM9zbNnjW7DU7SvQSDZWwbBbpToNz8Qs
         F3kUcBXC2tZPGveGA9Y/CoLljNlpH6q9/RPZ0f/urtr9QAnkOR/CSAhbRZ3JIqCGzIAT
         fB4Rb456vyVGw0EOmEiwUC6VQEG8OIDaRDfHdvasrVOSqei6YHJ0jX8PMZVfgLfawHsB
         mgBBRHePlkwyE0l2jO8ReoDxxPiT0VtARmDteeILRcQ68Bmf/V7b+6OP2E4nZirCiEtB
         +Ob52vhBy918B8szPYSkg3Z/adLwuxT8RPQwYR/HTXxbJcyZ5qQTM80RZUbLL1bjiXvT
         qloA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749082; x=1799353882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16akgkR3U2Cjd0+fuwH8SnIpngY6bdfjkdvpTsxYwlM=;
        b=cdPBgNx1kHUZdiOrLyRRSvdqM4fGdJ+lzA124CcMXxwLidTv3dfAj6Q+5fbPBDBSIv
         wWe+QfxZ8XxP4KialmenlyP2OKDVj35pJJCVXtkBtbsO9x1dmAdWpKjxN6ymFNNzrxFA
         gkmlGiuDFBr7qrqw/N8y5o0h8l6DU0g1FptSmTiCoxEVB9VUJ8I/2avvwWdJxIbIZBfG
         DelJ+oApJEgJiIAKAga3Ebw/Run0B79/qHYnEJ0S8GZT5z7OM63E9eGvEnATvLNq9ns7
         oyZzb3k4Z5g4hIyzwCLqM9IR6QpUVjXFilq31i6iGNfnFRRP+4AtQpKr9HYChjPnM3pS
         CVtg==
X-Forwarded-Encrypted: i=1; AL+hErFuRB7vD1zMgF0QJKpXKvGGhY7H76D8e0Q8Qw6LPmsaiE9yN5fixPsTx9YXsGx5ToqVI8YNLPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyKv6w+/vLTk8VljinU2xNsBEQ2m6wn6KHBPl2lwFiHFCQILz7
	VwrmVC2XORTJrymF93v0bvvjhtkUJ/no5+SX2pyjyLM6klbeV3fxs6G3
X-Gm-Gg: AZFdTZfvxHVkA7ulqWEJ3he+XmuXr2L8ajD8EVuKdNEH/7Z5bfz/DSaVCHPGe4mjAQx
	7qOV1IIAEb3qWzFPxY0QsEoe62dThF51P6yE+LaScXhUQcPOzu+5yO3ub/92PXsuJs3VbJSOOOl
	SoDWlICJhOT1CmqKnPS9/yVZ9IUYw6XgxR1SzaXzwmeAwMxvbQ9e9STcmcCmqroSucyM+jZE5xP
	TffxsemrRz9z5fkPP5l2cOwV6/n4VkyqjQqJYOjvhh7Ey4OmCizw0dDFwbF4MvXjUXQBc6pEuaw
	IpqzacPSWr3kqo3DK5gDcWIV7onI4tOTC6npItHnE0nzYw1nhiAv1Jx9ialSQejfh+hCoHG3QYA
	y3dEawf9hC/mAmUzAf1oEFxXGD5MwcIoG+O75QHyN2eDWqAdU3CZYXYkjmCj7iqy5H7KGeCF33w
	+9FdDIVGWkfvlXjqoX/9sveczjoYpLKQEV3e3k3WHU1/aKvNOTDmy/WIiY+PoY7HFI5o5jwuMWn
	+R1lh00j1CBlZhBuSePHnK0HzwMjo4yvjRJFmF/Lyrg3X4kVZsoHIdTbNqm6bFHP6E/1oOCrq/A
	LtDk9pT7+5jHAd57umLbjGdNhe2P01Shf7M=
X-Received: by 2002:a05:7022:28b:10b0:1c3:7255:fa9 with SMTP id a92af1059eb24-1c9b5de4075mr29883953c88.9.1798749081807;
        Thu, 31 Dec 2026 12:31:21 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm107537226c88.9.2026.12.31.12.31.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:21 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/msm/hdmi: free the IRQ on unbind
Date: Fri,  1 Jan 2027 04:31:15 +0800
Message-ID: <20261231203115.3228281-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The HDMI IRQ is registered against the aggregate DRM device during
component bind, but msm_hdmi_unbind() destroys the workqueue and I2C
adapter while the IRQ can still fire, and sub-device removal can free
the hdmi structure with the IRQ still requested.

Free the IRQ in msm_hdmi_unbind() before tearing down the HDMI state.

Fixes: 152d394842bb ("drm/msm/hdmi: fix IRQ lifetime")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d06..c476714 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -252,9 +252,12 @@ static void msm_hdmi_unbind(struct device *dev, struct device *master,
 		void *data)
 {
 	struct msm_drm_private *priv = msm_drm_get_priv(master);
+	struct hdmi *hdmi = priv->kms->hdmi;
 
-	if (priv->kms->hdmi) {
-		msm_hdmi_destroy(priv->kms->hdmi);
+	if (hdmi) {
+		if (hdmi->dev)
+			devm_free_irq(master, hdmi->irq, hdmi);
+		msm_hdmi_destroy(hdmi);
 		priv->kms->hdmi = NULL;
 	}
 }
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

