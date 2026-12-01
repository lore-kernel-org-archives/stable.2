Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090879;
	b=3o6eHnDqKfDXOj89wcViP4ug98GyIlTlYajLL/NwY28r+bSEUaZJBTAzGP+nrxnf3a55
	 G9JByUKbR8/3KlmpIRMfJYi9i0YX53FQooN/8okZ6XkPK6+ineEFvOt8EFBWM+9nPKWjm
	 CAJMExBgU5r0BMS7WkpQuBrZSW0z29qSmidvf75HKnAJd0VlD/7mJ4klNxxK1U0K6cHHH
	 XJ21Gh0SoGRTi1yKtPSqHNjOv1ACIV+jF74szghM+pL9z8hGMcEB+hiWhgFt/xe2f+gRu
	 VnrvketxjQqtNmxsbSOjRRB6OdFf0Wycvm1+ywguUVgf7BrXd9d3zUeJ3+Qta85diWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=scTQFb12GSt2pJtMfnXbIutuDG+N8VrXLzmBqsVIVak=;
	b=rnB3x0+U2QapF1zSP7rtvbxBynOpxSSvx7ciqMcSVKXN6oImIAOfUIYTifonNv6pD6Cu
	 +RvP8Hp8IGwEZVKPt6fMLTr6sIAaOSVOHyp7B37yEzBO9ViO4uwkJki6Tb+GP39es5QgJ
	 5ABLmlpf6byH77GvafCQjeCTsVEOK4WjSWAohBFXv6aNjp313k38PSY8GImhf2jwB9SH8
	 lToiY9aoqURJaIjCyo8/EBte1sZhmZyM7wCyyvUhcdcLcDWFghJrMu08P3GpecSHRmCU/
	 We2Lyo7A/HmqeSe8ftnvBD/9tkW8GtaoN8F5gnOAK9mIXxVBcyMhbpjw+3NnYe2Ikjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkF241rk;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F719606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F719606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkF241rk
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1823921b3a.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090878; x=1796695678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scTQFb12GSt2pJtMfnXbIutuDG+N8VrXLzmBqsVIVak=;
        b=PkF241rkUF4i6RMAjZcZVx648SKRcbRo/YPBkv+guFaHlUctUpFZDTA/PIg+0TydwF
         3o2HkMPRlNcrcA6H4hwt3pUoR+Hjsql6th9kRipUqK6TPJNjBbFBSz8atJ6aIrse4glQ
         5PnQyZCBeeWK9XJt2LGe+YwNZfDWTaGEG/DnoucHPFPjJg4VhAc65jiRBAUUzOEGz2ki
         W1sXPzqSG+vTuPaEctxsfV7TSlmr3R35SsS6404m/OGGwRQQ6YRn8G5eNabJrNebXN22
         QpJQi/97nEMTJG/p7osYuCHepwawxt4V+m6eROkqvgWdHctd/m0mpDwVqHn39fBaeg4l
         coTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090878; x=1796695678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scTQFb12GSt2pJtMfnXbIutuDG+N8VrXLzmBqsVIVak=;
        b=b2nrA+M1Zsf31e3CxmfLNX/r3aC2CuBFw+d+kTYZrHBWzdI2nM5WjYA5dNygIuKfFI
         lfkg38cX6244IGshZPwCuds4Fq2cxV08XYqmMntczxBSIFLX2zFOcEPTHKOpE/54oL4I
         PxYko/SlxXi+d928ahLEU/1ufbEZ9AUsXckkLUnaDFS+G3YnQCvQuvTVbdau8TmW7M08
         Y1/AuFaA2vesuiV3xN+KaP4ux6hXahnDV9cw9mRGNq2xtHOAlsxacvntbhjDsyIRoovk
         wLnll6Z6n+2qFTJYawGO+4zZU2u6n5oafNRN8Xj9iWpr2+fhp4IjgUBEnvIlwTopMubi
         cJKg==
X-Forwarded-Encrypted: i=1; AL+hErFMQUmgGljJt2WyRSPucGpLNHkygC2r8lcB9TVMosnfbnRljcdnrGs3QiVcTjx96Sk+F7QiehE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/f5ASm6qa3k/3vmTEZsEXhYh73b6E5+6CbPP+YEj1Y9yk+DqRd
	Ns2QxtS/0ELnGWzGTqHRB5i1Vnp6Waddq9X44oyJhYbQhTRCkWIxurWh
X-Gm-Gg: AZFdTZdCkUsJzdpQtA5+5Fa08AcNi0++7UCFbb6/ZtbkpC29Q8xs0D30avYZFpBVJK9
	mE/KDiKEZg/KwtoJ+nXshZcVGricVU2Dp88iYNHxJnUXkeaCey+i72813FOWFcr1VWW3R4wpP0M
	p+W5MI3BnP971PC7HZ5yiHH940Wm2WsTRVH7BiRzfwAOf6njIUOLlP/RwOVpLN6gSL/jMCY7OiF
	h3v2WPbcH6HxRbdn0cR4Vzf2Y7/izS4T4V349A4yHUsuxldEfK/tn2Sm7Nit0zD8Q64XnA7bTEk
	nXl/kso4bd3440RMn2oH8WFZBQMA+fkP4takvqr7ZOdiIKuDAhTrUoClSRXHgPzLPs2MuBDC5FU
	SovlrtRxC6ufhgbs4XS279Jha5SHS44AK28v3/U69kJ3h7wjolfoSkgLIXAH0+quNFX4V6Quw/C
	M7OceFpyrjvFQNjiJJ4M9RMs/lRWwDlEO66HRAsp8HAXM2G2GDqOQRqWrG+3eATxYv9oYzc4/TH
	ti8ogh0Xc2S2nTiwENMtI/qW+nbYkBbIzk47agXxQwOOKzh+KgzKRHn9zZ39qrHNxY0FlnuoKWC
	yb83VyBLKVwyKsqW6dVh2KvncjO09Yy1CvwQi2Y15/dAbkAFwLAJ/IKbMAQkUX64hppqylYgKHo
	HBYZBNgt6UHijQFHEKPzryLI733PX2N1zZPKxNdObOedDat3ut5H4O6ccgQcjP3Nw0A==
X-Received: by 2002:a05:6300:404c:b0:3f8:63f6:c8cf with SMTP id adf61e73a8af0-4014c051a43mr38285838637.55.1796090878376;
        Mon, 30 Nov 2026 18:07:58 -0800 (PST)
Received: from sanjays-pc.govzhome.govindz.co.nz ([139.180.95.49])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c38sm19147806a12.2.2026.11.30.18.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:07:56 -0800 (PST)
From: Sanjay Govind <sanjay.govind9@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Rosalie Wanders <rosalie@mailbox.org>,
	Sanjay Govind <sanjay.govind9@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] HID: sony: handle RB4 PS5 guitars that do not report a battery level
Date: Tue,  1 Dec 2026 15:07:04 +1300
Message-ID: <20261201020704.3545243-3-sanjay.govind9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
References: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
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

Rock Band 4 PS5 guitars report their battery state in byte 30 of the
input report, with the charging status in the high nibble and the
battery level, from 0 to 10, in the low nibble. A level of 0x0c means
that the guitar does not report its battery level, which is what the
CRKD Gibson SG and the RedOctane Games Gibson Kramer always send when
connected over USB. SDL handles this level the same way for PS5
controllers.

This is currently decoded as a discharging battery at 100%, as the
capacity is clamped. Report an unknown status instead whenever the
level is 0x0c. Keep the capacity at 100% so that this does not cause
low battery warnings.

Fixes: e4bdeaef0351 ("HID: sony: add battery status support for Rock Band 4 PS5 guitars")
Cc: stable@vger.kernel.org
Signed-off-by: Sanjay Govind <sanjay.govind9@gmail.com>
---

Notes:
    Tested with a Gibson SG (3651:8600) and a Gibson Kramer (3958:5600),
    both in PS5 mode over USB, which always report 0x0c in byte 30. Before
    this patch their batteries were reported as discharging at 100%; with
    it, they are reported as unknown at 100%.
    
    Built hid-sony.ko with W=1 against the 7.3.6 headers, no warnings;
    checkpatch clean.
    
    The patch and changelog were written with the help of an AI coding
    assistant (Claude Opus 5.5).

 drivers/hid/hid-sony.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/hid/hid-sony.c b/drivers/hid/hid-sony.c
index 50f5ad6bbeb4..7a25f5acce88 100644
--- a/drivers/hid/hid-sony.c
+++ b/drivers/hid/hid-sony.c
@@ -1159,6 +1159,16 @@ static int rb4_ps5_guitar_raw_event(struct sony_sc *sc, u8 *rd, int size)
 	charging_status = (rd[30] >> 4) & 0x0F;
 	battery_data = rd[30] & 0x0F;
 
+	/*
+	 * A level of 0x0c means that the guitar does not report its battery
+	 * level. Keep the capacity at 100% to avoid low battery warnings.
+	 */
+	if (battery_data == 0x0c) {
+		battery_capacity = 100;
+		battery_status = POWER_SUPPLY_STATUS_UNKNOWN;
+		goto out;
+	}
+
 	switch (charging_status) {
 	case 0x0:
 		battery_capacity = min(battery_data * 10 + 5, 100);
@@ -1178,6 +1188,7 @@ static int rb4_ps5_guitar_raw_event(struct sony_sc *sc, u8 *rd, int size)
 		break;
 	}
 
+out:
 	scoped_guard(spinlock_irqsave, &sc->lock) {
 		sc->battery_capacity = battery_capacity;
 		sc->battery_status = battery_status;
-- 
2.56.1

