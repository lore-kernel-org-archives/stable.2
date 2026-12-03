Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326714;
	b=5KETzmYBfmeO9ncydbeTY4U2hHD7ka70vHG6Sy40k5ymVKpilFchNskHFl0BAGxkWIAt
	 Ozx4xxt7CqBcIxZStgXKwifI1eTfpUeyrQlw6+1ozA2hBO4BAB6xxlNPtQzu4bUyIFb9P
	 hgw/pP0YEb3ysiQZyIWXsrOayHt7L/Sh5HdKliyRc+Hryig1UIBYJdF3lFplF/Ec1x3RU
	 pVnkt1a+whY+DCZ5rVCpskw+cqRIKIxLQSaAAR0njGr76CS6nkir2yiUluLH+/jJma2go
	 Flg8vVAyMDROgBstuBniVKaY+w5+5mWx2D7N8PxpVDNPqoS6MAnByolr+rom3FuV3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=etmkE5SfsjDALVgXRXdsM96NucfUcST0ngJAbHmxqqM=;
	b=Dt+kE5AJZ2obYY+84CZFKhOGFDEI6myM42ZgF/L41d5IHQwn+YCwZsJABBaKSFly/Ncd
	 yeNp4ui/nwsgYmV71nnJSRGuF6dOJoEi85Ra+qSE8l1+4v4pXZxLGL9L8lgTRnJ5JoYhD
	 M5cKmAQd9DFa9ZuDaR9MD9JXFBXza7fGh3zo1ORgkzZKfWTyLGYtQSBBdFZUU5l+CU7AN
	 h2sOd8PqzDxgiKfczf5NbS0ecmz1FTZdkpfe1xuILjo8unLRC9y/jXLiqdHw7mdnqhliF
	 SOcX4ZgiJc6ENDvRoMic0/gh2zTfeW1wg6ufttszJ7d8KtTf0X6fUcdzofbvohlbOuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9IOFGyz;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D7860A3808
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D7860A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9IOFGyz
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92130d3ee15so2302376d6.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 11:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326713; x=1796931513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=etmkE5SfsjDALVgXRXdsM96NucfUcST0ngJAbHmxqqM=;
        b=P9IOFGyz8myheLyD89uwKElX1ppExGegsa+67QzVH5KXtY4fst9wBwp2giH+A/ofUQ
         FbjFAI5uFsTfq1h0cbWrwqL7CVqEG1jOTbGKdhcv/kWdMpEKIRAg+D6uPLqF5r4z+yPC
         Tib75FzvELcl38aTExzMUmeeRRWwcdCZiX5+frgex9cVnkgoddHSNsgqvyU6w7dw69Wt
         yVXaoEJ33iIy4NqXwTY8/0eF2nwE0tQmOcVUme/F3Dkg7J3HR+PvR/LfcUwHzbVz/K9x
         QnqqzFY4u63SNLeqVabSxinH8wUorG11K4Y3mbOUC+6WEVV+JBfZLPLAhSzUIJBbsUeD
         BfxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326713; x=1796931513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=etmkE5SfsjDALVgXRXdsM96NucfUcST0ngJAbHmxqqM=;
        b=tIMdfbmzYdzYi2+PVm2VRPn4oZjoBJ01sTC9Z7usLcTrTA4x3YCF/njipGCdrsFipD
         4zQara/l1kECeYt+Z7kOxisAIEm0Q5nAjhoyZehlreV1U9SsV7xOpc0IBtMWIf9mRZ3w
         zQRRpQydtE78OcSN0jPuDvK9AwyK+Ab2rpe61NRQgOj+ru+U2zDrxJQxRA0qADbsBn0s
         BAK1OWWSD+98yloLLRCvYBg2GyHrgY4MAf+IbnCdf5V6mstB3G44GGUzNUkVq4qV7RpV
         njynBEuJ87c2KOlP2Q1rnsHCE4n5crIffRpoudXzpc1eH7oabaO9KiwkL47uJjtZ8E1/
         Etxg==
X-Forwarded-Encrypted: i=1; AL+hErHzZ7PjV6G5yC5MCFHryTxnkHLgBejsWfQ1uK78YEgeFwOAGcQjywNs6KzFGWnjBuRbJvnZsGE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HR+jPRovSZD5Levft5M8mVfqzh09/c4i6/eK//wLD3yE30rQs
	VCS0z0MYZ3l8geP94DsgWIGGLt07pJsr+6sNjpJnP+Moi3ucKrl68dkdPcU00skQ
X-Gm-Gg: AZFdTZfz+b7KsZkaJDlNK0LAc1m/gdnJfwwQF32ecYNy65+hHfigkDj8fWAcPotO6bK
	IAlq53gddx/GMy8w+feu6LD6/Uj36g4gHW5I9oT3FgXG6iROQGkpXFf40wdSOZdEIytuhRsXUY6
	jztsfBx35SAhSNy7a88PjxV6R6TBvVse2n7as9Tz2P9NfJ6xlE33ibgz9WpKl+e31QH1XW6EByn
	iQpI952vD2zXdUsHI22DqVBjnvnuDM/PpOaOYfOIis4gE15Zu+QC9KMFeDZXMgDrl2YLkqXki2q
	oj8ZDcv/HDlW/xxBbqgq9rnEluhPtkX98chlNmIAcBr+pQXnyqSAlRshbUaAUINLP568JxcSM2O
	EYSuZfWbgYzW7HR2nhWcwA1BalnVkEWQjNNo9PKV6+qCqwAmaiV6AxCo9o5BlQoQTS4QDosoOju
	YYrckVSj/Bns6qOcbpkF6zgJGepGQG+187GCD+QFK3re8ugWbio3C9gxOaC6GN2rOiyfPGAv2Ly
	bCvDLaqWt+J/oydzFZvGK4gtOdymncE71oUi+O2Iae/AAmIz+7P6zIjwRqcZ0GMhoaNaFaDnfAL
	Z9qRsAJHzMrYe7gsY+3BX/14HBOUMZxymnKHOooS
X-Received: by 2002:a05:7300:d212:b0:387:46bf:8df4 with SMTP id 5a478bee46e88-38746bfa172mr1903776eec.28.1796326373745;
        Thu, 03 Dec 2026 11:32:53 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm124002972eec.16.2026.12.03.11.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:32:53 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/4] usb: gadget: f_uac2: use per-instance feature unit IDs in control requests
Date: Thu,  3 Dec 2026 19:32:14 +0000
Message-ID: <20261203193217.465889-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203193217.465889-1-vineet789thakran@gmail.com>
References: <20261203193217.465889-1-vineet789thakran@gmail.com>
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

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000003
  pc : afunc_setup+0x2f8/0x568

afunc_bind() already stores each unit ID in agdev->params.p_fu.id and
agdev->params.c_fu.id, which live as long as the instance. Make the
USB_IN_FU_ID()/USB_OUT_FU_ID() macros read those per-instance values
instead, and fill them directly from the descriptors in afunc_bind().

This also means nothing uses the feature unit descriptors after bind,
which the following patch relies on.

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

