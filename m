Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034010;
	b=2BVHcuY/FNQteGEod+QDruIHbLlEE2TdeckxKgRxPHhbO10wEIB1bZttRnSQaTFI1hUX
	 obSshy7B4AQbhKdE2CRvdK1SKTFd9WZ7OQQemyGa+aPM+m6pYNIkBYm10XUe2KCzXieBS
	 G1EvoCZmrEZ2lEPma2U9bdQr+sTQKUKi3HuR3pY40hPGpIkddkhkkEDAW9gJ2PMyDcnWy
	 nd8v4AHFzfrf4um0B4miGnNJiZXn0USJBSpwRVyF78pH7xyqN9kKkDnKOr5lqfjf46ks2
	 RXZ5ttTvUo33Oii83wYafHqaphTiOwSTKAVYkY/RBQUlCem/6WGEwTuBh3fI0Ts6c+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1RqseKIqXC5c55gX5nCpMagTjYUptqREs8umubRXzxQ=;
	b=SURdsF8tnutE1rXzYD1Er9ymXZk83rGpbz2Ohgm3AHxlA3my64xzS9ny5EkMPWs7+Gda
	 mA3A0C4TqKTYk3O8xHpGYS4Vy6cnNPtWg6SEk/C4gwadobVOvxiqG6CkvfHro1dWtkK3E
	 PHb3pMKazOIv4OzYvPLX8Z5UZGmtVRrAgmKGJO8+Ep8qGlQgITnT79BLwvuyzVYYUSZpu
	 rzPUj+kZSUjK9i7/BucKviQFNxXJNlIf7swgy/fwykZvO0exYQYTx2eblMl8QQ7pS0hpk
	 x86lvaA6yAHzGs8hTDfVr8QFui/do5lE5CJF4MvmPNP6ub3R/1gdQwHhmVZBHWQQgow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IE+D6KP8;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB06606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IE+D6KP8
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso536912f8f.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034009; x=1797638809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1RqseKIqXC5c55gX5nCpMagTjYUptqREs8umubRXzxQ=;
        b=IE+D6KP8JLxlF0oo79NHEKqOeRazdNNBtGbrS3FWNJtr5kk/X9/VnlrHFe9wx4CzG1
         EslkFhbB6f8e5TDUJ5VZT8XfOgiCQLhpwlFVzC6abJwiZhRYjhn01eCBuw4sxqTc9ZGx
         aVVX0VibJEMQVmLOa5H5qBdBCJRTuFfjVqIR6q3r5T6Ni0fKYINussIN8bviDYmRWkgf
         0K1rIYwFEPhV3bFSq8bMWAu2M++TTRsH6Gpaw9SV9cYP74wFK5jhvreO1JNSAXikFz3s
         vygrvgTkXtC9cfdb/l/xirFvywOcxdj/ISGxxcFJNu0t8JXrHshHhu32inMQ9qsONruo
         Y/Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034009; x=1797638809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RqseKIqXC5c55gX5nCpMagTjYUptqREs8umubRXzxQ=;
        b=BUesAStjk9hgDoewWfE8ecWvzSR4/Gg9/ae+2u3Ts9S24AMonMKVpvsScRlEVEmmDQ
         sQX7g6zzGQROfPRqak/kZ8g8oXlKDtZqjfPEzGvYD1OSBDhCzbmgZ+iEG+n82pDMZ5fa
         JggEIUEF8Ls+t8xfbtT0TFqUrU7oNfCBZjZ+2Fiz236aAOJAULz1pzheqw2ed5sZCQQw
         ytgN2oVSx/JI81dsSF/2UMoLFEa4Qg6Fl3OjGNRF6DqCB3I4S11AOrPuBMYMrCBOamy5
         KOahl+yD/mRCjY1/0tQJ2CSXdKkN2KRAL9EDYjv0ZFxYj5jLFqLLD6vZVcs2usm3KaUx
         +O4g==
X-Forwarded-Encrypted: i=1; AL+hErHeS+qoBTd6jYt7DYFyT27ik2OJWjtGRCTJrq+yPRdMMc+I29FwN6WCmvfjFmD67OKy+0ZvB9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4aEtV0cUnpWF3g7MYR0jVcua81P/Uhl5wMYQVO64NDkumL5H/
	La7zbQovwc+UA1d8nZvIwDezYjjIXz0j0NHshtXhd3YKL9lb0+wLTQZE
X-Gm-Gg: AZFdTZdKYq3w3Lk+f6EcylD+z11iio0LCpClZKPAK47aGAsMjOo3Fkpg/v8TIJqloHN
	ZLjYKHLisj/iWxmDWWN8feYORS45TqYKQSCV0yGcJo2DpNJGiKyxTD3WMRlAJcB04uvjR/pbQq+
	Ubx+O0Yld5u3iQiFngur8Aqmr6uo03vcvdLPQJ9UqWE1HgXwEM15JK3iOaWN5so6JUu0Xxx0WPM
	SPyNsfazUzxuvGM9XI2lyjvjNu/KHNMU6CXD6UqfLEy5oAvV1GcYtCRgfsJngwdxgQDdqGzQCnF
	w7BxWRgfCMF2+QVuyxqzTvnTzGHuNAJQOnimwa2VtQHOuCw6h8IUjh2LjWk8zWNShReW05xc8o3
	fQKGgsKb8EPPwgcYobrSbkmui2Pg9if+/7e1eCvBIOfT5FyI1p7oj+Y6AYtxD58S0yQqPCVT6jv
	bVnQNDXvrUxl7xDSS06yQXJB7vhdq5/aDfUKzz8BxW9mCywFDdRfpUxw1FD2ER9dOgcRqjLCy1J
	YXPkpuf4KWpCgipzHMneEYRRbB+SpnGQ9ERkLSR0jQNdVGqzrOSWrq1gRMi093I3S+RXsvZB5Qt
	XE1AdWkjrl1rLzWsepne+cm/maa8iOvU3aBeFkN/AoSy+ismgj4WwbVOQl849j2OVwEl+ELuF4U
	EDBeerUHtTdke42OWOsCW/uX2VLOySQrOQJL/q3BdT2KrFz4dOCk9LcLkg+lv
X-Received: by 2002:a5d:4fd0:0:b0:4a6:c3f:9d22 with SMTP id ffacd0b85a97d-4e4e809eb5emr309627f8f.39.1797034008668;
        Fri, 11 Dec 2026 16:06:48 -0800 (PST)
Received: from cheshire.cable.virginm.net (know-16-b2-v4wan-165878-cust1069.vm29.cable.virginm.net. [82.33.36.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34253313bsm7737443f8f.40.2026.12.11.16.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:06:46 -0800 (PST)
From: Andy Taylor <a.taylor.4086@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	Andy Taylor <a.taylor.4086@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: atkbd: add deactivate on IdeaPad Slim 3 (14IWC11)
Date: Sat, 12 Dec 2026 00:06:36 +0000
Message-ID: <20261212000636.4321-1-a.taylor.4086@gmail.com>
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

Without doing this the keyboard on the Slim 3 14IWC11 (83RQ) is
completely non-functional. The hardware is the same as the 15IWC11 that
was already in this file.

Also first patch, so I hope I've done everything correctly.

Cc: stable@vger.kernel.org
Signed-off-by: Andy Taylor <a.taylor.4086@gmail.com>
---
 drivers/input/keyboard/atkbd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkbd.c
index 019cfa855..c764496b0 100644
--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -1943,6 +1943,14 @@ static const struct dmi_system_id atkbd_dmi_quirk_table[] __initconst = {
 		},
 		.callback = atkbd_deactivate_fixup,
 	},
+	{
+		/* Lenovo IdeaPad Slim 3 14IWC11 (83RQ) */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83RQ"),
+		},
+		.callback = atkbd_deactivate_fixup,
+	},
 	{
 		/* Xiaomi Book Pro 14 (TM2424) */
 		.matches = {
-- 
2.56.1

