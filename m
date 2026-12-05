Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468947;
	b=2elYYvh8USdezsQ4y4O1YKsRuo5KcuMcQhOUo4ty8JuX9mpSd1CLOywTPsbT9Q1QlWqT
	 72yxlx3NQ3ninQbzB0D//4W5jMgFHi9K64+3FMITmm5s5tatyOtYlCv8RQqUH27YJOT9Y
	 YEMQm5n7ZR5DVTC+5bIukQ5yEyEACiz4YDPjW5KDTDrXtVFbv30seJ9samLeeX2o8yLoh
	 iYbCifKZIxU0iW+AkGSQXa8BUCpnqd645UxCpNM948UoDbzkC8zqoJ+AZQPto7eD+4o7q
	 vdDj+D1OG0266KacTkgZlhmQRfgcv5yIAmErpV2tWQs29qVOm21WHb2tFtv6/ZFynqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8oAdMivOnW0C2wGlbMj+WH4PzJuwZNEpxOILAYKvoqc=;
	b=L/KBifLGJx4qyaedG8Pzol49BnghBzntMrYJkJQ83g5gT0frxDcYXp5Fw9V7qEIxwGuz
	 JxC3Orc0rIulJ3P/F8e3yQSpkznh12DLNV3oT54aMujR9BG+I2Ic4hMFlXGlNQ2VL/MaO
	 soHfQIr8qzntVyRV1cK74K8v2hBWLWVEkCL+5voyA9xxrcf3Qsgplw0J1Wy1Zg0GHk6Nx
	 sKZ2U6vGBjra92yKjO7MhZJ8Oey9lrzmsf8y3ywY0FFSOOaxkfq5wTmAo1X521qUS9vxa
	 005HMfmShaD5vsf9XwmOLllbe7LedOWkTP3boECwN7gjZiHmcL2mkBBxzRTGeoHGZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNK778jB;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD12606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 11:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD12606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNK778jB
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so266896eec.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 03:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468946; x=1797073746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8oAdMivOnW0C2wGlbMj+WH4PzJuwZNEpxOILAYKvoqc=;
        b=jNK778jBppmtsKPkqV7n7jqFVWIMBSFDVUzTy5VqBtQ8jlT1PINY33bL0peHolkdJM
         kw2P39IJtjJeYx7r9TdLX9GwByiVeJfuWl1LGxS42Wb2SLv/NiOGOvG/QbpmidU8BhJS
         eHbQE9PR9Wh/jbZdp2qbJQxm/XS8MXZELeT3CkorBp1yKUtrme/vA2Uc/9NNbbgXjzxT
         OdUtxMuzfQxEWR08tk9saXmyj2KSF+RnmsIUBdPg5p029NSOGLobNWZso9beknNnbeP5
         RfsfwlWxPhgRZOe7VXlZt2YMIK2PH7M8YKoHJaFgluVamlJd8p4E/jmBRlKAQaqfN1H6
         W1MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468946; x=1797073746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8oAdMivOnW0C2wGlbMj+WH4PzJuwZNEpxOILAYKvoqc=;
        b=JOeUvr8H+doqcFCY8hG8zhrUDu/VS1ztbRqFPK24cNsRtheAzs/SNUIR6JqydaNBXF
         gPPuGCFvr0bnj+XZwjENDWO04MNLM/aYmsvozGsayiKOHoQ/BD87lNpM1sXQn9/m+ocP
         3ntsDl60MQxnALAlXoOeEMeJ6uU8SLosUnJ2C3cYOtOO+3yEnfxc+Da/GdF6OptlveoK
         CWtVueANWnLWBLrd+UZWlQO/Mk83btES1WJW3BQkNcivYz0fvjnhWkcEd4xzd6sPBN3N
         KYhB+oQcbu0L1ACW+3L9EHQrrVn6vZ+lu1A/Acy3pqRCvFLg19DelnEQY8hNsVZ+uE9l
         x/Lw==
X-Forwarded-Encrypted: i=1; AL+hErFBmGt/eLc/XPWW0sxw1XHDHUlV+jiRiGZh7vRO0wbW1Lati15GltfSi36uNRQUrOhYG4Bcqpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1izGC69zXgZL5CMmf68IMmZOs92LxNnZyER9md5TLl2WbyCh6
	08bemUQLeWebCPzMC1E1t6AtG+YdI1a0TUNQYw6ywAEHR19UM/HkgPTjcnN42Xnr
X-Gm-Gg: AZFdTZdexBNW7JXi5136G+WfLuqJaDZO6rW6yPySSm562YVYygZktA/R3SOwGDgvuRm
	e5i06Z7NcmENU4EeymvIPKkt4dKSSogBbrP9Y54QyeKTnmMvSNwAdGO38MZAUhz7WiL1IEWgYHe
	X9jiDS6RX2i554yK2KveOXUDcbYmZaMkZCAWjXwWtzUtd1Fe4SdgEDctrCw7C4yi1DjE1sM3VQA
	3egxS2iP3Wbqx9xbpKBlU5d40EBpo0yo2I3W4JaC5bG9NAj18K5d2TrxKD1fAvg+2BVzKWIN+bc
	k0T+y3f6aElt1u7YgVNjJsyBfoR/Pjyyr8Xg7i5N5Aa+yUwObVBZS49ioPKOadxLsqOAQJtmXkY
	5tSO7AWvPd98IU8ILWBYSzF5H66RkcYJjyT0KGuprJLVepUgZR3BMfqswr05oM4cB4vGCBntlK9
	nCqF2SzrfkICSjwRpFdvu9Ch8JZyeorX92aZpVe4K75OntqqR/kxVo5nTlpE3Wc/+5RXUj2wmO6
	yG28wTzJFlDEdBTSkoUmpXgNaXTfsKgv1PP10HpAoD1O+vbh7q+Id5hec9AEM2ChWslOJbhpUL1
	7eOQyaZDSoXu/FkyLhGdWo8QGryw419RPke5/Ni2++s=
X-Received: by 2002:a05:693c:894d:20b0:387:6059:8c31 with SMTP id 5a478bee46e88-3876059b51fmr2530084eec.21.1796468945881;
        Sat, 05 Dec 2026 03:09:05 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm16929678eec.29.2026.12.05.03.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:09:05 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/6] usb: gadget: f_uac2: use per-instance feature unit IDs in control requests
Date: Sat,  5 Dec 2026 11:08:26 +0000
Message-ID: <20261205110831.204588-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205110831.204588-1-vineet789thakran@gmail.com>
References: <20261205110831.204588-1-vineet789thakran@gmail.com>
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

