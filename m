Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556825;
	b=l8YVC894QMSNR/wKQZlro7A0AY4lnffUUhrtFWxcFmMUhP/iD8DzS3jCdMVJQaZz3hPk
	 Q2GSvGSpyDm5mtefjx+d0szsxwFkNuCv4Jh09DyHtmxWVCK6sJ+dqo0PomVLchEpinzEr
	 MU7BhOz5S6ARq3KGnzoDcX4iCZUXMVK3yzzgKOTMTGto//aqnh/IZyPAQJJidTJfjkJHo
	 ndRxdduvZvw7mAof3IyNUhparvbLZUdAe0+UM+W71jC42fNOu+lrTfm88QZtQ5XWpLKJD
	 bkj0vTnZnvW/AYDRfY3zGsVgOavmF54yJaa/+wdInBVMTWt9rzsTAs8K+C4HqS8ltvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NSlQSHBaE0SpwCqU6hLtk4tOzGtLT4kMVvb5LU8ksZ4=;
	b=c6oxJmAxdWnNmoEvcgkABNSVH1eOvUTrIa0kdmRnacizK2HZ0vgNZ5pyxUcxokQZsZ6A
	 xF1WSBnC81uOzr4JoiEn/m7k/UpavYmzFICYEHZufVOAxMjuiu/6eb/6R8/65UPr9/czK
	 O3wFt3Uk+eBBqfjitY5lfa07JixOLUNx8eeU6tEogzhanXQNi6SEm+G2a9CZe4Dg2vhzL
	 yctjxRw1oYoaeM/zt8VIZVqB+kpVBwB7ZzFmgQanRl5rxk+5DzEwPqkDCMQ7vVfdwDH1g
	 //Zs9jnkzhvVhyLgkpqRofJLPsMRThteLMMEth+GWv9lDThQcN/5LWqL603ma5nlGMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxtQpHvA;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCF8606A322
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 11:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxtQpHvA
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4072529c88.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 03:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556823; x=1797161623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NSlQSHBaE0SpwCqU6hLtk4tOzGtLT4kMVvb5LU8ksZ4=;
        b=FxtQpHvA48tZdylrIpOgyKnXJNtnVaZD4V06rWH5grNtpmaWPKiHK9Ud/9hIUWJA/Z
         Bl+mVJJ+dJWM96/bk46fM0bkytIMXbVxf/p8oeWxU8PuYE24etmJYL6PFjhnK+wHcSHI
         0iA6gv9+4AaPH+L+paSj7f0WXnbehqPyVp6LImdPX00LhxjMcVz7Pp5EGFVLMg0+rpGP
         wUuh/wrURNTHeS5bAOTc7jOFG6LL9a5Xypoqn/Y4qbKOymuMuQG2GaBkA+9BkMN3wwLx
         hkV/2p8UZqHYN8DapI676Et8oEurMbIba8Irfdxa2DewAKWzAEwhbh12qZNy4FlxD2EN
         m3TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556823; x=1797161623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NSlQSHBaE0SpwCqU6hLtk4tOzGtLT4kMVvb5LU8ksZ4=;
        b=0TsZTEt6RREwkPC/WdUcECYATnvmlrnN/aw48+46u38dPAGmGAvmewzrl3EM3ynRFo
         +oO3246t9sBYMOcO3Io0M2JEcg9xTsPJl+1FmX8lhD6PNn4amtr42T8uianHIoPJp944
         k7aRYtzgX9PTXrQBk6BR5mzLUgIkBRCFjMgPVkWjxB9opgWw2/64mMvPHGowr45xmPbC
         0TwUBMriWbAi7kkG+3+W8+V7IaRW1sBPdb2VbxvNUgPpiiqePVvTKnF2X3x6naHYkQQ9
         N6DdQGlKAOjNKrN3/LbKWq7NJUB7PbExoq/g7eqs+on1+xd84Xug0Wh2wZQORPbINWIn
         k8jw==
X-Forwarded-Encrypted: i=1; AL+hErGw05C8WAxFI5FM1fKYjXhdR76eiVQRBry2tgOV2IMzPEnLzcbbjyBmsmTCZDflgUrU76YNLZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aDbMy62DlsYnzuKwo9pBcllkUvNlRd2Zs5nJZJmVEysy9W4Hj
	0xcAkzEN4wKXq5iBhU2P9lEEk9Ges8spZt5UP0d/3lszMcAMpvIFsdKq
X-Gm-Gg: AZFdTZeVlUzTAD4mRU9EP+AAP3PtEno45OINDD3defhfU9Q/sZlFnuc2GLbrmjNw6VP
	mNkCGUqsmCKOVgiimSFmGSYrD9JnjdBAh9teS1IIsEx6btPNMLLHCzcryCQiiVqHqsPTvdfomX+
	tbSMpGIogGMjFHU5TkW0b8DBrztOyZJXz3OCo0/44bIbUmCPMhqJ7m0WUMnSQWi/ujpa9/l89D7
	/Dlp48mYKY7bjFw0h3fQ874kLOmECHszpIRny6X6TUFD7oD7vbNPNHmxNGDEFUPlJ58EIWKKdE+
	JzWfUh7aORaCFuIicXR8ZJ4KlJVTHRpgx5mxJIL7Ey9z/xmwxdfls6XF+9qR/qjC6hcNKR4ahU9
	tsXUQ0OHQ1t9wiWeh77T/zb703vsrsaHnrsAHrj0LL3L+4os9TXigrBXqH6LCdSH53OTydAvg3S
	psXHJmOPksCZRkwTkSlCDZTUYqeFNInJ3r6OFREw1DCivtArhigNWQOwROATtNfPXt7K0tekmOv
	HFUecrsjIWc/c0G9raz3RndbU2hzWXbW1VdWQjsdfxRbJ0H09VXiSUurHlTjPtPjNutzv62Q9du
	MZxeRHusmGXX7p/eee6W67WR3CEIALLDfAn3uO4p
X-Received: by 2002:a05:701a:8458:10b0:1b5:3616:59a1 with SMTP id a92af1059eb24-1b5d70c50e7mr8330778c88.8.1796556823452;
        Sun, 06 Dec 2026 03:33:43 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm26512724c88.14.2026.12.06.03.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:33:42 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	syzbot+da5ce3f4a00c8cbe0d4e@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 3/6] usb: gadget: f_uac2: fix feature unit descriptor leak
Date: Sun,  6 Dec 2026 11:32:52 +0000
Message-ID: <20261206113255.91550-4-vineet789thakran@gmail.com>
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

