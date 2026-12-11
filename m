Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980428;
	b=F4AkI6gk6HGPf+0KbJszcF3F6HO7L7wqtmtdnX195hszkK/RI0yo8LUMM9YPYCJp3ED5
	 ELUWl1slKlZCQ1pn3dZ5w9JXqgmXzAqrBorSkfdNoy74oRU+2Yfm8kqGSPerq+6BsRM8y
	 fg05mg54JQKvSEWhNgv1prfEkhR5lk3s6C/h9+unsngh8CDwD8Rw4VvhZcBbXLd4YfpP0
	 Zru6+2bwIJNA1gTe61sSE5G+l8t/2aAyhnCUNRrg25mk738W2ALE6TniLXi73raLq2r1E
	 JbSq07JMbhhoAMpyaeM5xaYLiAYd8GIy9VEOaCOcOg6ladNCJX06DMO/9OvJ33YkAjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pn00ImoWrCe2Z/Wb8b6xdsothAoFjwRDJ1AsClwxLvs=;
	b=13tyVhaPeqxsNZzfcr/DcXdoVw96ChwxNJ1vU6ZGHIBA5mTRu89wn9bbuIi4uvhdL1YU
	 D8wy/KmK9iovduGl2HJu979ZDksicojPw/13y8UQTqr9et0c46uVZsRam+xNNT2oVc4r+
	 JhjCy0UlxXQ/2XDfhrGns0gpmEVvkwavYkpwBwK56HODkLDJl7NGvVKLA2LV/Gc7CCq3O
	 pSG/8jg1geyD/qFqRJPXiUnfF+thf/Zin3vnBZ1jN9TmKOLUsgv4OTuMJ5B8g/q4mbFKR
	 iwmk4vAso3u3+fu/de6oZ37QxL/P2fODa1sf/Y2DiaDHC91srOTlW2BvipgWdOHjDag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFaET65S;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654EC606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654EC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFaET65S
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so1272708eec.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980427; x=1797585227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pn00ImoWrCe2Z/Wb8b6xdsothAoFjwRDJ1AsClwxLvs=;
        b=nFaET65SmXGWgNBCH9JOrXuRO+guUWxEILjMoeGqLGW+raj+CK09GHpEL6efS5KQC0
         3RkpZLIk9tffNdmrLGUrhhCOPN4aqxCJ5IuTrzk3qzp8Qd1caS5blUACQl3sjNoMiFZX
         tuvR1Sl5BqgH5cCPkgVuMB+T59kub1Wg9QOdbQx1YtksN0mTChul1TPDIu3Ydh+nF5wf
         6UCsSU8xN64MP+dsvYfMHoQjVG3KwVRDGQjBXv7IO1Hv6FBuCzoyqWzyTIbYmTEMQYNp
         RGsFnZsfGUAe87Fd/zyjmJxnyvtwltbZr1Uz1fOCwqNmNXvpC1weaRPBxdXyRnPBDiYj
         mgFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980427; x=1797585227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pn00ImoWrCe2Z/Wb8b6xdsothAoFjwRDJ1AsClwxLvs=;
        b=IU+1RI+BKTYR2NHxa8XGxE4+ntyWqplTYDsZGgQ+KffUPVm+p0owQUAfO2S1u8vPlg
         QtpDKWFHSAzLr4CuWKgAJf7siSoUBMbhSWyYitUj5edumoHTy2R4E1jGgfx21Cgaqqv3
         lf62Jb9WR/sBfvbjQMoEFk5DhyBxfk+7pAjZP0fo7UatvUshxCP6GAlbAFBgcblkwwec
         rTq08Cxeppe+sZCJ+RLyMhwZw7f2mPSqwaJTCt+AUlU6QLLz+yZ3MgyTivZ5uWQo8cRK
         oe3QWPv3OgXqOEdY7Ab7rvgSmg4O39/CxsozcLpqTeyrZi70xiYCTAzOX/fMPH5OdLBn
         fo6Q==
X-Forwarded-Encrypted: i=1; AL+hErGHUr/xbrdCfOvFv61zduKmuq0c6kkM2jDN4RAHM7ldBxa7baMiFn7vOoVJWiB9R5D2LFxzUZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Wq+Zej0oduOfrcIaU8XZ6uVhxsfgx5dWrgcCFZzZ4wDLFuTOq
	4m/Ln6VjlQPAB4Z9XEziTOY+56HpOstiVl6HcCjaZUdlhXNXruc0WpSV
X-Gm-Gg: AZFdTZdD/0TUDh4Vopw2nIIoaBPptztIYqPPHyznIJeZn/UfuQFLv66rNsp8w7HaLYB
	ipp9yN/e4nvakmPA29/6WvIbAtJdJB6a/4sT86i22urKeweOGIAKDNLjAjgirdKutU/k1cMrty4
	H5fuyJcdBQKAp0oaLqq3f8fdqX9vFeycisM37wIt3ClT7NomOKgg82LSZgneCjyk0kkXtvqiCll
	GjQK6PvSSj1JR/e11ymeW82Sw0iF+Wp8dU5HMyHldB8LONcyjDSLZ1kL2veOePQVSTVHWhu1u+Z
	KEiO3VG8BR/P6sF7WpPE2yAJe5gnqll+Me3ikMjftudmdzvSB79xfxXTeVNXkzj32ae0snFmhyw
	U1CYLEHq47DcHpuIevnZ5Sto/wKyZbrJ5dBf0knSVaQZF1Zzggi8vqrWdoD/4pGRbOTxJht6gle
	u2XlyB6KVnhKIsJuEKYXUlouuwA7eM9/P+AsNC7cGiPa+IUi8Rd+5frhUDE0z1exSte0ofwjn8m
	RMJG2K77fG82F8shzHziCnShSIccsBXxDLYXSgc7dnPLVh2MBx1wdjMVPvFePFxkNkt8YI9GWFP
	RdrBgLOe10tBf0ZMM9lNJGQFoMJnTn9neTLhvxDvUZJPa7NjlCDZHnziyqeJIN2P5Ufd
X-Received: by 2002:a05:7300:510:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-389e35db517mr2241003eec.17.1796980427280;
        Fri, 11 Dec 2026 01:13:47 -0800 (PST)
Received: from penguine-hp-laptop15 ([157.15.88.34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm6311264eec.2.2026.12.11.01.13.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:13:46 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Swapnil Shinde <shindeswapnil028@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bluetooth-next v4] Bluetooth: btusb: Fix RTL8723DE warm reboot
Date: Fri, 11 Dec 2026 14:43:24 +0530
Message-ID: <20261211091324.10309-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203053310.7542-1-shindeswapnil028@gmail.com>
References: <20261203053310.7542-1-shindeswapnil028@gmail.com>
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
https://github.com/sudo-WearTherinG/linux-rtl8723de-driver-patch

diff --git i/drivers/bluetooth/btusb_main.c w/drivers/bluetooth/btusb_main.c
index 67b7271..4d4d668 100644
--- i/drivers/bluetooth/btusb_main.c
+++ w/drivers/bluetooth/btusb_main.c
@@ -997,6 +997,7 @@ struct btqca_data {
 #define BTUSB_HW_SSR_ACTIVE	17
 #define BTUSB_WAKEUP_BROKEN	18
 #define BTUSB_RESET		19
+#define BTUSB_NEEDS_SHUTDOWN_RESET	20
 
 struct btusb_data {
 	struct hci_dev       *hdev;
@@ -2057,6 +2058,7 @@ static int btusb_open(struct hci_dev *hdev)
 	}
 
 	data->intf->needs_remote_wakeup = 1;
+	set_bit(BTUSB_NEEDS_SHUTDOWN_RESET, &data->flags);
 
 	if (test_and_set_bit(BTUSB_INTR_RUNNING, &data->flags))
 		goto done;
@@ -4457,8 +4459,14 @@ static int btusb_probe(struct usb_interface *intf,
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
 
@@ -4546,7 +4554,9 @@ static int btusb_probe(struct usb_interface *intf,
 			data->diag = NULL;
 	}
 
-	if (enable_autosuspend)
+	if (enable_autosuspend &&
+	    !(le16_to_cpu(data->udev->descriptor.idVendor) == 0x0bda &&
+	      le16_to_cpu(data->udev->descriptor.idProduct) == 0xb009))
 		usb_enable_autosuspend(data->udev);
 
 	data->poll_sync = enable_poll_sync;
@@ -4824,10 +4834,41 @@ static void btusb_coredump(struct device *dev)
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
