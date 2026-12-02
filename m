Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252612;
	b=Gc/ApCWn7FRR06uP8SXiAnsCS6Vyk55gysA4VFHCBRGDqCX8E5iSqCrtpCzoPskvkuAN
	 DVmEv9sNg3ijHGH/nDBtDHArJ2UhD9cmS/JpcVEcr0UIDv8LpIOJm56PN+gTpdzPbDg1/
	 +CgFxMgxYBWSej9ohOVUt3uoDLDb10bBY2RKpPerKSBiGQsuOrE5mevHTAWYMY2jWSGFq
	 oFJgt1mKTIIBpyM8XVNzfkl5he8Y944vAD0wGSpDDkUHVbOiInhCgRo7Tc/Su4aro5ZOW
	 xEUlToDyyzR02XGQwGRBwYLQhw0CH2HSfxH+wSZLrWPHRh7RiaA+gwbl453Bp7whB3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
	b=1+X6+SEHfxALKx1Zm2gXTRv2c3n63ejVZmKI7zE8R4DVWgVE2V0ziqUvH4SkFYVCalxX
	 Iv4zPnzq9NYm/si/+L4X+cZhH4U/BRuX2pOW4Q/DpuCa8Gv1D9CJULcpq8J9jmcepHuJv
	 cD8XtEHlILtP+L+MJtEDN47xkhB5shDeup3i1Jwqcmcv/ndKBr4Wfd3a++pA2+zrPHRak
	 PJ53G8QaYzshk2qEA8ELeHxZzyi8lV1YDyFxKtJsqVxTDAM4+glBO3+S9UtuvquEoNkzK
	 iYcQLOilah3m6XfrhXfDHFcxTJep6mBHYHUWNJkZ5bBv/yHXfqfTJlp4mBBlLKsZhRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lczwm7Su;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3070606A33E
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 23:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3070606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lczwm7Su
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2676225f8f.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 15:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252610; x=1796857410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
        b=lczwm7SuXNadfUdelGgzz+VCkBdL0jHgTH5NKAm5/9NKdvvjxS2+T6E4epHt2IRLPh
         iRFFAcKMtyVB6hY4MGLIw5itTN/I8jIc1xFWr3onrMUfi3en/fYueEeHu6aREZtgRNeb
         1c0xhBWnWykCscbl+cu47zinBynhjqJ1awcYAE0ICGaFlbGcAd+EaNerEPVIrRKX7Hr3
         9YLjRtSx0CFLUNvcWSb0b5R+jMvc7K7pRqhrEXCishLuot4kkFPV6V6wgw08vtyI6EMY
         ntOHbQnlRnsExuItRyj6sCYqIWfMLJp8FG/TlsyJgvaYIOUA3w2xM+1ExNo3kvgA+78d
         PG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252610; x=1796857410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
        b=EVG79so4mv91tbo1e9bnUSLAgIF+jx9tJX47Jbn1zhvtDd13mIjZMm+CYdYHG2R2Qw
         EmTJkww4ImmNnnPHugxcl7zBOuVvzrQVTnugr9VY3/9Aw3juxTp1d/iOkcBeF4tFbiTQ
         +sDO6PPuCgMKdczkOjddXpVhztl8y6Z5fxNLrHaQ4MCxYU7MnFITU0S2Oc6zAd8jmQLt
         4tNo8b38kRBJ/K4iSZkNRZOZZoCMRbPcRQQs4ab21RQxc8HdouFPAz3wq/s+HgXykIPG
         NplR2/TOY+6MoqVP8kqInvrjkGJki28qMNdKEUDgDZMQ9g/P22rglcW76+0V9aH0IEaf
         qcPw==
X-Forwarded-Encrypted: i=1; AL+hErHO0yNkBmqza8O32d//xVHVmHmR7X58I8lNUBcfq4CkXDadhGW89baindsXXwXuTfsXA/TwHEg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rJAewbGLFiH0r9LX5hfz9JvBoEhyCN5HCVF0/gB+JY0Nw36Cd
	+DhGITI4J5bKhCADfAi2dYkgc3Jun7M/7r0fZ4bK1bGmsgEH6Nary1Mz
X-Gm-Gg: AZFdTZfMEQ2h7yum5TSkWtsCJa+P85wPXAEPkaMCdmVzmmjiZqaBau70aKcL/JqfEJb
	MaS4GiEV/94hPVm06gn4bIsdYvPbkPp3U4FQ2rL+4HlOHKHuKdd1sego6Zp6R+jJ6SMgfyj7ydL
	RNYg4gn1uV6v48AvCUBj+4kpBMy9vj0+wiKJdrYe/gdnV7KuhCfQq0tqhGZg6M14W1DZTfKQxV3
	2AujDXnEi7Z9ampFFCPCgfkJnS8gmVSKjEct7dB1t1bczOIRlrm+7B1TZyT/7cQeJVhj23cEB1a
	zoIod9dHJB5/OfJSjAEMuAShoKBmFdfB4vyY0E+EMEEKye40q/lMDlqHVEtYgWKHWpSC+i6upWY
	Lc5jk0LZMo8ge938oRT0Z+hIbQBbwLViCOVG3gFcwU0qgIUKDvvRebpmVspNJqv6R8lf9MFC+Q4
	IAfwNNhnV8yw4OSvd8WRsUTllTmUnT6mzssQb4SRcuYjGdN6aW1Zvneboou+Mc0DySchjzY181L
	3glkwTtqMkrxioCc+9vxxxwNXKlmffIxFWXFiudWZ60QD9ZO+w31+4kKLGE5t4Ze/r3fXGoDdHU
	8pPPniKk3k3YK95QiEV62pGYT/7wZV9VxE5jY1/KwtqPabh7rj7GcyJN4TU8LQ==
X-Received: by 2002:a05:6000:2506:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4abb47b0f64mr95538215f8f.37.1796252610257;
        Wed, 02 Dec 2026 15:03:30 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:29 -0800 (PST)
From: Gianluca Boiano <morf3089@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	stable@vger.kernel.org,
	Gianluca Boiano <morf3089@gmail.com>
Subject: [PATCH v2 2/5] media: qcom: camss: Look up link frequency from the sub-device on the CSI-2 link
Date: Thu,  3 Dec 2026 00:02:59 +0100
Message-ID: <5d19d927b932406078059b4365a796e1c49f141c.1796251498.git.morf3089@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796251498.git.morf3089@gmail.com>
References: <cover.1796251498.git.morf3089@gmail.com>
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

camss_find_sensor_pad() returns the pad of the first sub-device found
upstream of the CSIPHY that has the MEDIA_ENT_F_CAM_SENSOR function. This
is the pixel array for a sensor that consists of several sub-devices, such
as a MIPI CCS one, and the link frequency and the pixel rate are then
looked up from the controls of the pixel array.

The pixel array does not have a link frequency control, and the pixel rate
it has is the rate at which pixels are read out from the array, not the
one on the CSI-2 bus. The link frequency used for the CSIPHY clock and
the settle count and the pixel clock used for the VFE clock rate are then
derived from the wrong rate. On Sony IMX376 that is 800 MHz instead of
400 MHz at a 500 MHz link frequency, and the kernel warns:

  v4l2_get_link_freq_ctrl: Link frequency estimated using pixel rate:
  result might be inaccurate

The controls describing the CSI-2 bus (V4L2_CID_LINK_FREQ and the CSI-2
V4L2_CID_PIXEL_RATE) are those of the sub-device that transmits on the
bus, i.e. the one that CAMSS has bound. Return the pad of that sub-device
instead, as the other CSI-2 receiver drivers do.

For a sensor consisting of a single sub-device the result is the same.

Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/platform/qcom/camss/camss.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index c54185c93..cf86bf04d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4513,6 +4513,10 @@ void camss_disable_clocks(int nclocks, struct camss_clock *clock)
  * camss_find_sensor_pad - Find the media pad via which the sensor is linked
  * @entity: Media entity to start searching from
  *
+ * The sensor pad is the source pad of the sub-device bound to CAMSS, i.e. the
+ * one that transmits on the CSI-2 bus. For a sensor made of several sub-devices
+ * this is not necessarily the pad of the pixel array.
+ *
  * Return a pointer to sensor media pad or NULL if not found
  */
 struct media_pad *camss_find_sensor_pad(struct media_entity *entity)
@@ -4530,7 +4534,7 @@ struct media_pad *camss_find_sensor_pad(struct media_entity *entity)
 
 		entity = pad->entity;
 
-		if (entity->function == MEDIA_ENT_F_CAM_SENSOR)
+		if (v4l2_get_subdev_hostdata(media_entity_to_v4l2_subdev(entity)))
 			return pad;
 	}
 }
-- 
2.56.1

