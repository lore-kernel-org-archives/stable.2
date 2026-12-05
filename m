Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468953;
	b=JmMqVzJqDPjjUKGVuKoZ9CevV16tYr1Z7bTcLpKSilY2wojrezz37vo1Zjel7HOpMVXI
	 Sau1uNvNX8blq69FxeWELCGJvt7boDmRwGVJiUb8wMWupYhYt2RPdw7Du5K5vlql3vX+t
	 dcGm1o29usgigin6acD8x05tTHxGujhKbfaTOXb+mU7tFJOXS+6z2nkm2vwL3BhuU7Rmj
	 prR1llbSnziKDo8jfwlqGUJw6vqiVsHLsS+Pv39nmS6UveNmL7V8eUHD+hrMc0Gh+k2Zu
	 78c/lM9T0fkEeOzrBqHLkiB8uPoTBGYET4mnLff72G1jHIwGzEXMTUNpgte2MQTAvHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ooqGpx4b5t/yQLrKrO+0BQTG2qorjnat82scWjOCTpg=;
	b=yB29LfentMpsShf/BErHqvWor1HoUWmdi8ceJZ3ntj1H0PgmiO/8SLoUQWkoBrPZoeGt
	 KGk+ggpPD6BWlBl4o0TQQADiRU0piqBAr34KYLWRl2YjNsOEnLCtHVIkABqGm30pnSPR5
	 dgjhsx2NdaC2fpUnE5geljEdyArH7FqnX2XzhkbjyZpBWSNfdN7KQlCu0Es8hy7dP1M0G
	 8iMDA9tiD/aBiNtrO+i0I7PR8zH+FYAI68muRHezBZMLya2Fa8kX13AV+ESI3NBuX+d5/
	 VLtz4rtdmkBo2v49zcxeT+pNxAPW3RF8JCv6WY/ipAIjeVRGQgNxUltnbA1tuX6iH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nka/HRLs";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C35D606A333
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 11:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C35D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nka/HRLs
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so2930562eec.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 03:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468951; x=1797073751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ooqGpx4b5t/yQLrKrO+0BQTG2qorjnat82scWjOCTpg=;
        b=nka/HRLsjdqCvHU+V8WWwhTaE+G+OKxStWU07GBisFRUjiJUAODLv4mFqaaCUqjx4/
         yL032RYN3M0zWyhpMxKwl28/ag3AZDV0jgKJo8aZQYxjBAQ/DDzexwxK2DQ4DzYEuDmK
         l6uMhilr/7NXX/HYBFIJeB/uT0CX9C0zT/9PpPMt3CwOxybdZ4OlHCVxwqzFQq3W88WQ
         uLIPIPp8/lI9+90aKYUn0Rqhtd2xMtZzzSg751Rm3mdJ82Cxg2ZYkoSL8cauktg/4JIx
         xqLzNwFOlKwIdbzp7mz64HcCeGoMy/9Isi3pnnxqatwOlkHfPljDPzKBoQ82E6EXAoPM
         tnsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468951; x=1797073751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ooqGpx4b5t/yQLrKrO+0BQTG2qorjnat82scWjOCTpg=;
        b=HWAVwSIhEjHougwygbeN2vOGIaWTBDS6OL7rEYHx3hwMFFrinKOedOkoxWalRl8pvk
         dlSU1hKdcHrkr+0ijJhIjZ2lv7OMXQmRskXxyMnme/CQEkAhPi2qUrWyhrcyONeyCgTa
         FJqUrh5smJX5zxKQWI8LOoFFieU1Ij2ylWe7fHqq6y3LSe4TluoX7ge4z0508oR4bF7q
         OE5LuxpiKg0erKbcyNVjv33Dm7FW0IrzJvySXxWPE6jLWHZPsGt4g7S9kCFz7uEyp/T3
         jItvC3YXXegkKZtdn1hNgF6ZJzbYDMtjL4tU2u+AnD/rGwtzLgWcjcNTmH8W7dawEzj0
         /k2w==
X-Forwarded-Encrypted: i=1; AL+hErHhYB6jmsEJUnGxRcYub0fCHE68KkTsl/FeMZTHqUjO3wMDUjCbU2OSePS8PsT2zImb4KnY3t8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF48oYEiPWsUK1f5YFMz62r7IxFpInwPYyV8v6NkZdAnmO+eHH5
	I6gJ0g4Ze6noVyYIcZcRcIR77beTH6d8Thx+2aSwa+We9PGaAaqWg1C5
X-Gm-Gg: AZFdTZdKHhjGEqDzC8kvPkgQfUwjpR7TfktVbxJGliQuKt6JpSEa+iMVZHMAsVjWyKH
	ek1VcDvQEujwvMxlwDNTOMETCg/Ot3LcKoOmnSdScU0wNdGfP0ByQ/yjAebSyHdwZCgsIy7hqI8
	gIPXlXO7tnjLtSvxHOjkA8QAnhxIHCY7tLmZjqvDOGonVmA1ybjkVawmkaf1suZzV/pA0FILAtL
	NFdTAgrZreduTxLiX87y9i3oIixaA16KPa5GTzNuUO6tCHZKTdjXrNmyiWJBMURWNK5Mdryeh1K
	jmbyfhuHWXSi7j4msFqKMhoR3Jm4bIRatOt691acSroF9BezH5VD9xknlfETadroHnmajLtK0q7
	kBpLBdfdKIC53CNzcH/PYl5xJcj/BvJc69DSnvyCdWgMfdsEvaY2L8+jQO0gBHIHUukd2ns0ch7
	pwVU5Fn+yJcG2YXRs2Z3Kb62F7h9K3y9pbWGGOF/l79G94fVlZTekRQb4Jtb4aArgsXZbhXffCz
	xNPuVNLGZmhR+vxSqJ6pGZXZHWB+EubtzW09M7WMslZBR8hzFyZhElJ/Xv3nUyn7as2u3wxpSYH
	VHsi/kwRKLSWrT4PBDbv7Xz5jiBk+kqoGoLi9Gm+uis=
X-Received: by 2002:a05:693c:83da:20b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-387520dc6a0mr4529699eec.15.1796468951074;
        Sat, 05 Dec 2026 03:09:11 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm16929678eec.29.2026.12.05.03.09.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:09:10 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/6] usb: gadget: f_uac2: serialize bind with a mutex
Date: Sat,  5 Dec 2026 11:08:27 +0000
Message-ID: <20261205110831.204588-3-vineet789thakran@gmail.com>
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

