Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143843;
	b=rGCmXmLT4/9GwIs4D2Tfs1lABD9lP9LVfYg5KfoGzTE2s+zU/I3E634Fd/WthcRg7rjc
	 QL8rbWP339K4qflMLGCCfzb8COgR0xaVR08trBv/oq2AwdQRPvIV3njaFCs/ebq6MA+1B
	 WQbcAazOyiSIId18MuT9xrfJFsF3pp9kF2McN/WlDr9z8vVpaJKm8CeOJIggAVSh4Xb8Q
	 nroKZ2njC8si/HJMOqPZ4iEX5b54qGiZgKhZBX+e6W5CXiZUjtkAnupRchTETMMPQCwUL
	 s79I0L+tflvLLP643R31MWfjJ3xHAnkV6WtTWBCiPVp35VBrqifrwmjLiXIgzqLxAgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hQzLwVtmoSI1Gc6HmP9B0snbvyGsWwLRnJQjO5lxEwI=;
	b=oJosSqa93CebuZ8OCYIm83uSWWkbnjK4kS4K9wTmmg7s4wbYfY+p07e5e6IKFfH5ri5z
	 Or/19yxB8bkdGqLbk+OEnSi5ymUyWp+lj2/jNZl5gL6zVGAPhyMhPSP9WzUCH9kEa/6ps
	 strYoqEAoOZX0Q4bEgf8BV7XJNNzhu/S6ydZfvAoIrZjU7FA081Ivcf9mEQpMZCIFP8i7
	 EyNN1dxqiVPU2GNNrx8LmzASo+uAN2hejA8uxs5KBH+lUHy2SzhJZvGlH9naT/F3pxfgE
	 MO3u2mz7yDoX/3y5SLKscbDq6AYI6vn6/fVgz60I+EfYG9sY2nD3K52CIXHhkMxn4hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zYJ/En/O";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E313E606A330
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 16:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E313E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYJ/En/O
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so22485217eec.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 08:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143842; x=1796748642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hQzLwVtmoSI1Gc6HmP9B0snbvyGsWwLRnJQjO5lxEwI=;
        b=zYJ/En/OxKC/yNvME5DjnQYMgHUEIA8XqtialbfcIwLRAwB90wZiha+Uf4nPMeroV4
         Ig++S5Fh5n/DFbEY4EJVgB7z0oRuXoYlEsrrOOUyjPsNbGa+Vogg+tvsaVsM2bffcR6L
         0BlrCCO7XQvcs/7IHrn5diD1Jx/0hG3kUGhLmMWVSWl9y0WhpJnAQwoV15FipN5A2/tw
         ZV1FTbmaHjzdq0HLa7O/n1LY8l53APG+4qx0gExLjEn6jplAcHmuKYR5NHVp5icchaJL
         Vh+vLrPd13/CRk13jGerV90viCZ8ymRw5hfFm5TpClCpW7c3wEWPeTOW3WFFRj22Ls5X
         w2uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143842; x=1796748642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQzLwVtmoSI1Gc6HmP9B0snbvyGsWwLRnJQjO5lxEwI=;
        b=zfzlnyuVhnRVqOeaCiiJYbGdiL60GymNCfFBRVVLDkj7gcRNbq54ICVezrbtrCDSif
         YO7OMOMGOdxaEXJXfsl6CNF/dxRrl+BHeNoA4CIpa1eOOwD4o82jICUJQzDFbdxDEXcV
         d8mqk39jB5jEbWMpvx+9opnVffpHfP9Q2lmjpgNST1DeHhhjXb6aEjMREBOgVYJJlWxp
         OWq6VszZnT8a8YR+uT7r0Ej7rWTEwLCnobH1agziAKMK5h56NvRy9InnqflnUGrjO1vT
         6NGINpT2XbKTCbsbZAKTCvM28ed42LwdBqAfmtIfqD+KcjC7UP2BEccPv0Kll9c7LcYM
         3skQ==
X-Forwarded-Encrypted: i=1; AL+hErFsBeYLiYLcbgyYiAdjKHoZ18XaNAH89PadWBulD1FVTwtvTLqxbIqObDiEQmhZNWe6RfNwmM4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sPX3eiis5Pucv4ZHl3lDtAY7hQt3mXfElQohLKfRqWOV7nrqX
	l+6uIm1nzDFqAUmsWzp/5Fnp3CuOnFoRpeKRNTlg71L6imYDCx6ksC6Ie4X5
X-Gm-Gg: AZFdTZeNoj5153CxRbYWHiTIRf2+buwKh5OLKildTuIxoMzZxAZDq4lwfCOGZaa+XJf
	YBeiY5Z0nXZ1zbJQKe6kineLSyCrglXVjI4tPJc0hAqdizTdc+RdVWCIB1Ee1TNyPLJV6tIdcxV
	gqsg1o+iuFg1Pz7ATcC1dZS9AbizfM4F4XRkuOUOmGKZE+UR8xHwyjirOA1sZe5tJJfiCMRwkju
	+ObK1fNGUmAVZIfjGkZuVnJT7JklgnTRDw8/zac4krhQ+I+NW90WmVxrcqNpHI2tt8lDS7SgV9O
	ug70GLXP3ABaP7z/V7oDy+aFTlsGo4s6v23tccpzO8zU/f9WWhQpLJafjlx1Mfprs/azEmYFf/v
	5B24KvBKDW2G71X6fn2j1nY4eSbnyISNXinQ8ka9stu5P7VcagSSI/CJKfSuHcHdS8b+BPRYqZY
	D08b4YwXJpL4OTX+O/tdw6jIrt1yhp+9xtJfHKEOTNwfH/alWdOQw0NRnhUCGS/wdQsbNLPYvct
	UAyLLp0jrmhJVymeABQ/c5kJILH3mdamc45MozDzsrgf+JFx1yyi1V/nJw2qWfbJcOw4fOJm9If
	LVuCIK7B5IMIw38W9/C1RF0NKeekNhwm0pTto2sc6Ob/n0g0XE80sNQnI04r6tTGfwqqtg==
X-Received: by 2002:a05:693c:8956:20b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38570846826mr34852356eec.32.1796143841883;
        Tue, 01 Dec 2026 08:50:41 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm100352936eec.20.2026.12.01.08.50.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 08:50:41 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mike Isely <isely@pobox.com>,
	linux-media@vger.kernel.org
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] media: pvrusb2: Save the class device after registration
Date: Wed,  2 Dec 2026 00:50:35 +0800
Message-ID: <20261201192850.b56218ce3236.pvrusb2@gmail.com>
X-Mailer: git-send-email 2.50.1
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

class_dev_create() saves the new device in sfp->class_dev before
calling device_register(). On registration failure it drops the device
reference, but the saved pointer remains available to class_dev_destroy().

Assign sfp->class_dev after successful registration so that teardown
only acts on a registered device. Keep the existing puts on the error
path, including the one for the USB parent.

Fixes: 3117beec7e43 ("V4L/DVB (4316): Check __must_check warnings")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested on arm64 with GCC 14.2 and W=1 against v7.4-rc5.
No hardware or runtime test was performed for this revision.
Earlier parent-reference fix: 02421d7278e4 (already in mainline).

 drivers/media/usb/pvrusb2/pvrusb2-sysfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c b/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
index 678e069b4c92..76f6aef16161 100644
--- a/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
+++ b/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
@@ -627,7 +627,6 @@ static void class_dev_create(struct pvr2_sysfs *sfp)
 
 	class_dev->parent = get_device(&usb_dev->dev);
 
-	sfp->class_dev = class_dev;
 	dev_set_drvdata(class_dev, sfp);
 	ret = device_register(class_dev);
 	if (ret) {
@@ -638,6 +637,7 @@ static void class_dev_create(struct pvr2_sysfs *sfp)
 		return;
 	}
 
+	sfp->class_dev = class_dev;
 	sysfs_attr_init(&sfp->attr_v4l_minor_number.attr);
 	sfp->attr_v4l_minor_number.attr.name = "v4l_minor_number";
 	sfp->attr_v4l_minor_number.attr.mode = S_IRUGO;
