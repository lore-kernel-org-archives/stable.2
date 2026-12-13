Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164285;
	b=OxIcyLYrBwgzKdazsWqoGhwYiKPeVDp8OeKLEswaVj3TnxMOvlvfb+umZ6yApDePm+et
	 5E3EW8bUx3RrftzT7MES7XP2LT6vJgp/sKGCFGqLqfiApgrwlpO6BhFwp2dz1BEk9kwUP
	 rD34ESALHWaQiUB+4Qcm3o97yFX8DwJ2pSw0jvMecZ+RVaf6DT8mrxtrS3IpSkOISAXVD
	 V8L+1t4U8J7Tp36SZDM79S9QpKYZtIzL8ElBCszDHfAGkjBj2gGx8VqKVPgtJS/naefKl
	 EtxCWgfIBYa7fPPQkFJraU2g5oTHH99L0LGv0J0XGcN4rqNE39s/Jk9vSh7HRSKj2jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jvFDXP+LEg4kF8hC4uvHb5fZG9SyUNK32S99ogeNGqM=;
	b=ANBm+T0cg9QNYpSBOHRaNHLYVqaiUB5cEm6Lo/9F85Ji267CwxBHUME6BKW758WRoy/o
	 +tpM/8TMh6b0ZIdkkv/Iu/gMRvJlk0FIYDAZUK+fcvbDue1O3VTMRciAPnmbqdpPf1THa
	 kRR/ILW+wvM1oZVUyQXI3KLAq0IRhaJ5JgORg3HqU0g920SnsatuXdSMvpA55bqpDGCUO
	 0IMzMlG5ETt1QUew/BL3o7LK+UVjJ0uNEK2SqeG5FB0Vnq10nDaCEczkLXsONZnZlv6a+
	 lx8K1Hoy/9aQ5oTw7J9QNBSr+Bno5L4kvYRtiOGxPfLyKr8vcqblw5R10CU+zh7W2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjbf7yI1;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73452606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73452606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjbf7yI1
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so6153136eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164284; x=1797769084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvFDXP+LEg4kF8hC4uvHb5fZG9SyUNK32S99ogeNGqM=;
        b=jjbf7yI14UMWTA0fLyvtDS//xGMi8RifPhFrb4Rz7VyY6+JMZ8i0P2nmGpBbVZYRJ4
         PAH7R7pGJDYso5av67fW8uRnHeJqDf/gdXfwmkws2cgFd8RQ1y26AtYmSBc1/rCWM5Ad
         zch0+PYSLahE6Cw/NIYc5I2vT28yTiuhIy2qRd1B2i7lLtK2YLJX3wtw8Ii63xAQnN2r
         PQGp16XEclRxIUFiORwfRbBV7bfWuF0I+o7zZGK0f3vZ5qQqixIDIbwN7H16b6Xm3vT3
         RvTGrfmqkpwx1+pqwnn3ppvIlBWfaa0jSi8ygIHsODhSRSKYSlaq0i9X3P6Tm64UXYIO
         /vIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164284; x=1797769084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvFDXP+LEg4kF8hC4uvHb5fZG9SyUNK32S99ogeNGqM=;
        b=sfI/OXQg8NcyVbIUbA+cXBqbiEiMgxzkF4WrvDVFIQELu2KplO5i1guQsUv9ots5p2
         Ru5KWQkyaE6NQmyEWIKf9U3SMM8GvvEDRltbpLjNq7SPQ07QSS0MV3KSJaYVMMgC9X1f
         lF1umBMkW1ETUXVH+8/45kcpc2VIXvrMDBiHaWQt1O2hwThriZhEcoiVVA9WhA4gU6Zx
         C4fhQMIvnQCKsM4+Z0IjqHfXrTRuwNKQcpPGCKdDeuPZgTRd4Zr8M3NKLXyrMgehl5ZS
         t/a+TByFP4BDViZ+N36swuiH7gpXREKJtSBwvUkT0d+KRo4ajkbB1jCE9AIw328DQVvy
         HsWw==
X-Forwarded-Encrypted: i=1; AL+hErFVprdZ9K/X1XE11oiEPmPQFsHxNfXjPhJ34nDSHdvCE+MOtMLt31bYEqHyUyF7uEqP67O7IUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDz1npn4PP4EOpfMDLVPA+NpliaSxLUBUiFTYY96EO4rTqS5Z9
	Bt8yvgAE61JdO0qPYKXtaIeqZHY+YcH+OonGfFGJK+9t2mJZS+XDBcQs
X-Gm-Gg: AZFdTZcPTN9XBHk8rQd38EOk/sBvhWMTO2hSk1Qf/81y9t4FLHZ2zeaVDiO5BMmR5JM
	HvLOncA8G5xvuMi3lb/H7ZYlyCpgkzCuep7x11RoQOnO7Gy38k2G7tKwavnskuf7lKQS/rsYB/D
	ZMUJSVHQYcOtKQFey53H3LIiuLHyO3JTm+qcECwjKFJWDVAu3JmLUdxsSf/DbcOkhDiSiXYrSdF
	UWf3tUnuJ/b39JNm7U59XE+xGnBMVPqwMjvyzro+qq48FsMHvIpMom68+eRdVmqOKoy7W3clfb6
	js30jijjOtDTE7BN9dHMSfDqNLBL5j6169KhdqDRVLoUsB12qgwesBYHP6CL//NpaXRlzWRvAuw
	lrjlMCU3EFoPD0aCQ3Z4JITfuJaj42bnZ/69c6HnM3xVF1tZlBaxC9qsZRW6PARnXOJVJKMbyee
	Lv651g15Jw7UmBK5ENH5ebWhgUunqeWnHrITEjty+TonuTkyeGNOdCm1a1Z5+sRhGy2G28PV263
	A5p5Fl4LZlBvIhWHWpjFG8r+6W0vSB3mtLqIXd1Aty3Y6y+6PnDfqFIRT7EP5M0KjiD8Povt8mq
	5iqNJaiQJYuan8cwhVLnjTDg+VqDqbNhhd6orwe0EA4=
X-Received: by 2002:a05:7300:8184:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389fc93d683mr4342361eec.19.1797164283621;
        Sun, 13 Dec 2026 04:18:03 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm19914945eec.25.2026.12.13.04.18.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:18:03 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	dan.scally@ideasonboard.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] usb: gadget: configfs: change the strings of a language under gi->lock
Date: Sun, 13 Dec 2026 12:17:21 +0000
Message-ID: <20261213121723.416792-2-vineet789thakran@gmail.com>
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

configfs_composite_bind() builds the string table of the gadget from
the strings in strings/<langid>/, and function bind callbacks such as
uvc_function_bind() then look strings up in it by their ids. Both run
under gi->lock, but gadget_language_string_make() and
gadget_language_string_drop() change the string list, the number of
strings and the string ids without it. A string that is created or
removed during a bind can therefore change the ids after the table has
been built: a function that is linked to a string created at that point
reads past the end of cdev->usb_strings, and one that is linked to a
renumbered string gets the wrong one.

Take gi->lock while changing the strings of a language. configfs calls
make_item and drop_item with its subsystem mutex held, and no code path
takes that mutex while holding gi->lock.

Fixes: 15a7cf8caabe ("usb: gadget: configfs: Support arbitrary string descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN, lockdep) with usbip-vudc and a test-only
    msleep() after the strings snapshot in configfs_composite_bind(): one
    loop binds and unbinds the UDC, another creates three strings and links
    an extension unit to the third. Without this patch KASAN reports a
    slab-out-of-bounds read in uvc_function_bind() (patches 2 and 3
    applied); with it nothing is reported in about 440 binds.

 drivers/usb/gadget/configfs.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index f3c03586cf1b5..6c1dc974a976a 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -862,21 +862,35 @@ static const struct config_item_type gadget_string_type = {
 	.ct_owner	= THIS_MODULE,
 };
 
+/*
+ * The strings of a language are read by configfs_composite_bind() and the
+ * function bind callbacks under gi->lock, so change them under it as well.
+ */
+static struct gadget_info *language_to_gadget_info(struct gadget_language *language)
+{
+	return container_of(to_config_group(language->group.cg_item.ci_parent),
+			    struct gadget_info, strings_group);
+}
+
 static struct config_item *gadget_language_string_make(struct config_group *group,
 						       const char *name)
 {
 	struct gadget_language *language;
 	struct gadget_string *string;
+	struct gadget_info *gi;
 
 	language = to_gadget_language(&group->cg_item);
+	gi = language_to_gadget_info(language);
 
 	string = kzalloc_obj(*string);
 	if (!string)
 		return ERR_PTR(-ENOMEM);
 
+	mutex_lock(&gi->lock);
 	string->usb_string.id = language->nstrings++;
 	string->usb_string.s = string->string;
 	list_add_tail(&string->list, &language->gadget_strings);
+	mutex_unlock(&gi->lock);
 
 	config_item_init_type_name(&string->item, name, &gadget_string_type);
 
@@ -889,16 +903,22 @@ static void gadget_language_string_drop(struct config_group *group,
 	struct gadget_language *language;
 	struct gadget_string *string;
 	unsigned int i = USB_GADGET_FIRST_AVAIL_IDX;
+	struct gadget_info *gi;
 
 	language = to_gadget_language(&group->cg_item);
+	gi = language_to_gadget_info(language);
 	string = to_gadget_string(item);
 
+	mutex_lock(&gi->lock);
+
 	list_del(&string->list);
 	language->nstrings--;
 
 	/* Reset the ids for the language's strings to guarantee a continuous set */
 	list_for_each_entry(string, &language->gadget_strings, list)
 		string->usb_string.id = i++;
+
+	mutex_unlock(&gi->lock);
 }
 
 static const struct configfs_group_operations gadget_language_langid_group_ops = {
-- 
2.43.0

