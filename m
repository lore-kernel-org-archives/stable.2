Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749041;
	b=v1z9jOCnS4FNioMj+leUSiP2Cwpj/wwS4ylh9740wCGPDFvMuQdCV6El2i5qVeHCO9VN
	 MzQKTNRph8xhPuKI2lOUUev8go89X/7NyebWIYvm+atCk/v/n0N8ZxE/QSoxL7tf98RES
	 slxRghRJYXSnH04ESIHDhY5RKnBxyS7U0ugfgOdtI+ESlgiEzAk6GCjDgNDwoE23o6SDj
	 Fs74JHKAwU5KFHuouniKUb8I17U3gwbZxPrsZxyK3CCDIlMWo/OSruDUaUqAvkVdbhMUX
	 5HkscazDXIO33eImTn6cxYiVxE/F0/2vMpqMYgKqJ9VTgJapfqH6pbpN0acIJT8wZUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HRy6iNuXz+Y/fx193LaFgQdFMJptpZLeXhhziJKvapE=;
	b=4cJDIPTSOfURNyBdHCkqIvye7oBcuskNtdJYCLii40ipBbnPCHPN8e18PHPPayFYOnDC
	 UwIgnLShC4RvO0iFXu4TvWHdWweATl+rwf2e6iM5oLfnapWulHOqWKJ55KZjsehPKOOms
	 xrlALhVM2rWfrkRXaJ8LUjAKxWEh4BbN4xOS4ljJE1XHEOzMH6tp5HMFhDXoX8snVPQPK
	 BlbeumazqbZewvvAidTdBrY4lDHFzlwZ4Q+oLciCpGDQpXc2MyRmAqSqtIOI4Vc1oyYV2
	 ewVosvTPOQ2Jb5AUy4Dq3Im7PfRKfTIfNRuKbP7/HRXRfrL3rji20pS3u02VsJbWO9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSb78kJB;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269B3606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSb78kJB
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce46f965939so1957859a12.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749040; x=1799353840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HRy6iNuXz+Y/fx193LaFgQdFMJptpZLeXhhziJKvapE=;
        b=TSb78kJBzg4W7MRy8GHTeEgEq2ng4L4CPbbG4xHlbcM3nZXZ5K4MKPLCOE0kQUK5n+
         CpKcao1iwSJaWvwZHEHCWq7gOvJxGl2KtJFK/u6dyd85n34En4akPxtTctj430dFUjfz
         iG1pGIMxGPQkorN0GDJR0aUuD7FSTzRklIjP+m0djzuK1ZkGmsLrBhlTTCwbMrFb3XYM
         xEE8HbQytYoHQ0ufFf657LpgoQkIhqgBgLRSIVUq3OVc9tykeHHYG9vCwyZ9+WFDaJg0
         scsPAIKEgi9A6nHmXqRFOV0LlE0pnH2ijeEjaXL4WBTy6BEidr9JAloc9HSxnRVLGMMR
         cN/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749040; x=1799353840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRy6iNuXz+Y/fx193LaFgQdFMJptpZLeXhhziJKvapE=;
        b=DLeuubiaT34liw5sxXGe3/UzH+eWZfudOEi6poSbchIEfTg8bMIMdIiFvU3pgeDiHd
         xgfyEydZZAty9GQGwcoKAn3vIFy2FuvBLJEVI2BaeyZSYw2mG9NINQd8gAIXfsVvn4VD
         dZs61M9zaoqvfZSgiHfmyQH+1/VUVLgJfyChQbQbU1g4Memnv8qfF3tGP1knR6AKkVIy
         cegSrY+d31TO6jMlYNANZ+AgDlMIXhScEf7FKJ9GX0vYh1ALZYlPYZnKoRyBfq+SW8MO
         s9vHgrOrUF3yzX5vivppuBU5sBRaZ2c2dfpuIl9l5Kst55iurQTX9B0tEkG3Tcmhs6hl
         hrmw==
X-Forwarded-Encrypted: i=1; AL+hErFIra4MYojeaMt2HfLJMKU8fv/g1a/Rx+tv0KUP7RJoW+wU47GLdg8awzuGIJhnm/7kIbiM4ek=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQb2NxnYq66h/jrZlfZPlnbdBlobyxXleYPoJ65lAM7LuaKguJ
	rSXv/zpegRIEOoxKPObB+FmQdxV1zZGo4vr+5GrHzt4q4ynoaGuNtnlN
X-Gm-Gg: AZFdTZcZFO/usb5Qap9TLI3yzFiAdBOI0ad0jJnYIIw2JNSfjJoytp383lZGeplqmcU
	r1zRQ2MpNGpwiX4ZR+T0MhVpWJuKRMcLWTF/zt2Pc/vEYNOVLYBB52roNVWzc6So7Ut3q34cR58
	HjV51q6NZHfBKSKpB2cQ53ecMoC1HlA9QcVHIV0NC6osgoUhXCZRpAOC4ptWb4aE/o7Diyxfdtg
	mES/Ysrx0oJdPD/VeY21dmuUxl2sFImRzBy7skY5QPBynhfAOMCPmMshlw2KvfF8eCHAVLMFlG9
	gf0McGW9b08dBvvohaDEgfr4Vdr08GQVJngs9BUYfNF/XhU7Fy1sFw8Q2b1O2WvfaaXVnU8QMRS
	xXLZxnakGCOK8K79PqTGazE1CDxzmwSx2Q3pWVdNcpwbrurf+LMB06lwx7yoUW+ClnKlmfJ5O08
	ri1DbnpuXJSZtKTp6trKwjyFDaejPzVbmaXkMz8h9uqv9QI4xTPXYzGMoii/dJb8OQTWbgv719U
	dsVL8FpNkCXMvU3IQ9oWghKUo8/dWjfTnrAW77yHHeBXSmiJO04Dkp9VTpocKH4Qq3bBZZqNo9i
	hTLvfUB8KGUgnuAlvVkf4xvDTTGxI2Ue8Cmf/76EqKpU7Lvvsffg0fpK
X-Received: by 2002:a17:90a:e50:b0:3bb:f56d:6d8d with SMTP id 98e67ed59e1d1-3bbf56d749fmr15077787a91.56.1798749040317;
        Thu, 31 Dec 2026 12:30:40 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm60745352a91.5.2026.12.31.12.30.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:39 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/bridge: ti-sn65dsi83: cancel reset_work on remove
Date: Fri,  1 Jan 2027 04:30:33 +0800
Message-ID: <20261231203033.3227529-1-0xbeac@gmail.com>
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

sn65dsi83_remove() unplugs the bridge but never cancels the queued or
running reset_work.  The bridge unplug synchronizes SRCU, which only
covers callbacks that have already entered the bridge critical section;
a pending reset_work can still run after the device is removed and the
containing struct sn65dsi83 is freed.

Cancel reset_work before unplugging the bridge.

Fixes: ad5c6ecef27e ("drm: bridge: ti-sn65dsi83: Add error recovery mechanism")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/bridge/ti-sn65dsi83.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi83.c b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
index 77ef161..4beeff2 100644
--- a/drivers/gpu/drm/bridge/ti-sn65dsi83.c
+++ b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
@@ -1064,6 +1064,7 @@ static void sn65dsi83_remove(struct i2c_client *client)
 {
 	struct sn65dsi83 *ctx = i2c_get_clientdata(client);
 
+	cancel_work_sync(&ctx->reset_work);
 	drm_bridge_unplug(&ctx->bridge);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

