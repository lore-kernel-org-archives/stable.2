Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897207;
	b=gQey4BGg50rCYHL7LopDwjS7b74FPVixxgKp1fb2byqpVeHyM+c+vt/Wqin4gib6ICtq
	 EQjl/nMC+1oKGwVZGfLzcZ3uTCgKmFsKZiNENbDhl2FH/pwHzYVRTQc7qx6eURWOO/2pp
	 jeE4xOT4PCzrDvnj6m0EjQ3C3S2P56dRgAzQDLo8wtEVO78lMgw4jO7NMHD51855437vf
	 D/oxqs+DDPzQnSe8nIQJ7rg0oo1bJ+hMZma32iokjFaxPSbp7VKILhiY1yoQMZP2YzqKG
	 hHXdwRydEI7vV4TSDyC0BlL3P9+FTWCN7u+ZQQMj1PHVHQSA1D3P/NxyNWRrG/Ylv/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897207;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XaY5gPtDB/X9jaqhykQLfI/d/GPS7TIPqmzRxZeuZ/Q=;
	b=1Ea8VnLwwZpMRqPmUEcobrPYt4s7hLTMd9kEr1WZE/tmPchr7ScVZ8sr+Ge6QvKvEnZO
	 2C1SkuYjMSlX4DNV4Pjc9qEndjMoMDueu5VPv8lFNh/b95FmSaNHjxhcnazqNsMxs+lp4
	 n4rcBljSyeGm5IxF6ZIg1gAfnapeiCiSxzccp0bHt/BLkjqhcVet/cQnGrrdbK/B4YCNx
	 kwRvZHz24rmGjIFcOzBYXEPRs/bIu+pERZzc1iSDX8PblLyP1p80d+BZIVWcZS41qxIZF
	 0xfurcTas95e++uqXwXpldK4DY5EUDwyKbfiQXG/xLQJxDIxmzACvE9ZNLSrvDEkLSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=FtkQyTHW;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09695606A68F;
	Thu, 10 Dec 2026 10:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09695606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=FtkQyTHW
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 7D4CB270;
	Thu, 10 Dec 2026 11:03:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796897038;
	bh=jPKP2lTZ8VFhxG8QinvZAT86FpVHRZIM7myPbMb0xHU=;
	h=From:Date:Subject:To:Cc:From;
	b=FtkQyTHW8O4hdqucwS8Xagvt224a7d5fu8+7naAdcxbdLCWnp5LTwVkcrq7FidIsv
	 VCmdjIBvXD4Hkabe2p+qLKRhogdhJqxnvzMpxJe0lfT/a3wpXuuirzBrUjqaVd1wYr
	 sYsJTeDDYHUvhsBUvARxwrZ70LzFoXpDn7Bm2Pcg=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Thu, 10 Dec 2026 12:06:18 +0200
Subject: [PATCH] media: raspberrypi: cfe: Fix the compression control
 register value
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-rpi-cfe-fix-comp-v1-1-38f499d0ab68@ideasonboard.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWZukrcvCq4hFjcFI0LSIRLy7Y
 vnl5PwXBPbCAarkAs+HBFmXCJ0mQKNdBkbposEoU2qjFXonSD1jLyfSOjss2ObKdllpKIN4c57
 j9iXr5nfY24lpeztw3w/z8E/XdAAAAA==
X-Change-ID: 20261210-rpi-cfe-fix-comp-5ea40ad362c3
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Naushir Patuck <naush@raspberrypi.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 Alen Karnil <alen.karnil@ideasonboard.com>, linux-media@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1657;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=jPKP2lTZ8VFhxG8QinvZAT86FpVHRZIM7myPbMb0xHU=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGnmuYrOzgt4mYcziLO4NgSXSBkCaf/4Oglvd3
 v0OWxrnh2WJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxp5rgAKCRD6PaqMvJYe
 9UCOD/oD5B3yD/cDWxFmvnkrFAfXEORr5x7x53Pxgr4jEtsMd02Djd2geR4qVAw85woK8P49gZn
 Al4278GJ99OPMaTZ7gUTQv4vUyH9zZLzO2fwF7otmL278giU+yakSJZzctSw5pFPZA4JwaOBdND
 //y5uEe59fifCGuxjU9XIRAlqwRRFYeJn8hQ90EKyOB/Y5ZGKekctxwnHvTBISmaKJTpDBItsBb
 08fkm1mIP9zKmKbB7qGXGmYLRSdi4srKefZKbnHSN5xF8KoVdMYCbB7fTinQ4LuASkkPIthkS9w
 FETe19z9MrwiYd1VodNoMWuJKu7K2m8ZjLnQHAZny8bfAXztI0maU3NH8t3VpPCe17/ENXZ6hgF
 Qr7+PkF1AXbcQwgtDi+krwydwUOlBX93aAVlGSme9oezk7XddjjWYh/ohivF1sfMuHWjbQk6DEr
 xiPuQt+gu6V9fHj/yIKC1bLOqW6Uak7N3nNauBe9S8SJRszl2DDz98Ct5oXSvfgUbIbbXu/2tr0
 zjWARqZaYvOH1rVuL3cTWquMKMHibz0B8CUsLdBXeC7k4dUxlahFO5UZhSTJTCoCi56mtC7Rt9B
 znOseXlRJRMSOvR0s7AqZWXxZ5cx1Ds+H5d5ak4Q9Y+ibXePaDzb7wIusV5HbZVG9QAv2+lJEeZ
 x2ay0miihvLU3fA==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5

Capturing compressed frames from the CSI nodes (i.e. not via FE) does
not work, and the frames are received uncompressed.

The issue is in csi2_set_compression(), where the driver writes to the
register with the aid of set_field(), but has the value and mask
parameters swapped.

Pass the arguments in the right order.

Fixes: 6edb685abb2a ("media: raspberrypi: Add support for RP1-CFE")
Cc: stable@vger.kernel.org
Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/media/platform/raspberrypi/rp1-cfe/csi2.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c b/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
index 66d0dde6d840..9138a5769fb9 100644
--- a/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
+++ b/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
@@ -304,9 +304,9 @@ void csi2_set_compression(struct csi2_device *csi2, unsigned int channel,
 {
 	u32 compression = 0;
 
-	set_field(&compression, CSI2_CH_COMP_CTRL_OFFSET_MASK, offset);
-	set_field(&compression, CSI2_CH_COMP_CTRL_SHIFT_MASK, shift);
-	set_field(&compression, CSI2_CH_COMP_CTRL_MODE_MASK, mode);
+	set_field(&compression, offset, CSI2_CH_COMP_CTRL_OFFSET_MASK);
+	set_field(&compression, shift, CSI2_CH_COMP_CTRL_SHIFT_MASK);
+	set_field(&compression, mode, CSI2_CH_COMP_CTRL_MODE_MASK);
 	csi2_reg_write(csi2, CSI2_CH_COMP_CTRL(channel), compression);
 }
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-rpi-cfe-fix-comp-5ea40ad362c3

Best regards,
--  
Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

