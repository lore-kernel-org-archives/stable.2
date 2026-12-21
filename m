Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840566;
	b=nt9Sd5d7BvPh/FtY2WGc5FeaR6XWRcjavjLvF0WZHM9CG0u7MEXqpDqYUSMitNbwuGMI
	 zV/2lMVFtVNzym7lT3JV3g0GXGSX883vRXesiVFev0xbeX2JPH6TBTpVoLuy+bWwiver/
	 XlQVN/u6sAPo/tBRROOa0slhWmU0bXKKlVs9XaStGByU36B7d+rmDtEcP5i8FfUNlvd5g
	 matvhTuNjd4wBXlUHCdMt4meyzn4/emrDp8sL1xHk2QQNj6Rsj6Z8xlpdctCh54NpxbGR
	 Jp/kgT/L1GKOMXeQrwGfwDk7n18hzK6tYT1APKgJlHBgy0qUlfn4/q+eOl/h6G7IMRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=64baLq1biAVgNUaVNhMduJBsQCRmpWL9VLgrlOX4xbc=;
	b=kYfxFKdd75kCZeaDJIIp6IHJTBPZmHCzbqR/+oAVe9GxIugV2YZVSucgc2yBtPwHRQi2
	 /xMBd/e9jsU02R1Zh7mstHa8cZ+T5rb8rUYshys2knEEMHGdezp0J9j2T6Vp8d1+MHHgV
	 QI3bxHbCm2F69bPn8W0qvV35DsLFMMXa3ki7VmuJgy6QMbgJmGS7FxhWvUtXSXXazWvvM
	 h7mdEj+tIQLK0BdNoCho7KQXCtSPtKhf/AAr2CfYD7V24j+vA7uW0waw+89ZwlGIto/Pa
	 PyEigbSbMgNkG+uDm3smGLVnwlOUtknaO5A9RAohBRQ7SGVQsn5ShaeK7jTgRaOzsEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTEqenHn;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857BE606A335
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857BE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTEqenHn
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so36507765e9.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797840565; x=1798445365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=64baLq1biAVgNUaVNhMduJBsQCRmpWL9VLgrlOX4xbc=;
        b=HTEqenHnG3NpRi3x26+DHQSaNJSJs/VovsUnqmdVK5hElN9W+O/Phd/79CC7SUrBVE
         RsxiM13MuLMLAw5Ui6sLzc6pwrLGzSCACCogDwYGEPyu0FE6Xrwu+Uyj5IzT0Klf5OpO
         o9XH8K4Cso7a2IhsAc+6PUzvhqspkSpl7RJbu5xAmNK327bMGuim8A5u3sBd9J8NwUeL
         Fr+ipcVjdb5fTCwAUVlOmW2EqPJqL+h5GxkOEbzEZzVc6bSYANRIBil/iQf/b5pYIiwQ
         WYCGEa03PpEdsW6g5lTwAqGSOAlV/HIkiDnwhnA+WbblFUjx66h3IALqOveY9gcUdEky
         /opA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840565; x=1798445365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=64baLq1biAVgNUaVNhMduJBsQCRmpWL9VLgrlOX4xbc=;
        b=2cbHIbKuLv+M2SHrnxG9EKy6DrkHfc2NnA7lKpcpKwsWCFLkzdnXunp4CQm1v7JNdj
         zx2Rmm4BgBD6Vd9TeXpKIbkwM2ASD8O0/QHcm7P0Dx4qV/+nGuFon0ayF78eNUloMeCK
         qiDC3GnzNoxDCCaB4DmzjOieIcglLPzQWQwi7n7VQTOwMJ+F85N4dqxr4ybaRetI2JST
         P//ylT3SDTxlCBThFvl4H9tqvQBMpoTaieAMyOn5kazF2KrqQvMhXkpIX/lrLVkFkNVL
         HWofwtUe2/Y1BebuvzXRL2UrVCdM+QPRNGtFTD0tJmheB71EOawRYGl2OeFlRl3Yc23s
         VJ/g==
X-Forwarded-Encrypted: i=1; AL+hErHKYY3/FGqC+W3tKnTRZzbSZMDx71Ng8q5YEsfDLFv1itefIJcaqu6gkrLmClL/xgycmsnTULU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjWzVrq9WCDfPOg+/LE8gBZEplBrwKnkBV8FEte6Pz7hIc726l
	mgtbxdl0r3JYEC/1uNBRZm+6XjQAkzLfUPoaVT4P26sy+jXiPzoAd7Eq
X-Gm-Gg: AZFdTZdob2Xx/mHPwF1z4nFttq8SdEIlamqTnOys/XliprtJLgdp6UzrhN6jGQAia3k
	Ir7hPo+i2JbAHbN50/dBb3Lz2BQAbEXh5RiYCX/HoIpfU8e8+hMzmCeJ8iakc4p9trBOOpy/G4J
	XDsOOZsqEJiB29nvBhOnzifJSojuYQ85bgXKBseJxLNZgwRd+cxQnKOE+mEyiK79p+iM3l47lx0
	z0FlEitZw1sdZSYVEMAZe+d0YaKCCl4JGr7UMUi27EmaRw1u7FxWUWlSi7iSyinas2+GxD6nz0s
	Aeo/jz6+jv7QbPm4BoLKYVeS5XPtR3q77zk+/2UhEEfA5Dw8bMXzaCXlv3mqeirQBWnEIiTmgc+
	rRDRjLOJTvZtkQzGvJXwrpV4MkwB7Zb1hCRZncRd24Xz1StxP9kbm6UxSQzhoC7QsoIuhA3K105
	VfR7/1+UDgs04U/7ylvVIebgDTvqjjsmyVcdiyJNFF/1zXNYq0yr17iyRUWZr/GB4y00R1YQAUc
	ITnORQOFss1pYyAVeYwitYi/cPOnnDcjD/CuNceF6N4flB+nhJ60hRLLbOn0hQjBd70DzBXPhs0
	fnj7bbkUf3NYwhku1veGN1xw97qDCTHR+JLQkOZJ2gEXZyHiytC5DGK4qnYWM8mngfODO6g=
X-Received: by 2002:a05:600c:a41:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bdb25402f3mr98512905e9.10.1797840564876;
        Mon, 21 Dec 2026 00:09:24 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.32])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm169693285e9.3.2026.12.21.00.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:09:24 -0800 (PST)
From: zzz4android@gmail.com
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Sean Paul <sean@poorly.run>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maxime Ripard <mripard@kernel.org>,
	Joonhoe Kim <26rote@gmail.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Teguh Sobirin <teguh@sobir.in>,
	Abhinav Kumar <quic_abhinavk@quicinc.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	=?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
	Rajesh Yadav <ryadav@codeaurora.org>,
	Sean Paul <seanpaul@chromium.org>,
	Jeykumar Sankaran <jsanka@codeaurora.org>,
	Chandan Uddaraju <chandanu@codeaurora.org>,
	Sravanthi Kollukuduru <skolluku@codeaurora.org>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Archit Taneja <architt@codeaurora.org>,
	Jani Nikula <jani.nikula@intel.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Peter Zmanovsky <zzz4android@gmail.com>,
	stable@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH 2/2] drm/msm/dpu: avoid division by zero in tearcheck
Date: Mon, 21 Dec 2026 13:09:14 +0500
Message-ID: <20261221080914.4731-3-zzz4android@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221080914.4731-1-zzz4android@gmail.com>
References: <20261221080914.4731-1-zzz4android@gmail.com>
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

From: Peter Zmanovsky <zzz4android@gmail.com>

dpu_encoder_phys_cmd_tearcheck_config() computes the tearcheck vsync
count as vsync_hz / (mode->vtotal * drm_mode_vrefresh(mode)).
drm_mode_vrefresh() returns 0 in some cases, so division by zero is
possible.

Bail out of the tearcheck setup with the same early return already used
for an invalid vsync clock, leaving the tearcheck disabled rather than
programming it with a bogus count.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 25fdd5933e4c ("drm/msm: Add SDM845 DPU support")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
index 45079ee59cf6..248b6cb2dfc2 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
@@ -348,6 +348,7 @@ static void dpu_encoder_phys_cmd_tearcheck_config(
 	struct drm_display_mode *mode;
 	bool tc_enable = true;
 	unsigned long vsync_hz;
+	int vrefresh;
 	struct dpu_kms *dpu_kms;
 
 	/*
@@ -384,8 +385,13 @@ static void dpu_encoder_phys_cmd_tearcheck_config(
 		return;
 	}
 
-	tc_cfg.vsync_count = vsync_hz /
-				(mode->vtotal * drm_mode_vrefresh(mode));
+	vrefresh = drm_mode_vrefresh(mode);
+	if (!vrefresh) {
+		DPU_DEBUG_CMDENC(cmd_enc, "invalid - vrefresh is 0\n");
+		return;
+	}
+
+	tc_cfg.vsync_count = vsync_hz / (mode->vtotal * vrefresh);
 
 	/*
 	 * Set the sync_cfg_height to twice vtotal so that if we lose a
-- 
2.43.0

