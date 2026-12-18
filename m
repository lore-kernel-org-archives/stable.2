Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589175;
	b=tjHQiMiwioqwqwR2DgLhTis2r92yufbmJNotPO3eLbPVrnISMRKjvaS99xIVM/QQFI6h
	 njEGcbP9JYN1x6mX4DgMzQnKqPsc+xQDHC7tkbmRdLjINT1Yvjj3eSrDMDfwrk2cFCw0j
	 DzOuf+mj/vop94MRHWz7T4YWmyeLaXD+v2BXZ2B3SxVqyTHnnnRLYXBVCnVRPoq1dhvqs
	 iBUJeLsWHOzraxUm98XERleQIFFew35Yvb1gNB7ZqsxVFHBCPGnWfO9on6vpiVksmNHIp
	 UmvyhY1cIKZ8iIHprL8vImOD4XJkKqWVhQV1vhKS36WT+W0VnJJk5W/hj5InoOzg1ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
	b=h+hcpJrg5/roMdlZyux3TVy5h3H6GHNia6ZEBlkFQQLzOBEPTXNhsG+xHWs2W+qw6CRv
	 3Go2ALAUVGG+wmKFzP1k2WIkXdFUNJL0yfgB816tyMcXlxyVLySEq5yR7Lc+rYv+ayOaz
	 XFp7pzO4zzt6/EAUkrv/hl1qn7lUaQHPKWAIrxo2M2wOmmJQhsa4IibvlmQjFYUsnPiEx
	 qdKyn6xFLByXqHxq150PrJvjYLs9n9Y954hAVVGb4qMTbbQgMUODow82Jw5VnIFW6ZL24
	 227cYPi+nYpGXa3LUlDQ7pvPW+ouMnBtkVt+FrU/MmWBEfesKAMBVYLzcyqHtZVa2ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HYSr40wP;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0F2606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HYSr40wP
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56c646b924so59663666b.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589174; x=1798193974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
        b=HYSr40wP2d8McjswJR7OTXh34jFv4n1mzWoYDu1YDuCgzI0kf4DRZR0UVOqk2HlUd4
         1LYgUcqHn19knVTw7q1TzRpJvBpG0RDPFSAGBf1Y454X/wPEseax5zz63HhcZAyqkGfq
         XXe/gxYCXDX7Vc/VE0IhrVAimw2o6WX3XqkO5pw90BTbYjn0QJORIAC2LYKEv54LtHXZ
         CXMbnUfvS8bD6u+U6tHlbWB+qp6Q95FocszYfMfrDBXIvWQzp9zcjQQpLTkZOwYhqXvq
         cPFRIh1w5JVM9ZBtIHQ84H3W7BZ0v7Lf3jECkSYvO1q1DrYuhMl3HmFcceQ0tSg+TxnA
         ejgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589174; x=1798193974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
        b=YokQwlYDleewZOP8zgMxP6U9/H6AV66HxkGHw38QQPLV/I4Hm+SSfG8vxOxFVMHGWo
         zcGGV5LtA7dqzgi+LRN3QhuIcw2sJaciFLqsfxHfYKnqvJlTNXBxSmvQnrCvgMHGulzY
         xSj1bcwxItcmnzy3QBXRI7LdYQ+HhFKVPqrkeQdvyVx4YI2QgaX5Mwv4FzK5Ai8w9Yym
         XpEK7yS9yLJcw0SbeIs/giqBs1A/Dafo2pdnrDdCr7NPnuAOF+EwiY3tTk70tWshmCUK
         ztVUTSB35jsZ73cGVyAyDnLYB6lV6xPblOashdlk5cRNj02i8m01khlsNmBMgNX1jxG1
         cTdQ==
X-Forwarded-Encrypted: i=1; AL+hErGCDVcawRsMhV0IhTVPx9QTEctgw4in2DOsE5maSdqv91tIX/Nz1FRwM3f2UDr22YL5kn2amX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9Ojyl4SJClag8VKMAP/ha4XtUXUbC40G02kra/NFmIIi/fDpL
	sYv0ib2sFQHpu4Z927xW6VcaKu3imxi0KZhJ+JT/pM8OH3gtKupx3aMCo2rwKR1m5Enc9ZhPb3E
	pNt9j1x8=
X-Gm-Gg: AZFdTZf5OBXraBbFkH6MI9vmyi3BHpsbS+Tt+EHa0YoqcmKPjECNjTV84IU4qGW6j0G
	0lNB3NEMjZmlf609glNpz4XV0q7dDYgH/aZZkXMsHi7qi81OeGmnwxEwkdmvTUXLluDyDYlM+XX
	Lk/Ws0rpmtlwEs6D2GYi/DkY0m+Qv2Cx4owlBDUYO0+va3Xe2k8JdnxhXALq0n3vVXo2wGFyUQ+
	5AcH1+cYwDQbDEevwkk/nzXGpYbLtyZYOpDuZ1rX6hlfzUuGt8gyJ21ZVbEEf4H/RvZhfaFeOWs
	C6EaFQ9zrdNpacbeQDE1WHCpaxx4m8GtHayO/x+V2SeofQi7Qp0DNPF0ZN51UqahqGz69u3k9L7
	gd42/Kewpnx35NPr7RUp6Yq5BmKOZynLdFcoSfyopOelCZhj1+dtnS/pqPJRP9nWo0phxskif7h
	90TQO05wa5WMYKdxbWDc/gigVkwpFYR92r+HQnqKTjQSpfQaAFTqyyf7vTVgGfKuIylkqPdXWML
	a5lmjqWhFWcLg1kWC/opzZnhCpGELb9w6TkEokFtkw12PyOO4zvN7RgmCYJMF7eXM7+uIC04+pa
	z0rR5b2xUsgjw1nyMpKAAgflijWcaQb+I9Di3gtSaMqoXaJEcMK9OypNR9ChGHv+kc34v4iqNHB
	uz9+5ABbaomOJFO19j0FNhbNOuSzQ1pFs+bDmuzJTLk1c0l3Juiz0KT+eY23t
X-Received: by 2002:a17:907:1c8d:b0:c56:61d6:f8ab with SMTP id a640c23a62f3a-c56a37afcadmr370984766b.43.1797589173954;
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:19:32 +0000
Subject: [PATCH v4 2/2] phy: exynos5-usbdrd: apply gs101 postlock tuning
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-gs101-usb-phy-orientation-v4-2-21a630cee35f@linaro.org>
References: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
In-Reply-To: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Phy tunings to be applied after lock are never applied on gs101.

On gs101, gs101_tunes_pipe3_postlock[] disables the high-speed squelch
detector when in P3 / U3 to save some power. In U3 (USB3 suspend) there
is no SuperSpeed data traffic to detect, and link wakeup uses LFPS
through a separate low-frequency detector. Disabling the high-speed RX
squelch detector in U3 avoids keeping it powered while the link is
suspended.

Apply PTS_PIPE3_POSTLOCK once the PLL and the CDR have locked.

Fixes: 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos USBDRD 3.1 combo phy (HS & SS)")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 71900530a785..74c48a3d338a 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1750,6 +1750,8 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
+	exynos5_usbdrd_apply_phy_tunes(phy_drd, PTS_PIPE3_POSTLOCK);
+
 	/*
 	 * Set these while still holding phy_mutex, so that the orientation
 	 * switch callback can't miss an orientation change.

-- 
2.98.0.rc1.299.g237ac43ce3-goog

