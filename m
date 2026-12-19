Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690689;
	b=XuN6zvxqb4giL4RcPMWxnXc03N2XfTTPfNIAKJxOALZBSU+uHJj/FQywQOATUE49/4aa
	 erVqvA6X5O9AgwM3YqWj9aZKjREztaal0wVkG3+GlXOJWEI6qWg32QE9Xl0m/xfIMvYVV
	 LvlNLft8rwvWpRq2IRJQazXhf2KhT22+zMuhkTLBcHIGc066Pf+xYXoF1B2V63pfwi+aR
	 hEY87XnubeglhGyNY+27xboIdNURVSUyUGjZymDu7bYpJGRMOpSsdFSScKJAysMdUv2iS
	 VNikbUA8hAccWgmt8J+XQpf/g9UfUGySSWqTi/k5EDZxm18547TWXbCeLnaGKaK629Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VIgBmVSYsi1IC98ZaPDeJEcitJzEfWbfDAyQ94hhgZw=;
	b=hHeHtbkQ3poIeKAquwrWLc5AyxdRsOrosKDbyvgYBJXaYtsU35aWz6l0VUnlMEaccbYQ
	 U9s0UxlicU9SsO17EmCW788TIxbJlOyGNJ3zNUlWl5o+t9lfRudjOrq3/sxEW/+UGCPwx
	 BKUPcyuoBc1AJJB774neDUARLgH/Gko11Fepjc66byIUU3km4fzmTYqRFxm/Nj3ad7L6i
	 e1DzkIA6CcK+2mn/b/LpURDVtY8iSuZyJQhy/TZcAmnkpoJE1GdmtSGBX30Lf4hc+9DFA
	 AuWnH25IStUfChPb0zMM1w6QosyeptpzVGpIOnJHn4j1aXXfXTy0VUxkEpy6tQoM9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRZd3AV2;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE950606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE950606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRZd3AV2
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso249480eec.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 06:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690688; x=1798295488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIgBmVSYsi1IC98ZaPDeJEcitJzEfWbfDAyQ94hhgZw=;
        b=KRZd3AV2ItxyY0sNS+k6vDNhQzS/+BUA7vHl7l6JVPb5mVQLMtBlXA+GgGqfcwc2Bi
         tkCrLvi/n5KU2QKYS6XG2luyRlSq8cp7owEt5OY9xbHfYzddQY2Zx6H43Pva5KebUe6h
         /3l9qCRUn4nvkkbjCAgVoroEGvasv9yCv0tETsLCcvRCkV5CbQ+C+34nLXIMsveg2G6u
         K8BRRuwjARwyeNxyiFGFg0Zm4CPhLMQ9MkF/PKt1WJWqjVtyDbbV6HTYVTPDiME/43gz
         ubOacTygnFTPiX00AAq215DPoKw4Uf3EscvlmXNukNI8Zfb1BGTumkbFZqNL4SCnChOe
         L2pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690688; x=1798295488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIgBmVSYsi1IC98ZaPDeJEcitJzEfWbfDAyQ94hhgZw=;
        b=Cig4rAWAPWHnYjVXg2lwJpb0ay9VIFdjjbhF2/Ts89qjBibiCF5BMgMz0ruMh9SFSo
         ohlHir7/mAndO0WjteTzrTGnPdiJKZezD4mjy/DY2Y7CbOQ9zl9ulzAiUClXSq+MBy1J
         K7dyw0/qC3NHUr0+4HSAB4jHfx7of74S04HApSL3OqA/R4TrhC7K3LJB5Uq+/Hat983C
         OBhiuvunRcW1H2AFfHcddVoNqqsr/aoDt8QT/KfNrndqJdS4lIaxbgnDH3K2TjEjB5VM
         Bczbo6+MnK5aqyFuam6fleEmYJAVe7u1782BVQaTkpx4As2LjOhNyA4r15oztSWIC1W+
         x9VQ==
X-Forwarded-Encrypted: i=1; AL+hErFPyh0h/fgxAbtUw2TInPd8yyjN/2jhNQsIvZhtOWf7lIk2ChUI+chFgAhLdeqfh4yZOm91ZQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5/Ooxsm1RPr43JZ+DKWnQFmTvDXOlDff2gc69fkIDB1T7lCht
	Sd7STfXXMS+A+F1paITFJ58uKdUOdI7cKdTHkxSV7+jQcadeaYKEzOvgYaPqcFkIz5U=
X-Gm-Gg: AZFdTZfqlawxJMr86lJYFh5ABGm2CLyufc/S3S0JkROsmQrJEt7ugafYAfyRWwqlHPv
	Qwh9BBKYVaKjueFM2mNN6Tfga/CPTnd1DVs+e4i84SR9WAhimB9XyyAcNou9a11/rhfhdNZM3fu
	08fbJatw721iShEe51u9t/sBvTOauKkoCxS9/51oeANVakL8dMVwPI/8AXNM9rGG9du9SDG6Gjf
	GTHGcDiTS36LZ3vmSPYRNkuhSCEzFxSLyB8gAqPYG/nZWPkHNbG4MGVM61ZTYlKrxG2EUbpz54h
	oOZK0E5SNt4yG5sLbV/v4BP0oZVEQVsIF8LqEd4p7P0bc6Xfraq87Ha2Ert4qtNwWUsygyeiOGz
	t7QVea7SgIp0XFYpJ9LtpMwD32HFNQ/LN7R+DgfHN6fKETfAA56TnyIrNm/RtYb7HzsyciVT4x4
	ewAkDP5xgOBpwnp26qIZnS6+RL16cKYuD2rAtBjoP8/vp7x06t8hdeCuFZCfhAnu98zO/DWhsqU
	Dzf3T+OIIlLKOJw9w9oJ/SUy+Ah4yJRFPVS6z+Z44IxibSKghhTYy++MznCllixSF4d7WOcQ4vt
	EaxVIC7lnk9G5sUgZFPwPPV1HuoEnovSeDRPgAJ5LeA=
X-Received: by 2002:a05:7300:8b2b:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38a9a55758cmr2785815eec.27.1797690687811;
        Sat, 19 Dec 2026 06:31:27 -0800 (PST)
Received: from toolbx ([2404:c0:ba03:be99:946a:86f9:457e:34c9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm6690393eec.19.2026.12.19.06.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:31:27 -0800 (PST)
From: Hafidh Musyafa <j5musyaf@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>
Cc: linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net,
	Hafidh Musyafa <j5musyaf@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: storage: Ignore UAS for Initio INIC-3639 (13fd:3961)
Date: Sat, 19 Dec 2026 21:30:46 +0700
Message-ID: <20261219143046.8405-1-j5musyaf@gmail.com>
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
SU900 SSD (SM2258 controller). Commands time out and the host is reset;
during early boot the partitions cannot be read and the root filesystem
is not found:

  sd 0:0:0:0: [sda] tag#13 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD IN
  scsi host0: uas_eh_host_reset_handler start
  usb 2-1: reset SuperSpeed USB device number 2 using xhci_hcd
  scsi host0: uas_eh_host_reset_handler success

Booting with usb-storage.quirks=13fd:3961:t (US_FL_NO_ATA_1X) alone is
not enough, the same aborts and resets still occur. With
usb-storage.quirks=13fd:3961:u the device binds to usb-storage and works
without errors. A different SSD (PNY) worked in the same enclosure, so
the failure may depend on the attached drive.

Add an unusual_uas entry with US_FL_IGNORE_UAS for this bridge.

Cc: stable@vger.kernel.org
Signed-off-by: Hafidh Musyafa <j5musyaf@gmail.com>
---
 drivers/usb/storage/unusual_uas.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/storage/unusual_uas.h b/drivers/usb/storage/unusual_uas.h
index d6f86d5db..4f02bc63c 100644
--- a/drivers/usb/storage/unusual_uas.h
+++ b/drivers/usb/storage/unusual_uas.h
@@ -104,6 +104,13 @@ UNUSUAL_DEV(0x13fd, 0x3940, 0x0000, 0x0309,
 		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
 		US_FL_NO_ATA_1X | US_FL_IGNORE_RESIDUE),
 
+/* Reported-by: Hafidh Musyafa <j5musyaf@gmail.com> */
+UNUSUAL_DEV(0x13fd, 0x3961, 0x0000, 0x9999,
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

