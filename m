Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133649;
	b=TLMSNDS9XHlC8NImgsF54njEdYjfQmcielKW3uU1d9CZ0AiEeTQJKTCnnKIOONc24rv7
	 zdlUT23ep+PsDKulld2IwkNsh20cqi4tL+WJZvTCKzlxTKpEYH4mAZjB2kWPgzM1E8bY7
	 y3Dn/svK0WRCbTO6nXm/mUSseuyAP6JxCSgBYQYhm4wZFW8T1fJ8rAkoALGVMr2jyoeI1
	 ve3nHR345GOvtrJAOARC6tSyoTpLqLla7DijUKngqgVLqAOoq6VxnLXRadBKr9Z8T7e6x
	 9wYqzqBJXkZXLx2ke3kzSNWPJf1sWReFkBMrfoldTPSTWMniHi8U75ramdAGdn/Vixw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133649;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=evO9BUVVJBQs1a4fULeOjL/vOFGlgUbxucsC01lum+M=;
	b=Ck+6sSjxx9C2gR33J5ZPye1hVX9A6puENaEMyzF43+IFvuZgwWcHb2O8aFQtB/EKzEWi
	 uutI6uJH+mISY54ZO20HAQFdycjbGD/yRRDyRtH5zHlOL0pCzUwMKO/pkIbm7crXjFdCy
	 IhTf+Weukf70vQLK7A3z7LAgEFfmGDTt1v3hsrjOwo1H6XnQM76a5mkfcXvAQl55fqwog
	 li91IhZgy5n7+hqDiyB5JPUaMzONAcr/EQiTcmXf9DmnylEwpTO5u8HH+JFkQBzekU10S
	 R8WapdrxHOq0ptynKd2SemAgIwh/+rXzn4OguuH5Yk2nEPndpM2plud5aIiPojlfGSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cHNXJPsI;
	arc=none smtp.remote-ip=95.215.58.6
Received: from out-6.mta1.migadu.com (out-6.mta1.migadu.com [95.215.58.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3898C606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 17:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3898C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cHNXJPsI
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yUJeEVNqVp8zjV7iiFsNts7IJAQ2kLmmGI2pTrMqdPQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798133647; v=1; x=1798738447;
 b=cHNXJPsIxcj0Xwk9mlc6xcWnOwo7SoTQDFUQiSMcHOc0Dz3YH9Z5+puj28i8vzOZ0io8UaLP
 tCPBmjOEc+OflB5a4qVOGCnQQsNZ1rBTZJj1CAPzeabv2tDIT/lCzmBG+vixgt1bTQzX6wyMqUP
 W335SSRhZnWJmoN/UqpYMXA8=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b1d304a608ce87ba;
	Thu, 24 Dec 2026 17:34:06 +0000
X-Mizu-Trace-ID: b1d304a608ce87ba
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] USB: core: Accept 1-byte Device Status replies
Date: Fri, 25 Dec 2026 01:33:29 +0800
Message-ID: <20261224173342.14067-3-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224173342.14067-1-cheng-yang.chou@linux.dev>
References: <20261224173342.14067-1-cheng-yang.chou@linux.dev>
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

A SanDisk U3 Cruzer Micro (0781:5406) answers a Get-Device-Status
request with 1 byte instead of 2. usb_get_status() returns -EIO for
that, so the stick is disconnected when it resumes.

Commit 46dede4690bb ("USB: accept 1-byte Device Status replies, fixing
some b0rken devices") allowed such replies, but that was lost in
commit 15b7336e02d9 ("USB: simplify the interface of usb_get_status()").
Accept them again, as the missing byte is reserved and always 0.

Fixes: 15b7336e02d9 ("USB: simplify the interface of usb_get_status()")
Cc: stable@vger.kernel.org
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 drivers/usb/core/message.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/usb/core/message.c b/drivers/usb/core/message.c
index a738d03c23ea..4fd25c55def9 100644
--- a/drivers/usb/core/message.c
+++ b/drivers/usb/core/message.c
@@ -1229,6 +1229,20 @@ int usb_get_status(struct usb_device *dev, int recip, int type, int target,
 		*(u16 *) data = le16_to_cpu(*(__le16 *) status);
 		ret = 0;
 		break;
+	case 1:
+		/*
+		 * Some broken devices send only the first byte of the Device
+		 * Status. The second byte is reserved and always 0.
+		 */
+		if (type != USB_STATUS_TYPE_STANDARD ||
+		    recip != USB_RECIP_DEVICE) {
+			ret = -EIO;
+			break;
+		}
+
+		*(u16 *) data = *(u8 *) status;
+		ret = 0;
+		break;
 	default:
 		ret = -EIO;
 	}
-- 
2.56.1

