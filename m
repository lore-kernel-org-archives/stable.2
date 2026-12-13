Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159313;
	b=yR84IyQyut0GPpMVmV0B5xCZigm/6Tf2/wItYn56WoM9pZtubhgPeZbf2JqRVrT0f9j7
	 A+hYs8cNmPdXJgYN6bLWrBY233k0mMLQXr1c22p2Uuo78z24WxdXvm7RR0kitw63pzI/c
	 VaAofQe+lE1gLzyVY7mb7mNleK0zMMxl5c9vjvda9CCBO0ahdgGyttO57A9Ktf1rhk3bb
	 aILeGbcpOYyiCanYbGhynXn57NWNJgI+/WYoEPid/dHELCVnb431uRzDK6bfuz7HGaaCH
	 oF7CzO+q8c7HSvPaYpRuOtKtZaB0HevJbvdmlQh0dNQjEhDBYH0kKitnjgDtmkAA4BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1QBT6IL/yaP4ZPA9asZEBhHDTNC+QYbl132UGPF0KgE=;
	b=pet9lGtbd8IGz0NlRF9f1tqxuQ9KwDRZbpKbM2jCIBtB16EoenLttZSqb6O+UlSf/Vqm
	 ihlIk7iUuLrFvqRF49D1sOGwfk2zAvYNXMx23EU6USy9hZDHEqFWXk9Vl4N4IjTekF0pJ
	 2/Q1XHikUhVBxuJ+sIaNncz2TwyjyebbN1byVxVumAXJa59TH/fK+I+DT4c/esr2VpEZN
	 hLeG6yhXil5Sv12ZU1SgBHBElBsi0z93ZF1mKLfzkULSd1+dVZCNZ9Dlu6TCJVsdZtkPb
	 lQli+bjU64Xuvvzf9OTFhHRgcdT3LAZHo4EsvrRlOFSRpctNUnCEroMrHFAvquhf5KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+bE+NDw;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FB5606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FB5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+bE+NDw
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so5741561c88.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159312; x=1797764112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1QBT6IL/yaP4ZPA9asZEBhHDTNC+QYbl132UGPF0KgE=;
        b=M+bE+NDwTCIjzIxnGxaM+FTJ291GJySOFODn+21AQDlV3oMn73zR2orD37J6EsefkR
         APFKGe8JOHGPQ4BaLppO+YNnXTL+QXeLoGf0v0FtU0IF9+ZdvFrZje+hx+623E4bRw8X
         3mfNzgiwyu37l7iZ+V+VsxbOAWm6we7+qakeq54ungkSJbrWKn5CYedEFDGlDXPLBFVE
         rB6TY//Q4kNoTqeTS23h/GGET6VCAjMiMUkc3H2iWP3b28DmJRkNL5b6j83Awz8YgSwM
         baU815Dh8BoDc9pqDJue2dBKcoEs1ixS8LSS+d2rRqiuCGau1ha81ccPVZlv3eEurO7A
         nORA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159312; x=1797764112;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1QBT6IL/yaP4ZPA9asZEBhHDTNC+QYbl132UGPF0KgE=;
        b=x74Pmlz5lwdnB+XO5zk6CNEsNUb89Z2Sr89IOypKdfl/GweMib8cWY7y2N57LmoBh5
         21u6tRJc7zsg3hoSAbGVFYX68Daa2R3b5556dZea7PKZg8n7uj4DNtxlol31FvCCAQuJ
         i2AAfc0BreFTnrOhHe911k6C45rmlmykZsksPj6vb1nkYIw/bIKeS3K1xkQbzDQbtO15
         IJM6NHPtLo7SB4Lagk53SHWa9X7sQ6VRdLZ+QjhBGLwJJGMEY2wjwxCHvtgbJ4RjQ9n7
         ZbzlMMI/j4Jmt++7NKD7v+WsVmmYLYfT8EWFm7pUOIKLNx+uyxF6/AmKAzNqpHy/h0vp
         SC9g==
X-Forwarded-Encrypted: i=1; AL+hErHY9MGtsf3XbgNBKJfT1BGnu4yOouBJKSdsmv6KyDJwKQ7lymnRA/EHJHC1dtR0ANCxakLge04=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JqVUdzI2cO2rYCZlaZDepc+40UhlAYnm3SBqjrnQyRqA9OhqW
	rGyOiKYbwxaR3FzHJH3S8GQJBsv3tuicQE1eHg3BTDLJc76/5KOcTfvz
X-Gm-Gg: AZFdTZdmwEtCPoexDMb6wObaj5ri2TL/rITf1PvMhzkrS3E3OO2woEXrTSHIdLqD9ZO
	DuPWB0b3mq0J8cguA3fDLLASzhFVdB6M5Do2Esa+XoDwVMVLkbtpCmffsm8ZTwgNrmVLVEfhjKA
	/CeXiY8w3Z13YIL2TxL3el8qmCJZ2y3THSt+VP5yHu3eNLXDU3tISsR2+VABFqmaQ58lvs6BTXd
	bWos/tSW060g6bzh/B/zJDWslk1EeBCK5lh68MNafXTF6pzhoTyepWIQR2mqIRV5t8qt0mzguMQ
	euod5QSNAyFbYOWgHwRP4ZnSXbfQBLNDpkUf2vvMYXkJIhOrIgFM2m0420c5iT7hSr++ao34VpF
	NiYh4VbGZu8GM3X6OPK8tMKTxqS+D0eqtsVBOeyvEN6aqFh8F4Y6tHG+XuuxUuEgl1BKKhLH6T+
	NIeU4S7ND4uSi10OmeIA77/oISCsL+XKfIPClBMVcGM3Qn3ZgTNmh6EnDd/NZQ6QsP7GG881+Oh
	z/Z8rmHI9PmUZQF67SozjGIJP0gLh+bYypc78mHtOXZniyaZ6ZH9ucmY64PeEOnYrUAcDoF3xma
	NZrFFOdH8SRtchgRoNF4Fd4w3gBM+d53Wpr2KQ1IL6haXecbERPNi+xWySsSXA==
X-Received: by 2002:a05:7022:b198:10b0:1a9:f97a:34d with SMTP id a92af1059eb24-1b62518cf7dmr2627671c88.13.1797159312345;
        Sun, 13 Dec 2026 02:55:12 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm13183236c88.7.2026.12.13.02.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:55:11 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: misc: cytherm: check the length of replies before using them
Date: Sun, 13 Dec 2026 10:54:51 +0000
Message-ID: <20261213105451.241517-1-vineet789thakran@gmail.com>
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
print buffer[1]. The result of the request is only checked with
"if (retval)", which is also true on success, and only to emit a debug
message, so buffer[1] is used even if the request failed or the device
sent a reply shorter than two bytes. The value printed to user space is
then uninitialized heap memory.

Add a helper that does the request and returns buffer[1] only if the
reply contains it, and an error otherwise, and use it in the four show
functions so that they return the error. This also makes them return
-ENOMEM instead of an empty attribute when the buffer cannot be
allocated.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64) with dummy_hcd and a raw-gadget device
    emulating 04b4:0002. With zero-length replies, temp/button/port0/port1
    print heap garbage before this patch and return -EIO with it. With
    8-byte replies, the values read are the same before and after.

 drivers/usb/misc/cytherm.c | 101 +++++++++++++++----------------------
 1 file changed, 41 insertions(+), 60 deletions(-)

diff --git a/drivers/usb/misc/cytherm.c b/drivers/usb/misc/cytherm.c
index b183df9826bc..9b093519a637 100644
--- a/drivers/usb/misc/cytherm.c
+++ b/drivers/usb/misc/cytherm.c
@@ -59,6 +59,31 @@ static int vendor_command(struct usb_device *dev, unsigned char request,
 			       USB_CTRL_GET_TIMEOUT);
 }
 
+/*
+ * Read one byte from the device. The device returns it in the second byte of
+ * the reply, so a reply shorter than two bytes does not contain it.
+ */
+static int cytherm_read_byte(struct usb_cytherm *cytherm, unsigned char request,
+			     unsigned char value)
+{
+	unsigned char *buffer;
+	int retval;
+
+	buffer = kmalloc(8, GFP_KERNEL);
+	if (!buffer)
+		return -ENOMEM;
+
+	retval = vendor_command(cytherm->udev, request, value, 0, buffer, 8);
+	if (retval >= 2)
+		retval = buffer[1];
+	else if (retval >= 0)
+		retval = -EIO;
+
+	kfree(buffer);
+
+	return retval;
+}
+
 
 
 #define BRIGHTNESS 0x2c     /* RAM location for brightness value */
@@ -115,33 +140,20 @@ static DEVICE_ATTR_RW(brightness);
 
 static ssize_t temp_show(struct device *dev, struct device_attribute *attr, char *buf)
 {
-
 	struct usb_interface *intf = to_usb_interface(dev);
 	struct usb_cytherm *cytherm = usb_get_intfdata(intf);
-
-	int retval;
-	unsigned char *buffer;
-
 	int temp, sign;
-   
-	buffer = kmalloc(8, GFP_KERNEL);
-	if (!buffer)
-		return 0;
 
 	/* read temperature */
-	retval = vendor_command(cytherm->udev, READ_RAM, TEMP, 0, buffer, 8);
-	if (retval)
-		dev_dbg(&cytherm->udev->dev, "retval = %d\n", retval);
-	temp = buffer[1];
-   
+	temp = cytherm_read_byte(cytherm, READ_RAM, TEMP);
+	if (temp < 0)
+		return temp;
+
 	/* read sign */
-	retval = vendor_command(cytherm->udev, READ_RAM, SIGN, 0, buffer, 8);
-	if (retval)
-		dev_dbg(&cytherm->udev->dev, "retval = %d\n", retval);
-	sign = buffer[1];
+	sign = cytherm_read_byte(cytherm, READ_RAM, SIGN);
+	if (sign < 0)
+		return sign;
 
-	kfree(buffer);
-   
 	return sprintf(buf, "%c%i.%i", sign ? '-' : '+', temp >> 1,
 		       5*(temp - ((temp >> 1) << 1)));
 }
@@ -152,25 +164,14 @@ static DEVICE_ATTR_RO(temp);
 
 static ssize_t button_show(struct device *dev, struct device_attribute *attr, char *buf)
 {
-
 	struct usb_interface *intf = to_usb_interface(dev);
 	struct usb_cytherm *cytherm = usb_get_intfdata(intf);
-
 	int retval;
-	unsigned char *buffer;
-
-	buffer = kmalloc(8, GFP_KERNEL);
-	if (!buffer)
-		return 0;
 
 	/* check button */
-	retval = vendor_command(cytherm->udev, READ_RAM, BUTTON, 0, buffer, 8);
-	if (retval)
-		dev_dbg(&cytherm->udev->dev, "retval = %d\n", retval);
-   
-	retval = buffer[1];
-
-	kfree(buffer);
+	retval = cytherm_read_byte(cytherm, READ_RAM, BUTTON);
+	if (retval < 0)
+		return retval;
 
 	if (retval)
 		return sprintf(buf, "1");
@@ -184,21 +185,11 @@ static ssize_t port0_show(struct device *dev, struct device_attribute *attr, cha
 {
 	struct usb_interface *intf = to_usb_interface(dev);
 	struct usb_cytherm *cytherm = usb_get_intfdata(intf);
-
 	int retval;
-	unsigned char *buffer;
-
-	buffer = kmalloc(8, GFP_KERNEL);
-	if (!buffer)
-		return 0;
 
-	retval = vendor_command(cytherm->udev, READ_PORT, 0, 0, buffer, 8);
-	if (retval)
-		dev_dbg(&cytherm->udev->dev, "retval = %d\n", retval);
-
-	retval = buffer[1];
-
-	kfree(buffer);
+	retval = cytherm_read_byte(cytherm, READ_PORT, 0);
+	if (retval < 0)
+		return retval;
 
 	return sprintf(buf, "%d", retval);
 }
@@ -239,21 +230,11 @@ static ssize_t port1_show(struct device *dev, struct device_attribute *attr, cha
 {
 	struct usb_interface *intf = to_usb_interface(dev);
 	struct usb_cytherm *cytherm = usb_get_intfdata(intf);
-
 	int retval;
-	unsigned char *buffer;
-
-	buffer = kmalloc(8, GFP_KERNEL);
-	if (!buffer)
-		return 0;
-
-	retval = vendor_command(cytherm->udev, READ_PORT, 1, 0, buffer, 8);
-	if (retval)
-		dev_dbg(&cytherm->udev->dev, "retval = %d\n", retval);
-   
-	retval = buffer[1];
 
-	kfree(buffer);
+	retval = cytherm_read_byte(cytherm, READ_PORT, 1);
+	if (retval < 0)
+		return retval;
 
 	return sprintf(buf, "%d", retval);
 }

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

