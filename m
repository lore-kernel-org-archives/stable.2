Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417548;
	b=H71wTONWfXLRJ5dqW3J6JLY19kC6m3Tda7zUhj6RiX83hBF71rTm8jwOJiZgVV2dLiK7
	 Ca01c74d4NjhfWRcf88jgFDxVaCeAoLvi0KyHhpx0G/vFde304pdZ//vTTfPUhqyMe/cc
	 mSgq5uWYr0tkldZtekADMPXVDuGdfULkIaBLKsSiHnJWERx2FxoIR6Jt7ph4/q8088bVa
	 NUYedND/317FSAIbllRCScvfX6OU3HIaQjL34wIe2mWSKWebO9Hw99dUR4DfSeP3UA1iJ
	 S5pKc+InUwjYEonEBDDoi5DC4/PxcEprNJv4+iZeL5ZTtiTL5ZN4IWrESFUy+fYrV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SX5fGuUcqq6CU74GyjjkyEZ5cVOkFit8gTj/arneNDY=;
	b=4cJDeWYGccXRE/keVtMROYyv/8DL3gyF6BxTqgVDrWaPISA2ysGq5mVYpFSDOshiXqjy
	 f/9RH3AxR1dKI/GptoHmbaMOr9iqaq2BWhrBx50EqpuO806IdYaysjcNcNTDJKS10QaF1
	 m3X6vvXmqx12q9/IpPIal9JEqEaPmulkevBCMp3NeounNvXuqKEtSTVi3mFIEnAxE6BgG
	 6QX9vZX42/xHXY+6UtdbRStQ+nlbXXzeUaRZbbWlEifNxpKZzU7pKSX98M3cVTsfaLK37
	 ak/GKX0lWvdY3PSgnx6yfswhwXVGG3zqMYn3yEfEeiUs6JJvPG2HjPCvm2xsbaGU+Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BajhJvnb;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1A7606A68E
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1A7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BajhJvnb
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b6202bd026so885159c88.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417546; x=1798022346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SX5fGuUcqq6CU74GyjjkyEZ5cVOkFit8gTj/arneNDY=;
        b=BajhJvnbfUzwqFH4Zbg9UcAUKh3DPAyUc7UThrCMXMwbySACVXXejCIgI50O9GGN9I
         Ih/73jg/pZ5AKoBd+B9OhGY8eOEovSymO0pY3GqAU602xulWb4LgWTyCSrcXRi0A4UeB
         QRyzZdk6w7igheRGdU21zi3DW+qYeVWbLuOG2Jgta4aLkcCEUTjetTzSZ3kxteo5tv8B
         dnrlHf5NltjGCfqCbAs0cC43NJbeBCzaayLHMXd55Xe92Xbj7djpgo2tB1Y2cUMx7ZbF
         9Ij85xLIiDUKJKu12b/0qUQfMjHhzEsOnjIFUitFRML7442QmWzbUnQ3QJl5rv1yf6Vl
         ux+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417546; x=1798022346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SX5fGuUcqq6CU74GyjjkyEZ5cVOkFit8gTj/arneNDY=;
        b=Rsh/fMnPfIBZYlBziajb2qQBeBU2UZT1uid4azuoPi+R56/9dpx590X/vyleqQKg9Z
         AWWCA96COxJhBu5iEGrzNCeEPbyaN4C8cOQSwsrOtseUg0xV9VtISo3LN+InAKTfdYzx
         UUa+7CvPuGl4Ld6c/3yCpJbpaUMj9vn9O7zpIE1ahlhgqKeLUyKCklivC9e4ppUy4t5b
         hGKKRhDcIa8PDVzEAUh1V0Ytu5/JYOsyOMvMT8ddpaZfp85H415Y8xTnglaWsZh+tuR9
         802MW+ADRNEPR9ID6BB1C8Jv1o7m2XeaXCROv+BBZ9CnHaAM4lp2vsevw6A42oqsinWQ
         W5tA==
X-Forwarded-Encrypted: i=1; AL+hErGMJdRLuXfc5mHKzjgMC4u0zfZZFg/HbzrMxRdE7d24s7b5vbHfVo8yWsZgJHHbUnpiinkvIGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIVFb2WLvaOPzt92TarRv4SPsfLP6u7S7zd/2WRdiF3A0AAoOA
	TLew6PDxuFXYlesGAgr0K5d2by7J/U0bGB+Wa8RvM7NvnpRkv8H1Wj3H
X-Gm-Gg: AZFdTZeGNySUyIDnEDbYg2ilhzuaGWdm0rWFD94eenKWwEBrGSYuZL3Z71N7KQfKKsw
	katUOPH+sb9QjCeFhffDKV0oGHte6d4aCYbSokbwwisSD3ciIMTJejEPAGOUC73Tw48K0D10VMn
	ekN89BBKhzjdBE8fvQM1ioU0FXRFqaysl6kefr2zKhqJ/vKzwPd5pLKIoamKHzFuB3g1q67E402
	zWF5+Hy+YcKpGBv15BO/95TB0/AO2Dl9D1PTfhAwgFzzBPN1Fg2fBeOmkPln6GHcqDEGmfvljmZ
	UF8vu+GGzns7YOjj/fnNU60ohBViLkcvRhYxNpOLjlhkDYheaDH98n/q3yejZlRYG989OUt751o
	LYQTn//ofttZD16fEmxx52S3aB20QgEh2UzE9HBEKpi2kOHA4zsV81ppOaKOv1Hs5OTHGlVsaJV
	1UmTIHbuBcR25sfCdG2qC404iFVD3WhOwm0WQjVsu93kIcPGUVlPLFFxGVvUG+msbmu4i7eREpj
	VzoPCsGfByUakkucRi+c/qdF1W9P1GLTwRqh8RBY80fiL5nvshdRkfdCPOeZVeqVP2ncE07AQ3J
	s7eCykUmx4np6u04PcHYzWi3/HxMa6JUYFEuf1kzUA9yq4fgELMhZ1zb2J1asNid3MXYpSn5hbh
	1RnQdgDAQt78/UUqgxQRt7I7/JPTtow==
X-Received: by 2002:a05:701b:4306:10b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1b8eec8bccfmr1645473c88.11.1797417546357;
        Wed, 16 Dec 2026 02:39:06 -0800 (PST)
Received: from Notebook35 (167-250-30-148.b3dns.com.br. [167.250.30.148])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm9645961c88.12.2026.12.16.02.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:39:05 -0800 (PST)
From: Diego Francio <dfrancio@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Diego Francio <dfrancio@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] Bluetooth: btusb: Disable LL Privacy on Intel JfP (8087:0aaa)
Date: Wed, 16 Dec 2026 07:38:57 -0300
Message-ID: <20261216103857.52989-3-dfrancio@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216103857.52989-1-dfrancio@gmail.com>
References: <20261216103857.52989-1-dfrancio@gmail.com>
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

The Intel Jefferson Peak controller (Wireless-AC 9460/9462/9560,
USB 8087:0aaa) reports LL Privacy support, but since commit
e209e5ccc5ac ("Bluetooth: MGMT: Mark LL Privacy as stable") the kernel
uses it whenever the controller claims it. With BLE HID devices paired
(Logitech ERGO K860 and MX Vertical), the controller firmware then
crashes every few minutes:

  Bluetooth: hci0: Hardware error 0x0c
  Bluetooth: hci0: Exception info ...

The reset drops every connection, so keyboard and mouse stall and
reconnect over and over. Older firmware builds (2022.50 build 97 and a
2022.22 build) behave the same, so this is not a firmware version
regression.

Tested on an Intel 9462 (CNVi, Alder Lake PCH) laptop running mainline
builds: 6.1.190 and 6.12.70 are fine, while 6.17.12 and 7.0 crash every
3-15 minutes. With LL Privacy forced off in hci_sync.c on top of
Ubuntu 7.0.0-38, the same hardware and devices ran for 9 hours without
a single Hardware Error. With this patch applied on the same kernel, the
controller then ran for more than 4 hours with the keyboard and mouse
connected and no Hardware Error. The exact HCI command that crashes the
firmware was not identified.

Set HCI_QUIRK_BROKEN_LL_PRIVACY for this USB ID so the resolving list is
not used on it.

Fixes: e209e5ccc5ac ("Bluetooth: MGMT: Mark LL Privacy as stable")
Cc: stable@vger.kernel.org # 6.14+
Signed-off-by: Diego Francio <dfrancio@gmail.com>
---
 drivers/bluetooth/btusb_main.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 1390dbd09..d9e504c40 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -72,6 +72,7 @@ static struct usb_driver btusb_driver;
 #define BTUSB_BARROT			BIT(28)
 #define BTUSB_BROKEN_HCI_TU_SIZE	BIT(29)
 #define BTUSB_QUALCOMM			BIT(30)
+#define BTUSB_BROKEN_LL_PRIVACY		BIT(31)
 
 static const struct usb_device_id btusb_table[] = {
 	/*
@@ -534,7 +535,8 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
-	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
+	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED |
+						     BTUSB_BROKEN_LL_PRIVACY },
 
 	/* Other Intel Bluetooth devices */
 	{ USB_VENDOR_AND_INTERFACE_INFO(0x8087, 0xe0, 0x01, 0x01),
@@ -4633,6 +4635,9 @@ static int btusb_probe(struct usb_interface *intf,
 			btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED);
 	}
 
+	if (id->driver_info & BTUSB_BROKEN_LL_PRIVACY)
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LL_PRIVACY);
+
 	if (id->driver_info & BTUSB_MARVELL)
 		hdev->set_bdaddr = btusb_set_bdaddr_marvell;
 
-- 
2.53.0

