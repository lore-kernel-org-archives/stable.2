Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574716;
	b=Z/vmVnKsOmUOw1bFY/TwIuOD0rEViykd64xi3PpmMNDtkSzW8Wx5AskDSzFclnzH8MOj
	 SbMXFyEw45vepF6A7rGH/lnLCYc3uWUewugFMwG3eUn1Mfv6YPLn/mepQ+uOHqf/Wn0ZN
	 06Qq1swlr9OPjXMYZkZLi7iT9tPlSUVRnj+Tv1V1MshuJ5F5WTNDNzAO1GpPfGfJqRgLZ
	 PzyHs9/35ebsIA/wYtuDFat64tF1onxSjo27pRU1/VqBIKstCWhGDOhqQXSptBPVFvuzg
	 GzbCazFZEZ2EIuTiv9CLAQHpmDm89HGA7ZtH+oKpQOFmIgrwi1tqUGUavOqLfeXKx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574716;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=n8HXrrOifH4poLG0evnIHsRWP8+WgauNVxztKofAMdI=;
	b=kTv6gf7NbBYi3dqps+j4OTtyWQHoEUjzgZaVyB9sTvXyPpYATqK24c+C8uE8T1G2r3hu
	 VQMKJxSsHBzHCrUzIjFE3i2QRSABJwWCDXRhvRKh9AHb9aMC2wFGbyAVMpc0YwTg5aHBS
	 7CFcA9jhp6sqcmdrR6EDwc+wyJi8z/LbpOnWhjayXKdqfWFswgrOWbj8Xh7sRG8q6388/
	 jBaJH7A4BUjiJ8n7pBEPvBpTd06+P6jGhnAXOwstkWAMtQWtCjYQnP5MqHfmYyeyOaFDS
	 d0KZPfJ+/Xtl9JeLzC9dw38Jb1GWcLyiCLwB68TpAp2+DfzCgB91buYHSWtnWMuaqJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6E7C606A31F;
	Sun,  6 Dec 2026 16:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=n8HXrrOifH
	4poLG0evnIHsRWP8+WgauNVxztKofAMdI=; b=UV5A1wtFf0fJNqUZE8MGULQCja
	dOlJ5V9KxB21EgJCArt2+leVszaPTnKP+ssNFRmzEGsxykCnwYT1geZarWyEhsNM
	7/n8G4wcd99701uii0PjvBDuiv0hMt6JnHCkb0BGT9BYq541REJlX4yHBWe1zLS4
	1mLu89m4lxVcOTNuo=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkDGjMb3jRVrBHEAAA--.450S2;
	Mon, 07 Dec 2026 00:31:51 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Mary Strodl <mstrodl@csh.rit.edu>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] gpio: mpsse: return -ENODEV when the USB interface is gone
Date: Mon,  7 Dec 2026 00:31:50 +0800
Message-Id: <20261206163150.3310-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BrQMCkDGjMb3jRVrBHEAAA--.450S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGw1rWF4DWw4UAw1rtw48Xrb_yoW5ur1rpF
	WUC3yrKr4DJrWS9FsIyFWxZr1Syws3AFy7CFy2k3yFvr1akryrAFy0yryYyF4jkFWrAw1a
	kas8Kr47WF4rCrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUVK9aDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUTD2sVd14JfQAAs4

gpio_mpsse_disconnect() clears priv->intf and the interface drvdata,
but the GPIO callbacks keep dereferencing priv->intf.  A line request
issued while the device is being unplugged reaches
gpio_mpsse_set_bank() after priv->intf has been cleared, and
mpsse_bulk_xfer() calls usb_get_intfdata(NULL), which faults on
&intf->dev.driver_data.

Return -ENODEV when the interface or its drvdata is gone, and check
the same before mpsse_read() dereferences the private data.  This
covers both the direction input and direction output paths.

The checks on their own are not enough: a callback that has just read
a non-NULL priv->intf can still submit a transfer after disconnect()
returns.  Take io_mutex, which the callbacks already hold around all
bulk I/O, while clearing priv->intf and the interface drvdata, so an
in-flight transfer completes first and later callbacks observe the
cleared state.

Fixes: c46a74ff05c0 ("gpio: add support for FTDI's MPSSE as GPIO")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/gpio/gpio-mpsse.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

v2:
 - Take io_mutex around clearing priv->intf and the interface drvdata,
   so a transfer that already passed the NULL check cannot outlive
   disconnect().

diff --git a/drivers/gpio/gpio-mpsse.c b/drivers/gpio/gpio-mpsse.c
index 61c5ca96314b..8a74dc5de7eb 100644
--- a/drivers/gpio/gpio-mpsse.c
+++ b/drivers/gpio/gpio-mpsse.c
@@ -105,11 +105,20 @@ static DEFINE_IDA(gpio_mpsse_ida);
 
 static int mpsse_bulk_xfer(struct usb_interface *intf, struct bulk_desc *desc)
 {
-	struct mpsse_priv *priv = usb_get_intfdata(intf);
-	struct usb_device *udev = priv->udev;
+	struct mpsse_priv *priv;
+	struct usb_device *udev;
 	unsigned int pipe;
 	int ret;
 
+	if (!intf)
+		return -ENODEV;
+
+	priv = usb_get_intfdata(intf);
+	if (!priv)
+		return -ENODEV;
+
+	udev = priv->udev;
+
 	if (desc->tx)
 		pipe = usb_sndbulkpipe(udev, priv->bulk_out->bEndpointAddress);
 	else
@@ -144,7 +153,14 @@ static int mpsse_read(struct usb_interface *intf, u8 *buf, size_t len)
 {
 	int ret;
 	struct bulk_desc desc;
-	struct mpsse_priv *priv = usb_get_intfdata(intf);
+	struct mpsse_priv *priv;
+
+	if (!intf)
+		return -ENODEV;
+
+	priv = usb_get_intfdata(intf);
+	if (!priv)
+		return -ENODEV;
 
 	desc.len_actual = 0;
 	desc.tx = false;
@@ -731,8 +747,15 @@ static void gpio_mpsse_disconnect(struct usb_interface *intf)
 	scoped_guard(mutex, &priv->irq_race)
 		gpio_mpsse_stop_all_except(priv, NULL);
 
-	priv->intf = NULL;
-	usb_set_intfdata(intf, NULL);
+	/*
+	 * The GPIO callbacks hold io_mutex around all bulk I/O, so taking
+	 * it here waits for a transfer that already passed the NULL check
+	 * and keeps new ones from submitting once the device is going away.
+	 */
+	scoped_guard(mutex, &priv->io_mutex) {
+		priv->intf = NULL;
+		usb_set_intfdata(intf, NULL);
+	}
 }
 
 static struct usb_driver gpio_mpsse_driver = {
-- 
2.34.1

