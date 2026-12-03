Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326882;
	b=Pi6yWTa3A7O9bYa8SDq218scB2Y9EsVyLELhMBEG9EcSzsySCTpBN2gyb8BrUkl2Pk0z
	 th2zNCJ9qr9ekcJIXuKsNgNYynfwRdOXL/Fe+YSUmQiPNkboaUGdoewLZ8k9HUij5eS2m
	 672CkblvJWPPTcaDCH/ZLeNWwm0VOBLCLR70MfvwiPc7BdKic2ZsqGCwQgDGGfLRc3C73
	 3+IYO0kztNNT7ld+X2vMa6ygeUFAal8Dyvgz/81fkHTHhb7jz58Hr4t91uK1hFur6BcWu
	 eg0iv7vBYKbTR6mOTurpM9nNII2+x7WU8Zdv+Se6NufTK1WcjVJJmhj4W0r1k9Mqe/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y5l/f5kdCxx7fsX/qukL5bDFJuAPh2r97dVIcztZc2g=;
	b=X7rC+/pT47ynmkLL354R28PzZimFtWWH2Gl2K0lEnoaJINagKsujdM0z+z5okOIWKVO8
	 ivn/I2uDTegVxooM924WNrPaL4PzTMqWxJFFz41PZj6wTW4yMIIZJGPTsNSNm81+PmMos
	 a9aVEGimiGWwOC53VV3ZCBASUaxzdgo9jpTZnFwhNFRXi2UgSBHZnbDbboIXcdysEl7Pw
	 ja9FsBAz9g34BezpHF0DJXlGZBU4pf9xWNuEagjRAe98qVNvM2egoxoMZUlwDnikR8BvJ
	 CLeopr06cBplROV0/FnogoU1Qw6DeGrOBgu0tKMvMyXwr0Bc+2kHCSFTFKsTkLZ4cRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7RUMGtx;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3A360A3808
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3A360A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7RUMGtx
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94a7c04671bso20082985a.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 11:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326881; x=1796931681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y5l/f5kdCxx7fsX/qukL5bDFJuAPh2r97dVIcztZc2g=;
        b=l7RUMGtxtKJt3nhxOsXfX57rdEqfYUjJtE3ZHrrZc7fKB5y1nWG69osMWBzmKId4fE
         R+NM5zXWAIKr48483Tj6bO2egGIpIwLlM69E59LNwjZ3iIfpqCh1WKEH2R763QdP+nmU
         aSK0YYSVVARS4RLsV9bwQDR14FWWoPUVqpEGK2nS+dEiOAwuw229mXU+GPZY6KzHmDbs
         38Bu9SDM3XeCHb98RuRLAtI2SzqduFZihOw+dE3JZaOdHocaKWdmpYRZfmmRyChxPOxE
         bPuUQUNn7CQdSo59mTBDgpfLGidL3ZvzyzXgvy669D+FnKhAu9CaF/FQlPLIdjeU9C5t
         GVUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326881; x=1796931681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y5l/f5kdCxx7fsX/qukL5bDFJuAPh2r97dVIcztZc2g=;
        b=IWuYr3aoU340e8Mo17/vrzdH5X57lgwEvGVLfNPAQB9ylQBKqe8gkqWHYvSZpA+Y2z
         yvUag+w0cX73Hs3FASrE8hNCNoeSYuFcaeHu3WQJ9veZAXHio8KFSWleysYwO3twNTW2
         MJYKdgPkW0y5SRO/IPJgGUhwJbgs6gFoF4WWmqxIB/J5uJl1MXypqnL6AxrMTRGvWQbN
         OsgTkD5992M4wPEEfwbFEuUkJsYZfHp7vm7LMP2TnPEXk6r2OWj8/bzPCVw7dYr5q+Er
         3hWqSlasU2hX68fcjxhiWBE33yvVg2bc/y7cQL06n4SwO/iyxjA1SogSYr1aU7C4wYpc
         H6PA==
X-Forwarded-Encrypted: i=1; AL+hErGAMECQO2xpmcc55Y49pTl5tg57vfr8DYoIoKJAOGp1SrLjQT/fWWdURUAv08lPo7D7dY6tWMg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2izA7SYYFfWG6ctg7W7POeml/+So9VBzx2GhXStmXbxURuYtK
	viv7EttO9huhduKLErFgfGvxFEr7JIHnn1ABuiy2jISQwjHmc6NRVuSV
X-Gm-Gg: AZFdTZey0mruveKlDzp0FWMWshUYBTDHDU7EQorYIh3Zv4pnvB4jUz9q6ZKwRTi6VWk
	nHQf/IJzozIgzGuHIJrGExDjrySztCmyCeurXnaLSG3vvV5aFZmvviONlGyWBpc/BWfTyJR4vHN
	zO+zNjbMx8XJz6j6+rhhIQG7N7/9+gC9VKw6d0J3xCP94zM+Ev+ijIoXCIQ6n2f+mTo36C9ZM+a
	tjHLMqL1MkqIlZR7Sfvqm+cBJtSI8B603nZvawe5B8AH8WQEMTuQafZy/Oosk+WobJ6mwvLnvlH
	zIPHheYZKUBHQ1UWT5HRaVJOfxkV+tqQkkduqRwiia0Xw3wBvUFfLef1lWWYZEXqfOhUQfQsu42
	i9XHQSzn478IYXmltJRviAu1Io70phlELOSuyrui/2bpktWBXVlrqcxG8UKbEQyBdvb0K7qDygF
	N1DRWpeQLQ7vQ0psW1exisgUWqvAm5RvuhqiEoT6/Yl1EWOdMFElFawRWhWGjRRGk142K7nITVg
	einE79nOnV2s0w5T9cwhGwkWg1XOykpUqi1hJqK4JSxmiVJP1oAuOa0m263QNpZjM0zpwGX7Rz0
	8PGenpO3Vx3nizKvOVOET3ZgY10BfR3tv99o5plP
X-Received: by 2002:a05:7300:d516:b0:385:2ea8:aac7 with SMTP id 5a478bee46e88-38742dd6f90mr4077106eec.23.1796326395509;
        Thu, 03 Dec 2026 11:33:15 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm124002972eec.16.2026.12.03.11.33.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:33:15 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 4/4] usb: gadget: f_uac1: fix feature unit and AC header descriptor leak
Date: Thu,  3 Dec 2026 19:32:17 +0000
Message-ID: <20261203193217.465889-5-vineet789thakran@gmail.com>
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

f_audio_bind() allocates the AC header and feature unit descriptors and
stores them in the file-scope ac_header_desc, in_feature_unit_desc and
out_feature_unit_desc pointers, which are freed only in
f_audio_unbind(). When a configuration contains more than one f_uac1
instance, each bind overwrites the pointers left by the previous one,
and those descriptors are leaked. This is the same problem syzbot
reported for f_uac2.

usb_assign_descriptors() copies the descriptors into the function, and
since the previous patch nothing uses them after f_audio_bind(). Free
them on every exit path of f_audio_bind(), including success, and drop
the now redundant kfree() calls from f_audio_unbind().

Fixes: 254cb1e0d78c ("usb: gadget: f_uac1: disable IN/OUT ep if unused")
Fixes: 0356e6283c71 ("usb: gadget: f_uac1: add volume and mute support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/usb/gadget/function/f_uac1.c | 41 ++++++++++++----------------
 1 file changed, 17 insertions(+), 24 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uac1.c b/drivers/usb/gadget/function/f_uac1.c
index 6a5c00d3a8e6..2c892db84c65 100644
--- a/drivers/usb/gadget/function/f_uac1.c
+++ b/drivers/usb/gadget/function/f_uac1.c
@@ -1277,14 +1277,14 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 		out_feature_unit_desc = build_fu_desc(audio_opts->c_chmask);
 		if (!out_feature_unit_desc) {
 			status = -ENOMEM;
-			goto fail;
+			goto free_ac_header;
 		}
 	}
 	if (FUIN_EN(audio_opts)) {
 		in_feature_unit_desc = build_fu_desc(audio_opts->p_chmask);
 		if (!in_feature_unit_desc) {
 			status = -ENOMEM;
-			goto err_free_fu;
+			goto free_fu;
 		}
 	}
 
@@ -1372,7 +1372,7 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 	/* allocate instance-specific interface IDs, and patch descriptors */
 	status = usb_interface_id(c, f);
 	if (status < 0)
-		goto err_free_fu;
+		goto free_fu;
 	ac_interface_desc.bInterfaceNumber = status;
 	uac1->ac_intf = status;
 	uac1->ac_alt = 0;
@@ -1382,7 +1382,7 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 	if (EPOUT_EN(audio_opts)) {
 		status = usb_interface_id(c, f);
 		if (status < 0)
-			goto err_free_fu;
+			goto free_fu;
 		as_out_interface_alt_0_desc.bInterfaceNumber = status;
 		as_out_interface_alt_1_desc.bInterfaceNumber = status;
 		ac_header_desc->baInterfaceNr[ba_iface_id++] = status;
@@ -1393,7 +1393,7 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 	if (EPIN_EN(audio_opts)) {
 		status = usb_interface_id(c, f);
 		if (status < 0)
-			goto err_free_fu;
+			goto free_fu;
 		as_in_interface_alt_0_desc.bInterfaceNumber = status;
 		as_in_interface_alt_1_desc.bInterfaceNumber = status;
 		ac_header_desc->baInterfaceNr[ba_iface_id++] = status;
@@ -1411,7 +1411,7 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 	if (FUOUT_EN(audio_opts) || FUIN_EN(audio_opts)) {
 		ep = usb_ep_autoconfig(cdev->gadget, &ac_int_ep_desc);
 		if (!ep)
-			goto err_free_fu;
+			goto free_fu;
 		uac1->int_ep = ep;
 		uac1->int_ep->desc = &ac_int_ep_desc;
 
@@ -1422,7 +1422,7 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 	if (EPOUT_EN(audio_opts)) {
 		ep = usb_ep_autoconfig(cdev->gadget, &as_out_ep_desc);
 		if (!ep)
-			goto err_free_fu;
+			goto free_fu;
 		ss_as_out_ep_desc.bEndpointAddress = as_out_ep_desc.bEndpointAddress;
 		audio->out_ep = ep;
 		audio->out_ep->desc = &as_out_ep_desc;
@@ -1431,7 +1431,7 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 	if (EPIN_EN(audio_opts)) {
 		ep = usb_ep_autoconfig(cdev->gadget, &as_in_ep_desc);
 		if (!ep)
-			goto err_free_fu;
+			goto free_fu;
 		ss_as_in_ep_desc.bEndpointAddress = as_in_ep_desc.bEndpointAddress;
 		audio->in_ep = ep;
 		audio->in_ep->desc = &as_in_ep_desc;
@@ -1443,7 +1443,7 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 	status = usb_assign_descriptors(f, f_audio_desc, f_audio_desc, f_audio_ss_desc,
 					f_audio_ss_desc);
 	if (status)
-		goto err_free_fu;
+		goto free_fu;
 
 	audio->out_ep_maxpsize = le16_to_cpu(as_out_ep_desc.wMaxPacketSize);
 	audio->in_ep_maxpsize = le16_to_cpu(as_in_ep_desc.wMaxPacketSize);
@@ -1480,18 +1480,19 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 
 	status = g_audio_setup(audio, "UAC1_PCM", "UAC1_Gadget");
 	if (status)
-		goto err_card_register;
+		usb_free_all_descriptors(f);
 
-	return 0;
-
-err_card_register:
-	usb_free_all_descriptors(f);
-err_free_fu:
+free_fu:
+	/*
+	 * The feature unit and AC header descriptors are shared by all
+	 * instances and only needed until usb_assign_descriptors() has
+	 * copied them, so release them on every exit path.
+	 */
 	kfree(out_feature_unit_desc);
 	out_feature_unit_desc = NULL;
 	kfree(in_feature_unit_desc);
 	in_feature_unit_desc = NULL;
-fail:
+free_ac_header:
 	kfree(ac_header_desc);
 	ac_header_desc = NULL;
 	return status;
@@ -1819,14 +1820,6 @@ static void f_audio_unbind(struct usb_configuration *c, struct usb_function *f)
 	g_audio_cleanup(audio);
 	usb_free_all_descriptors(f);
 
-	kfree(out_feature_unit_desc);
-	out_feature_unit_desc = NULL;
-	kfree(in_feature_unit_desc);
-	in_feature_unit_desc = NULL;
-
-	kfree(ac_header_desc);
-	ac_header_desc = NULL;
-
 	audio->gadget = NULL;
 }
 
-- 
2.43.0

