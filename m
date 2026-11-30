Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013806;
	b=aO5HQ70LrZxk1X3fN3wnx4XXT27Z6OGUbrEsruhxe8TcxaXQXV5rHMdTUGG+g0M6B1Nu
	 lN5h694CkVyRJiNxNeiZIllamZ91ela2aLDvsGk5CLTtF9AHvU62GRRD3erDn+7n4jKHs
	 2J4byyRoxhbYciohBBQQn9fSBLTd4VsT6tP0GnCTgejiMgUIbOWRRe1aDtHCV4l4XPsxL
	 GSjuywlzoUq7w0nmgjo2p1le1TQkVTfbDILoMSNKpOdjiayTgQuzzg1hu6GZ6ZkZdIksZ
	 70/cs/aYD9z5LupB6PjV/uaZ4NnXYs/4BbCVWEdJRdyy79ygD0Wn+TM1STDoHhWi73Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eXUUXTD5xZHpKQvJNL4nHPRzVb16q9ulb5ySZynrQOo=;
	b=RCyRjip29vqyOPDbWZSN1E8cMJGUVBavUe7D2TqWZB+7rOxPjtSNZOPCFd8YU7C5jBaS
	 Ac/kF6+GqZMcMcKKu10RhpKHmc0Hc8GSEIDx3JSVS3lLc+k0cfy5QpwnODb2vRvptqW8k
	 7X//nQLS3nCb77GYtgu6jljqAZ2bu6Jr+4oEnmMkF+nokCClf93qCLjdxwvaMZIbOJN3s
	 pb2aMaSJo1KBt9IK27cjp0E4lruIwiy28ddD4kygmFJZipNi7kYSke3iN+3rdwmdEHvUo
	 4h9i7QRp3ZakjhyriuvRZ39f++9C25fsJQ7ZzNE3Qa7qB9375iY0uZix4NXrBQ1Q33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3Yjky9J;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CC3606A33E
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CC3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3Yjky9J
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b59dfe466bso2477999c88.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013805; x=1796618605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eXUUXTD5xZHpKQvJNL4nHPRzVb16q9ulb5ySZynrQOo=;
        b=s3Yjky9JDiRcIJdlTNM8scTPG6XTVwxGYL/P4uM0s5LMR1pdr/td+CzS4RKNK9+rw7
         QzA2vO1bAGQRnb9wSvjRhe6EO6WNyZErShPQYoi88275vkM7/3AVuT/ThOs35ahT8Q9l
         ipX8QpXvjO9j0duJn533DB+oJPjupMf+yDWLBiJYJMsuhX4bD5lj8TETOg8+ovouWWiX
         eGzfspG0LteeQtQPwivvl6io//VQPrhouSFrRDb5ND2iP5nc/2IBGb1Dqn3zyBRRQcuO
         fqo78SvbEQhC4+qw75YmUZLDgPZOHgmE3KnNgj7vLntyTSkI7kx3FxBvhfHDx5MY8wH/
         9hOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013805; x=1796618605;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eXUUXTD5xZHpKQvJNL4nHPRzVb16q9ulb5ySZynrQOo=;
        b=HNHo/sqrVfZddNz1U0+Gu7Bg/mSCL/quLc8ED/s4YcCtifcl+qAnS2vYZwtQk5K9N2
         YGg8refYAPLDbzORedzDXiNMawK2TBuAoFSuOq0aEyT0ki1dmlFXkOWKAJ4IIDpnD9BX
         K6iBO7pWrx7vC6QNxKg26J/j1SVkKxtjvzhIJiVEDJ1mJwsA/Qqrso4Igdq99c5mLrl2
         koNnN7U/UHj6+GoA4akz5WlYbUqX8vWZsw01rgsx5GoLeI0JML7uwoZ0psUXncxBacYr
         fHJps1JbuLbpCkG7NjHBcrxAVSDqdxCF2GvyGK2BxRP0JmhELzAmvKG9wte2+PSDjbYJ
         ujig==
X-Forwarded-Encrypted: i=1; AL+hErGIs39l6MLowcHgXHRgIv8d8I0YW3KovO2jVVXwGLuaVtAPzBFI44qu2nMMjJ6WnnQiFq0s32A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zfEagIqkyte6gUBdh9CSFhgRt/Th4Mu/AoKNvILmBnOZ1XAfy
	EbmsOvGuBe8GsD8lxLaXT7kS6IwjVrqNnSvKQgGe10/iqwJAkux0F0eSgeHHvSm+jow=
X-Gm-Gg: AZFdTZd54aHYZ7gV4xacLP8IfvYSnBu7SBy+3/2wvCrjEH6ASP/8/kuWJC9WDnJbpcW
	uMZsi0fDW9F40PVYhLL+ZuLL7WZiStl43IVWA+J+pf86q8ZE65BdIvbIlsc1VdRhNX2dTScevv2
	0260LHjHjhJVydYQfuU5OCmSZ5xjboJJIYVvfn45rVmmnpnIMbqPkVax/jpiw9FIYq2cqE1Z6FV
	Ekwj3tb1U1aBdE4zK0GOzfGmyYQCzsGaFoLYkcW74JXPjcsVmDGmbLODeOLCWLe4LesthH434KC
	gRyvR3xEe/eHwVLMoJPAw0jdTj2tIVHiyeTFr6Zw6unjk95SHlU2U/KAaFU14K+ihv3MZY3xY35
	IV6eyYkuWJ0rWt+5KXRXuf5aTArkpFx9gg3D3nczhkUC6aikdNw4466bYgvKDZpXToIkTniuEwk
	ENoqI7BRpsgw1aZ3lgDpooOgKZ43tqIX+ic610Okt6oGK8iHwoxTNB5tI78GvW023tKV2qQI20z
	Xa5LNL5/0xKOe7UTlEANKCYdTeb+sbQBtfPQJKwk7kEW9cpUXgq0w9dRyMrYP0HxeC+4Zmcob6q
	4QgUXos4h6A4xd0HfMKYae+EyJENH3n+nOtOSMfduhfPcK3lNFPW8hmszZ7j1pY0fXGEXwphiVy
	qoxir5MEzSSHG1puti+VF
X-Received: by 2002:a05:7300:c7c4:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-3856c4b839cmr30414117eec.3.1796013805057;
        Sun, 29 Nov 2026 20:43:25 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm90055505eec.13.2026.11.29.20.43.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:43:24 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F
Date: Mon, 30 Nov 2026 04:42:45 +0000
Message-ID: <20261130044249.178335-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The WCH CH347F (1a86:55de) presents its two UARTs as CDC ACM
interfaces whose descriptors advertise only line coding
(bmCapabilities 0x02), yet it carries out SEND_BREAK: on (0xffff)
then off (0) drives a BREAK on the UART. Since 66aad7d8d3ec ("usb:
cdc-acm: return correct error code on unsupported break"), cdc-acm
refuses TIOCSBRK on such a device with -EOPNOTSUPP, so
tcsendbreak() fails.

The CH343 had the same trouble and got MISSING_CAP_BRK in
14ae24cba291 ("usb: cdc-acm: Restore CAP_BRK functionnality to
CH343"). Give the CH347F the same quirk. Match its control
interfaces by class: its interface 4 is vendor-specific (SPI, I2C,
JTAG), and a plain USB_DEVICE() entry has cdc-acm probe it and fail.

Tested on a CH347F EVT board, each UART wired to a CH583 whose
serial bootloader is entered by a BREAK: without the quirk
tcsendbreak() fails with -EOPNOTSUPP on both ttyACMs; with it the
BREAK reaches the CH583 every time on either UART, and the
bootloader's test suite passes on each, 61 of 61.

Fixes: 66aad7d8d3ec ("usb: cdc-acm: return correct error code on unsupported break")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 drivers/usb/class/cdc-acm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 4a0c7806f..665cfc645 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2074,6 +2074,9 @@ static const struct usb_device_id acm_ids[] = {
 
 	/* CH343 supports CAP_BRK, but doesn't advertise it */
 	{ USB_DEVICE(0x1a86, 0x55d3), .driver_info = MISSING_CAP_BRK, },
+	/* CH347F likewise; not its vendor interface */
+	{ USB_DEVICE_INTERFACE_CLASS(0x1a86, 0x55de, USB_CLASS_COMM),
+	  .driver_info = MISSING_CAP_BRK, },
 
 	/*
 	 * Lenovo Yoga Book 9 14IAH10 (83KJ) — INGENIC 17EF:6161 touchscreen
-- 
2.47.3

