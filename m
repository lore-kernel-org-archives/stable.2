Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164234;
	b=uUYg6HopHOTygQmISwnBrisWkJTZOTJm4/Fb9ILWLYQ6m3B93R2c2116tpZUV8VBHsD7
	 Rd4i8nhBBvTqOwqN3Lepno/L5LY1wvOmx0CSf37o31sI+uKIFkhotfMK8j/LX/HiKj/dy
	 Los0D39E6SMhx30xiBEktg3JT+aakwbldmbfHIM5cUwlLQhcAm2Xn89OJ5/Ki59t45kSL
	 WGIJk5v416gsu/h3IZWF7Cu4aMA679bc+BOYtYjd4fDK5NoZLAikboF+Ktn4VB0vS4rOq
	 5tEYkvVrhnIDMLh02dYIqlKbcYHAzLOfbHCQ2HZ2THWGj9YECSWGof5wOihJEDlukDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q6Wat4kozzi4VNKwikaapG/o9ILc7D+uUe0ik8CBK9A=;
	b=a9kC7YOC/YnqyuwdexYwMN6AEfXykm36xtRQhrqtGIGwEc3JWC1ObabI2w9zci7p0vvH
	 5B97nhutbqaV2LW2kyWlBkoAv5gYCvBiEsLNaEmY1wTi5bfH2bliDs0NHm/TK2kndUqMH
	 2U0/8YohXmeSl1tR86FrLZlhf4O4csgKr+GTls245vflaZOBdi3Dy7Cj1hg1E+zebeUgg
	 EtB086Va8O2F7z9XUyyREJXyHhYZd0NM4xTI5jwjxQSSD22WwAupoF88VLAvCOOrScAJ/
	 yNDKekbta2wwH6rQYVoY3YoSNDOczCxOTNUEG+Trb18sOkgJJ3cEn7xS0hoMhgM0b8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVKOdT+s;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0AB606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVKOdT+s
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389abda70cbso3114941eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164233; x=1797769033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q6Wat4kozzi4VNKwikaapG/o9ILc7D+uUe0ik8CBK9A=;
        b=eVKOdT+s44+SSJsMtJtfo5pcr7fE3CZPffaezLrdUO/C6cPaE1H2tHsRBv+tp5/cVu
         r4tIQEJZkpTk1CGQ9LGx3IPRrtGibnI06St7YLyotBm2bdv/TxC3hKifTNcm6PZaYTC2
         CJKfefbs0iOjHcVSR/NQFYekgiW6MXFgeNbIM4E/dJ5sDK8+TWTbM3NW00GtbIrMVsPM
         ulQBG42GRW9qIgksdPuX29vvxl1j242zh4kwpOtQlVpz2oO8cSS7y/1PY6VO1QYHEcIF
         23ILPX/Vjb4iraA5nJtG1vbr7esl9NH17jm2plPW6b5tK+eYWMCewCYxwflOh3wDkMWA
         xCoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164233; x=1797769033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q6Wat4kozzi4VNKwikaapG/o9ILc7D+uUe0ik8CBK9A=;
        b=q+QCnNWKs7LD5onAdfu2Tws5Rkj6WffuNQRNBXXIkXLfWXwMX0YYFz41sLEWsA6TrZ
         gAq88hl8Sv6jR9rqDiLWdpKLniirGvBl3RtlbZd9Ze2dA6F9kiLvg5aKNqvXMx7apu6v
         EGgYne9trN8nyGBBdTul3dlV3M4AiSSb/SvlpH7LDK+DH4qiaBLgBpa/Cq2my4Vcln0g
         rw7+B1OAuou3Pb+GdRznBpbiyQjVLyCB1lH07Qs2cCuDHKIoUgH47qYrEVwIuuxRM0af
         z2QyV3Wy3AtjRtwas9KrZINexXJNsADiYnX9QpWJYPBHjHyDFkly+kJNGZmmdYwEUDvB
         x3fQ==
X-Forwarded-Encrypted: i=1; AL+hErGZXBz1QU2GjKSKQ+vIdq/u/ymCWlBhqK1MI3hQWNweAU42dLWJlc83V2rCpgaL1PdwVi5qEtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs2rjr2pAICQV53OqBSYudG7w2UwVVyn4JrnRg78Igrr9urLWK
	lHTvbGx5AedeiGn8zvveAoHjRTYVRtsMAv+VSfTO+iy54TReUmDdqPZD
X-Gm-Gg: AZFdTZdVhfCp6qM7Mbr14MeG8mOndjC3GzRg/GqOkbg/1LGaneNJEYMeoUBSz6lb7/u
	27gucIDMBhnb1SArWk/10qWE2QbY9aPUl4w1C+Gn4b9IHdNJ1xDtF6HGS2cADpQ6R9iJ+1B6wy+
	w2IIkaQmwRznvDQn72LsJ19zSru8W1BkOLdmcF/2R0ctqB2vWY5IrjONSuibvg62KKfbbw81U1T
	z4GvdRt8dGZjUill2sgCTuXiM7d0GhkSI4pnmD7pmOG7EpvgWIuvLYTMCIBJrETQx9KWpFQ3lo3
	brAvampPslhU1krNxljA+K/sWEP++KdWOrw8AuWqWLczSmeCJjsXdRg3QM4RbosxjaC2c66UiOX
	/DKVCgKNwbEPQyJ9ctBY0A/Ehna0sSi/IVbDpilDl1n9OlvyQTwJagAs036bfCaJcrIs9QVM1Pk
	kDnfuIjgszSTYRYmwb7NSuI6uy5dOtxbF+9ddTvqID9RBcMPPX47lDdIv54OHwyFxFdZAv1n1dO
	+hIymL0OqFoVBI4ge7ptBin67cO4EqLi+IIpBgbIPBQvQL7/86BkvTAEZxHzjk8aItEFjfBLjua
	xHVIx1BoidD2MLCPvNHrVS6H2Zz1xpVVcHnonUdPGhWP1IamCO2tjkJknSHgiCsvaw==
X-Received: by 2002:a05:7300:a284:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-389f6370562mr4509210eec.13.1797164232809;
        Sun, 13 Dec 2026 04:17:12 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm17299630eec.9.2026.12.13.04.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:17:12 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	hansg@kernel.org,
	sakari.ailus@linux.intel.com,
	antti.laakso@linux.intel.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] usb: misc: usbio: check the control reply length against the received data
Date: Sun, 13 Dec 2026 12:16:29 +0000
Message-ID: <20261213121629.415179-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213121629.415179-1-vineet789thakran@gmail.com>
References: <20261213121629.415179-1-vineet789thakran@gmail.com>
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

usbio_ctrl_msg() checks that a control IN reply contains at least the
packet header and that the payload length the device reports in the
header fits in the caller's buffer, but not that the device actually
sent that much payload. A device that reports a longer payload than it
sent makes usbio_ctrl_msg() copy the stale contents of ctrlbuf, which
still holds the request that was just sent, to the caller as if it were
reply data.

usbio_bulk_msg() already rejects such a reply. Do the same for control
transfers.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64) with dummy_hcd and a raw-gadget device that
    answers PROTVER with a header claiming one byte of payload but sends
    only the header: probe succeeds before this patch and fails with
    -EPROTO with it. A device that sends the payload still probes.

 drivers/usb/misc/usbio.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index ca3ec1473253a..383bb2f7e2266 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -202,6 +202,10 @@ static int usbio_ctrl_msg(struct usbio_device *usbio, u8 type, u8 cmd,
 	if (ibuf_len < cpkt->len)
 		return -ENOSPC;
 
+	/* The device must not claim more payload than it actually sent. */
+	if (cpkt->len > ret - sizeof(*cpkt))
+		return -EPROTO;
+
 	memcpy(ibuf, cpkt->data, cpkt->len);
 
 	return cpkt->len;
-- 
2.43.0

