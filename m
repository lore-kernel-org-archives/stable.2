Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164290;
	b=yAACkPEPQLCTV0ZcURLF2l65wkSbm58ahwQJMd4Wt4tY4QYuJPJGAVmgv9HHFB1KPySM
	 eRdWYaSxYnXRIoXL5OCTfHqTllBHEG48Rt9YrEOS0EHLj2jz3JDyuPKS3KuHZKbjm2/tA
	 pgmp3RzNDhBNjSvtKrvZ4JVBznarvGztRB1fN5M3ikxutxD7VPzLGLMWMpGF8g7UqUqnf
	 IJkumeWZfc4vNCrXs6l/7uLVVnisOm437P15SYTwtOAyOBvRjTk//m2SQG3vaN99hYveZ
	 v3HuqEStHDFn68UWzKT3/XXf7qSeSue7QwPSZOA/tvsrX1igyAJ4tBuX95gQB5WWbeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=if9Fp64nHgRavfaCLpcQOpBeP3LnQKyhWuUcZQyBWn4=;
	b=Y9D/j0qrsU+KzMo5MLx4q+Ra4IwCHSG+SEQQZCefMdSRJ8xcRgBK6mWSMrcP9caqmkz9
	 ghmrJYdTlUUm3mgOgdxpapgCiUbA33wzNtF3LOI+JE6eP1eS3KlpOuMUdGypqIFGi3ypx
	 iTNLzQXppQ6n5+M5BkC4NeTiZee/BDlFwXytyvsnUb5XoNdOM73bof8XfIAFv7wNVjywu
	 QrQnPg3XNd0t83HhAsw0nkfPlL2AYmx7b6kDOBbu8N49miraDJSDAcUAAdBZzcf1HIFSC
	 ZMe6BP/XiQHBFn5nHQJYqLk6vemP+aPkgsCfmrml6YHxq4EtGt3XdvO8w6JzCAFFGlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgMCeKG+;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF9A606A32C
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF9A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgMCeKG+
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6244427eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164290; x=1797769090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=if9Fp64nHgRavfaCLpcQOpBeP3LnQKyhWuUcZQyBWn4=;
        b=vgMCeKG+VWxJN9FoSRgL308ry6ft5ac+qI92+lVWtmI1TxzgNF1HdivTzQl8fCaO+J
         FunJjnAOPprVPtTgATJMQFSeu+VKLmtVAAVZNLbG865E6YG6qmtwGyWWekOpN6lv5bex
         LSYIGSrzekmjAhGi7UdsM/S/OukWcpPo3ZWyNiAQabTP4tglH1Lwayixkvfr3REGg5ww
         PeUuw3vH5OzhA9C0AYC7lUVdoJkLZgMTeLE8ZeF4IDgR9JgnWXkakou58qCBL13FA0A6
         /KJKAu+GgBGSfEuCbeAxdyenf4qV48DSrqxQ3/ZzfQ6L6OkN3MaK/FUqk2a/rSwgrLDL
         m2QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164290; x=1797769090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=if9Fp64nHgRavfaCLpcQOpBeP3LnQKyhWuUcZQyBWn4=;
        b=es83oJMs1hC7h+azWp8CQrL5mBevbSL7FjpFh9bz2qdxeUanOTgps+Y7hKEPEkTONX
         94wCHdMjvZqE329Gc1pmJ1WWDX9Vdgo3PPnNho5bveU80F9IENgsz4/BsqEE6y/RMUHm
         rWvYlrCWBbXOZhn5tAdOqyenOukCrZc/pTAGM61MpSGM40anqYtRC9J5Y7PeTklERYGO
         MOjLCpsRM4V1l8V0PCrI3Ydm3UaWoJrUPwTJgJ87jZj4A1iEQYw9pqghIWlrj9JehF6T
         rvgC/PYt4OIibJ6uwBL5fgUiNO4XLyJr6x5jxhDGCPDLUJV9UlYFOt8XrZchvGhT7wic
         5fUQ==
X-Forwarded-Encrypted: i=1; AL+hErE1lUsG9J0vBXPdFMf/cfJM80xilcWro3Yrx2qmRHi4C2vkY/1AmtTiPg9xrcuBWVqp04hiGCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPdo7eQFHtSqsnlvKVPnYDNGEXG7JnYIorj3qWIesynU6KzU/6
	vrpHxYav7mK6+XOoxfMIgxwmTV63c5Vdtp+wHOwLYJU51PvAy5yzNL9A
X-Gm-Gg: AZFdTZe2gO4teryNeAZmetsGATYL9SziR4+hslwy35CAZARhmGK0HdM2OnA5ELkA4/6
	2g3vOXZ0U8/188vMGd1WO3aWQrbS4EaAZcsmsxqYnNLjdrlobIUu+3/EzaM6QC+VF0MbzKwt/Ky
	qudp1Xiihdhbglqf7vji6ojx8iNt330Rh4hvLnwbk3FBRLLCj3QuNwCHBMuaXFDHQnS19FeJ4nH
	u45RoEd2KLQPDeIbq9MNTKnRG3Ii7is6rvVtRBItvvtgeGTxm6SSTWs+M+Kd2KE9hT2lZUkNfZD
	XlB9l4reqWXO92EGJibAJsla8D7Fpi3Bb+KUTW43rOVhd7M6Mg+F/sDpsuwlz2BbsTE2QSkMByO
	kBh4AnDB8cXjkENgDcy4jY271P/E7ZupywUeD3744+uGaABaC6OmXsVp3T7LBSJNNtAIfvxAXc8
	2LJu1fxA8qOzC2qoNV74MI5H3BGcJfrvpbgjzChqeQ7l8q/7m3XiyQIYrZUdaeocpvCS3RkdStZ
	pmU8JAsSzAJgdnEUTOa8Az1bY4ZotDKKir+yeWu3a6JKvO800D9sng7JNUjE8k6hEwOlccMlwNk
	LgiEsRtpGLBa7TexcqZKNyhBpJpw+ga7esYsIcB/nCw=
X-Received: by 2002:a05:7300:7315:b0:381:c532:3d88 with SMTP id 5a478bee46e88-389fc95358emr4900490eec.23.1797164289428;
        Sun, 13 Dec 2026 04:18:09 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm19914945eec.25.2026.12.13.04.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:18:08 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	dan.scally@ideasonboard.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] usb: gadget: uvc: look up the string id of an extension unit at bind time
Date: Sun, 13 Dec 2026 12:17:22 +0000
Message-ID: <20261213121723.416792-3-vineet789thakran@gmail.com>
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

When an extension unit is linked to a string in strings/<langid>/,
uvcg_extension_allow_link() stores the id that the string has at that
moment, and uvc_function_bind() later uses it as an index into
cdev->usb_strings. String ids are not stable, however:
gadget_language_string_drop() renumbers the remaining strings of the
language when one is removed, and the usb_strings array is sized for
the strings that exist at bind time. After another string of the
language is removed, the stored id refers to a different string, or
past the end of cdev->usb_strings, so bind reads out of bounds.

Store a pointer to the linked string instead and read its current id at
bind time. configfs does not allow the string to be removed while the
link exists, and drop_link clears the pointer. Set the pointer under
opts->lock, which drop_link and bind already hold when they use it.

Fixes: 08ddd71bf020 ("usb: gadget: uvc: Allow linking XUs to string descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN) with usbip-vudc: link an extension unit
    to strings/0x409/xu_desc (id 5), remove two other strings (xu_desc
    becomes id 3), then bind. KASAN reports a slab-out-of-bounds read in
    uvc_function_bind() before this patch and nothing with it.

 drivers/usb/gadget/function/f_uvc.c        |  4 ++--
 drivers/usb/gadget/function/uvc_configfs.c | 10 ++++++++--
 drivers/usb/gadget/function/uvc_configfs.h |  2 +-
 3 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/function/f_uvc.c
index c7ce2ce1d5db5..76cb5b8040301 100644
--- a/drivers/usb/gadget/function/f_uvc.c
+++ b/drivers/usb/gadget/function/f_uvc.c
@@ -781,9 +781,9 @@ uvc_function_bind(struct usb_configuration *c, struct usb_function *f)
 	 */
 	scoped_guard(mutex, &opts->lock) {
 		list_for_each_entry(xu, &opts->extension_units, list)
-			if (xu->string_descriptor_index)
+			if (xu->string)
 				xu->desc.iExtension =
-					cdev->usb_strings[xu->string_descriptor_index].id;
+					cdev->usb_strings[xu->string->usb_string.id].id;
 	}
 
 	/*
diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 8a54a227a770a..6e12be2450a93 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -1112,6 +1112,7 @@ static int uvcg_extension_allow_link(struct config_item *src, struct config_item
 	struct config_item *gadget_item;
 	struct gadget_string *string;
 	struct config_item *strings;
+	struct f_uvc_opts *opts;
 	int ret = 0;
 
 	mutex_lock(su_mutex); /* for navigating configfs hierarchy */
@@ -1125,7 +1126,12 @@ static int uvcg_extension_allow_link(struct config_item *src, struct config_item
 	}
 
 	string = to_gadget_string(tgt);
-	xu->string_descriptor_index = string->usb_string.id;
+
+	opts = to_f_uvc_opts(src->ci_parent->ci_parent->ci_parent);
+
+	mutex_lock(&opts->lock);
+	xu->string = string;
+	mutex_unlock(&opts->lock);
 
 put_strings:
 	config_item_put(strings);
@@ -1148,7 +1154,7 @@ static void uvcg_extension_drop_link(struct config_item *src, struct config_item
 
 	mutex_lock(&opts->lock);
 
-	xu->string_descriptor_index = 0;
+	xu->string = NULL;
 
 	mutex_unlock(&opts->lock);
 
diff --git a/drivers/usb/gadget/function/uvc_configfs.h b/drivers/usb/gadget/function/uvc_configfs.h
index 9391614135e93..8d9bfb70cfaef 100644
--- a/drivers/usb/gadget/function/uvc_configfs.h
+++ b/drivers/usb/gadget/function/uvc_configfs.h
@@ -181,7 +181,7 @@ struct uvcg_extension_unit_descriptor {
 struct uvcg_extension {
 	struct config_item item;
 	struct list_head list;
-	u8 string_descriptor_index;
+	struct gadget_string *string;
 	struct uvcg_extension_unit_descriptor desc;
 };
 
-- 
2.43.0

