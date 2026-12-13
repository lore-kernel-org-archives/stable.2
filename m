Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164296;
	b=cWfbV56cO9zO7grx0VZSHC5jkK6tkhnimJgfGSJkU90cDQ10qF+hfsHnTMKhmK3IXHV5
	 Pa2X85+D4Sf7UpQOy56NmGLXDeCTd9OT7pdXPB8VkStC85O1MWW/IcJkzNf+TbjCvU5dB
	 i6M3M9a8XHMbHmwinbfhianKMJreozDc0u17MIftcfMRNMA6H6CkjkG9quyawT0ts74T2
	 H91W/BJIKB98mITEZXvm3d+8oSwTfPjCjuSuIHRsusErOJ1xYaQzmp+/kupzRMS17Xdtx
	 eIgpfJqFzhq2WfYlV25BBro3XHtMBrdXyRUBfqR14U0ALmN5yd5hITLz2EbzDgpRfQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZdlwfP/EUdfi6CqSXmzqkU9yB92cMAIBsF2hTgcXd/Q=;
	b=iiw1HZTftZOjWDGvGWgiFiPL7nEZc4FwHgXFNgDM5GaM5FURpUQRF3jpir4TWtOA2ZHM
	 +KpDV3JokaT4R00fXheZ2VqzD694Wcliisn7sdT7yBuVBTHpadYFXif2QR0BpDG6yE+Y4
	 9wvRjkBa29weeI3s5cDgl/z1vk+Z3S8VYdWnO7t56hXQ5YQT80Ckt8/NNVhzdr0AJxq8+
	 UmPglEtelwGYxu2wU6o+nIaVlWtGBmSNDEVMjfy1TzAZG3cTGlwqJKwp47fEnNyOVm8GS
	 +Fq9D+2ZkepObQr7TRe7AKOCDDnQ6tg0tD9OTGJ6ndV947YBN4NFZeRsvzdhKpQhkPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u348rcB/";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2F0606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A2F0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u348rcB/
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso2653322eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164295; x=1797769095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdlwfP/EUdfi6CqSXmzqkU9yB92cMAIBsF2hTgcXd/Q=;
        b=u348rcB/nCLh0VwYs13E6KXYgnw0n9IQUK1pGMOO7iRBSpHdPywiAYv7IxGiyB4tTv
         2NCj2ghGLbCHI5A0ssfm1Cyfr1CUk5FEQl15N1LlNGgXzSphdqyw1ECSt9wLXOlWABZD
         EUtGo8YT2kK5lJXIt98vnxSYJCtySJTACrR4XQa8YtH/C4Y52I4TXg/7JfIM9hRKXnqh
         miI849Dkrx7q61RrjcrM/kDGEzO1ZV0ERPBkCGjiCShkxNE1F5Rm7eMdqjFN58QYZjAN
         RyQ2ahbzzMuT3shYEP3wVP7PZaaet3KdLe2TwaXpt/fASkfCJWnPTGZiVHMwUdpeBDUt
         jMJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164295; x=1797769095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdlwfP/EUdfi6CqSXmzqkU9yB92cMAIBsF2hTgcXd/Q=;
        b=gvildLR5KKWELb0qu0Rt2Ty+qYPZaaVGQtvBZUClXuwtp4l88X+awhnvfaiqq8u4Z4
         VRareEopESboOmJQXESrB8FBzmg/iuhplP6rGj3Ch16JCm/lyjyzrbUHW8P0thQlIrSn
         v851xFM9GI0e+M2BhNQxzJumfSmG2Kd97Dap9S580bjUAnKagM7KnjePXUj0zX37KAJX
         RpzZDTWJGypY3H8ZDCI4aBtEZfQqn3k2TYib8BvYnBPYF8+9OLjsjxKP3biJ9QO1FLo5
         972guDO1iQwsRiF++AUfgpjhx4m/moJlq+IkN0MBOf/OU3lG62QJyh5wfs9K3fEcGr/c
         W8gw==
X-Forwarded-Encrypted: i=1; AL+hErGNdgMpVp8GGhQO7/6j2+cPHemfQEaIwlHHuFFm5EaLEJ4FrGot+/gjIeC1lkXiYZign/bmm28=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSqJCkWWTnsIeF2PGG9NTdOqBqaUXPFmalPoO8AU/LAbTaWRXe
	kjR7WAPuY3qOo5F06kTixOOH4ruoJfUmyo3eiosck7p91m6k1edZpgFH
X-Gm-Gg: AZFdTZcbt0SsMPJNe2jxTYETfxMaajB75gXyUq3xFHlsdcm12irSBOh9nZ00BzcKAt8
	JvTyVFwvTJrfURCug52eFWTYnqR7L/wR91zPiGIU9pb0W+BRMBodYByk9SkwWo/xtN4n5FARpgt
	gk3vT4gm8EoIEljGYhncQj02moEbTnjXaxh/RJy6c2SDXd4+bNbgjsZCBcu4ASyYInP0tDOtf97
	ilq1eSRAk0MVgRHxSPzcp2qIQ+PMrPZdYlqjc4Rb1QnAtdBanctm9xA7n3tvQeXkwPidXGdQfwL
	+UUFkKS8K9OjQh1wCcnEGVaMhBHq0eD6cYwl+J/vVhjln5cmnB882sI3tPvuofKjaPPuNcrEAV/
	HBmQaqIyQKOhCuEvZ8qivs4MGPuJG21u1WTDKYiN1+MXauisDDBWvIDfxyV2LN2KV9s2rd5Po8N
	+9uaR5qiDVC5yjTooVYJWRkHeV+FN7wiGB6GZie84BfdCrvP/6kfKnEh0xkGk9fgZrdQA80++82
	Dwerv59eGN2yPSuScpfoSN4T1iCTILHJVaf89XiQiZ2eSvdgB9+Dnm+S3yLYI0YDYuihoKsJ9TU
	rP58rpYp0qFYF035TBG2EntWEDaHbOVIgnQQWmd6o7Ts
X-Received: by 2002:a05:7300:cd93:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389f4bf1d10mr6107195eec.4.1797164295256;
        Sun, 13 Dec 2026 04:18:15 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm19914945eec.25.2026.12.13.04.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:18:14 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	dan.scally@ideasonboard.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] usb: gadget: uvc: look up the string ids of the function at bind time
Date: Sun, 13 Dec 2026 12:17:23 +0000
Message-ID: <20261213121723.416792-4-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213121723.416792-1-vineet789thakran@gmail.com>
References: <20261213121723.416792-1-vineet789thakran@gmail.com>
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
is linked, and drop_link clears the pointer. Read the pointers in bind
under opts->lock, which allow_link and drop_link hold when they set and
clear them, so that an unlink cannot clear a pointer between its check
and its use.

Fixes: fe625755370b ("usb: gadget: uvc: Allow linking function to string descs")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN) with usbip-vudc: link the function to
    strings/0x409/iad_desc (id 5), remove two other strings (iad_desc
    becomes id 3), then bind. KASAN reports a slab-out-of-bounds read in
    uvc_function_bind() before this patch and nothing with it.

 drivers/usb/gadget/function/f_uvc.c        | 21 +++++++++++++--------
 drivers/usb/gadget/function/u_uvc.h        | 10 +++++-----
 drivers/usb/gadget/function/uvc_configfs.c | 12 ++++++------
 3 files changed, 24 insertions(+), 19 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/function/f_uvc.c
index 76cb5b8040301..386e030e1e0ce 100644
--- a/drivers/usb/gadget/function/f_uvc.c
+++ b/drivers/usb/gadget/function/f_uvc.c
@@ -798,14 +798,19 @@ uvc_function_bind(struct usb_configuration *c, struct usb_function *f)
 		goto error;
 	}
 
-	uvc_iad.iFunction = opts->iad_index ? cdev->usb_strings[opts->iad_index].id :
-			    us[UVC_STRING_CONTROL_IDX].id;
-	uvc_streaming_intf_alt0.iInterface = opts->vs0_index ?
-					     cdev->usb_strings[opts->vs0_index].id :
-					     us[UVC_STRING_STREAMING_IDX].id;
-	uvc_streaming_intf_alt1.iInterface = opts->vs1_index ?
-					     cdev->usb_strings[opts->vs1_index].id :
-					     us[UVC_STRING_STREAMING_IDX].id;
+	scoped_guard(mutex, &opts->lock) {
+		uvc_iad.iFunction = opts->iad_string ?
+				    cdev->usb_strings[opts->iad_string->usb_string.id].id :
+				    us[UVC_STRING_CONTROL_IDX].id;
+		uvc_streaming_intf_alt0.iInterface =
+			opts->vs0_string ?
+			cdev->usb_strings[opts->vs0_string->usb_string.id].id :
+			us[UVC_STRING_STREAMING_IDX].id;
+		uvc_streaming_intf_alt1.iInterface =
+			opts->vs1_string ?
+			cdev->usb_strings[opts->vs1_string->usb_string.id].id :
+			us[UVC_STRING_STREAMING_IDX].id;
+	}
 
 	/* Allocate interface IDs. */
 	if ((ret = usb_interface_id(c, f)) < 0)
diff --git a/drivers/usb/gadget/function/u_uvc.h b/drivers/usb/gadget/function/u_uvc.h
index 3ac392cbb7794..dc2ec6bc7f581 100644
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
index 6e12be2450a93..a6d098b55e66c 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -3505,11 +3505,11 @@ static int uvc_func_allow_link(struct config_item *src, struct config_item *tgt)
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
 
@@ -3530,11 +3530,11 @@ static void uvc_func_drop_link(struct config_item *src, struct config_item *tgt)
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

