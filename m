Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159268;
	b=VWQ+L1xO4gSwCCB3sBC1onIutz8dw9v/BQNzA5aBR7r2nbXb7EzO7druco3oD4kWEjZu
	 yRij3XzwWyK/nIx2sxm16+RamY5g+YLW5zSJxBqlv2ZrBEbxEnyl1SgRNGkqwHcDYwlf1
	 RDCnjl3z0W9YIRGkMv3hHX+fuzePeYwJfYwEWNa9lgJKu7r88doUi7gycFppmDkbPApQj
	 qRYQG5xbVtATB5KWX17yIDor4lf+0HfB9Lsyyxa5F1R5/gGA9XkKD/XNxn9muWIEuw2rc
	 4LZQ4o8dv7qZYnVbtnsD/yZ58F2H7jwdt3MnA4IBr9sK/F9c4j55DPgMG0vHIemxYlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UwwN7u/xHa4gFaWRA8jvf7kDKYK0SKdktuwo8n1WQlE=;
	b=3ClNexlBAa/nkIQgBSHVwV60mxV9okvBenguyFaD2psxRjf9xgbZL+NPmLjy61WlzHGR
	 HQSoapDzn1KW6s/JX0/rEzLVCuwMKAIVOX6dmIkWqE0+AcNfyoZKwmcfEoicxVYvTc4E8
	 W8mCul890spEPSs8zBalGyTVg1xFq5ST4d9pUPpZ40I6WTt5BbGiFFrCiwdfUBHSC0JDE
	 54CXwwisFgFYYxZoMOLUvvdcl2U09xYxmw1WQOs6n8w1F28pULe1FdUNgLAhJrGDCgrkh
	 VVnQMpN6BDNslibTJ9q9GvjKG4/oJSut95B8MxM0NRMOqMrUgBfLKLypbyo2aJWrfRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAgRDk4H;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E43606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAgRDk4H
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3866a784546so3086051eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159267; x=1797764067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwwN7u/xHa4gFaWRA8jvf7kDKYK0SKdktuwo8n1WQlE=;
        b=qAgRDk4HaB5G6hAvYQYJdeXzFUtwrWyCvWVVxaEqvOMrzr2Bc6bixqCnIphjVBXZGy
         /8FtMG5nf2P+PW0zwkl4PxEdWtGowvOOX99Redwrk/hMAhwqB+ajvGcjBqISc45xgKEH
         5P6jD7iinnKmspv72cQ4dJFO4NC/tI1sMygcNv7AR0L7QwiAhK4TAVv8NjctEvPaIEFM
         g7cudxHzC615ZjHr0Uxu8jWAh3EI3rVl6ownCv4r8Ssu4wAUO/19IAhK6v5BQA09itTw
         FlYOu8PRwgullOnfHdEZ29gcINUx6HDCMFsXGcVon7FFKn3VGMJRiYbbbNnTqHVxMxa3
         A80w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159267; x=1797764067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwwN7u/xHa4gFaWRA8jvf7kDKYK0SKdktuwo8n1WQlE=;
        b=TdfbuAhCzz+jyHIXTkj1JM8MpzFALq/lZX3pjfUc3jb+Y62MypUGdMqkV8VQcrflwY
         DwzA/QsnXlj1NTcR0etmFtZQmZs2vqMKxmtVYdDplhIJYANDlI6XlBdaLAmAu+PB4rKc
         2B1tEsgE3XbT/KcxOrCv5i1u0uVA8cAG/EdChjVWbkp3Jx2SuNpP/qyBzlgloH+FL7FL
         n8SNIoEDT3MhTnVYFJ8+FT1i9FIRvDqaIDH7lMWQxXmlBwCa+Zd1jMlXnMYOUvs/8d3L
         q4DF4hzrPMUyf8xrSrXMN+OuVYd2fEdWQ5anEFingKGQ8PLH0oC8xfifn52mWyN3Kg7O
         zcNQ==
X-Forwarded-Encrypted: i=1; AL+hErGmQyZItP41cClEjozF8sozANzBGDtZKL8aG9TAIVdmsPJsFb4B6Vl1mynOLrpjMa3r4YI2BSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxqXNU3YbqLSozWQjtmCX+uGmTAQsUtJ0LHlqXjU7ct6lGRUQe
	+SPHxPKewN+d+IU1cjYFb7eKFYp5qPkjPTUpGy390/KcRE0dfLUo6yw7
X-Gm-Gg: AZFdTZer32GYQ2VQ2ETsc/id0P9DQ1hzuJqr9ACVE/hpKaGJPSnHwB77eOLihFRGlo4
	M5I0ZJaxW9j9MerdTUxOCZ21rnHH5UR+MI92bqrwY7sLdykXtbpZX5iuvUfUCL/r7cAYoX+jHmG
	sB7fAy/mP+mVFBSQw3nPoVhGv2M170TM/sls7pxus2ff4O6ZORlwMWaP7Uil8bCl5PocgdvUkOG
	5x6mCSvYDfIWrsRh83CGUB5f4XShyQun6XMZN4gnKm7u7B8Lke/5WqOgWoe3uu2+/tcfR9BbAKh
	GqpwMjEVudHxUpc28+u4GbREG01vMXUUcMxVW4hXQgxtlKHwSQScggNxHPmkrigWMpCsZ4+q6WI
	TNF53HP6XCzQZnMNbnaJx7sAn4ikJvYrrmaO31xvfnDRhOk7OcouJ0EzKW3SUtQ0j/4u+O54KE2
	7hDwrRnYVF2zcfUUsx9ROnHsB6CDvNkE/y5vMWFHrnKmwtQn1HZXu5NKOmw3oCiYLFWjGqP3uOw
	MBmAmHwQIKzXeGCLPtcoiR2t1qi9tcnvgY6v7/Tk3V7dg6w1DVXfRkoSLOKwTD+6Txr4aORzx7c
	FVc4+vl2aM//QBdr+xe5Yt2sjZSjCCG54G0iO/Gg
X-Received: by 2002:a05:7300:e402:b0:386:b070:6f1c with SMTP id 5a478bee46e88-389f63830c1mr5502936eec.21.1797159266962;
        Sun, 13 Dec 2026 02:54:26 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm29833872eec.14.2026.12.13.02.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:54:26 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] usb: gadget: uvc: look up the string ids of the function at bind time
Date: Sun, 13 Dec 2026 10:53:53 +0000
Message-ID: <20261213105353.239790-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213105353.239790-1-vineet789thakran@gmail.com>
References: <20261213105353.239790-1-vineet789thakran@gmail.com>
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

When the function is linked to the iad_desc, vs0_desc or vs1_desc
string in strings/<langid>/, uvc_func_allow_link() stores the id that
the string has at that moment, and uvc_function_bind() later uses it as
an index into cdev->usb_strings. String ids are not stable, however:
gadget_language_string_drop() renumbers the remaining strings of the
language when one is removed, and the usb_strings array is sized for
the strings that exist at bind time. After another string of the
language is removed, the stored id refers to a different string, or
past the end of cdev->usb_strings, so bind reads out of bounds.

Store pointers to the linked strings instead and read their current ids
at bind time. configfs does not allow a string to be removed while it
is linked, and drop_link clears the pointer.

Fixes: fe625755370b ("usb: gadget: uvc: Allow linking function to string descs")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN) with usbip-vudc: link the function to
    strings/0x409/iad_desc (id 5), remove two other strings (iad_desc
    becomes id 3), then bind. KASAN reports a slab-out-of-bounds read in
    uvc_function_bind() before this patch and nothing with it.

 drivers/usb/gadget/function/f_uvc.c        | 11 ++++++-----
 drivers/usb/gadget/function/u_uvc.h        | 10 +++++-----
 drivers/usb/gadget/function/uvc_configfs.c | 12 ++++++------
 3 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/function/f_uvc.c
index 76cb5b804030..5ebccf669c30 100644
--- a/drivers/usb/gadget/function/f_uvc.c
+++ b/drivers/usb/gadget/function/f_uvc.c
@@ -798,13 +798,14 @@ uvc_function_bind(struct usb_configuration *c, struct usb_function *f)
 		goto error;
 	}
 
-	uvc_iad.iFunction = opts->iad_index ? cdev->usb_strings[opts->iad_index].id :
+	uvc_iad.iFunction = opts->iad_string ?
+			    cdev->usb_strings[opts->iad_string->usb_string.id].id :
 			    us[UVC_STRING_CONTROL_IDX].id;
-	uvc_streaming_intf_alt0.iInterface = opts->vs0_index ?
-					     cdev->usb_strings[opts->vs0_index].id :
+	uvc_streaming_intf_alt0.iInterface = opts->vs0_string ?
+					     cdev->usb_strings[opts->vs0_string->usb_string.id].id :
 					     us[UVC_STRING_STREAMING_IDX].id;
-	uvc_streaming_intf_alt1.iInterface = opts->vs1_index ?
-					     cdev->usb_strings[opts->vs1_index].id :
+	uvc_streaming_intf_alt1.iInterface = opts->vs1_string ?
+					     cdev->usb_strings[opts->vs1_string->usb_string.id].id :
 					     us[UVC_STRING_STREAMING_IDX].id;
 
 	/* Allocate interface IDs. */
diff --git a/drivers/usb/gadget/function/u_uvc.h b/drivers/usb/gadget/function/u_uvc.h
index 3ac392cbb779..dc2ec6bc7f58 100644
--- a/drivers/usb/gadget/function/u_uvc.h
+++ b/drivers/usb/gadget/function/u_uvc.h
@@ -83,12 +83,12 @@ struct f_uvc_opts {
 	struct uvc_descriptor_header			**uvc_ss_streaming_cls;
 
 	/*
-	 * Indexes into the function's string descriptors allowing users to set
-	 * custom descriptions rather than the hard-coded defaults.
+	 * Strings linked by the user to set custom descriptions rather than
+	 * the hard-coded defaults.
 	 */
-	u8						iad_index;
-	u8						vs0_index;
-	u8						vs1_index;
+	struct gadget_string				*iad_string;
+	struct gadget_string				*vs0_string;
+	struct gadget_string				*vs1_string;
 
 	/*
 	 * Read/write access to configfs attributes is handled by configfs.
diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 131981bdd624..433c6cb0b10c 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -3499,11 +3499,11 @@ static int uvc_func_allow_link(struct config_item *src, struct config_item *tgt)
 	mutex_lock(&opts->lock);
 
 	if (!strcmp(tgt->ci_name, "iad_desc"))
-		opts->iad_index = string->usb_string.id;
+		opts->iad_string = string;
 	else if (!strcmp(tgt->ci_name, "vs0_desc"))
-		opts->vs0_index = string->usb_string.id;
+		opts->vs0_string = string;
 	else if (!strcmp(tgt->ci_name, "vs1_desc"))
-		opts->vs1_index = string->usb_string.id;
+		opts->vs1_string = string;
 	else
 		ret = -EINVAL;
 
@@ -3524,11 +3524,11 @@ static void uvc_func_drop_link(struct config_item *src, struct config_item *tgt)
 	mutex_lock(&opts->lock);
 
 	if (!strcmp(tgt->ci_name, "iad_desc"))
-		opts->iad_index = 0;
+		opts->iad_string = NULL;
 	else if (!strcmp(tgt->ci_name, "vs0_desc"))
-		opts->vs0_index = 0;
+		opts->vs0_string = NULL;
 	else if (!strcmp(tgt->ci_name, "vs1_desc"))
-		opts->vs1_index = 0;
+		opts->vs1_string = NULL;
 
 	mutex_unlock(&opts->lock);
 }
-- 
2.43.0

