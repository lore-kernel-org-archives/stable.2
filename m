Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326830;
	b=YZkF7SpPOKqyQmS0iugXToKDI94jcON7tVqzmpveNgxcmZqTwt3AptMaS5hPruE1tOKH
	 klp1xyd1OJ533yS1TN++FikGWCqKvUWz6aloPyvNrMQHjaTfUgaiByFXaJxCQzUj45vku
	 XmSV0K6Rqr5ZaV19rEljQwEgQ47FNsVpQr8y2b60URIot3fqwfnswQmjePVYrySdEOuez
	 t242uTDDHjiAvug6w7++RTR20fiE+VWGkgMCmToV+9MMdy84IWjMPpywhzhYF1LuGCfLS
	 SchUtVnl+5O2ktZDgPiUOG4o2EJO2X6vriGY4NQrQ03oHRg9HjHo+m/EtZp63hpeWjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e+l7Cix/j0zo5IJyL1D4N2f7z48pX9j8G3/V6GnoL3k=;
	b=YirEVtldMlkjj5JmilZQ1iJGsgFcSkZbMX3hc+iCIRuHkS6FfulJPU5qgUHOHgPUGyTC
	 ECXgxF/icpYqsWgnOujzU0xyNQVrab+5dENGYTSfu65R9YOY2dVbcuav1ZcggiRhbwqT+
	 Qx7EnCq9orGn2IVmYJp8ISu8ttWai47IWQJ31x2RlF/2HlevFR3XQWgJ8Opp3j8COjv+u
	 /gLElo39hJRpPx1YHNg4kAU0x8Yh9PsEbbiyrfkrX/dY/NoV+vFWqFrB/n0xuGVOdzh59
	 8fsYjMklbPRHC+PcnEfU25a1TGmFVK0u8dsE1IU1JFYwoe2mHBSeZDmjOtisGJm2I1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a/sgvsmf";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7B260A3836
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7B260A3836
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/sgvsmf
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04e3bf46dso2283975ad.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 11:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326830; x=1796931630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+l7Cix/j0zo5IJyL1D4N2f7z48pX9j8G3/V6GnoL3k=;
        b=a/sgvsmfgpP0U1T4wihS29kJrPoHz037EHRtLgxdeyZXk3/hcps8M7sAlphqHV81wO
         hv5bNuaOnmid4dTy1MDiOehVEIoS0jLYUYfX3h7VPnLEuiEoyrEPekZWnKwS/PazePg6
         tgsq+cWETVBa7cxQo++PaH54wJp1jDFx2pDY8Xc0l9g0JcPchDek+2+qDFumvH5KN8XT
         HtSEXazSi5R6OfRFaJ2MlOyXpSDnvXCAZeVgn6pVnTi7ryk1DzM7O43PzOvihNnGJo/Y
         dvQX64yzTfim1LVNiED8GQFxwA/kmzei+yelhBzht1Hp3NMqn/9PaE85KTBGzXope3me
         lQGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326830; x=1796931630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e+l7Cix/j0zo5IJyL1D4N2f7z48pX9j8G3/V6GnoL3k=;
        b=z7zq73rmZE5j4q60g5ibozTcY5XBQo3SYSh+wHVlwvIgWslYziqhjI2FhVirXifHk4
         b+mXzl252ZZHVoeVDnevcOrXE37Bggsbm13wWKxDe6+jtznnbCM8BGmPo5lbPPzg8crR
         1ynypmtZaem5PYiIDhj0gabtOL1/eRoVsJ8KtrnmtGh6Ci+Mk7Ly4cklyrocQH73QXwD
         5u3J8BD6UxHihmwMn2YiqyXkoutEUg00tD7F4Dk8jjOeYKzBKc1+0ZA34wZI+UQEwRFV
         Hq+IYvZpzt9io2fVo9/cswd8IfnlVuXA4iLi6D2++JK2e4SnX+1YXE3NC6tR4zR1MaQo
         /Lfw==
X-Forwarded-Encrypted: i=1; AL+hErH9Guux1vLwDHsT2tsUxf7ULXoT7q4vPb1Vu1nt7taTCQMnaKSLskZ43ievO2xW/+ByiLmwV2Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cdLAUuBlkrd2YY1nLnF7b5Uua1N331kF1eG+p2632tv/hu8/K
	EeyALEvtXPBja9bWTrBOElW86e27Hr8AqGQC0s5qdI4j6n/yUjcbP2sktkU07g6w
X-Gm-Gg: AZFdTZe/SeAPDC9S8KAjMCt8UZHo0OTiFhv9kGm42FMzYIxBCtJT4nei1nhyrF+tJ++
	1OWCHr0Hj8/EyKE/ZgzQjSbMp0JkySFXGd65896BWvvUNe3JAPGe0KUnKuc0pKE9+Upck+tXssY
	Heg2q1AWDKfX53Kq7KvRJiwtnAa8YsxN7icqv3P6OyDbFUu82xhnRtR3WxNK2iOsXPcaNZ3ZuNt
	E2IumgveFEUC0gNAESyp/GQQcXVzh7c6c+gSQdPm+FlJtYq54CzkaRNMC4WkdR4ALD1HZQFQ7HD
	pQIanDvj5A8CfjtWB8RGN58E4HbzrFU8dm9ty7x0w9NVE1aLTCRdHeR7fYdsQwe2ORdb2F4p1yw
	wAfOmiATsrFEgEt7bflQDbsB2snbwlsNP5s5d2vIfwqRmNsMaTLYqIF28vpD80I/u4TuJbB6mx1
	PsKNblYXEnsVmtU8b/bJtujsLpT8jO/6nOQSUT58uzlMPCcRLZeNyJXB5nznQEBuRERQjhANJ5b
	dyW+oxXsJ1IqBEWS2rQs2Xzztaecslml0G6FdlgcoKX2unO00evKvSuCDdW2Ix2CBI7VM9Ko55I
	wZMIhANjhrdN/SUqRd5q8ghcETIQRVjlOLQ865cH
X-Received: by 2002:a05:693c:87d3:20b0:382:8358:9e03 with SMTP id 5a478bee46e88-3856ef457c4mr48212636eec.17.1796326380303;
        Thu, 03 Dec 2026 11:33:00 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm124002972eec.16.2026.12.03.11.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:32:59 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	syzbot+da5ce3f4a00c8cbe0d4e@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH 2/4] usb: gadget: f_uac2: fix feature unit descriptor leak
Date: Thu,  3 Dec 2026 19:32:15 +0000
Message-ID: <20261203193217.465889-3-vineet789thakran@gmail.com>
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

afunc_bind() allocates the feature unit descriptors and stores them in
the file-scope in_feature_unit_desc/out_feature_unit_desc pointers,
which are freed only in afunc_unbind(). When a configuration contains
more than one f_uac2 instance, each bind overwrites the pointers left
by the previous one, and those descriptors are leaked:

  unreferenced object 0xffff888111d43640 (size 32):
    build_fu_desc+0x3f/0x70 drivers/usb/gadget/function/f_uac2.c:773
    afunc_bind+0x1414/0x16a0 drivers/usb/gadget/function/f_uac2.c:1062
    usb_add_function+0xca/0x270 drivers/usb/gadget/composite.c:333
    configfs_composite_bind+0x667/0x9b0 drivers/usb/gadget/configfs.c:1803

usb_assign_descriptors() copies the descriptors into the function, and
since the previous patch nothing uses them after afunc_bind(). Free them
on every exit path of afunc_bind(), including success, and drop the now
redundant kfree() calls from afunc_unbind().

The set_ep_max_packet_size_bint() error paths also returned without
freeing the descriptors. They cannot trigger today, as that function
only fails for an unknown speed, but route them through the same
cleanup so that every exit path releases the descriptors.

Reported-by: syzbot+da5ce3f4a00c8cbe0d4e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=da5ce3f4a00c8cbe0d4e
Fixes: eaf6cbe09920 ("usb: gadget: f_uac2: add volume and mute support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/usb/gadget/function/f_uac2.c | 53 +++++++++++++---------------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uac2.c b/drivers/usb/gadget/function/f_uac2.c
index dca8c6d7640c..6851832ca7d0 100644
--- a/drivers/usb/gadget/function/f_uac2.c
+++ b/drivers/usb/gadget/function/f_uac2.c
@@ -1095,7 +1095,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		in_feature_unit_desc = build_fu_desc(p_channels);
 		if (!in_feature_unit_desc) {
 			ret = -ENOMEM;
-			goto err_free_fu;
+			goto free_fu;
 		}
 	}
 
@@ -1163,7 +1163,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 	ret = usb_interface_id(cfg, fn);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		goto err_free_fu;
+		goto free_fu;
 	}
 	iad_desc.bFirstInterface = ret;
 
@@ -1175,7 +1175,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		ret = usb_interface_id(cfg, fn);
 		if (ret < 0) {
 			dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-			goto err_free_fu;
+			goto free_fu;
 		}
 		std_as_out_if0_desc.bInterfaceNumber = ret;
 		std_as_out_if1_desc.bInterfaceNumber = ret;
@@ -1205,7 +1205,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		ret = usb_interface_id(cfg, fn);
 		if (ret < 0) {
 			dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-			goto err_free_fu;
+			goto free_fu;
 		}
 		std_as_in_if0_desc.bInterfaceNumber = ret;
 		std_as_in_if1_desc.bInterfaceNumber = ret;
@@ -1219,7 +1219,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		if (!uac2->int_ep) {
 			dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
 			ret = -ENODEV;
-			goto err_free_fu;
+			goto free_fu;
 		}
 
 		std_ac_if_desc.bNumEndpoints = 1;
@@ -1235,42 +1235,42 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 					USB_SPEED_FULL, true);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &fs_epout_desc,
 					USB_SPEED_FULL, false);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &hs_epin_desc,
 					USB_SPEED_HIGH, true);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &hs_epout_desc,
 					USB_SPEED_HIGH, false);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &ss_epin_desc,
 					USB_SPEED_SUPER, true);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &ss_epout_desc,
 					USB_SPEED_SUPER, false);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto free_fu;
 	}
 
 	if (EPOUT_EN(uac2_opts)) {
@@ -1278,7 +1278,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		if (!agdev->out_ep) {
 			dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
 			ret = -ENODEV;
-			goto err_free_fu;
+			goto free_fu;
 		}
 		if (EPOUT_FBACK_IN_EN(uac2_opts)) {
 			agdev->in_ep_fback = usb_ep_autoconfig(gadget,
@@ -1287,7 +1287,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 				dev_err(dev, "%s:%d Error!\n",
 					__func__, __LINE__);
 				ret = -ENODEV;
-				goto err_free_fu;
+				goto free_fu;
 			}
 		}
 	}
@@ -1297,7 +1297,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		if (!agdev->in_ep) {
 			dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
 			ret = -ENODEV;
-			goto err_free_fu;
+			goto free_fu;
 		}
 	}
 
@@ -1331,7 +1331,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 	ret = usb_assign_descriptors(fn, fs_audio_desc, hs_audio_desc, ss_audio_desc,
 				     ss_audio_desc);
 	if (ret)
-		goto err_free_fu;
+		goto free_fu;
 
 	agdev->gadget = gadget;
 
@@ -1366,15 +1366,17 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
     agdev->notify = afunc_notify;
 
 	ret = g_audio_setup(agdev, "UAC2 PCM", "UAC2_Gadget");
-	if (ret)
-		goto err_free_descs;
-
-	return 0;
+	if (ret) {
+		usb_free_all_descriptors(fn);
+		agdev->gadget = NULL;
+	}
 
-err_free_descs:
-	usb_free_all_descriptors(fn);
-	agdev->gadget = NULL;
-err_free_fu:
+free_fu:
+	/*
+	 * The feature unit descriptors are shared by all instances and only
+	 * needed until usb_assign_descriptors() has copied them, so release
+	 * them on every exit path.
+	 */
 	kfree(out_feature_unit_desc);
 	out_feature_unit_desc = NULL;
 	kfree(in_feature_unit_desc);
@@ -2305,11 +2307,6 @@ static void afunc_unbind(struct usb_configuration *c, struct usb_function *f)
 	usb_free_all_descriptors(f);
 
 	agdev->gadget = NULL;
-
-	kfree(out_feature_unit_desc);
-	out_feature_unit_desc = NULL;
-	kfree(in_feature_unit_desc);
-	in_feature_unit_desc = NULL;
 }
 
 static struct usb_function *afunc_alloc(struct usb_function_instance *fi)
-- 
2.43.0

