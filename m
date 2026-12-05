Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468957;
	b=Tf3IWddC78iOvE0OHcNQTphe+h951uOrLMW1zerWGIAOGoJmUrZUz/3+MJ1OPNeqsJDq
	 69RudIA54ilJVsg7jNK4f29JZXpqe5yySU3rCj+3EyNa2SX0nyj8uA0z58DyUwPJjrZms
	 8h61vJ2Pl/NxI1Ob5ixdg3Mud9chMPUFWsR7lrXWPdgWRdd1PQ3OMQboRJTKWiO9MJZcd
	 CHvP7Xw3Mzev6Qgbt/k70ULDr70Wl+itAipLoOS7boTBOCYbneVmgBIkmgogBzaOh7XP9
	 mwEbN/0OlTPBWL1qqJk8l0tMwvUxdtPDOpwsUZ8ES7gt0lpNDav2hw2v2rmogUkPpxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NSlQSHBaE0SpwCqU6hLtk4tOzGtLT4kMVvb5LU8ksZ4=;
	b=0/qcGX2BZ7kHnBT4il2pedR57/lf88akuPgM4K9vg0+rNqruorRKupBT7FDgDWMRl0Gf
	 IfnVRAAd4dUD3+ZDJdjLOkzVLqvQ8pcNDHTfJyc2IveqcES3ajZryFAU4CatyoBGn4GKw
	 WRm+ysggX29omHjWUghy89KhGA7jtRL44zo29zR2w9l3W7TC5HRfTb9Eyc1IJkm1H3IlZ
	 ij0lwAR35v673hKt8fB7ZoZrir8Fcx2cDh7z0LNEmoh6RkJx9BuQn4eb08xtK8IQQp699
	 6BRf7khnRRoNvrl65OczwUDGaHogIaV24KvLA6gbfPRx5jNd10orFnYZi3sEOaDjygA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekW4+0cu;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75953606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 11:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75953606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekW4+0cu
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so333188eec.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 03:09:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468957; x=1797073757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NSlQSHBaE0SpwCqU6hLtk4tOzGtLT4kMVvb5LU8ksZ4=;
        b=ekW4+0cu4j+th8U7wsLC+DcAUQEAdyF18MKioCPqI3zoVGYfBlvrDsfGBnestbe9LF
         H6xgqLBrc6IReAj4IbND2HNiftWSx0+bEYTUBdoQXtuQOTtupa6Vf8TyZp7OFbSoPvSf
         9SNiolHuUmOtB+Rf1JVEW27qwqrIesySRg4yPJdo4bjil51I9baPZbx4SZf+wqRM6fZm
         F3nnApwPz6sI4O03A4K1KHPNowyr68Sy/58z229vEVgwRADcvDsxNcq4mCAqdvt/7QY2
         11dEXNVzCeZK9B+gb263gbrC15Eawb+56msy+qvm00zLDGQAJOd0wngZ9W0WO+vu7THc
         jVNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468957; x=1797073757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NSlQSHBaE0SpwCqU6hLtk4tOzGtLT4kMVvb5LU8ksZ4=;
        b=ljuVp8ub0PfVVJdwjBT75yvuJuJvxECkR2hKEgl0fpHbrUCO2/ocAsMIEBZ83o4Viz
         7k/h4i+Z/xLgufE7/5qRKQhXtCCVxhHgb4dM3iOQHCxrHjK6duQO4clUsbs85sY3B6g+
         oLRBfHRtXeE+wn4ItvQOTL1Rq9cJAW227z317DrA4bnrBnqzipWxcWSa33lubHVT9DEM
         LoXU3VWvcHPXUzKeMsuLibtFNXZ1XpNnJaZcCFZVYzLnS5u46UwR4EYtP11QbA6YOllC
         PHFkZjuVlDd1D9hk7QeRDCvksYhjC2B7/UPH12TI9Z7XxTY9ZRPYuaO/Jikcrx/8bDu9
         mflg==
X-Forwarded-Encrypted: i=1; AL+hErG6zS+xkwgoTflDD7kPAirAYKpbkG0vwi4/MUJjmRjWqSHlhF4J3c1dgdPR5TXiGTDDup3f6rU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdX8LMk7Vq7XYzGQqxG9d4IAB79iYuzpWzXB5rKSljjmcVdmFq
	BCSEXxCypVhq/U8BYZ/6aB4MLwXKiqz/wZ8NQHpUjnCQkSHyHwNakMEV
X-Gm-Gg: AZFdTZeBY/EIkWB25ZflB1YNb8hGn43XD1zwiwHz1yH/X4Yir2Bc0/nm3KEMdfrEN90
	tOvYQD3dzJu4XcUPknTMXX4aFaRDNooOpXARHCIKBKkzwTgRerzOKSfNMlkbTdnNl1vOXSMxs6U
	+pAOj4KzQq7GXdGDNMak68DF0bkBbjT75EigZfTL4m2aCNNbnlVvrRPXsLXyDl7+K6bx46t96Zp
	325kjqOnYJx4VgJ/pE+0JPlNyk+rVEJeqT07+zusMizSzUZ6TcAhm63EknX6bn4crMiy/iGWG63
	YQMYRLMmzUupspvkEdfEYIcBlfrQa+EaeDDPle6mQtlnBoRaGi0p9qkCIQKQhzTrBDjVZ0/p7+q
	vUVYMdgYVyUWQ9dcNw3It1W8LSHmoLY9CLM+rGmMpv3SKjwj6ejX9ja+5ihvKYhabXy2roxUF6C
	jBbV/oDjeERdrCojOkTxpgTamU5MU1VgBpaIWc4Wxgwwa96x36MBeeUYQOjjPb5ClsEbSUxISv8
	hm1gvgB1hQjzsSjQ+SxjSmf+2dDX/ouQnl/qAUsp/8DL8eL+Pz3fcFZVKsTLi7x/lCLjk4aF+vB
	W30UTBrmjEdP+bBfYrJzWRXGx88/cC+h2J6bE27Sy/I=
X-Received: by 2002:a05:693c:885a:b0:385:b8f4:756a with SMTP id 5a478bee46e88-387520dbf61mr4716903eec.12.1796468956616;
        Sat, 05 Dec 2026 03:09:16 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm16929678eec.29.2026.12.05.03.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:09:16 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	syzbot+da5ce3f4a00c8cbe0d4e@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 3/6] usb: gadget: f_uac2: fix feature unit descriptor leak
Date: Sat,  5 Dec 2026 11:08:28 +0000
Message-ID: <20261205110831.204588-4-vineet789thakran@gmail.com>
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
since the per-instance feature unit ID change nothing uses them after
afunc_bind(). Free them on every exit path of afunc_bind(), including
success, and drop the now redundant kfree() calls from afunc_unbind().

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
 drivers/usb/gadget/function/f_uac2.c | 54 +++++++++++++---------------
 1 file changed, 25 insertions(+), 29 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uac2.c b/drivers/usb/gadget/function/f_uac2.c
index 7a3179ad8f97..4bc876512ffb 100644
--- a/drivers/usb/gadget/function/f_uac2.c
+++ b/drivers/usb/gadget/function/f_uac2.c
@@ -1101,7 +1101,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		in_feature_unit_desc = build_fu_desc(p_channels);
 		if (!in_feature_unit_desc) {
 			ret = -ENOMEM;
-			goto err_free_fu;
+			goto free_fu;
 		}
 	}
 
@@ -1169,7 +1169,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 	ret = usb_interface_id(cfg, fn);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		goto err_free_fu;
+		goto free_fu;
 	}
 	iad_desc.bFirstInterface = ret;
 
@@ -1181,7 +1181,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		ret = usb_interface_id(cfg, fn);
 		if (ret < 0) {
 			dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-			goto err_free_fu;
+			goto free_fu;
 		}
 		std_as_out_if0_desc.bInterfaceNumber = ret;
 		std_as_out_if1_desc.bInterfaceNumber = ret;
@@ -1211,7 +1211,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		ret = usb_interface_id(cfg, fn);
 		if (ret < 0) {
 			dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-			goto err_free_fu;
+			goto free_fu;
 		}
 		std_as_in_if0_desc.bInterfaceNumber = ret;
 		std_as_in_if1_desc.bInterfaceNumber = ret;
@@ -1225,7 +1225,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		if (!uac2->int_ep) {
 			dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
 			ret = -ENODEV;
-			goto err_free_fu;
+			goto free_fu;
 		}
 
 		std_ac_if_desc.bNumEndpoints = 1;
@@ -1241,42 +1241,42 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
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
@@ -1284,7 +1284,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		if (!agdev->out_ep) {
 			dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
 			ret = -ENODEV;
-			goto err_free_fu;
+			goto free_fu;
 		}
 		if (EPOUT_FBACK_IN_EN(uac2_opts)) {
 			agdev->in_ep_fback = usb_ep_autoconfig(gadget,
@@ -1293,7 +1293,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 				dev_err(dev, "%s:%d Error!\n",
 					__func__, __LINE__);
 				ret = -ENODEV;
-				goto err_free_fu;
+				goto free_fu;
 			}
 		}
 	}
@@ -1303,7 +1303,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 		if (!agdev->in_ep) {
 			dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
 			ret = -ENODEV;
-			goto err_free_fu;
+			goto free_fu;
 		}
 	}
 
@@ -1337,7 +1337,7 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
 	ret = usb_assign_descriptors(fn, fs_audio_desc, hs_audio_desc, ss_audio_desc,
 				     ss_audio_desc);
 	if (ret)
-		goto err_free_fu;
+		goto free_fu;
 
 	agdev->gadget = gadget;
 
@@ -1372,15 +1372,17 @@ afunc_bind(struct usb_configuration *cfg, struct usb_function *fn)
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
@@ -2311,12 +2313,6 @@ static void afunc_unbind(struct usb_configuration *c, struct usb_function *f)
 	usb_free_all_descriptors(f);
 
 	agdev->gadget = NULL;
-
-	guard(mutex)(&f_uac2_desc_mutex);
-	kfree(out_feature_unit_desc);
-	out_feature_unit_desc = NULL;
-	kfree(in_feature_unit_desc);
-	in_feature_unit_desc = NULL;
 }
 
 static struct usb_function *afunc_alloc(struct usb_function_instance *fi)
-- 
2.43.0

