Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159263;
	b=vaPR5JE+6tbXRL2KngCKOcwMsdYkEcX4cRHOk5YXQ6XfE7uOt5bEGHBVtA/CZRlKIDBu
	 ggFGN0P8QartH/+8LJP3AE/cKuzcSpLJMg6MmxnVC7yOHRz1Jty1S/11lrdrlw1TpQiw0
	 CM1uI9AMUWRjV/07osk5uFIB3bB85owjfFsllhWX0JEwc06kvEqCzaf126gb38rtXNxc4
	 QWTSBozuRSZiS62krocGodUY1BFLmaWOsxC5cuqV253OKdXBpM8MGkNYW+rQm6KeK4kea
	 AUGnr+tPmYr4NtLGoWFPcoGU1ub+MB06h0Wkw61VVXI4uVYHdPZAB+MtxvEpv8yjzvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xkpvMc3a7ABBEbfOMpEX8no9jRzT0ySKZMWCKPT65IU=;
	b=o0uCNDsNb6dpmBRcXKuoIeZWo681OSV1GpEwur3C2VbdJNxvjMUiw+RuuOi8yrQYR0ip
	 PepEjCbM/IG3gBFWfvP+XaYynySk3XSB7DaN5+tMmYUAY34ShtxfA7D4/vGm+itBxlcnA
	 GJuEmLWQqUo7Ao0ShAQAbMIsbVWqdAK/aQDLqk/7aOx8E7LG8lGF9JbXR2ylZu6Xw0+Ec
	 RLBVFUOt4AqUIBgiJ3x8u62hJecgRTlCF+aWSa94+iDikEV7/dl0z1iVQCJGw08vGGJgI
	 2kibvhsu7zc7Vp14GPSc6JAYpj5sWXjxQl4tRaclbz54sD4GIJ26ZD3I886/ksEu85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoIGpFnH;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A711C606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A711C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoIGpFnH
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389b2887035so2550511eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159262; x=1797764062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkpvMc3a7ABBEbfOMpEX8no9jRzT0ySKZMWCKPT65IU=;
        b=BoIGpFnHZzRdGW/rzFrf1Ajx0/QLKTgs0O1/LnNo0Kzb+5sfzbWH+Wok5B6MpxNDfs
         C+VAW87dGgAAIb0CNjKR1Qwf0cMgMbxsZFichgXLtwL4SMUbClifH9TUxJWCfi6xlIj+
         rlQlC8lJYwwGH1GC15cSErVb2B18lCcsOSmnE5rIidHDW4A1t52N4ezV1GUOptN3k6e2
         I+2YYGVWjWWKH/edBMbAX407H7zLkKcX8zqRVnXO677/iVymlUt5wBxEGcw9oC5Aq2xx
         5a2DQqCMpLHjGO4RLj7Qu1plJQWZmJTsMkzZtpOPEksWmb+fIhs0a7wnzZ08TKcAzVf+
         khwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159262; x=1797764062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xkpvMc3a7ABBEbfOMpEX8no9jRzT0ySKZMWCKPT65IU=;
        b=2vP4r3v2qRcBaVFewp5p8KIM/U/l92Fw0QWQuQ+Pv2pao3Y2ztUCtePTRuEO4AYJiz
         3DV6J2W9f2LRSkd+jk9Mw6p0JWBztdQcwgyzA5BP50BiWioYUvHHIXy38n+wHVxHILX2
         prHw8fxoky4EDNpkHVO4HTfnR8yAPmuNFKon+YgVT5iV+PRKS8mnNnuIuttTdI8+uzCV
         3MlUklsUpRLZ9fBDZOkmpol5nMtrpllPTS7jBylbuO7NyDt992nbMwBsIrbeSGFXfxgj
         IAyU4Uuf4ak1n0DyZyCU2EB/t8O61IuuI0pjBQly82WywPQFYgwbnmeIb5rtwSBJVsLS
         cR5g==
X-Forwarded-Encrypted: i=1; AL+hErHgmV4JVezS+zxLVlzfrqfMxf8R/CvlZ4IzukVSAXR+FmVGlmZjXw0vWZwZobsvsla+Vgy5jLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nGnusHG3bBHZqPyeJ081E0G/ThBREwrl1nm6bY/41lyBAQ3K4
	Pb6fp/+jM4m9tqrlBm0Myb57igvMiUwDw/b1oinldGDDgFLCuQT6ZqRH
X-Gm-Gg: AZFdTZcrfhT02DwTcwix5P1xgAwex4BprOSA+bHRMejrdvLS1jmxfr1TwJOQ3gb5xyj
	ImPTcJGNgryUgygQa7+Kp9jjj2TennGlPTCZOiIVQkVs9a58/Aw8jaeffSf+a7Mt+knTxT41Coq
	vTgEM1HifPk3jpfvp1lVj1OhR0DQtdsR0XrbgAPj5/V1NG91dn+NDlfH54KQ/qG2xfS8BwBhXkz
	7fxYjsDl81NAV20Ju2Vz8WVBEwhy65huxP0UKbxup0EIdIGY9kk4UKVWGUktAXlrKYvEqJ4X3tv
	KG7ciBOwVXgjANDVFonzPdAk063eEB1bVSEC69z8wgvV1wIpch84z9FGqjvkRCpJKXjL2GRAHnG
	/ieQqze3nCa+CYxwaikeFe2RC1SJ8EQNwoadfGy3Y5FnXLWmS2pEvHrnGwFu82fP1/fa+gK4TNw
	+7T2DlO5hzA1O2CEUI/7/LA0uu4f/ToeUgJ27hdflrKmrTKNPOctanTVLCDHIlPXKP1J9f5kAPW
	A5QsaIzCIbSVJZVKBjq7AvXexw4kTElVmyLBXIGZlAkO/ZsgmxsB/PJn6ks0V6+i9iCCAWHnH5d
	3md8DTvWMyhUCLnaMUJELRtWYoyYaaI7NByiiUr6
X-Received: by 2002:a05:7300:72cf:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-389fc9450eamr3579023eec.19.1797159261757;
        Sun, 13 Dec 2026 02:54:21 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm29833872eec.14.2026.12.13.02.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:54:21 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] usb: gadget: uvc: look up the string id of an extension unit at bind time
Date: Sun, 13 Dec 2026 10:53:52 +0000
Message-ID: <20261213105353.239790-2-vineet789thakran@gmail.com>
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
link exists, and drop_link clears the pointer.

Fixes: 08ddd71bf020 ("usb: gadget: uvc: Allow linking XUs to string descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN) with usbip-vudc: link an extension unit
    to strings/0x409/xu_desc (id 5), remove two other strings (xu_desc
    becomes id 3), then bind. KASAN reports a slab-out-of-bounds read in
    uvc_function_bind() before this patch and nothing with it.

 drivers/usb/gadget/function/f_uvc.c        | 4 ++--
 drivers/usb/gadget/function/uvc_configfs.c | 4 ++--
 drivers/usb/gadget/function/uvc_configfs.h | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/function/f_uvc.c
index c7ce2ce1d5db..76cb5b804030 100644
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
index 8a54a227a770..131981bdd624 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -1125,7 +1125,7 @@ static int uvcg_extension_allow_link(struct config_item *src, struct config_item
 	}
 
 	string = to_gadget_string(tgt);
-	xu->string_descriptor_index = string->usb_string.id;
+	xu->string = string;
 
 put_strings:
 	config_item_put(strings);
@@ -1148,7 +1148,7 @@ static void uvcg_extension_drop_link(struct config_item *src, struct config_item
 
 	mutex_lock(&opts->lock);
 
-	xu->string_descriptor_index = 0;
+	xu->string = NULL;
 
 	mutex_unlock(&opts->lock);
 
diff --git a/drivers/usb/gadget/function/uvc_configfs.h b/drivers/usb/gadget/function/uvc_configfs.h
index 9391614135e9..8d9bfb70cfae 100644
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

