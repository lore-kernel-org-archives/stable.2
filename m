Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257482;
	b=trTB1tcTS94qBcwbtJQ/9g+mqV8biHRK5QWhfGQ8H4rldf7fX9EIjtDJsTTraJashRXo
	 5YLR8g30YlYiXTVdfOYnmaYVx1iPIDXQwHKcJttA2mdy3ps80f8cK5cQO2ifvInaJTKFQ
	 MBoIi/YMRMqftQUYYnjSfx7ijnzilbb3JGHO7goFnT07Sfw977kxsoxS0o0pmVUGhhdlF
	 i/xXO4xqz/tdUz2OXupqlmDjEDKothG1+Ip9WS+g4GJBAvrRKdZkSXIeDklD3zXIfOFma
	 AXU1uRT/vbXOzZpzmySa7fa87Bm68TXPuVCjTPF70SB57bzSCx11mSl0mw493l+GP8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257482;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=lqb2KjNVDK4f0/dPe9IVm/r8/qI2M2BvOn5H7Kiefr4=;
	b=Ox+/WZZoLgdlAt000Qv+6rOtS83ib9ZCF4E3hkHQSt2PDrd6k+7vYo9SaerS1g1bB/ld
	 Y1Sh6Jc0pWQin4C1TNMNFTqX9hRuc8ZEPL4v5tKhEteJy/fljVH2WiKV3d5v+A4cN8z4S
	 Uzsa0zwBS6A+/7PI/j9n4R8VaD6KiO+fIz17C1GANSShmN5FA+puuOA0m768zwEXP58Yp
	 yfntuw4NBn8xbXsVaFx/GVUZWulTWbNsI3/UNpH4SZt7o0JXjjEocAsgWT/XGOhWkCtOd
	 qHk6hCcYWjLQWhiTcNPTq7uO7U9O+SbXNvXnP46BGXbdfqlHnJ1aT5hNZWvPe2acoUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=kPRmg1Yo;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A90606A339
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A90606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=kPRmg1Yo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797257481; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=lqb2KjNVDK4f0/dPe9IVm/r8/qI2M2BvOn5H7Kiefr4=;
 b=kPRmg1YoZU42xKJQ5Vd1kTc9MHPnuGZZ40i/YNekGQcKn3+0soH1YbgztjyzA8xSPnuDz
 0ZJKZOPeaCYdFZGKRGlCTxHX9Rx0e0VcAHiP/Q7auB9Jb9miYjX7bBGMQuxlcJJwAOIc4XF
 qeCtBfN7cBVIxtEBmPucT7dEXWn9MOMuQ7asSHn+AoS50Oj7JMlBCpnJKUKD1Uvn1+g1hnD
 LlnQ6Ckgtyu86x9MOTO2e8DlkihsrT/ywbOGgOBQPnHIjtQCQ9Fgk9620P2xye6kaRLhPm3
 zT0duFLaseqkX9KnOb4VEIsQe904p6mwejd2TFtjG+VNuz+dJYf6hDcSqjWQ==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd6lm-FnQW0hPwvgF-bRnS;
	Mon, 14 Dec 2026 14:11:15 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH 6.18.y 1/3] usb: usbip: fix integer overflow in usbip_recv_iso()
Date: Mon, 14 Dec 2026 23:10:36 +0900
Message-ID: <20261214141038.1276-2-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <20261214141038.1276-1-contact@marulee.dev>
References: <20261214141038.1276-1-contact@marulee.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1321796m:1321796ahC1hyf:1321796siQ3T4WcMr
X-smtpcorp-track: osbD5VA_jIDb.WbZpPNw5G8ro.JTc9xQHLI3O

From: Kelvin Mbogo <addcontent08@gmail.com>

commit 1897852293faca4c2be51e0a19f739622f771623 upstream.

usbip_recv_iso() computes the iso descriptor buffer size as:

    int size = np * sizeof(*iso);

where np comes straight from the wire (urb->number_of_packets, set by
usbip_pack_ret_submit() before we get here).  With np = 0x10000001 and
sizeof(*iso) == 16 the product is 0x100000010 which truncates to 16 on
a 32-bit int.  kzalloc(16) succeeds but the following receive loop
writes np * 16 bytes into it - game over.

USBIP_MAX_ISO_PACKETS (1024) already exists in usbip_common.h for the
submit path but was never enforced on the receive side.

Clamp np to [1, USBIP_MAX_ISO_PACKETS] and switch to kcalloc() so
the allocator itself can catch overflows in the future.  Fold the
existing np == 0 early return into the new bounds check.

usbip_pack_ret_submit() already copied the bogus np into
urb->number_of_packets before we run, so just returning -EPROTO is
not enough - processcompl() in the HCD will still iterate that many
iso_frame_desc entries when it completes the failed URB.  Zero out
urb->number_of_packets before bailing to prevent that secondary crash
(confirmed on 6.12.0, processcompl+0x63 with CR2 in unmapped slab).

Signed-off-by: Kelvin Mbogo <addcontent08@gmail.com>
Link: https://patch.msgid.link/20260325103640.8090-1-addcontent08@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Yongjin Lee <contact@marulee.dev>
---
 drivers/usb/usbip/usbip_common.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_common.c
index ba9e7c616..9e878b029 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -674,7 +674,7 @@ int usbip_recv_iso(struct usbip_device *ud, struct urb *urb)
 	void *buff;
 	struct usbip_iso_packet_descriptor *iso;
 	int np = urb->number_of_packets;
-	int size = np * sizeof(*iso);
+	int size;
 	int i;
 	int ret;
 	int total_length = 0;
@@ -682,11 +682,21 @@ int usbip_recv_iso(struct usbip_device *ud, struct urb *urb)
 	if (!usb_pipeisoc(urb->pipe))
 		return 0;
 
-	/* my Bluetooth dongle gets ISO URBs which are np = 0 */
-	if (np == 0)
-		return 0;
+	if (np <= 0 || np > USBIP_MAX_ISO_PACKETS) {
+		dev_err(&urb->dev->dev,
+			"recv iso: invalid number_of_packets %d\n", np);
+		/*
+		 * usbip_pack_ret_submit() already set urb->number_of_packets
+		 * from the wire.  Zero it so processcompl() does not iterate
+		 * OOB descriptors on the way out.
+		 */
+		urb->number_of_packets = 0;
+		return -EPROTO;
+	}
+
+	size = np * sizeof(*iso);
 
-	buff = kzalloc(size, GFP_KERNEL);
+	buff = kcalloc(np, sizeof(*iso), GFP_KERNEL);
 	if (!buff)
 		return -ENOMEM;
 
-- 
2.43.0

