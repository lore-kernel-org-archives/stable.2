Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426187;
	b=TewAGz5BDeWWvX9j4jXid03WtBOQH3GIbVDxqjCtmQOGRsCmh66VWBl/szw/rs40Qdxo
	 p+NzwkDlrx1pAybKb/Em6Ho42RBRL4w+IOT+0zEgmey//An0dURhqpWcgtMP+TMfHdxot
	 qTSK7fwif5WNl7tHcnqLx/yC7E4JUU0SLRm2dL4Wxw8QJPiK4dpeKMQ6pSTNWObgjtZG7
	 DBKUP3jSLae2YpYFeAF74M32IZdAVCMgQvuxKbDOzLfq6LFQoqCEU0PBDkXJw3IRmg8dY
	 zXtfiHjXIkjYyVX6molAhh4NF6VwSaBukMnc7jhmkxG3RdcDHfEY07S51y9BnO3UV2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UlBBbDteGskB8VPcza3jxR0D/8gEABvcwG9XWFAwSyA=;
	b=dmPRm8MMsBf7cNiSnRCXfdphVHTHfMRXSThLI8uYWCq1gDcJqO4I1xPBR6cJ5DEYUp+A
	 WRq5FXO/UpaWtLXaXwYIvgtglXJ5OC1DExR7USEGVcToKQDaJFLWamr5e3l0rPXePrYaJ
	 Ns7EEQq/m923S/CuHKqIqz8y0T+8vrq7irUokSwJBq3PvyryGksef5VaYAe7Sgcdz5m3W
	 BiXx/klxklhOBQ+OXY2tEPjtlBxW2uM1U2kvnNkpMghVbF5xMs3sWroO1LsCC/0zBr7+Z
	 nG5MWPIDW4xE4gGnmNn5NfnnfwtqrUcqqRnYrlaVDeUouThF7RjioauZRiwRJ5WZvMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=beyondclick.com.br;
	spf=none smtp.mailfrom=beyondclick.com.br;
	dkim=pass header.d=beyondclick-com-br.20260707.gappssmtp.com header.i=@beyondclick-com-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WnSXHfWj;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B13E606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 02:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B13E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=beyondclick.com.br
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=beyondclick.com.br
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=beyondclick-com-br.20260707.gappssmtp.com header.i=@beyondclick-com-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WnSXHfWj
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so8644392eec.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 18:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beyondclick-com-br.20260707.gappssmtp.com; s=20260707; t=1798426185; x=1799030985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlBBbDteGskB8VPcza3jxR0D/8gEABvcwG9XWFAwSyA=;
        b=WnSXHfWjXcyBs3bwCBd4YgR3dlJ7frVngTYtdJUL2I+0hQroSGuG/H9xkykAgYv/wk
         SRfG1d4znDMlbCNYeaSGVv2oaZLp/vwe+R2bLjOE/5+DK5aUF7GVw2oFNE8owOyyw9KV
         ScFAcSP8kjVdoFTNokATvjtSM5dXqB5AQaiCSJnHCwIWc3cDhmrjbrsJU0eFC7CqkYwp
         CNhfV2nq6GfoZ8NBWXiWC16n5t1eF/zCYaJwoDT1v/Ku0w2UVjLQ7A9+uAG0bf5G+QwD
         Y8ldTIwq4Nyyg/kJvh1uov1pm5x+uqm6ZglywteUOmBGSUiUaSbBRJdjP6EfgkdbMb9i
         kl1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426185; x=1799030985;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UlBBbDteGskB8VPcza3jxR0D/8gEABvcwG9XWFAwSyA=;
        b=z4wdNRzgeE5j/5X3QzT9IVWlZhz2IsQEP2pRv5RzzeNZ0wRo/ewoJgtZoGzC+jelo3
         9df91emStSdZcoZf3d2iIbgMpGzU7OtLUJotkTz2UdnFt4HT5kavnFF9PGYUEuFDRLri
         +IT5wbHHHbIZa2pruIE7rILhJPjHjkunGnn4IXxTA2niG3AjigHZCEhnV3kk9TuY07pl
         91kKiWSMzizjzXK3yYiYvT+GwialHE6kNXOMMyEHkjCf0yped55KFy6COTKFWphVemS7
         7hgTAqQ3j2ZLcE62uAoVs7i2uJgw9UJLDLqj3JJA8j/UyWPDjYn+XcgFmpkvCj/B4Xo7
         6ukQ==
X-Forwarded-Encrypted: i=1; AL+hErHQkugZ6JjjS3tCpk3AoiDRVzdyFUFMURT9mWD7bzbIow1rlubAto27O8IGG33jSjh99Q58XBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnawQeuYa2/sQVgteqzqIFnYJha7U/qy1EuSVeT2S3MiQurR94
	/hzSOzck24GevG6/vL0ES0w1d9+A+b+FL57H2BpNX8h8a8ONSqBceCA/KEjqzUGKqZM=
X-Gm-Gg: AZFdTZdleOWcQgOqjgXGiB/HZdz+P7J78ePDHD8eeO4+H6wsKo59mWKHdOXUT02tDHM
	VlVmO5VMl0Uo/4XLoFz8c4fx8ETwIs0N1ZiZkyGf/Nhep7ppWvzk3xq4Ht30nSeRxShec6CCLMU
	7513OhDTw/Ho0bNed9RYQ4URjn8ln0/wu1HQXkNZnX60nOsQzvk8qKbmUwS7jJ17GOzr1C+r77A
	kvVUt1EP6r0MDEUa/56Bs+S/a1u109IZ8ghSKQUCBcOj83R8TmTC2RtmLhYse4ZU+MuiqNsFaw2
	NlFE8mgjVWE1xSF3DDdM2ymMaN1+P7QnaUjZ3lFvX/D/yYpsuUOgFfAs6YtPH4VYd4XD2C7TYYo
	M8g9o4K/tSu2hNHUQZQI/cD6Ve7OLPvMBX92IZUdofxcOFNwki2u+uV6K7hql3vFAg3E6YeU3Wn
	guDNpRNthtnyLoE8xyZF/hzEUz9Vr7Bm6D5FAO+u7O7rxYJ0QeTCPZBiZObpI9XGXh0UC6pEXcH
	ZWQBCCZJR5srH4MpFEOo57m9lkZpubd+Bgl+6CAFrWFhMUt8zyMu35qvhvrjdnfPf82vu3bMASq
	pTpwZy0FzwXB96XjiLJdIcRWGBK8mtS+LLddLOv9Qa1MJBg1PAmc4ilgxdU=
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr28478474eec.20.1798426184851;
        Sun, 27 Dec 2026 18:49:44 -0800 (PST)
Received: from HAL9003 ([2804:14d:5c7c:306b:1a50:81bb:ff87:68fa])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm77050037c88.9.2026.12.27.18.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 18:49:44 -0800 (PST)
From: =?UTF-8?q?Antonio=20Carlos=20da=20Gra=C3=A7a=20Mota=20Dur=C3=A3o=20de=20Souza?= <acdesouza@beyondclick.com.br>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Werner Sembach <wse@tuxedocomputers.com>,
	=?UTF-8?q?Antonio=20Carlos=20da=20Gra=C3=A7a=20Mota=20Dur=C3=A3o=20d?= =?UTF-8?q?e=20Souza?= <acdesouza@beyondclick.com.br>,
	stable@vger.kernel.org
Subject: [PATCH] HID: multitouch: Keep latency normal on close for PixArt 0x1336
Date: Sun, 27 Dec 2026 23:48:32 -0300
Message-ID: <20261228024832.39838-1-acdesouza@beyondclick.com.br>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uniwill touchpads have a built-in gesture to deactivate and reactivate
them by double tapping the upper left corner. Commit ec3070f01fa3
("HID: multitouch: Keep latency normal on deactivate for reactivation
gesture") keeps the latency normal on close for the PixArt 0x0255 and
0x0274 touchpads, because the gesture stops working when the latency
is set to high.

The PixArt 0x1336 touchpad (ACPI UNIW0001) in the Avell A60 MUV, a
Uniwill design, has the same gesture: the firmware consumes the taps,
sends Super+Ctrl+F24 and lights its "touchpad off" LED while the
Surface Switch is off. Once userspace closes the device to disable
it, the driver switches it to high latency, and the double tap that
should reactivate it is mostly missed.

Add the device to MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE.

Tested on an Avell A60 MUV running 7.3.11, over 10 deactivate and
reactivate cycles each, with both of the touchpad's evdev nodes
closed while deactivated:

  - unpatched: the reactivation double tap never worked on the first
    try, took 6 tries on average when it worked, and failed all of
    10 tries in 4 of the 10 cycles;
  - with this entry: it worked on the first try in 8 of 10 cycles and
    within 3 tries in all 10, about as often as the deactivating
    double tap.

The investigation (HID descriptor and feature report probing, evdev
capture) and this change were done with the help of Claude Code
(claude-opus-5-5). I reviewed the change and tested it on the
hardware myself.

Cc: stable@vger.kernel.org
Signed-off-by: Antonio Carlos da Graça Mota Durão de Souza <acdesouza@beyondclick.com.br>
---
 drivers/hid/hid-multitouch.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index 9587465c1..5041d7be3 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -2680,6 +2680,9 @@ static const struct hid_device_id mt_devices[] = {
 	{ .driver_data = MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE,
 		HID_DEVICE(BUS_I2C, HID_GROUP_MULTITOUCH_WIN_8,
 			USB_VENDOR_ID_PIXART, 0x0274) },
+	{ .driver_data = MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE,
+		HID_DEVICE(BUS_I2C, HID_GROUP_MULTITOUCH_WIN_8,
+			USB_VENDOR_ID_PIXART, 0x1336) },
 
 	/* VTL panels */
 	{ .driver_data = MT_CLS_VTL,
-- 
2.56.1

