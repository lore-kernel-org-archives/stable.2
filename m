Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920985;
	b=iZy6TtqSRG/7GEZgcDKWTelskVXyyzbcAOqIOqUVbaGusypPsjSqqzl0SUCUbP5SFWbE
	 WSr7hTBuS+ckKgoV+rOk/8K5L0vnC2kBwCRrstY/CIVszcd7wXnj8ZZ8fEpBp85Tng98D
	 BIavy1AM1EvP+PCy2fH+NtcWXbICbdGp8dzmZvEpIYkHg8F6JdHoL2BmPDaxO2jm3pxqM
	 Sn3kNYlNZMhQE2gaPEmTrp/C+IHEzMsmBiXupYBGbB2dCbaQi8d1nBomxwIcmiSuGDvxu
	 FWsTEXCF4lT74HS+KzOXWHpSYw4gIHCHEwsPL+jZfkdTvXgTTtmAM/1bpW3feFo+i4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TbO9Fp+KsZ/fE7ub9eSTNtkeN3yOYZ5JEc1LT+gJDLk=;
	b=uyS1MPwapzs3NAkvo4DB9YtrFSC4TyCN5+2WCRYLfmFf6bpWrnQkwYaCC6rc0lGUV2qE
	 dII/PmM2lSep5wbnDZPNA64LUBfLZ1/uccaMhvDIr8se1Ykb2MguqCH/E1KvBSoyctE2c
	 csjUAH8K++Y6pUM5EGinvEfroEuBygW1x/bUOHK/SGfYGvje9h7OMBMtD/9SgKdVxmuL+
	 oVNTYYQnI+upq7HlelXEiIAaH2dAp6pU0zp6CiEQ5z8hihyYD3EN3pnW5CIol54hyDA5h
	 2rLgMSsknRDtaIJnDdupO1kyT8qRFHzYClGyAVCLrfa75ppgdtotplPMMHorLgXKjqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gouu0EDa;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B77606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gouu0EDa
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67c24619b19so2150700d50.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920984; x=1797525784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TbO9Fp+KsZ/fE7ub9eSTNtkeN3yOYZ5JEc1LT+gJDLk=;
        b=gouu0EDapSYl7/JhmoewcOerCV6pju0jGs2oUL3gX6yykUiZZ8o1IN49DO1EbgERTB
         nHOxkM2tppVpUUq/AKVbrV6eVvct4Ex/pRo5f3Viyj4SoCEbR4imaNFuuW0gzivbSli7
         EBde701hLZL9ZhcRZNXXCsgYjalVasZvrKgALu3i3ScZE8NFmVJS80YDAIzsRhCd9c3F
         Wlc06aKz3Qp3FhShJY469DXz4SBY43QCTKX0MZqk8AQ2HPLkBgX/9E//bwqPM+sUDZxH
         3TTNgS+LYv+BhO9qb6109mS+dMwc1rn+B457HKgIWBe/RgZNVCV4OLejlqInKDpa8Fdm
         xGpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920984; x=1797525784;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbO9Fp+KsZ/fE7ub9eSTNtkeN3yOYZ5JEc1LT+gJDLk=;
        b=0/i96v0612XJk5nouN77hjdontMdC4kNUY044dshZi8Y7nwKDTpZ/O0pofEoqz3H0k
         0KXkT/KX5BtqQNdHloLVV0sMO5oyfGYBq0QhbYANpr+6u5cTChwMCqQbRqXxACF5EsJE
         W7qVhHu91aS13QiLSDo5lqhMPKxwsuzFAsZdpFih2E7PEzHNeu/FbUc0HwdcSf63FMzD
         gXtMu2Kju6dQGsrwZCiSTNahFEsC1nOCUY9xp9AN8w7CKCnEizeNV58xhkhZFkF/5lRY
         DLrqP9fNYCHcKvYnkXZjCNcyEi/PswIWAnhgOrhZFudyOpT3Jk4iQdqclIE4kFRy6QRL
         Sz1A==
X-Gm-Message-State: APuU4Z9M7cEtSC5Zi1HIQ0FAwTyGkk2d1nKNm0dGOrKAwT6DcvxJhNOh
	KmzigA4x11EiKX+pSrcd/yuoPQdMBCzrCWULU3+jGzRQhStPIQvVk/uRrt6BtERF
X-Gm-Gg: AZFdTZeqtyduX3hx/PtW6jzxws3Pk1Ofg5iSI5826mxuZQZSeks3TtDhi/7hSpi5VgR
	ZiD+x+dMsAD04uW0xJZslK9K4UEJWLUS00sw9y5dLY+d6v597OSV48IWz6DzLjXIBr7dzuwkIEZ
	lEzovaUuX/zWhxBSKp/2eDFaLOcP2tHModHF4hVb7pn4ufUodoAWztZmSNP/pn/LB63J5jm8BAz
	ZSsbDX1XRXWLfPDTwMkt17MCsvLTHUtnYr4jr1V9n6lWTckXMqJ4T9VNNzwDSrgd6X1S+XaC3d/
	1Lkn0BDjVM6Lmz0AJbiAlWPgFlcroyLZRHxd7h8D+3Ws8mqhJTD2s0xy8xnrkXtl0z6JNTfbHDE
	VYWexhxFXZSH6Uan/WtVilU3VjpmkzLl63UWwYraivNzGyX5JlhbQMsRwqjffndpBw9i0ma3hJW
	1LT3oaIZxIrW8VLiWYY2hGasHgoNRO0xcdhQY2P2cxGZtSSYF5GXFw8Qy1i0Wda4esmYVj4J2lx
	lY8ogfuzYx3X0ik2xVeeqLoIriRESxB0UOlpMvgCdns0zkvj22e9kfKGn5LsWTmnavsk03p67R9
	TeEdWv1ihWNJ4LYMAyr6dvIyacuD51VRSfWs/9Qhhws+Pt8P3IFSmyY4e5Km
X-Received: by 2002:a05:690e:11c8:b0:67d:ae91:a650 with SMTP id 956f58d0204a3-6802da9b0cemr3536328d50.35.1796920983687;
        Thu, 10 Dec 2026 08:43:03 -0800 (PST)
Received: from archlinux ([186.121.34.179])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb13cb2sm3183236d50.21.2026.12.10.08.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:43:03 -0800 (PST)
From: Simon Gomez Arango <simongomezarango123@gmail.com>
To: simongomezarango123@gmail.com
Cc: stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btusb: Set HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for Intel 3168
Date: Thu, 10 Dec 2026 11:42:40 -0500
Message-ID: <20261210164240.10897-1-simongomezarango123@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Intel Wireless-AC 3168 (8087:0aa7, Legacy ROM 2.x revision 5.0
build 25 week 20 2015) advertises HCI_Enhanced_Setup_Synchronous_Connection
in its supported commands, but rejects every invocation with "Invalid HCI
Command Parameters" (0x12). This happens for both CVSD and transparent
(mSBC) air modes, so no SCO/eSCO link can be established and HSP/HFP
headset microphones are unusable. Userspace (PipeWire) sees EINVAL on
the SCO socket:

  < HCI Command: Enhanced Setup Synch.. (0x01|0x003d) plen 59
          Handle: 256
          Transmit bandwidth: 8000
          Receive bandwidth: 8000
          Transmit Coding Format:
            Codec: CVSD (0x02)
          ...
          Input Data Path: HCI
          Output Data Path: HCI
          Input Transport Unit Size: 0
          Output Transport Unit Size: 0
          Max latency: 10
          Packet type: 0x0380
          Retransmission effort: Optimize for power consumption (0x01)
  > HCI Event: Command Status (0x0f) plen 4
        Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
          Status: Invalid HCI Command Parameters (0x12)

The same failure occurs with the transparent coding format used for
mSBC. The transport unit sizes are already 0 here, so commit
3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for
HCI data path") does not help this controller.

The same headset works with this adapter on Windows, and with the legacy
HCI_Setup_Synchronous_Connection command on Linux. Set
HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for this device, as is already
done for QCA and MediaTek controllers, so the core falls back to the
legacy command.

Tested on 6.18.67 with a Soundcore Life Q30 headset: with the quirk
set, both the CVSD and mSBC HFP profiles establish SCO and capture audio
from the headset microphone.

The failure was diagnosed (btmon trace above) and this patch drafted with
the help of an AI coding assistant (Claude, claude-opus-5-5). I reviewed
the change and tested the result on my hardware.

Fixes: b2af264ad3af ("Bluetooth: Add support for HCI_Enhanced_Setup_Synchronous_Connection command")
Cc: stable@vger.kernel.org
Signed-off-by: Simon Gomez Arango <simongomezarango123@gmail.com>
---

Notes:
    Testing note: the identical quirk was tested as an out-of-tree btusb build on
    6.18.67 (Arch linux-lts), where it fixes SCO for both CVSD and mSBC. This
    exact patch against bluetooth-next has not been build-tested locally; it
    only touches the Intel quirks table and probe flags in btusb_main.c.

 drivers/bluetooth/btusb_main.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index c18844e..1747ee3 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -70,6 +70,7 @@ static struct usb_driver btusb_driver;
 #define BTUSB_INTEL_NO_WBS_SUPPORT	BIT(26)
 #define BTUSB_ACTIONS_SEMI		BIT(27)
 #define BTUSB_BARROT			BIT(28)
+#define BTUSB_INTEL_BROKEN_ENH_SCO	BIT(29)
 #define BTUSB_QUALCOMM			BIT(30)
 
 static const struct usb_device_id btusb_table[] = {
@@ -530,7 +531,8 @@ static const struct usb_device_id quirks_table[] = {
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED },
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
-						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
+						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED |
+						     BTUSB_INTEL_BROKEN_ENH_SCO },
 	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
 
 	/* Other Intel Bluetooth devices */
@@ -4628,6 +4630,10 @@ static int btusb_probe(struct usb_interface *intf,
 
 		if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
 			btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED);
+
+		if (id->driver_info & BTUSB_INTEL_BROKEN_ENH_SCO)
+			hci_set_quirk(hdev,
+				      HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN);
 	}
 
 	if (id->driver_info & BTUSB_MARVELL)
-- 
2.56.1

