Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849915;
	b=i7X27fOD7Wny8Q4J3R/rLe7EP7qEv9wPJVybtW5P2Vg+0iEwqEtHQipbPShyVVSOL3te
	 INJ/6lZ7xKNfmFw6i826I+P/8R/un748giKx+sF+x5Py5Q68v2RZcscRNiZU3/z3uBFHS
	 14Y3+1pCLyroyVG/B7dbuWejkiOmcB0jLIhKeow6sATcGm8oHsBqwxLF7duDdBqCby0zC
	 iRap/yieuiIrUHrrMSMqeXef8AAMClWzwEd6C8HoeUqCD+EOag/jVp98HFzsKmMlYLxPI
	 EiQ5b1oMaiv0Delq+giz7N00JwdLS0D12ixpo3rqwF6Bo2Flx2RIqi7sQxKww/55q4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uqUEBbVKrKi3ZWYieE5nGZOFAK/tdLVm8PRp8QWP/l0=;
	b=lyFeFOc3Ti0VGC82X4aKBb1HwiUY1Buuh6xUKyJTT4eYtm4FWtNHkslSKyDgrOrTR/eL
	 c7Vw4GZYaaKKnQhvygfoKdixzoFXwWg2kg58m9jIG21Fayr+w7NNs8gjwGoGvpeix/051
	 kpcM8EYSJeHBUktZ6gR5smqTgTWkY+UcKom5NskCsPslofAVYZUdttB+IL/AoHGHGtWR2
	 aWuZMKIjgCtMVg2MP5aOu94XsoZ9M5RM33tE9++mLuqPC1Ur+bJcjw+kSKgQ2nVYsgYY/
	 MjO7Mx0pmukPXWydepZ91sYmVPmXKwCxtEN0UnB41rPiWNo4aQ1+OLPv674JstL2lQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaGfe8DD;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D425606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D425606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaGfe8DD
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so2122871a12.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797849915; x=1798454715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqUEBbVKrKi3ZWYieE5nGZOFAK/tdLVm8PRp8QWP/l0=;
        b=aaGfe8DDC/Adc3vguYoG+d3sJ+7t9SYRYKQyrOiW8HIwoTVpntBshfnl9bfevFc+9m
         ptb0WLrCWI0It9k+FwYT7H+xIOSg0b2y/AR1U3TCZd7LKUKrRjDltAReqa1/FYh4Xcbo
         Cu39bojJjNColWgHH6aIY/GkcsSY5w7klkG4Zp419oXE7L0DISCPANbeqLu3Q42q9EZb
         YK1MMBVhC6lD55CuXIwfpj1vjp9o0g02a9n9DH56+ivDZz1YjF77FUYQn0/Nrmg7iOrc
         tllYg53kcPHGpFFOBkbHveIeBH/6FIdiT+74ydZt6OtcipCv1q5zzBd2DH3hLb9B9hdM
         AgXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849915; x=1798454715;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqUEBbVKrKi3ZWYieE5nGZOFAK/tdLVm8PRp8QWP/l0=;
        b=D89aD8QGB2j4EyhBp01Xb4l65BRZmP7s7c8MqHHSI4VNQSI/wFpWa5QT0W6OokkzR4
         bnypYQ5lo6x5FiF0+hvfZImTL6K4OHcwrOnYkpozADzgKhgzpEC862KcbKJZqr/ALank
         GcMI+AkiMvDKfwnzOtIV6q7k/xc/ZJb6iCnF1r/fbc5yw2nLLPTOKTLXNwiWO6MuytKD
         QvsnlE89SKl5pNhzHPHMGGV2d+61FMkr61lqpufjbJ4TcMr2OTXtsqiNhmmqQyBZvN2w
         VUS1/CLFu5Ah8xkwZN70ssk2yxDjfF0NXxs7P26g5uZt0+9YwYk5U6fZ8e0LPmeCg2J3
         HjUA==
X-Forwarded-Encrypted: i=1; AL+hErFBGfkvY4qkyLfJJSaleVjj8wEbc7+BpCtRsDEUXK3m6cfuU6Y+3V73xE/Kp0zyl0ao11sVT78=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcRuC/KdvgCwIQqJS6V/cQ3YrRYeUo+7nL6VbuhHXgF7ty8EO2
	28VrASMiwWqPKcyZG6gF220KHQ/GYUJxAuC5XhS/vxvLYLW+s9IV8w6y
X-Gm-Gg: AZFdTZeTGfqZaTMuYOvSKQ7rMLHToBb2gxYZ3AU52EbCSx+XXdjyu2CwhvMNUhnW3RM
	BwE7v/Skz65NbSE4PSjrg11AA3df0bYWnRnswpA2JFTYjkTB4LxoHZaOXptUNMmgzz/UpMLC4LO
	2oKvUNbkIPeGSx6Kt/6os+Yz9b62Ma4U7UIm8QymLQl5PO1j+bUx17zTVUQFTyKfF3DJerscgyB
	WkNtteaSBWAxDBxGjM8OCezvd/ZKZ1eWAAuasXT9ZS3A7obupPxO7M82cXJUBN5ZuqtPD3Jxlsd
	N5ODq0UUNQygNiFnxp2Ag4L6NKjCqpoHOY/w4HvSiC3dMgIJj/ei1KD2nvDNJ6TWUc2gpEMkDcE
	/Fn5Tt0+fxR8FwMASqWcdbX8+ZUJF5/eg7PqgqyJiTjok8oYfzFWymgFU4zv7ZMnSsxajaWSHE7
	hqL3xODKdsczd0Yd4uv4+oZhWj4r/tbwK8De462tXxkAOb0/CuOZovj6MTgqRBihGgCbwXp+H+G
	8jd0KnZT8hXRYfjV7EeBWQQvHy+B0Z2XIbosWgByr2YxmRnkFx5LfgpqbNSPuO6SXGIeuiOcVVK
	AXLnQk2F1u1IDOCD1qW1jjSgztbSnjH25waanV+UzaQ=
X-Received: by 2002:a05:6a20:4322:b0:425:a4d2:7bcf with SMTP id adf61e73a8af0-42ccfd8937emr6135357637.24.1797849914511;
        Mon, 21 Dec 2026 02:45:14 -0800 (PST)
Received: from toolbx ([2404:c0:ba03:be99:cea4:273f:4568:bd79])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm5488152a12.1.2026.12.21.02.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:45:14 -0800 (PST)
From: Hafidh Musyafa <j5musyaf@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>
Cc: linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net,
	Hafidh Musyafa <j5musyaf@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: storage: Ignore UAS for Initio INIC-3639 (13fd:3961)
Date: Mon, 21 Dec 2026 17:43:16 +0700
Message-ID: <20261221104316.7654-1-j5musyaf@gmail.com>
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

The Initio INIC-3639 USB 3.0 to SATA bridge (13fd:3961, bcdDevice 2.00)
does not work reliably with the uas driver when used with an ADATA
SU900 SSD (SM2258 controller). Plain READ(10) commands time out and the
host is reset; during early boot the partitions cannot be read and the
root filesystem is not found:

  sd 0:0:0:0: [sda] tag#13 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD IN
  sd 0:0:0:0: [sda] tag#13 CDB: Read(10) 28 00 00 00 00 00 00 00 01 00
  scsi host0: uas_eh_host_reset_handler start
  usb 2-1: reset SuperSpeed USB device number 2 using xhci_hcd
  scsi host0: uas_eh_host_reset_handler success
  sd 0:0:0:0: [sda] tag#5 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD IN
  sd 0:0:0:0: [sda] tag#5 CDB: Read(10) 28 00 00 00 00 01 00 00 07 00

Booting with usb-storage.quirks=13fd:3961:t (US_FL_NO_ATA_1X) alone is
not enough, the same aborts and resets still occur. Since even a single
sector READ(10) of LBA 0 times out, the UAS quirks that only filter
specific commands do not help here. With usb-storage.quirks=13fd:3961:u
the device binds to usb-storage and works without errors. A different
SSD (PNY) worked in the same enclosure, so the failure may depend on the
attached drive.

Add an unusual_uas entry with US_FL_IGNORE_UAS, limited to the tested
bcdDevice 2.00.

Cc: stable@vger.kernel.org
Signed-off-by: Hafidh Musyafa <j5musyaf@gmail.com>
---
v2:
- Limit the entry to bcdDevice 0x0200, the only revision tested
- Add the timed out READ(10) CDBs and explain why no narrower quirk helps
---
 drivers/usb/storage/unusual_uas.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/storage/unusual_uas.h b/drivers/usb/storage/unusual_uas.h
index d6f86d5db..b0cfc5ae7 100644
--- a/drivers/usb/storage/unusual_uas.h
+++ b/drivers/usb/storage/unusual_uas.h
@@ -104,6 +104,13 @@ UNUSUAL_DEV(0x13fd, 0x3940, 0x0000, 0x0309,
 		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
 		US_FL_NO_ATA_1X | US_FL_IGNORE_RESIDUE),
 
+/* Reported-by: Hafidh Musyafa <j5musyaf@gmail.com> */
+UNUSUAL_DEV(0x13fd, 0x3961, 0x0200, 0x0200,
+		"Initio Corporation",
+		"INIC-3639",
+		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
+		US_FL_IGNORE_UAS),
+
 /* Reported-by: Tom Arild Naess <tanaess@gmail.com> */
 UNUSUAL_DEV(0x152d, 0x0539, 0x0000, 0x9999,
 		"JMicron",
-- 
2.56.1

