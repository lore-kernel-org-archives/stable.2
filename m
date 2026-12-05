Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468967;
	b=bZkUkGwO/V/1qrbPSqqfyF/klJTHABBWvxJsMwUS71iTVsivtkUX45ZbUsLPTIIBz1tM
	 tf0diQj2sZkvzCjqRUgGd4WejwRWU4yEFnyR2Y4YNvdUd7Si7Js07h5QM/5KYvpOa7MPZ
	 PceIoAQ1/q8SiIMlXhtGsrednWpsNIiMzJ30BqiMUGb5hra/snr4tOQLc/2o2Rarncv0R
	 pcinkgQ2/JNOYhmE13IH1kqMo+n+0X7CePtVGBVtWfBePsKVH9AnaddViVZQywmuL/7Up
	 JyaskbmNGDIEb8+ssC/+p8stJR+O27Wue0Ur1Pp7QCtbW1Ga34SosUYeK7Tt8QqJo6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uB/gjZhnIVSzG+2vTKLecMfJkArkIkjmfh18O1r5Ug8=;
	b=fEUK9Nk/eQGrwnFEZ8JI8W8u2wyTza+sGw/Hr/69EuUGJHF9OS0qP27kijBn/9LeGcK9
	 DR+vj02CpcoKBSll4OJB3bKHB7dvwloIAqEZl5wEX21ANPGNUAjYHXubWQ6cGaMpyNUaI
	 ka0889Aa9y6jJVNZFpMgqRIr/D97Z76/SV7Qek04rLDIS3axPTlQBR4if7Mi8dbFLLxDJ
	 qroN3WQIjwky0n+EzQxAxApR3eJhFkFkQf6evyw5hVQJy1tYS/389/9sc9f7FoF8IYOr5
	 qE07fc2FyRxxFBbzs0U9N8xUxCqky0dVDWQEeCfh+L4DoQ8YQTHutT48511UkmjPBWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuZMFtre;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9C4606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 11:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuZMFtre
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so2548214eec.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 03:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468967; x=1797073767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uB/gjZhnIVSzG+2vTKLecMfJkArkIkjmfh18O1r5Ug8=;
        b=AuZMFtreBC7RY9qfPNGySmfQXrJCvOes4AmMHbdbxh5oBnP2kQskTNVthJeqWNwJ1/
         dBoAlEJzl7B9DbYN/b+lzafWCTqw2RUA1fpPcgbXGQ0UH9YpNOhNP0eEKsZDUTs16wo3
         f+k5zi2CyLojrQ3d9I3XlglIzFvwCNaTulhp4glui8eWlwdVABgtyWLTjSc4O4Ami6Z7
         rsEBXm7bKmiCyPJMl5hAfCH9uoZhm3SorxxCorN5uN+PFhMPNLvp0xKz24EgSbKdIQPO
         RoP86HIqZr26ZljOYrOLV+Ys7i2eZebGZAHQh4OAg91x61MrAjLobYqAGZ9zu5C5Eryf
         S0DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468967; x=1797073767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uB/gjZhnIVSzG+2vTKLecMfJkArkIkjmfh18O1r5Ug8=;
        b=afv4N8W6CCCAVLguenUf04upgACEGiv5nIJhmDkbFbJmlx2TC0mcibcGY/VJexMmIU
         Jl0T8C72C4yGM8uC8EYstYDZlixjS4u0CZ4yse0f7r/XcPcmFl31mY0QYWKTYda1/yLP
         TUbZyr2yxK1XQySUOyBBN5bS+bVDx4Kv0bdIYtjt1GvU/gS/XG8zwkBTlLbBjDSVsSEP
         mrhCnIUtx/zIM1juv89Qp6G5bArsa0zZlvDQAFzxV/qXb4u+m9bCU04rFGnAR+Le3q84
         Gv5i0aPDPceBRU2cWSADTonSVQBPRKS1HbFvDvuzgXq7jMh2ks+H/EypHqgAoevbRP+E
         XL3A==
X-Forwarded-Encrypted: i=1; AL+hErF2QJhvp3i8xFJFo4omlNup/Xkl28MCp2jxPSctEx4UHqDl/N4cM5qvFgeDW9S3JZsbG6ssvl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwP6riRjdY2WN/I1Tx9ydN3tbxg0D31k/pPEvpgNYI9pQaU8dG
	bVrZB57mTLIi0jWHB0G7iddz+EYPZV0E+nQEDaA6Bzp9W5QNEp3bkogf
X-Gm-Gg: AZFdTZcRz3z7WvkELpjtxozs7wv+xe+kB6HoPpOQvybEIRRGEP8f9FBi1/sZ5yC/bpj
	Su7b7Mnr61v8PVNX19E3D/SKs7WCpyhLPczfk/V87GGW3x8lIoGe8xgQz2+R/MmMGyOdXOU2p6H
	c0eNEpa7/Sfb6lB5XRSf01FyDPoo6bV4f6SzgjPuL/8kMevt9/H589k9WA7miYHJRYTQTAxBb5q
	13gMjRjVQBJlBA/L/dKL52ceUT/Zhp37+G8SnOEcbuQJ+ndmH14saVSHpgrwa2PT3yTGAvWnpYr
	irdvk4SftAdwdgcfjPOIgTA1Id3HacG/Ock6/x1enkcgDLzt5xcKYveynWp+jH1uu8M6/VIy9Fx
	aoqvIAz/HUquwND9WJEgZ3tNYEI2kc89Ory3ZPpxYtSl2Gdu32DeJskaftc6xxM+PH44wJKSX7E
	S5zdMobra2CI4p2ISVDjx5H9SBDoaWyvu9GC/8FMF9Za7eiCM4n5brMZG0GWN6db5UqvTHghWcz
	QamtLWt2X4b87LpaHIwutp2aYo78fUWgR0pJD6geD4eGwy60kYj8oWRfLi+RC0jLoezSBBl1NAw
	qohKVmb/RnJqjAwlBAdOUEKuLP/Q3JruWmJXICEjXdU=
X-Received: by 2002:a05:693c:821c:b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-3875223f0d8mr5522102eec.41.1796468966807;
        Sat, 05 Dec 2026 03:09:26 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm16929678eec.29.2026.12.05.03.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:09:26 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 5/6] usb: gadget: f_uac1: serialize bind with a mutex
Date: Sat,  5 Dec 2026 11:08:30 +0000
Message-ID: <20261205110831.204588-6-vineet789thakran@gmail.com>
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

f_audio_bind() sets up descriptors that are shared by all f_uac1
instances: setup_descriptor() rebuilds the static f_audio_desc array,
and the AC header and feature unit descriptors live in the file-scope
ac_header_desc, in_feature_unit_desc and out_feature_unit_desc
pointers, which f_audio_unbind() frees.

Nothing serializes this between instances. configfs only holds the
per-gadget lock while binding, and the UDC core drops udc_lock before
calling the gadget driver's bind(), so two gadgets bound to different
UDCs can run f_audio_bind() at the same time, or one can run
f_audio_bind() while the other runs f_audio_unbind(). Binding and
unbinding two such gadgets in parallel loops gives:

  BUG: KASAN: slab-use-after-free in f_audio_bind+0x2898/0x28f4

Add a file-scope mutex, as f_midi2 does with f_midi2_desc_mutex, and
hold it in f_audio_bind() from the first write to the shared descriptors
until it returns, and around the frees in f_audio_unbind().

Fixes: 254cb1e0d78c ("usb: gadget: f_uac1: disable IN/OUT ep if unused")
Fixes: 0356e6283c71 ("usb: gadget: f_uac1: add volume and mute support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/usb/gadget/function/f_uac1.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uac1.c b/drivers/usb/gadget/function/f_uac1.c
index 6a5c00d3a8e6..012f8d4be0c0 100644
--- a/drivers/usb/gadget/function/f_uac1.c
+++ b/drivers/usb/gadget/function/f_uac1.c
@@ -16,6 +16,7 @@
 
 #include <linux/usb/audio.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 
 #include "u_audio.h"
 #include "u_uac1.h"
@@ -126,6 +127,9 @@ static struct uac1_output_terminal_descriptor usb_in_ot_desc = {
 static struct uac_feature_unit_descriptor *in_feature_unit_desc;
 static struct uac_feature_unit_descriptor *out_feature_unit_desc;
 
+/* Serializes access to the descriptors shared by all instances */
+static DEFINE_MUTEX(f_uac1_desc_mutex);
+
 /* AC IN Interrupt Endpoint */
 static struct usb_endpoint_descriptor ac_int_ep_desc = {
 	.bLength = USB_DT_ENDPOINT_SIZE,
@@ -1249,6 +1253,8 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 
 	audio_opts = container_of(f->fi, struct f_uac1_opts, func_inst);
 
+	guard(mutex)(&f_uac1_desc_mutex);
+
 	strings_uac1[STR_AC_IF].s = audio_opts->function_name;
 
 	strings_uac1[STR_USB_OUT_IT].s = audio_opts->c_it_name;
@@ -1819,13 +1825,15 @@ static void f_audio_unbind(struct usb_configuration *c, struct usb_function *f)
 	g_audio_cleanup(audio);
 	usb_free_all_descriptors(f);
 
-	kfree(out_feature_unit_desc);
-	out_feature_unit_desc = NULL;
-	kfree(in_feature_unit_desc);
-	in_feature_unit_desc = NULL;
+	scoped_guard(mutex, &f_uac1_desc_mutex) {
+		kfree(out_feature_unit_desc);
+		out_feature_unit_desc = NULL;
+		kfree(in_feature_unit_desc);
+		in_feature_unit_desc = NULL;
 
-	kfree(ac_header_desc);
-	ac_header_desc = NULL;
+		kfree(ac_header_desc);
+		ac_header_desc = NULL;
+	}
 
 	audio->gadget = NULL;
 }
-- 
2.43.0

