Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556814;
	b=vtEp5h9YMnInzm1WAlrWFBbfuKGteuaFsYRwMy3qGSGvG4P85FadJcynqynufp4ot3Lw
	 KNdhxdiQ2RFOu0xEVnNU2tBm8L92xEhlC/apbWcr31OZexWzkcuFm0fi77bVS4CKQ4I+i
	 WLq7kTJucYLqV4ffACFkiL+2x/fEX3DcXBHSKOCe/b4U7OsnMKV7h69/BqQ+AAWGBcaUu
	 rCPIXLM4TYxjQOjtbYlc0Ge81ov6aoML1mNd2EYsDS1kMcDvN31rKykBOQ6l4m3veCtZ8
	 /i2GkRiRqSWbWu7kGk0us4EjbpecgcLiPt/YeHQYETn4zp56XDvNsIhf4SEXbWADG3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8oAdMivOnW0C2wGlbMj+WH4PzJuwZNEpxOILAYKvoqc=;
	b=Da+dIRViCJKGPKtF4GqLfBEhYWBMPkB7yZqAiw+Erb8ZFtPjGGv4AN9ILvJzl4x0m+cu
	 iVxF27tIPNSn/2FSE+Hfh1W6QWhLTzCXOT5JeVABtMGjqKnkfU/WZrS7U12sWgVXGA7pr
	 9mwnK/DFG9fl2Vm2hAQ1lFkdeKy+ogbOoLrcgQZJkDOjkNvVOsElLcieJeu4zAmtb4wLk
	 n0kJa/9fCYZ1xmfVva1G5QQzqtqmnhun39d29xB7bdegpLT6kARu8DDaOAePY9qm00x8M
	 rpdR2zev32XkkcI2VAQSZrKaUoZ3k4KyZpI5pOzuT+dU6uvaSvoB9nE4O7NQQv0YDCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMUJjkFJ;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F144606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 11:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F144606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMUJjkFJ
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso5620817c88.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 03:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556813; x=1797161613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8oAdMivOnW0C2wGlbMj+WH4PzJuwZNEpxOILAYKvoqc=;
        b=hMUJjkFJsmWyBmRD5wB0mfL1pSvftnaHLg6H1hJv846bCr20W7RvMgDEorXca+N+JE
         Ed0LTOtTF8qqC7wJcc/OaKuN8RbHGSHYZmnfbGMfXPDlK1ep74uqmEM+cPRCUmeArBYr
         SmSAWwHAcndykLFj0b0sWr5jFy4vtS6n2G9BiM8kmjXxF4lUZc0JJYmiekRq70CvxTtR
         Woec2qhw0vzOLMS1z0TnzTr9HU5qikIyfMoqW1DlCxbFUOwdmq1bJoejXN6Ma+KfADbP
         ZPBDghZ1TVRlOIhrJO+9QhPGk16Ea956vysfoTfLYbgh7em7PYpQKmlql6X7a7W/OgYY
         FRvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556813; x=1797161613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8oAdMivOnW0C2wGlbMj+WH4PzJuwZNEpxOILAYKvoqc=;
        b=RDnchhshcVZouzNQLPNDqQftGh6Ih07c3RvkL1jyhQE+LxmwLPMB1myGt1aYGEDg8i
         7T1goF5x0aQvlvRb/Mh29XytrDAWhlh2p2Gi2tZuN7JS7/BxYgRCdZg6oRLVrAWQpQGy
         LdAGs9KEdTJQ/a0kTznJHrVSTdZ9oeBiANTZN+o+9hWhj6RY9cvxZhVVvZewhDIoIdQ8
         jIpda5QETTLYkJXqYuXxeicS9KxhMLiozyDlh9056An2r3SmZ88Zh7gU0V0gSvdlVSAR
         eFIBtayT4sLXnK6Jh5XMdYsvzlzPnI/4+DIKsmlOd46HJTnxN6zGDvM1Ok7PPM5LzExe
         v2xw==
X-Forwarded-Encrypted: i=1; AL+hErGwHmQvQg3q24iBEJwPNr+QeC66rE4LMxrkAYboc93t/KfaQT1pobEZXN8KLDTGvue7zIXWYxU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yhURcNmjNqgUP/aavjKYvAxnKjFb1cv8CdAajL6X2I+kUQ8ux
	Nk46lajNA9ABrJtmeB9F90wR+icQTPAsv4FmTBNMBF3sfP+k2NozmJaA
X-Gm-Gg: AZFdTZeig94QAn2sUmHmEX2dS3nIQ8DKLU3CCPnYD25UjgPhtelr98sky757iFxPnIp
	vwZ1CRj8kWCtu4h5ODtINmKwFLotWFqtZJQu6oL8i4zP3mjwt1Kb4eI28B6PguZnZ8uT1Ove/YN
	qfJHcBI98seXQlx2HeX5vkG+MtGs0JveZeZnUkXlG4K2IhQnygB5JRw4cULMGHLJZZ1jQlnZp05
	m8TiKMoD21MBHue+nI/CYh+TDNTOuCDf4/9HyaXSWTdxRLK4IHZc8l66kY7Wn/r3uF3X8u3xyTW
	3P5uk1MVfK6RJSK4FfTwPSp+F9gqmVSGPlEBkvEVTz81ZrcOSnbnRWK5T2OimgVfQu2F6df+RDO
	s8BjvhznRLKWb6m7N8U6c8GYpWpFlGlJEHdMHVsUv3X3coQQ7UiyNuYD0qU2ucLtdo5rNK378NQ
	ox8aZdU/XS6alJYbBEcmnZM1uIIn6jMU8dZUNNFrYWAxd39tmqi4UKwx2OGwGHo2yuK+8z2OqQx
	IK4QbHePVOaHhUsbCLjf3U4z+53y+AVm6zsRxBgK4mT6YB0mzvBdKbxtUV0scVt5FTFKF6eopCG
	DDiw0tBlO8deAk9JDFg8ljZGILo93hV7VyZmOPYU
X-Received: by 2002:a05:701b:418a:10b0:1b5:3b6e:e1ed with SMTP id a92af1059eb24-1b5d7107d07mr8332307c88.32.1796556812442;
        Sun, 06 Dec 2026 03:33:32 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm26512724c88.14.2026.12.06.03.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:33:31 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/6] usb: gadget: f_uac2: use per-instance feature unit IDs in control requests
Date: Sun,  6 Dec 2026 11:32:50 +0000
Message-ID: <20261206113255.91550-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113255.91550-1-vineet789thakran@gmail.com>
References: <20261206113255.91550-1-vineet789thakran@gmail.com>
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

The class-specific control request handlers look up the feature unit
IDs through the file-scope in_feature_unit_desc/out_feature_unit_desc
pointers. These pointers are shared by every f_uac2 instance, but each
instance allocates its own descriptors in afunc_bind() and
afunc_unbind() frees them and sets the pointers to NULL.

So once one instance unbinds, every other instance that is still bound
dereferences a NULL pointer on the next feature unit control request
from the host. With two gadgets, each with a uac2 function on its own
UDC, unbinding the first gadget and connecting the second to a host
gives:

  Unable to handle kernel NULL pointer dereference
  pc : afunc_setup+0x2f8/0x568

afunc_bind() already stores each unit ID in agdev->params.p_fu.id and
agdev->params.c_fu.id, which live as long as the instance. Make the
USB_IN_FU_ID()/USB_OUT_FU_ID() macros read those per-instance values
instead, and fill them directly from the descriptors in afunc_bind().

This also means nothing uses the feature unit descriptors after bind,
which a later patch in this series relies on.

Fixes: eaf6cbe09920 ("usb: gadget: f_uac2: add volume and mute support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/usb/gadget/function/f_uac2.c | 30 ++++++++++++++--------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uac2.c b/drivers/usb/gadget/function/f_uac2.c
index a5f3d4d6c34b..dca8c6d7640c 100644
--- a/drivers/usb/gadget/function/f_uac2.c
+++ b/drivers/usb/gadget/function/f_uac2.c
@@ -31,8 +31,8 @@
  */
 #define USB_OUT_CLK_ID	(out_clk_src_desc.bClockID)
 #define USB_IN_CLK_ID	(in_clk_src_desc.bClockID)
-#define USB_OUT_FU_ID	(out_feature_unit_desc->bUnitID)
-#define USB_IN_FU_ID	(in_feature_unit_desc->bUnitID)
+#define USB_OUT_FU_ID(_agdev)	((_agdev)->params.c_fu.id)
+#define USB_IN_FU_ID(_agdev)	((_agdev)->params.p_fu.id)
 
 #define CONTROL_ABSENT	0
 #define CONTROL_RDONLY	1
@@ -1340,7 +1340,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 			sizeof(agdev->params.p_srates));
 	agdev->params.p_ssize = uac2_opts->p_ssize;
 	if (FUIN_EN(uac2_opts)) {
-		agdev->params.p_fu.id = USB_IN_FU_ID;
+		agdev->params.p_fu.id = in_feature_unit_desc->bUnitID;
 		agdev->params.p_fu.mute_present = uac2_opts->p_mute_present;
 		agdev->params.p_fu.volume_present = uac2_opts->p_volume_present;
 		agdev->params.p_fu.volume_min = uac2_opts->p_volume_min;
@@ -1352,7 +1352,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 			sizeof(agdev->params.c_srates));
 	agdev->params.c_ssize = uac2_opts->c_ssize;
 	if (FUOUT_EN(uac2_opts)) {
-		agdev->params.c_fu.id = USB_OUT_FU_ID;
+		agdev->params.c_fu.id = out_feature_unit_desc->bUnitID;
 		agdev->params.c_fu.mute_present = uac2_opts->c_mute_present;
 		agdev->params.c_fu.volume_present = uac2_opts->c_volume_present;
 		agdev->params.c_fu.volume_min = uac2_opts->c_volume_min;
@@ -1586,11 +1586,11 @@ in_rq_cur(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 				"%s:%d control_selector=%d TODO!\n",
 				__func__, __LINE__, control_selector);
 		}
-	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(agdev)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_MUTE) {
@@ -1675,11 +1675,11 @@ in_rq_range(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 				"%s:%d control_selector=%d TODO!\n",
 				__func__, __LINE__, control_selector);
 		}
-	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(agdev)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_VOLUME) {
@@ -1765,11 +1765,11 @@ out_rq_cur_complete(struct usb_ep *ep, struct usb_request *req)
 		return;
 	}
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-		(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev))) ||
+		(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(agdev)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_MUTE) {
@@ -1819,8 +1819,8 @@ out_rq_cur(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 			req->complete = uac2_cs_control_sam_freq;
 			return w_length;
 		}
-	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	} else if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(agdev))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(agdev)))) {
 		memcpy(&uac2->setup_cr, cr, sizeof(*cr));
 		req->context = agdev;
 		req->complete = out_rq_cur_complete;
-- 
2.43.0

