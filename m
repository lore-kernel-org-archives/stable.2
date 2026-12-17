Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541812;
	b=DLozjAxqKDD4mAaRiDAQeKbIhj3eFVIgGPV8Am077pj/UZ833HT+cNtR/B+ITAhOMro9
	 80GMMyfkjO/Wa2WQo5R/W5TxmwonZVLz2VjDmJMKuJL+VFYaLgP9/+84CuWi1tugLR0MY
	 1pSI5r5d8f0P0pRxSbzwgpPRVASQB0P6Hhk13JkyrblVOoBegYqnbgs2mJzsnl1PkTJpY
	 tcULmK84NMZCU8kz2+3GeZdjHzFYGpDWMxdu2vhWp2XsG0AhJAcqafMbJ/QK97siOJhfS
	 NruPW9UlaV79d7tNDfF/2I0Bnrh9lGcrlPPVWt8YsvTSvWUi0MjOz4lGyUuBhpBmPcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lAXBB7yhRd7qrmAv8GWCIsBYxWKms/hgkfcQi40aPos=;
	b=FLao5Tstx5LmVp91hl5nFUhedk4Dg829bCeM83RUE0J8vN+wGIWG7TvxQdu8dGefdZYS
	 V8Kuxwt6EGRxnOSZuCMbC2yWESSEGfoT4IRmCNv7D26LA7b1AzXbjklqMMZ4HNogsPHZP
	 hFELjEP/Jmc8nZsrRykpPBURZnOY/2zxECrLd+Eutcb/gY9d+xSDLyuBNb6wf4fhyxuhM
	 YUndtBk1IDFoefD5jO4AyCSfv/aDn3Wvp+Ddpa500IRLUsIuLbK1Opxxg1duAnwlvE8yS
	 m8kE6WC5cj3AP/T1KkTlwJVEGkNVGy0sN5/BNTC3f37OS9ivnwmEPRIcGll6D8W1qww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dl/vr+b5";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D89C606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D89C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dl/vr+b5
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1226612c88.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541811; x=1798146611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAXBB7yhRd7qrmAv8GWCIsBYxWKms/hgkfcQi40aPos=;
        b=Dl/vr+b52Wmww+4jn5sNNi4Lfw9Pf60vf2ZdQfdDLCB9QS+yLCsq/WcsLZZBj+N4YK
         DQHm1jQHafXlTyLw+pEPQJLImMIXiTxJYKUEzy378qzdP2K3eUHy6GNE2hHInQWdEOBP
         +vjlgdok5z18VoV2A+uGkGApgkc08s8vHCZwo1xEhfXwnrO2K8YOvhupvow7DvJNCvQG
         GTh1hBg/9nSFJA1M0O1abgutDw2eF6P+0jttGTeK42wz5tiu8OC6uFmCvrvh2kPRhmSa
         n8Jcb8p+VoBECVA1r5zXRJI7Mo0OjdJN3b4WUhqmeC2AtUSxpe1VegbmQNAUhIPHNP+G
         mwZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541811; x=1798146611;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lAXBB7yhRd7qrmAv8GWCIsBYxWKms/hgkfcQi40aPos=;
        b=X/2B2XpMahj46orMHNpbWYdVs0rStuAD/2H+aXNn3LHL25ocIEZysFQipzhCrq4rtc
         WesJgap4uW/qmONZ5Bu7TrSonrGHPXpsIUxW6gFGggRpocwiEpIPkqT2YgoY1d5H7wGp
         5BTlOKc8h+amVUrC5UjQlV4+7MRTO4jWJCy+pPal+cHYbldX+xUmRDeFGgsxUUopDzL2
         8PxQKRC7Z5cEDZDL+gz2h0Vi4PlNJgFRhKmZT1Xemyq79hkLgn8LU1EEratU9jMlpArE
         kcCEGgIfgqmzDyquZHFelpML22aRZVNm/gHr44wYH5yXcc2hf2wwt0pCqgxlQufn1cHS
         uGZg==
X-Forwarded-Encrypted: i=1; AL+hErFk2GEAXKK7YKYwMV4jSXI9UrW6fgGFkWQjTgbUvfA0sknCs3nHwoBZrKUe3VB+3eh7r3w/FE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVuqf33toH+Mp63nNyXzTcuUPBzI3Lwu33JP1+zy4X4Ts/qPVf
	dkIsKlobf1BjoLx+JTaRNeGBCZI7aMCzeI2y3oTdt9/XAhXCWz5mAwLs
X-Gm-Gg: AZFdTZeIGW7onmx4F8FY8Efv98lGsqpCZz7LXeBkCiJ8fo8H4/MPEctuwXzNN2b7Ahc
	1qdNjlOsxduCvs64OnrwnrL2hMu7PX/pXifw28Dth6g9zBRokLA1gVyUumIQa6YRVpKmF2eSWpi
	WMH4pAFwct54LivkPyu8ZEDTAuhys1i2kjRIAIlrptxcq6y7MbhnIBp8wI3+zfZARmlO+bvTaip
	RV6dahyHBwMzMS2qgS6o5qDd8gRYbfMBow5PJKSYtNOJsAaBpqwecV4dzj4gyUt3LceyTZGuhUE
	MylWG8v7/qbK02UbU/hs/z95k3sLD5vjznNG9AnGCBDfJwtjDCSfwpf8GvyfpqEW53Z8nAu8ZOO
	BsmdfEgKB8fG+TqFEauKUlVU3BPMmLO0B6oMhVP2LXCjr40XydsiO4z3zNfO30klja+2JmsiUvz
	i+gAdKawdYHNsr+2Xmp+CBI6fJIjTO0CBkNGkdxjDyDkNmQJ0/F+jVYmXO3qWL51dnrWKw/z/Pl
	1i5i+NGAzzbi7Roj0eZD7AEOvuJlMw6hSRuaQx6itVunYviFv7ZxWSkaeC0L6KXqPLmj5r1E7UQ
	LPB90/OhQit+44gzXwdRMimmSzh4GECu5GE5aMJ6oncR39j2gtheESHzddShEWFHVhtLBdT7dwW
	rFBqIgV7CRhMTk/2OO9q6wnPxjoj3cOGxGogWJPAiYYHgjMHyj0DI0SvmBQYt7zv4BSs=
X-Received: by 2002:a05:7022:b153:10b0:1b5:87bb:e4d0 with SMTP id a92af1059eb24-1bc0b86433fmr3120843c88.23.1797541811058;
        Thu, 17 Dec 2026 13:10:11 -0800 (PST)
Received: from elsa.tail30d8f3.ts.net ([2804:22a0:6629:3c00:b73a:1c88:ebf3:2484])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm20190371c88.1.2026.12.17.13.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:10:09 -0800 (PST)
From: =?UTF-8?q?Guilherme=20=C2=B4Elsa=C2=B4=20Coelho?= <gocoelho@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ernesto.salvetti@tambosi.tn.it,
	=?UTF-8?q?Guilherme=20=C2=B4Elsa=C2=B4=20Coelho?= <gocoelho@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010
Date: Thu, 17 Dec 2026 18:09:57 -0300
Message-ID: <20261217210957.1804194-1-gocoelho@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Barrot based USB dongle with ID 33fa:0010 (product string
"USB2.0-BT", bcdDevice 88.91) reports the LE Coded PHY feature, so the
default PHYs include it and extended scanning is set up on both LE 1M
and LE Coded. The controller never answers that command:

  < HCI Command: LE Set Extended Scan Parameters (0x08|0x0041) plen 13
          Own address type: Public (0x00)
          Filter policy: Ignore not in accept list (0x01)
          PHYs: 0x05
          Entry 0: LE 1M
            Type: Passive (0x00)
            Interval: 60.000 msec (0x0060)
            Window: 30.000 msec (0x0030)
          Entry 1: LE Coded
            Type: Passive (0x00)
            Interval: 180.000 msec (0x0120)
            Window: 90.000 msec (0x0090)

About a second after the command times out the device drops off the USB
bus and enumerates again. The adapter is powered on, scanning is
started and the controller hangs again, every 4 seconds or so, which
makes the dongle unusable as soon as bluetoothd starts background
scanning:

  Bluetooth: hci0: command 0x2041 tx timeout
  Bluetooth: hci0: Opcode 0x2041 failed: -110
  Bluetooth: hci0: start background scanning failed: -110
  usb 1-5: USB disconnect, device number 22
  usb 1-5: new full-speed USB device number 23 using xhci_hcd
  usb 1-5: New USB device found, idVendor=33fa, idProduct=0010

Set HCI_QUIRK_BROKEN_LE_CODED for this device so the LE Coded PHY is not
used. Extended scanning is then set up on LE 1M only, which the
controller accepts:

  < HCI Command: LE Set Extended Scan Parameters (0x08|0x0041) plen 8
          Own address type: Public (0x00)
          Filter policy: Ignore not in accept list (0x01)
          PHYs: 0x01
          Entry 0: LE 1M
            Type: Passive (0x00)
            Interval: 60.000 msec (0x0060)
            Window: 30.000 msec (0x0030)
  > HCI Event: Command Complete (0x0e) plen 4
        LE Set Extended Scan Parameters (0x08|0x0041) ncmd 1
          Status: Success (0x00)

The quirk is limited to 33fa:0010. 33fa:0012 shares the BTUSB_BARROT
flag but was not tested, so it is left as it is.

The hang with both PHYs and the effect of this quirk were first reported
for the same device and firmware revision in the Home Assistant
discussion linked below. The analysis of the logs, this patch and its
changelog were produced with an AI coding assistant (Claude).

Fixes: 7722d6fb54e4 ("Bluetooth: btusb: Check for unexpected bytes when defragmenting HCI frames")
Link: https://github.com/orgs/home-assistant/discussions/3759
Cc: stable@vger.kernel.org
Signed-off-by: Guilherme ´Elsa´ Coelho <gocoelho@gmail.com>
---
 drivers/bluetooth/btusb_main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index df20d2d96..47d11db3b 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -4784,6 +4784,12 @@ static int btusb_probe(struct usb_interface *intf,
 	if (id->driver_info & BTUSB_INVALID_LE_STATES)
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LE_STATES);
 
+	/* Barrot 33fa:0010 stops answering HCI commands when extended
+	 * scanning is set up on the LE Coded PHY.
+	 */
+	if ((id->driver_info & BTUSB_BARROT) && id->idProduct == 0x0010)
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LE_CODED);
+
 	if (id->driver_info & BTUSB_BROKEN_HCI_TU_SIZE)
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
 

base-commit: eaf13bbb92d946ef0958202fdddc44febbfafd17
-- 
2.43.0

