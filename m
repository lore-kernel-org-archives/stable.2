Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159292;
	b=bk165QOIHklK+Dcn84EM7xZBf1vS7CJ+u+xjLqW33umqaZ4OKgmkbiaLwNM1V31f0JaG
	 z+DlzS+jjChw47HkqFBWWiEDtptZH+rbU1magGWSpimHgvL4DS1lUYbzJ0xAnAoAUsFrA
	 9Oi7f6eE/401FrwAoR/vuqHFfx9GN5M871tHP06KCDF9INfvJq3WGdS2yUkH32SZtNuGx
	 I34FaFugoKobax1GBCMbBMuCcHFFDxB40HYXi7n2O+K+uG6Fhth3khdANxoT0L5F1w1xi
	 Jr+R+fzpRG80Z9Flx3B0HIVcQuxsk+7WqrmqQYUjIQNKXmPD0kHsoP+Bmsly8hTH2+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xj3lOxRA5Do248/Q/d3aMJu8DPwmBDlamzgzyFxwPlY=;
	b=A/hEF+sQuv/pDFAdscfFy2MtyZ29TaK+3J1j5KgYKCO3D5BsjU3xNGil3oJA5edWyVFN
	 IFTfvlRGubvr/lGW3txTC6+6JrSXyu+XAVl1nwlOz11puyBMh3+ZVhBZSz38i3N2b7oRT
	 H2mENJX2tI/r7s5xfkdxWLskttuuLq91300dBCFcVTnYPVEsaqN2W07HtGJ8aLD0m/gf+
	 RKSIUnl37G8eqaaGmB85Nnk046Q//6UgCl2fsP2epj0BFq8+RNcRK0doIdXCJovNSUbl1
	 6HkI6VXdROdi/D0eSG5hGFWBAtjOsvuBO7wJBFql6iDtA+rSyCPjJp8xltlItBuD+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwV98kvW;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C5F606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06C5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwV98kvW
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so3290052eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159291; x=1797764091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xj3lOxRA5Do248/Q/d3aMJu8DPwmBDlamzgzyFxwPlY=;
        b=uwV98kvWUZHJ9MReIIs6/qku2uFP/L2RiM3YMVlA9vkifCrtlwvacNHCwjwDAuV//v
         dY/JMmuXUgnMf6XFmCfr5SYpFfqYAs0lkZ59wI/jNEaUinYxZFJLEDV4Y/jXo1nn26Mm
         82u/eWPF+7fCqVOQ8s1dDG4D3ArCpxl6s697dg+T3gpZyTlvlHfB8T9OTcinHBiapjqo
         Nnl7agBmLV/n/pe8MplAJKYD8XtturqRcnSpyQkjfdsb06jpXr4v+PFnLJ0VBIT78/1O
         qErKnYnkcWcLk5IPeLc9Z4Y7zT2/hoJRMH1YCLfzcaGW4jrypckesvNaO2cp/mLq6/fr
         zDRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159291; x=1797764091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xj3lOxRA5Do248/Q/d3aMJu8DPwmBDlamzgzyFxwPlY=;
        b=JXu42qrEsQ2PlPzHO91R7rG7KV/RQgeNFhfiy80SVgksPrGf9gbWi4J6ggUks+lEJq
         pM6KQhvuBbc251g0lhbjtNtpLfteVy/O4GgRV9epgbG0clq+JMn+P8ucaMKKsiqMcvFZ
         OtGmuCmqxT1TbBj2xFnoHeIKp7/s4JlZIHbqEjlTQGcakBBZQYWELrrNxMq2npHE8lVP
         +NnblmDUC1/7M7q3YXe/cgcMynGtLlNPqyTUeQ97H8ZOTDY/8KYZKXrWS0vkLCuesQHH
         fSnBdpkc6tFzVYyXPsKHv0hzmiKHSlHaWCiaYsjFCOE9tTMNCr9E147AK5nbvqYIScbU
         yqbg==
X-Forwarded-Encrypted: i=1; AL+hErFygKQizmEU2CFzApvBORbci/nixQ+ZAi9U5nQBXyA0VRoCdhOaVcyRVfaQYA7igoYgqHBzi34=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/2NmODowomi72D2IEJK8jOnkKiOCsjFcJloo6cmDXMYSeVa3D
	I07YeSeAzFTzz4lC3HmgMcdZ5J+JParMc9zMQ6h+ZuxrETi2p4gaRg0Z
X-Gm-Gg: AZFdTZcP0l+XOFevh+9Z50xYZFxXUa+u9nWDZnKqHGgXZCtr0/lfVut70ZejkPSPsN/
	aZ+FQYsMYtjaJ7mKxbjpWgi1MioosZuDODt2IIcI3a4y3Fgi/XfpqASsBD6LZv7zlaEwh0N0wZt
	wZJ0Zk0FU3J1uv7ZStbEiKQOBLOAjFUYl/t40fzd/9XZoNPolT0mPyZmIdNKBrEnMXrtEHuLzCz
	KgisPyo0/q/UCEOaCw/MGyxCPuWmYCOyx4/JSMPP5Rz/t/1mwuHCjHIuvOmF6DDu2AmTk7xpg2R
	AHoUWEeSYXQq3FY5QbBUSpOfXlyZBPkrNHQMB3HeDoHpqtzfG6h0/DbeJz1aEgb60aX2BkOCSxG
	EmsSEe56CbeYyXGbzfrAdrkXkK0O5HROagjlhiXXcc9WslKWhdv4WhMCmkAaWFZVjCk7oZsnu+4
	ZWW1wqES5Y5OHl6FxM5LdoDchA7md7KVZ+wblMyTM/oeyu6jKILYO7bran07v6rIjBuiBoy7ks0
	QHVj9lrIW7C5kcNX7iMm0YDdIDpkt7havvX/VdCoPAe2pdecpZ1SLJhINBcXe/r591eGkzON2My
	67VLlLNIsvH30elHI2GFdVmDFGshh4U12aKYPSn+
X-Received: by 2002:a05:7300:80c7:b0:382:c1cf:163b with SMTP id 5a478bee46e88-389f641ba15mr4445332eec.32.1797159291247;
        Sun, 13 Dec 2026 02:54:51 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm21046356eec.19.2026.12.13.02.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:54:50 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	hansg@kernel.org,
	sakari.ailus@linux.intel.com,
	antti.laakso@linux.intel.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: misc: usbio: check the control reply length against the received data
Date: Sun, 13 Dec 2026 10:54:27 +0000
Message-ID: <20261213105427.240866-1-vineet789thakran@gmail.com>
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
index 7b5f8669aee3..53f7a7939a57 100644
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

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

