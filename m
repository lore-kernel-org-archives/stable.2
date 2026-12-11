Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014229;
	b=2jkDozKak+a99A32XsojvmerCFRDKx0ds4ys8jzJADzzz5zFVt+vs15a5TeDJwRRqRna
	 RGzo0aDZt14eNNx4jYhl+tJZ7TL/YSdyMzq/jsPouNcZfPt1aBfUzdZ1XRrueklUqHhUQ
	 zxWTRP7jwF/HkzE6Ebo3Ibe/FtOdwwITYoQwHRx0jbqNV/5nbT+TwZyEIi9xbcHi+7nsg
	 ccPBOJRkuNf863WnTJJMuy7swwcZAG2NQrE20iVmlrCrmdqrgqbnZgktGWT5Vqzol1A76
	 0n43yjKtzQ7YInWgCFhzbXRktASq4T+4VwQqF3UjJ/uDQGzfB1kn0pF7X1pUFvfiQCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F/CcHd9vOp+kq60H3/0B0Aan5XkbchXfDufxwPuUJSs=;
	b=hBN8AtHm8OWRsnzP2+f9ln9vQxt2iXvsnDVc2NL0l24aVqEKg2d4DjmG2oRxu2eH05q1
	 2tlSH7z0X4/vIsYSfb4/D74FV+rG7ymAlDcIMCvJKOmguCS2WJLm6bSExVCEydRFE4Fr5
	 UDZz99edZO9WLg7l0THM57+GyvtTIi+bpa3+/Mr8W4PNOtRgrGipt8yu48iqvbIjSrasI
	 lAzYVx/y9TQugvC+0p0tH3C/bVewy5amemjZfaw/iHLgvPnnLhKuGboFy1sqM/TXV7gqp
	 1gsx7lJ37GVZjY75wZjVdZ5f8+DGPyAsMvBGqudPGRPC/yj5HPWyLzFlPU+3oBz7tYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMHqtuL+;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89831606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89831606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMHqtuL+
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f05bc71e01so7567905ad.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014229; x=1797619029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/CcHd9vOp+kq60H3/0B0Aan5XkbchXfDufxwPuUJSs=;
        b=dMHqtuL+nt0MWwZelkm6W5fQiJ7SqpleFIj9x+511QkQggftbxMQld4Sp0G4nPWtZV
         USP7VBzlTT00cOkSnSVmPWiFMaKJuNN7SIzcHzbp5GpSXh9UGCZ+SIj4ufgPpUXCaGgx
         6zO4Rvw97fxo2rTmdW4HHuDEH8TUKhWgMqr3a1ZKAfCVNZewsc/jbxu/FROfOSREcOGR
         ORt18VaEx8kgSsV+2Y1VjF+JsdZdxwbyjyJtSUPr2C0yaEQ+4UE24Gmb8pnJzPccx9iD
         dESPqoYHhasoFmXJpDCLSUqX6k6W2/7VtgEwicL0Ty0/qiKu9H2CWBNpALL6f4g4ect8
         PTpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014229; x=1797619029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/CcHd9vOp+kq60H3/0B0Aan5XkbchXfDufxwPuUJSs=;
        b=LUYw4OMCynGdGCvjhinpj+Vnz20fIb6I8MsE2KEg7UTWx3AZttZViZd7dRB6HkcNGp
         dHUekzdpXG1klz5JM28Dfftxp+uA/s7JFHDn9vrXZiqEAtjST+ghMO8qXqHCfxN3RUiQ
         jbWbGDNRUlNFQXfKc88yCAqFfR38NfZFQyQq4ow3nVqd6FugB9PuBYPcJal0ftL1Wtpx
         v4FfmZ6bX6MAO/Ixd4Y7Unn/OJ5D1fo7ahVgUqZr6sqeVTvPxpArC6OcmF1OcVHeza88
         mUrrff/yo7eJFiHE/SeloAoZPW+SxM6QzTmga8AnvVuwzgxEUUxB0iQlbQ+pATq+wtED
         6CWA==
X-Forwarded-Encrypted: i=1; AL+hErGsqzPTHyaqgkoXAcXTMHrr1CzOsqQGD46bKjHldjvfcsdjAV4gRSsXRz+JqivJkKqwfe6lELw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXskgv429lGD8TJ57k6IdJnGj+1HIA3hX+jF5AVUKQWKR3VEnY
	+xf0C2t+b9mXPMFjZkLzMBEDwFx7ZwViOiw8H0jYISZ1z4Dqq1+uhR+R
X-Gm-Gg: AZFdTZeybbwlXecxX9hdGh7r+R+TB1vqCktA2kXzDASbrLF4fI+BRsfsfX+5quyiEdm
	W4IiQitI0T9x6gSKRcBINL5akau0S5NShdRYksoSIt8lvT0Osf5t70WsrxihMn1VbJx7U3HsEoZ
	SvDn4NJUG9OeqE4y4ZTxzKr1zG3PIQxFe8HGHyUcCksJtV7eqVnewgo2LxRCu3yBzbcDOxj0br8
	SW15o3OY9vN0T+unzbrQe8hYr3OGKDKjuDZCygY6msaJwmeNHVZchwyrDnUv2VzVBeVYt2pZ9Us
	cIfGcCai0o58AeSwAhqNV20bTP8ANu/Xsd0a6Af6CksNUED+daYDCiZ6Kwe6ou6Zs1LwWmJZjKz
	8RG0DRFLcKiEuPLkBnvuHjaNZQXw6Sp4lOjIKEeXPPfPPOmSuhyfuSS4ihOdsZvqjIeaT83WG/d
	/rjJc8tGjSH6PHc4uY/wNetDHGH/3LzrCAzKongIjD8P5rBRC1IM7Mra87qg3r0COML5OJ36EeR
	275shUDq4AuKeSZM5iaU9PF+xWtZlHfH/3Fv9gO6BlwBIrlWzBsVK1KTW/Kuukbx3xY2fvGupIw
	yHC+hVsd+FA5ScuHunmjsVkzdXS9BtzN8T9RH3IuN74/Zxc=
X-Received: by 2002:a17:903:190:b0:2f0:30ad:b9e4 with SMTP id d9443c01a7336-2f47bb09c77mr41603735ad.53.1797014228705;
        Fri, 11 Dec 2026 10:37:08 -0800 (PST)
Received: from penguine-hp-laptop15 ([157.15.88.34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm23910895ad.49.2026.12.11.10.37.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:08 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Swapnil Shinde <shindeswapnil028@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bluetooth-next v5] Bluetooth: btusb: Fix RTL8723DE warm reboot
Date: Sat, 12 Dec 2026 00:06:46 +0530
Message-ID: <20261211183646.15826-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211091324.10309-1-shindeswapnil028@gmail.com>
References: <20261211091324.10309-1-shindeswapnil028@gmail.com>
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

On Realtek RTL8723DE combo adapters (0bda:b009 / 10ec:d723), enabling
USB runtime autosuspend puts the USB Bluetooth interface into L2/D2
suspend while the PCIe Wi-Fi MAC remains active, wedging the shared
power rail across a warm reboot when Bluetooth is toggled off mid-session.
Additionally, btusb_driver omits a .shutdown callback, leaving Realtek
firmware active across kernel_restart().

Disable USB autosuspend per-device for 0x0bda:0xb009 during probe (and
skip the generic enable_autosuspend call at the end of probe), set
HCI_QUIRK_NON_PERSISTENT_SETUP so turning Bluetooth off and back on
mid-session reloads firmware cleanly, and add a .shutdown callback for
0x0bda:0xb009 to clear remote wakeup, reset the controller, and stop
USB URBs cleanly on reboot.

Cc: stable@vger.kernel.org
Signed-off-by: Swapnil Shinde <shindeswapnil028@gmail.com>
---
Changes in v5:
- Rebase onto current bluetooth-next master.

Changes in v4:
- Scope btusb_shutdown() to 0x0bda:0xb009 so Intel, MediaTek, QCA, and
  Broadcom controllers are unaffected; leave untested 2ff8:b011 unchanged.
- Skip usb_enable_autosuspend() at the end of btusb_probe() for
  0x0bda:0xb009 so probe does not undo usb_disable_autosuspend().
- Drop usb_enable_autosuspend() from btusb_disconnect() so unbinding
  does not switch the device into runtime "auto" mode.
- Drop udev->do_remote_wakeup = 0 from btusb_shutdown() to avoid
  unlocked bitfield writes and USB-core wakeup bookkeeping drift.
- Keep calling hdev->shutdown() via BTUSB_NEEDS_SHUTDOWN_RESET even after
  userspace closes hci0: gating on HCI_UP or omitting the late reset
  reproduced the -71 / -EBUSY warm-reboot failure on 0x0bda:0xb009.
- Verified system suspend/resume (S3/s2idle) alongside cold boots and
  consecutive warm reboots on 7.3.6.
- Add Cc: stable@vger.kernel.org.

Changes in v3:
- Shorten commit title to satisfy the 80-character gitlint limit.

Changes in v2:
- Use per-device usb_disable_autosuspend() in btusb_probe() instead of
  mutating module-global enable_autosuspend.
- Set HCI_QUIRK_NON_PERSISTENT_SETUP for 0x0bda:0xb009 so firmware is
  reloaded cleanly across userspace Bluetooth off -> on toggles.
- Guard hdev->shutdown() with if (!err) after usb_autopm_get_interface()
  in btusb_shutdown().
- Confirmed across cold boots, consecutive warm reboots, and runtime
  radio toggles on RTL8723DE with stock rtw88 (no rtw88 changes needed).

Full dmesg logs and reboot state test matrix:
https://github.com

diff --git i/drivers/bluetooth/btusb_main.c w/drivers/bluetooth/btusb_main.c
index c18844e..8275e59 100644
--- i/drivers/bluetooth/btusb_main.c
+++ w/drivers/bluetooth/btusb_main.c
@@ -1018,6 +1018,7 @@ struct btqca_data {
 #define BTUSB_HW_SSR_ACTIVE	17
 #define BTUSB_WAKEUP_BROKEN	18
 #define BTUSB_RESET		19
+#define BTUSB_NEEDS_SHUTDOWN_RESET	20
 
 #define BTUSB_PROTO_LEGACY	0x00
 #define BTUSB_PROTO_H4		0x01
@@ -2157,6 +2158,7 @@ static int btusb_open(struct hci_dev *hdev)
 	}
 
 	data->intf->needs_remote_wakeup = 1;
+	set_bit(BTUSB_NEEDS_SHUTDOWN_RESET, &data->flags);
 
 	if (data->proto == BTUSB_PROTO_LEGACY) {
 		if (test_and_set_bit(BTUSB_INTR_RUNNING, &data->flags))
@@ -4740,8 +4742,14 @@ static int btusb_probe(struct usb_interface *intf,
 		hdev->reset = btusb_rtl_reset;
 		hdev->hw_error = btusb_rtl_hw_error;
 
-		/* Realtek devices need to set remote wakeup on auto-suspend */
-		set_bit(BTUSB_WAKEUP_AUTOSUSPEND, &data->flags);
+		if (le16_to_cpu(data->udev->descriptor.idVendor) == 0x0bda &&
+		    le16_to_cpu(data->udev->descriptor.idProduct) == 0xb009) {
+			usb_disable_autosuspend(data->udev);
+			hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
+		} else {
+			/* Realtek devices need to set remote wakeup on auto-suspend */
+			set_bit(BTUSB_WAKEUP_AUTOSUSPEND, &data->flags);
+		}
 		set_bit(BTUSB_USE_ALT3_FOR_WBS, &data->flags);
 	}
 
@@ -4829,7 +4837,9 @@ static int btusb_probe(struct usb_interface *intf,
 			data->diag = NULL;
 	}
 
-	if (enable_autosuspend)
+	if (enable_autosuspend &&
+	    !(le16_to_cpu(data->udev->descriptor.idVendor) == 0x0bda &&
+	      le16_to_cpu(data->udev->descriptor.idProduct) == 0xb009))
 		usb_enable_autosuspend(data->udev);
 
 	if (data->proto == BTUSB_PROTO_LEGACY)
@@ -5110,10 +5120,41 @@ static void btusb_coredump(struct device *dev)
 }
 #endif
 
+static void btusb_shutdown(struct usb_interface *intf)
+{
+	struct btusb_data *data = usb_get_intfdata(intf);
+	struct hci_dev *hdev;
+	int err = -1;
+
+	if (!data || intf != data->intf)
+		return;
+
+	if (le16_to_cpu(data->udev->descriptor.idVendor) != 0x0bda ||
+	    le16_to_cpu(data->udev->descriptor.idProduct) != 0xb009)
+		return;
+
+	hdev = data->hdev;
+	data->intf->needs_remote_wakeup = 0;
+
+	if (test_and_clear_bit(BTUSB_NEEDS_SHUTDOWN_RESET, &data->flags) &&
+	    hdev->shutdown) {
+		err = usb_autopm_get_interface(data->intf);
+		if (!err)
+			hdev->shutdown(hdev);
+	}
+
+	btusb_stop_traffic(data);
+	usb_kill_anchored_urbs(&data->tx_anchor);
+
+	if (!err)
+		usb_autopm_put_interface(data->intf);
+}
+
 static struct usb_driver btusb_driver = {
 	.name		= "btusb",
 	.probe		= btusb_probe,
 	.disconnect	= btusb_disconnect,
+	.shutdown	= btusb_shutdown,
 	.suspend	= pm_ptr(btusb_suspend),
 	.resume		= pm_ptr(btusb_resume),
 	.id_table	= btusb_table,
