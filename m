Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525272;
	b=tam0lyIrNugx6FE7jEZOO0FymhrIqN155gPWK1Glq2Td2mq1tMKCf2FsUzVCV8w9iWqi
	 bcRiZU3MWwlJWzhl1KNt70nvv5Ll+rnFOl72Gi+M872YlywhrjIhiGfsDZUSMg8PBsAQW
	 d8ycryNTvhkyYejeTJUS+uP4CDALInzpLGMs+KQoxO9fUo6kVCTNs3sjldtLi/XB5oMCK
	 Nf5rntanRcR1a7U9+ii94KikNEPyb7yfzB+FuWTA3QIJY6JPgK+xHHY+D4aJs25yebOuj
	 o6BlVGR2kG3sEHbxFSCGIDoElqaghj4qIbqkaPw+RNnmWU5M0ekLzrRjCLu7xUjHdog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JD2qFKZJmVjq8nkwL2f/bccPwsBewTpjuLJU6HoXXDg=;
	b=G9FMKJHLadvEOa3T7fPAL7o8uLlpOtcBtfWqOu6NLsu5WYuQmhJnqQGeYJwGA8o7fNA1
	 jzsKV4oZYd+SO332pIUiYMwtm6fEYCqyWGKmc/kilNxIVtTirS9SjzzR3Znc6QD78VdOY
	 M1jxRL2IVLJRRflRJnNJc5TchEqCjko7aZ9qi5YhBr4FjFETZY7r683Wm4G8Ehn0FYyMx
	 b3+GY7Pmiwn3aAmTGiHV53DpkxdmCym07xRiAebf+g+tJ+baPEzKDjeRXYZCe4pOLFgmb
	 tXDcCP7hdvXAV/objo09xYhjkBRh6CPIe4TLwjnESZQsHYlcbSZmIpqBkqfe6/lVMoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PitXFdy/";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6D7606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6D7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PitXFdy/
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so682202b3a.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797525271; x=1798130071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JD2qFKZJmVjq8nkwL2f/bccPwsBewTpjuLJU6HoXXDg=;
        b=PitXFdy/q0Rds6XjCgb2HWjsoQkWVVdwELZUOANhJZyAH25R96PH4F0L4Ohcx+m2FH
         qUWz1okKhNhugUxhiUZq2fEt26ygsTLvVO242i4jHsEAxKjGaxbRLCf1+Rw6K+JlvDnB
         fTULpH78eL9Sc9PBK5j1J1RFtYRXKaUALgCL+ao49xqWyuOh7pnnTbJxMRBkYZUFBU77
         6nyxSdI6ZY2yc69DYRlbzcv2oW6kQoc2yA8F/QSkzxQitdt8Kp56pEoHCpiAnh8PoYkp
         VysyqYaYTC+cj7uru6TFUqlbxBo8GXRgXskk7sWGDlYk6l7ZbRSMFeIgs6jtVFHMOSkf
         j4Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525271; x=1798130071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JD2qFKZJmVjq8nkwL2f/bccPwsBewTpjuLJU6HoXXDg=;
        b=bSF3Zb1Ep3kSclxc7F6ibrNqj/OvWQPjI68GIo55saobj4X6qWxbKTBLU3hIAk1JkA
         4uiS0rqANznCjBS6CvMgxQZ0XkqV8LLJH/Qz/Y7q0/0bJV2Ti+4Ka8VtgFg8bnqNG2m9
         zvd7+Prt49F+ZITq9vQUrCd9Ce9zWN6kaoyHV5lv3nWoSLEg2XcDLnrSz4im6F9VFajK
         ht62wiA+YMgo36656pDcI+Jbv44V5N+KCfwxyu1syGm9vGGAE5JTkIMk2oUNH54vUdgq
         CtQAfxqMDLEZOohRNPGqBEM49lmrf2Gk8gby4T7xB0yU0TBipfDxcOXOb7whn522jeJy
         fvyQ==
X-Forwarded-Encrypted: i=1; AL+hErGmPZLcTX4CJXmohjfRu74Akfr//RkgUKn5X5JPHOfCzAM5s8dYDIrJycsqWeaFqsuuVKfNOXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQHTPrGDHwB3mNAseQFbHIeyflZCqHipYAD/yp1vQMM+iNnl2c
	wL5Lxzsj2JdvFeJzJXdQtt6x2pZ5mUKgx4XFGGTpI4qZwbjusmfmyg6t
X-Gm-Gg: AZFdTZf93OQj3YvVq8U7frmE4OvsS0GGCUavhQjeFynf5FMJLBftyyZENLwl1W32OkX
	RdplJ5MZY581yQJDnOtIVODbCBL9xdwsyMa6G9IvRUmJgq4+wzviA1R2/PoqNTSSxV3HN9l0RfE
	WvsGR5/ZcFIV54hOeEEeEZ51AX1v7TqPdF8zfiFUHJ7Fudf1JFS/1TS8hucN14qqJp8Wy1iNCF2
	ZjxMFc2goYdNEjBDpklZcR9T86iAN1dWGMiyACsgh8faL9Qn+QGWdx2L0mVNzIZ3UgHq0tuI3af
	yShFxfuiOafV5PsVa+qTIu3L83xMIWH3g4c04qquksDA3MyUTwZBPg9fCTrSroB3IP+uj/xW908
	ojAk7kzJUzoOG2Hu5JPAmuNqnGm9/3UEuJq1YW6DFaeNgK9WeYAzDktrA8N0Yd7okWkjHRkb64l
	a0+Ed24OzEo4JdcYdVRpX7AiiCCPcKhmuT6Y3Qn+kSSYM9WazDRU/6UfMjAerjs+M3XfNEORovg
	wk8Thc3jNolY6/DFYPDgm5mfViMvIpWenL9kBS8TmiIiNruHxnrQHgGB8Yy8lLYs6uNhGLgLfJ/
	emzEAuR+4ij6K8+fKAzz5lGYwNMyHpizW678oQ0uyJPsEaEkFqxkUki2V9ZkQg==
X-Received: by 2002:a05:6a00:400c:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f211327a0fmr2083698b3a.11.1797525271305;
        Thu, 17 Dec 2026 08:34:31 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm8853402b3a.35.2026.12.17.08.34.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:34:30 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2] usb: misc: cytherm: zero the buffers for device replies
Date: Thu, 17 Dec 2026 16:34:03 +0000
Message-ID: <20261217163403.320844-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The temp, button, port0 and port1 sysfs attributes read a byte from the
device with a vendor control request into an 8-byte kmalloc() buffer and
print buffer[1], even if the request failed or the device sent a reply
shorter than two bytes. The value printed to user space is then
uninitialized heap memory.

Allocate the buffers with kzalloc() instead.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64) with dummy_hcd and a raw-gadget device
    emulating 04b4:0002. With zero-length replies, temp/button/port0/port1
    print heap garbage before this patch and 0 with it. With 2-byte and
    8-byte replies, the values read are the same before and after.
    
    v2: only zero the buffers instead of checking the reply length (Greg).
    v1: https://lore.kernel.org/r/20261213105451.241517-1-vineet789thakran@gmail.com

 drivers/usb/misc/cytherm.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/misc/cytherm.c b/drivers/usb/misc/cytherm.c
index b183df9826bc6..a6137898608e0 100644
--- a/drivers/usb/misc/cytherm.c
+++ b/drivers/usb/misc/cytherm.c
@@ -124,7 +124,7 @@ static ssize_t temp_show(struct device *dev, struct device_attribute *attr, char
 
 	int temp, sign;
    
-	buffer = kmalloc(8, GFP_KERNEL);
+	buffer = kzalloc(8, GFP_KERNEL);
 	if (!buffer)
 		return 0;
 
@@ -159,7 +159,7 @@ static ssize_t button_show(struct device *dev, struct device_attribute *attr, ch
 	int retval;
 	unsigned char *buffer;
 
-	buffer = kmalloc(8, GFP_KERNEL);
+	buffer = kzalloc(8, GFP_KERNEL);
 	if (!buffer)
 		return 0;
 
@@ -188,7 +188,7 @@ static ssize_t port0_show(struct device *dev, struct device_attribute *attr, cha
 	int retval;
 	unsigned char *buffer;
 
-	buffer = kmalloc(8, GFP_KERNEL);
+	buffer = kzalloc(8, GFP_KERNEL);
 	if (!buffer)
 		return 0;
 
@@ -243,7 +243,7 @@ static ssize_t port1_show(struct device *dev, struct device_attribute *attr, cha
 	int retval;
 	unsigned char *buffer;
 
-	buffer = kmalloc(8, GFP_KERNEL);
+	buffer = kzalloc(8, GFP_KERNEL);
 	if (!buffer)
 		return 0;
 

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

