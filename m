Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556819;
	b=L4jd0sItrjqGZVGcI11LEnkkh6nrip9rN1jpzfTWbYDMqMWz1gHrxcdpdh+qQ1gsPQDT
	 0XuALDKhxau5usW14lB/BeqQ3d6Ebls5YGdbaEEMdqvMVlFdtAXqQb0tGXocVCB0ZKgxC
	 0YCtEliRx+Dir9cSUFKsZArKOpa1tVHunaeMDt9/qYTc8vxP+/4tNaLY87utF9xvXYwOd
	 px4JO1/nZfVSlsePK6E05xH89Nzh4fc5C3yBYcWBzD0bQxQQXTPBwoBuno2PlICxuc7Aq
	 x2pMPoG/qfEu1JyY8ffGSH8Vegj2Bu+i8Vih8aCRy0XIv0SfpKraD1QxkWXjdvjBkNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ooqGpx4b5t/yQLrKrO+0BQTG2qorjnat82scWjOCTpg=;
	b=c5+08dBO5Of/Vsdsg/D+KknkNXhbamThQWhCxkiiT9JDezOClg+I+IyCw/ggcQBiy5y/
	 XL8IsqB61oF0TCDAE35cP3LNg8m2PCErGGHii06oFupYR+5DIzR7iWqnPXcgBY8wJXPdQ
	 V4nb6iEMkwpFfdptAiXgHMOYNNRosJIPpOvJvRXaZubJs9ODw34QJL8WwwTHw5uKLjcih
	 eA0TbE3mt+x8J9Zuj9FGL/iW1N4RMcw8vGAdDU556V+kC8xzxLgDEUPLqLXQYq3q0sO5O
	 xMhtatD/wW+BzkhKbjpZWbFZfJDTor/27Zmt2mizgQ5d9pK7IQcek0d80sxryS8fFBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMKTMCwV;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BAF606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 11:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9BAF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMKTMCwV
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so6169952c88.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 03:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556818; x=1797161618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ooqGpx4b5t/yQLrKrO+0BQTG2qorjnat82scWjOCTpg=;
        b=sMKTMCwVGpIMsEk2chNSNXX5kSUo1A8NTXbZV6UELqfXuBinsp576RaV9mQ4uiN1PE
         O7mka3kBwt7jGo8DmTTTzbqeaQc1GHAKNTH2kf7svcCTfBM6fpoJnil2RZMepW8LvO7H
         uSaNfwVQ7XQglEZ+3mStaMT8d0VuI5zY+3MpyRO45JdmIbUPlUeT0SUkXxSYkF2j8T11
         JwD6IlPgc/NHLl4aNfJ1oOM581WDELAZJO8CZSokG2aRKaJzz69UY9mHV1ujrh5Tcqhg
         CHyD2sLLd/PONB2boicWvGheOqBSV1lB/HOVOHTlobFmhI/oEdJWXBf5o3y627CN/Tnf
         MnpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556818; x=1797161618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ooqGpx4b5t/yQLrKrO+0BQTG2qorjnat82scWjOCTpg=;
        b=m4V/4sKUf6Xwo+Px+XYsMh9j7KW7K0dQn3A+jGChjUGH+eAuBpHGCys5clGvrmxD1o
         OAp1fIuDyD45XiVW1MsbOL4jaSp9+aqKYal4DwYivSigby0XKFZlV5Futsqab41/kYi2
         AysuNZl69K6Li08ysuD7SUo7JGzyv9R6Wq4+gEsDtFGbvOhG37IVbjEJ5dDBvlUGN8Iy
         X+WQuL1FoqowwLmQoZU0G2pvUwZ1TkYEYe/R9nRw4OW50lks6+VfqFne5BQAKwoB259w
         hA9Obm/fsRBfJseM5g6ZorP3DOQZD/YogR4hFWWRFRQ5wzydlI18axW04omHZVfkE9Ap
         z73g==
X-Forwarded-Encrypted: i=1; AL+hErELVgi6qTdh6g05xliQbc28v77Zrers2CoBJdLVUWm3U5TZ2nYuzRxScVElpW1AlWaacmCnT4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QrTFT3hxLiQ8EZKQx7k8DvzN3DyzSEEvVMAtqrXr1MqnTpOHD
	SzgZhNIHIjFZ9UcePveT/WSBiK4LzKfePsh9bQinQTiTa86QWJGtbKpf
X-Gm-Gg: AZFdTZfgCsSzpofAEMZhD9nBgTgKvEOIvYdr5egu1iO26crHtd9bRNGh72l618uPk7W
	Ji+Q+sFXNH/lAqaa7lGPWYgP0WyCw4wzsEAYc+j/nl3peYbnSsby/PXUoom0Rdze0/weHBzdLaB
	5g0XpcsEWLg9ydx6xki0uWpwByonWIcAUnS6S2bGvo/EpbBa7h9cY4jpkU/HlPomnPXFfwj2FJO
	MOFJBuxVuczmFKFVMkiOuY18St4Gu7E+4CM+PRB0kuoYSofEKMIodugeCD3Z+eoxv/efQremkA1
	cQGsuQqWYwI3EStQeNpx1OSDK8rmYTpRShralUfu0Juqgz7w8lGxa+sHPUrNHcQm6nMEkS2Mhpr
	Tqs80d4zoBbysWVcYG5o06afUryZmRq3lj4V3bzax8jbKgVVQeCmyL+tFtrIhDLXWCkTHACvel3
	QNKXSfh1atCgAevgPBVe5OXoZoGzPSCTVKFmY7R2NLuIiq8Tv3yIwmhB+D16v9+T2F1niZ9aU6n
	ZMlAht0M3TGQfwvW9KLqLjMdBAvOEKmgRi71LZ8G2xybDeDVy30+jANGY6FAgwNuVVabtW2Y7cx
	kg4Eqala/7Al/a2BFxF3e4v0bgS3A8F2vRVgf4Sfrg==
X-Received: by 2002:a05:7022:1113:b0:1b3:af3a:e784 with SMTP id a92af1059eb24-1b5d711236dmr7497433c88.32.1796556817682;
        Sun, 06 Dec 2026 03:33:37 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm26512724c88.14.2026.12.06.03.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:33:37 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/6] usb: gadget: f_uac2: serialize bind with a mutex
Date: Sun,  6 Dec 2026 11:32:51 +0000
Message-ID: <20261206113255.91550-3-vineet789thakran@gmail.com>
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

afunc_bind() sets up descriptors that are shared by all f_uac2
instances: setup_descriptor() rebuilds the static fs/hs/ss descriptor
arrays, and the feature unit descriptors live in the file-scope
in_feature_unit_desc/out_feature_unit_desc pointers, which
afunc_unbind() frees.

Nothing serializes this between instances. configfs only holds the
per-gadget lock while binding, and the UDC core drops udc_lock before
calling the gadget driver's bind(), so two gadgets bound to different
UDCs can run afunc_bind() at the same time, or one can run afunc_bind()
while the other runs afunc_unbind(). Binding and unbinding two such
gadgets in parallel loops gives:

  BUG: KASAN: double-free in afunc_unbind+0x4c/0x70

Add a file-scope mutex, as f_midi2 does with f_midi2_desc_mutex, and
hold it in afunc_bind() from the first write to the shared descriptors
until it returns, and around the frees in afunc_unbind().

Fixes: 3fa4eaa6c082 ("usb: gadget: f_uac2: disable IN/OUT ep if unused")
Fixes: eaf6cbe09920 ("usb: gadget: f_uac2: add volume and mute support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/usb/gadget/function/f_uac2.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/gadget/function/f_uac2.c b/drivers/usb/gadget/function/f_uac2.c
index dca8c6d7640c..7a3179ad8f97 100644
--- a/drivers/usb/gadget/function/f_uac2.c
+++ b/drivers/usb/gadget/function/f_uac2.c
@@ -13,6 +13,7 @@
 #include <linux/usb/audio.h>
 #include <linux/usb/audio-v2.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 
 #include "u_audio.h"
 
@@ -246,6 +247,9 @@ static struct uac2_output_terminal_descriptor io_out_ot_desc = {
 static struct uac2_feature_unit_descriptor *in_feature_unit_desc;
 static struct uac2_feature_unit_descriptor *out_feature_unit_desc;
 
+/* Serializes access to the descriptors shared by all instances */
+static DEFINE_MUTEX(f_uac2_desc_mutex);
+
 static struct uac2_ac_header_descriptor ac_hdr_desc = {
 	.bLength = sizeof ac_hdr_desc,
 	.bDescriptorType = USB_DT_CS_INTERFACE,
@@ -1059,6 +1063,8 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 	if (ret)
 		return ret;
 
+	guard(mutex)(&f_uac2_desc_mutex);
+
 	strings_fn[STR_ASSOC].s = uac2_opts->function_name;
 	strings_fn[STR_IF_CTRL].s = uac2_opts->if_ctrl_name;
 	strings_fn[STR_CLKSRC_IN].s = uac2_opts->clksrc_in_name;
@@ -2306,6 +2312,7 @@ static void afunc_unbind(struct usb_configuration *c, struct usb_function *f)
 
 	agdev->gadget = NULL;
 
+	guard(mutex)(&f_uac2_desc_mutex);
 	kfree(out_feature_unit_desc);
 	out_feature_unit_desc = NULL;
 	kfree(in_feature_unit_desc);
-- 
2.43.0

