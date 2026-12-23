Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061887;
	b=hAD1aQdhigp8iFjP5dtkbIIg/ULO0ASBoJ5Ou0EhMPTX8cei4Q8sYGfYCZq7tiJ4GLfI
	 hv5mMr4VNiNxnnYOYmTQToAvfcpBp0EI1NChT27jFt9IxPO7PSbG1hrXDXgENNyWkPO7c
	 s7kd8eoXfhmB4PWPPZYVxq9Pa9eNezKofFd1IAzmFerNpoW+ZHdU2fbpYOS/xMp1GzQGE
	 9w4lzV9nIB17UFQssTXqDsGHzyEfzA+zNfAXpQCFqfRhyrsw0XlURnHBcnl/BvJNqTOSD
	 t5EyhtHJrezvCtkLPMOW8tDoXHFGTJMs6NkUhSRElT2vLNioJISl3f7+Je09JfTJI+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RfnDCzeBGDorMenFPoLprouK5yUtqN8OOddqa8oZK+Y=;
	b=NaPnnUdrdgrGepxZB1vwI5tKhd1c/4khpn9ppMn3PC9wfuPSCDXbd6w+VhmukN7UZ0AO
	 Aze8mVWiqI3MVEPSOooAFKa1BivKvBXgUWmsLLgzclJcxQ6S2PHTuT+h+NS/l5tItWCR2
	 fyD5P2z4/uaQGA8tUxG/bAc4Xbc5V4uXy++4lVPRO9dptFabXrORxfy9Z0Vv9r+4ev2VQ
	 KTKSIn3dUZG19lrlDKl81B2AVxIhWufA993EHjwQWPnV/FFk2h0rHezZ19knKdrDAVveM
	 eS9jzSPHd2WeCvb6vPNaj77TN1NV3cdeD/AZBI+wfOmcBoooOKqGEThwl8rSe8ZTtMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz3DO595;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE1C606A31F
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 21:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz3DO595
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so21734535e9.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 13:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798061885; x=1798666685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RfnDCzeBGDorMenFPoLprouK5yUtqN8OOddqa8oZK+Y=;
        b=fz3DO595k8NrrH5oHHOsngmuLnieFj9VFQQJDZ8pwwChg9o2YT0ne0WmSnj1iOH9zX
         CZsmK9TlqAaULddMJRMIiknoXUDPYWyq33kGl9tYygeBL+AU8Lf3LqA3tgSExRwdEMKV
         X57cooDIL9iAkVY7rsc7A5rWSL+XRtlBjhFz1S0Axlwzshq9VRen4ucWpKg3exrA4U00
         YtWjHGF/s+IzuLI0EFl0p2Z2S7hmDpZqqpuegBEQ/voCh66a4ldaRxBvcIswB8Jqao4A
         Dp4gCAJn5XKnOgjZeDhHjJC3rHNx4bvhGzd3INKYk3yZzQfhmx6u25eqJJoxbgqL9kfy
         C5YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798061885; x=1798666685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfnDCzeBGDorMenFPoLprouK5yUtqN8OOddqa8oZK+Y=;
        b=jFaygL5qJfy+nWoBfVxm1C3hehlbt/zieXZOK7ZwkhpNZEY5DF3xJ+SkKFWofXFw6L
         a0LzA5jRjkuYF2k2E5LMnWVZG9C2XXG3g3Ps4CHq1PgrJk/QleQQ8gIHcFryuMr6h9Dq
         7fqGGDxMAo4bc8cxkg3JVXE+HtejJq5l9idNlKaTn01U0NLM+HDaCFbfQE+Rb+lLehyx
         7xKFJLb+yAKcPKVJgSQPq1btzpnWXUar6RkMBNzNe8xRHc6XYlwPVqMT6JVTq8GNhyNe
         ADUE2XC+ZZCMSDL4tddR+tLTLrAJ/8HtyKv/tv/skCSFC4Mn5GLdL2wQVL19KRZAqmar
         /2Uw==
X-Forwarded-Encrypted: i=1; AL+hErHU++ZJoBSsKq85RWjNNwMO5Mi6+v63X1Y+wqpIk7hrGjzeOXeRdQIhOLjBfK3PNck7iDAUZLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY826Ev2Wwy+WKZt6SDMry0l3p191I+aITQSg9x7xr/ZFYXvHq
	CDCJJ/dhFokp/e+RNWVtCddgdCDof7uKLjY/2ZLxGa/nkELattIRgu24gSGH
X-Gm-Gg: AZFdTZdCVqCK13S4FFxaqpoLcx9TKqbE0c2qlHiZVCjLiTfLSFaS5PfyMDtKa66/iil
	tfg6u3fxmRffw6Rq/xzTR0elOhrN7eeUlhijEY3J0aOA2pEyCXxiuQnLXX+0MfcWqPiUV6Borlz
	jC6onH4uPAR0hASyPYz+06AUSRgBrneWv4LF+g1SYeZaFq10EDke307Cs/Fb47O6uHJPvCEg955
	MZ1b5NH4QuPtdKtXVP6o8V2fAD1Tr2URwEqNqIiUkGtASbrWKONtna/s1ebdMPKsr+4tjbRooF+
	VV2byPSGlLxM00V7kvEm6AhoKko7CXBuOC0lY6apT9QuRbsDuxeX9+kMddV66nNE9q4h6GsxjKB
	pjqa4Rnc3tSnhP7FswlbqHrysFWgF0numl2ELRf7julyJcG0MuwBqzpGAMqM0xLzRrAL3T1VS+B
	Y2mtSdwQjckYboa0xWD3Ez/pktoeBB8e/yLS+1fJmW+hyFCjTybDPpvJy96DmgvxmxqDyB/9JhR
	6LrnkLqu139v6aMuYs9P/yPEtL5hPt5eaCN8/osPplBgz1vDOroZiKn58XXNrSGpXjfGJFNS+eX
	TUrX6021CuAplnpY9ku15cppbTP+N6IILhpVBX1kecL90rMzbg==
X-Received: by 2002:a05:600c:34cc:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdcf8c0d29mr115100005e9.16.1798061884830;
        Wed, 23 Dec 2026 13:38:04 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm159562405e9.0.2026.12.23.13.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:38:04 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
X-Google-Original-From: Tristan Madani <tristan@talencesecurity.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] media: ttusb-dec: validate PVA packet length against buffer size
Date: Wed, 23 Dec 2026 21:37:55 +0000
Message-ID: <20261223213755.410532-1-tristan@talencesecurity.com>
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
Content-Transfer-Encoding: 8bit

In ttusb_dec_process_urb_frame(), the PVA payload length is read from
packet bytes and used to control how many bytes are copied into
dec->packet[] in state 6. The length field can indicate up to 65543
bytes, but the destination buffer is only MAX_PVA_LENGTH + 4 (6148)
bytes. If the indicated length exceeds the buffer capacity, the memcpy
in state 6 writes past the end of the buffer.

Add a check after computing the PVA payload length: if it would exceed
the buffer size (accounting for the 4-byte tail appended in state 7),
reset the state machine to discard the packet.

A similar bounds check already exists in ttusb_dec_process_pva() at the
processing stage, but that runs after the buffer has already been filled.

Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/media/usb/ttusb-dec/ttusb_dec.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/ttusb-dec/ttusb_dec.c b/drivers/media/usb/ttusb-dec/ttusb_dec.c
index 825a3875989d3..a2f2ca0fef779 100644
--- a/drivers/media/usb/ttusb-dec/ttusb_dec.c
+++ b/drivers/media/usb/ttusb-dec/ttusb_dec.c
@@ -703,10 +703,16 @@ static void ttusb_dec_process_urb_frame(struct ttusb_dec *dec, u8 *b,
 
 			if (dec->packet_type == TTUSB_DEC_PACKET_PVA &&
 			    dec->packet_length == 8) {
-				dec->packet_state++;
 				dec->packet_payload_length = 8 +
 					(dec->packet[6] << 8) +
 					dec->packet[7];
+				if (dec->packet_payload_length >
+				    sizeof(dec->packet) - 4) {
+					dec->packet_state = 0;
+					length--;
+					break;
+				}
+				dec->packet_state++;
 			} else if (dec->packet_type ==
 					TTUSB_DEC_PACKET_SECTION &&
 				   dec->packet_length == 5) {
-- 
2.47.3

