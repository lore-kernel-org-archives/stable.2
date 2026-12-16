Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457474;
	b=MU/uDhxs2uHONLNgkhV1ShZEE3XzEBgKT9qkF05qLve9E1KJD7qTBwK/jD0jzek4eNcj
	 YYcvEsmC2rbOEtyNTDDt43b/Y4gle/ZlOvChc2d5Gd3GF8ytM+FyC/H1UPQT16cXUrsIH
	 NEHW2rj/G5U4FsmHnKI/pociifsqJosqjnyoIHyL2MnhUvyELfHGShBpp7MYi0OxblOOe
	 1Lyqww89PAVymqZhXC89n8kgKnRB1EHUEXMqXsJECTD7XAU0u+M8ThUJZxKzkU+wLVHXG
	 33v1Irkli4zSukohB0cDTHYnxYfFmHGjS9y0DljRiu4CVh9RTAFulP/eBZ1gBIcxVsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2uzKwJvq8UK3W8q4L1eDcGpfv4ezsIOXUJNRKDUOvk=;
	b=xf6lYE+RjhtYNSt2ONBMWzKkPWTTgD+YSrrJO/Ml6Se9KFh5bObRimM8QNbksImwhmHs
	 OeMthzvtrHiJtIMEN1kr5UUobYNdV+Vvakv7MkDxtgBKYgf85J02ZkWfZyB56rPC0/brD
	 o9jevcLSddsoF1jN9f3lJtxSteky9RUitjEUjpABfsQUj8IK+I9oDrtags7Q4rP/U0b4e
	 vEaljSqmCgX2lqsyONF2pUYB01yYUCkDwnbJ07ij4pa4k/okQzGa7Ll/yHvJqUTufDhAP
	 hDElPd4N+Z2DyhyWZiwUXRxw/pdbpBkFi9G2Bhc03UemCE1M7omFimCrMqnPp4PBA+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/P+p637";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626D3606A338
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626D3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/P+p637
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so33453c88.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457472; x=1798062272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2uzKwJvq8UK3W8q4L1eDcGpfv4ezsIOXUJNRKDUOvk=;
        b=s/P+p63717KsBYBf5OVnV0TVDtsu0PtTTai63G5jSpl22YyQqiCKt57SC2S+KbVJBC
         wpXD8AQ6OovMaSi/6lvLgNKexDSaUqm3Wd+vFY5UXFCOn0eTbYG3R8w5lDL4ZnB7VFBB
         LbhnBVNXoWvGup5+QCz0Md6j2sqsFPJKViLi85oqiSGSKxOfKmV2pZpJe4aElkMWRPRU
         hjO11PInCke1yx2CjQxDJArqy9woyW0QRg3IaoZv2p0eGl004XFfd+DpcpRrEzoxhudF
         CWv/2hsy6bw5APGjMlMUVotlUYsPAC4+SVgcacdG1+o4pzoqEA9TbV4eeIjSbZPkVodX
         WXpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457472; x=1798062272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H2uzKwJvq8UK3W8q4L1eDcGpfv4ezsIOXUJNRKDUOvk=;
        b=vHwQl8FtK0qS4JNxb7kw1EdRWNpDiKzXJVwFqs0DOOyaHEHIbs7u9w1ymZN1Wes1XT
         Zh+wLpfBtQv2cLPeEiFXTkRkMEAnIx4uFsHAAWbOu+FBfEdoAo/Nb6oi+SsZx1qEj2oO
         fbAVg9/ORolGyiQ/WVctvDjG4DKoLBJ8+z4y8HngtrlBZQ3WSz69EHeI5s7tr2RyhZ8i
         onCF3churYn8w+DsH2SdXloXf7reCtb1Kl0c/YRTiBSr86aAOuSyqp5ShfsgPcnW33YQ
         QfkvJP3Fl/F1nommWlrHvLsHBn7cFf1uOEdG7J/+63y0OoeQF7STW6+/Rk6H1u+o4Lfn
         L4Eg==
X-Forwarded-Encrypted: i=1; AL+hErEvHKEMejvymYAZqEnQ0gok1x0cLAVidz8SKA82igcA8Zs4z/HR5U5slTDDvUnjWSh+1MthR90=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmePoRjPlWIgzHQlDHzf06zB0Jze6is46aJnbQ+fZ/VDWSdrh0
	bQmWq2yIKtG1w+9ielaHV7tRQaB0+OrQnz1O//hAmReBTIMZBUs8n8MT
X-Gm-Gg: AZFdTZdJISUSpg8YLLkGF8tpqLMK9zPFvhLpD58LWg+7Kk+BTTWLbKmz64YXOtOQzsk
	rioRF8QRZXHmWA9sMUEVELFYRjtbt8ilp3TnBGiTZV8F7mNcbiafZSgM6TVqSYrc52cPpeHYioq
	MmbgG3iNhAhj/+aBaiO9iufGxbcvxg1Hpry1vlZtrNmmG6E4+21TVyzisoMEWGdVh0zcYSnwTSg
	NnvMFBlnr6vfLy5ZQbu/ei38ZnrJ1h7T3hzq3NmdYw0ANJ7H7K7NviOb6135zuUCvQw1vSmSDm5
	x+RtDa+zp6Yv3CdpC0MmfuS5LmJSLlGhbEq8fC92l8iMHmEVQljoSUeLi7rOkuUHDEU1jlw5Lw2
	KSuk92+bMcO50YMID9RlVrqd4zbjzuwRRTdN1T/R5G5CgYhHw8AXB1CMNJ/g2tVehhRpJVZ8xuC
	JqIX6wOmCEtJBJIF9xSuuWZLnVny1szwmWfuqVZ+eyKQGADZuL0rDTaLiUlOARndAOYJRupfHPz
	1/IO+ObsVBF/KJmEJ+FdSrt+7o6tkcica0M0ypPDvv/qE2IKlQwtTwuYlIKBwvxcKrv+W/A9eJj
	ZxWAqa3X+fSlf4xyiDkFJFG2z1mQ2ZtOw/P5Os/tKFKSiQ==
X-Received: by 2002:a05:7300:f691:b0:378:314:4042 with SMTP id 5a478bee46e88-38a57663874mr4782809eec.14.1797457472303;
        Wed, 16 Dec 2026 13:44:32 -0800 (PST)
Received: from Notebook35 ([201.37.177.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm14542441eec.11.2026.12.16.13.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:44:31 -0800 (PST)
From: Diego Francio <dfrancio@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Diego Francio <dfrancio@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] Bluetooth: btusb: Disable LL Privacy on Intel JfP (8087:0aaa)
Date: Wed, 16 Dec 2026 18:44:20 -0300
Message-ID: <20261216214420.339615-3-dfrancio@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216214420.339615-1-dfrancio@gmail.com>
References: <20261216214420.339615-1-dfrancio@gmail.com>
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
index 5655349d2..df20d2d96 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -72,6 +72,7 @@ static struct usb_driver btusb_driver;
 #define BTUSB_BARROT			BIT(28)
 #define BTUSB_BROKEN_HCI_TU_SIZE	BIT(29)
 #define BTUSB_QUALCOMM			BIT(30)
+#define BTUSB_BROKEN_LL_PRIVACY		BIT(31)
 
 static const struct usb_device_id btusb_table[] = {
 	/*
@@ -535,7 +536,8 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
-	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
+	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED |
+						     BTUSB_BROKEN_LL_PRIVACY },
 
 	/* Other Intel Bluetooth devices */
 	{ USB_VENDOR_AND_INTERFACE_INFO(0x8087, 0xe0, 0x01, 0x01),
@@ -4636,6 +4638,9 @@ static int btusb_probe(struct usb_interface *intf,
 			btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED);
 	}
 
+	if (id->driver_info & BTUSB_BROKEN_LL_PRIVACY)
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LL_PRIVACY);
+
 	if (id->driver_info & BTUSB_MARVELL)
 		hdev->set_bdaddr = btusb_set_bdaddr_marvell;
 
-- 
2.53.0

