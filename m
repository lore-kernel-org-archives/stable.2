Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540521;
	b=THfxM6lFchNT35LZJmZWAD3gA2jBvyqwrH8MqmvcfIM4qWk9ryyDHpAHUBW/ePE5PL/y
	 4uXnpjeLP3tEFHonGN+AJfYDkwR2TCNgRNi+GJ/yUIjNAdW6nix/tfRo3rvIfqaBVin9x
	 kqmrhfWGHhGw4lZpFIk1nBC2FpfkQDpdSJnpmFH/nfrQBUf8o+p0WptCtnTUnVdKqqi7w
	 ZAkGLYlc1GtV1qB18EJ78OgCZraVuyS9ylWO69yY3BlsyPHXTfceVnes3V1d0rcenw7lJ
	 XrZueSKKVrTpBX4w97UP3mt9NTgc0XEvaJqjO+1+44zz+ss40xt2grTJFJWqJpLZdaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Mm9u2onRTtQx3ngh9woI30c5JwMM3rmePUsAT2Ko+bI=;
	b=zAm+fhlh550aZjthjmoUCSbTXKFfVbnUEvU4SeD3lPjlX1xZ689kGahDTQIWGeMQ/gRm
	 BXWWWN86nCzxa6G1wIqZz2m6XzKmhAaFOQecfFr0PZya0AKj9MIM8kxKn1eaYyJwxX/K7
	 8FdtZ2bMs9zUUBXMlWdaWEYAhx6Wy03q+I759OhL1onopYceIRzCXnQEs2zJANfLAmM5r
	 LhIU6lMV2iNYIPp2JohAKwBjCvH8TobL/dakCjVP3h5sFetv4LOI8l6L1Rrjfce1mAiw2
	 J9CqDZYJZzb1a4rKP8g9odbUON4F3fuXrSxZyDFXU0g0DLUMhKuVu+HJUA4rkxCdEkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjfWRFMJ;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FEB6606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FEB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjfWRFMJ
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so599509a91.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540520; x=1799145320; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Mm9u2onRTtQx3ngh9woI30c5JwMM3rmePUsAT2Ko+bI=;
        b=OjfWRFMJ5r4Bkyolb3BWfyM6wmq6T0ERb56YdIsuP2fsUwernv6K1InaxzosYq7m0v
         1RCCG1n8xGjKZMrNN8fSh3awxCGDQCa9Pt9EHiwUCoh3Uy+lYZyZB6bkWyWbn4PVC+S3
         NfhDU17V1dBKBfCJRmTw2qp8z8fjTTrQHRiJ1TcQxOavm3t2apL5G595dmBhhD/M6y9D
         CHHDEKwm2pr5wGfrBfv/lM34JlSLTMW3iGP7VLO17adRD4a00c/IVtrwWz47Y0YAOuSQ
         mM4FwerIvXQwe+NhuFrtfQ0czoc1OzOme9TRDm+GEo3chq53RODh2Ny+lqKqgv3I/Pjn
         bI7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540520; x=1799145320;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Mm9u2onRTtQx3ngh9woI30c5JwMM3rmePUsAT2Ko+bI=;
        b=wBIyWlV1jVYadC/HHoS6oUsi/pTZrChSIJvndkdfMrX5mWa9wtbREqY9iva6PwlMEo
         PbBpAl0s5BE5qEvHjQKBx9Y3juMo/h+NYyGjjc1GDlFwWQAcykyIEB4D7m6q7PZsRkwy
         uC/BbShIl0cCtpjnDvXGaU93JEOnG2sEZ5VxAEWHnjXyKrONvp8ZraFvR4ZLRDwswH//
         O8iTv0cxQdgTQ/HSj3PHzPLy6HsD5sktj1dOsiUIg+Hy0Yd1iSfH4PvMoeb/Ezm/yhuH
         /HresIhBLT7buqz3usirxo5+4xh1lAQH/p4s/nBNftHoCBTOzSoKgqEqZJv2/6AYrDiQ
         yX3A==
X-Forwarded-Encrypted: i=1; AL+hErGMvAm4SEdq7Bxky0z2ii8JZ9une6VTfI0tDAl5J79QTR0HuMdsO9kmVQAXgjK9m0p9tNYEU8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC6uD3RQmFj6AL2woF/KVtDQyGd02vugj7ESPuimsdUv7KguDi
	FAC1BWD+RlPuex+o4NW2oK7opq7BiS7/CqmQsWpxiyaGdODmdVSPyw3/fGSy3VlJ
X-Gm-Gg: AZFdTZf6G733tseOexxHSHIMvA6fIbc413AdL/yD3pedxB3jySqMMph/Zyz9j58DsRd
	N2YrAE+aJmuWcq2oZ6YElD5tVk6ORI9e6SphqQMnFsXVP/hUMbwdIx8M2YizM/1dofUVWSpYmJ0
	UDrHk3j7PO4+YOUdpJ33j+5SJ6JkFk9PTb34NkwbM9VjGW1KXxl/Kkyjt0o0HSMVxjJs5xNRtoL
	eWW2wrIP4kDtzxiTZYEGDWyTrYLEulF9mtQNZgex3PhZirC/GLJdwOPfUp7JCmeLeFoSeJyHz6/
	b5NFF3z3cpt6XPm7R+wKEo1l1LvILFc4itc/d+S+io2EsnR/A/SP1Z+WHAxVSrsktxxy8pAqMCD
	+2Jp81+u6kAadUiyC4tkNHqB9HYrUR3aXMRFKBQQJlUVxIMx9W5+yPTr644v+P+FTOpTCrD2zkj
	RxGLxyODIRbfFCZQkFVHyFJSCauXfFG3cYhXLg2/Nb/tnubb4WsIt+mSkbgdSzSQLR/uMGo5pD0
	cxWK703mRjZu/Bo6m1Pt8Z88WA457B7rHWHhwa3bkzcKPaWKxLBgGPyoM3Tb+Ye2jl4+9FscXFd
	Pqd8NYy/W4AizDrndaJ7kfp2fhYhoDOaUziKHhje9cFpn6sKz8qAkDkqOVL+/++5K74=
X-Received: by 2002:a17:90a:e187:b0:3bb:fd48:efeb with SMTP id 98e67ed59e1d1-3bbfd48f11amr14769220a91.63.1798540519844;
        Tue, 29 Dec 2026 02:35:19 -0800 (PST)
Received: from [10.16.197.164] ([2401:4900:4e28:a021:100:c54e:ac0c:b7b0])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm20401894a91.1.2026.12.29.02.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:35:19 -0800 (PST)
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Date: Tue, 29 Dec 2026 16:04:12 +0530
Subject: [PATCH v2] iio: light: vl6180: Add check for sampling frequency
 input
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vl6180-samp-freq-v2-1-181962843921@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2jFMgwVc+R+GRSkDjOFli42G8
 O8C7l2e5NxzF/DshD1cowUcB/EyDhuoUwS2NUPDKNXGoGKlSakUQ6cpi9GbfsLa8ROTjEypKkM
 6q2CbTY5reR/Je/Fj/yofbOe9sxut+Hl0n+Mz0O79yQdCwtxeypRza/JE35reSHe2Yw/Fuq5ft
 1xxssIAAAA=
X-Change-ID: 20261227-vl6180-samp-freq-481ab2da168d
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Abhash Jha <abhashkumarjha123@gmail.com>, 
 stable@vger.kernel.org, Vaibhav Chahar <vaibhav.chahar26@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798540515; l=1862;
 i=vaibhav.chahar26@gmail.com; s=20261130; h=from:subject:message-id;
 bh=10zVvoZzRnn6bBDbFqm/KRkehC4vLDckHNHuPmx5bzs=;
 b=gbNZ+hPvGMhqUtykhAjQ0fkHHg4MMm/WkmZyuU9e7d94oqecOQSvCOPOymUnICmuAxsHQd2sW
 zo44N2lAHYjACwscGtJYbqsZOjfmepFW1k86j6bxujy8NJ5RRk1YNad
X-Developer-Key: i=vaibhav.chahar26@gmail.com; a=ed25519;
 pk=46RnObmnPXqC7Gk+vqKgF6SXCr97IKJAgo1wLxQtosk=

When sampling_frequency is written with 0 a division by zero occurs
in vl6180_meas_reg_val_from_mhz(). When it is written with a negative
value, that function returns 0 when an error is more appropriate.

Reject the case val <= 0 || val2 < 0 with -EINVAL, val <= 0 prevents both
divide-by-zero error and converting of negative values to large unsigned
values. Non negative val2 values are left accepted to avoid breaking
existing userspace scripts and are not accounted for in rounding to
hardware supported values.

Fixes: 5d64ac92c7aa ("iio: light: vl6180: Add configurable inter-measurement period support")
Cc: stable@vger.kernel.org
Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
---
Note: Not hardware tested.
---
Changes in v2:
- Shortened commit message and dropped the IIO_VAL_INT justification.
- Changed val2 != 0 to val2 < 0 to avoid breaking existing userspace
  scripts.
- Added a comment noting val2 is not accounted for in rounding.
- Link to v1: https://patch.msgid.link/20261227-vl6180-samp-freq-v1-1-9c5b7e9ca946@gmail.com
---
 drivers/iio/light/vl6180.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/iio/light/vl6180.c b/drivers/iio/light/vl6180.c
index 249d383b52..24457c175e 100644
--- a/drivers/iio/light/vl6180.c
+++ b/drivers/iio/light/vl6180.c
@@ -495,6 +495,13 @@ static int vl6180_write_raw(struct iio_dev *indio_dev,
 
 	case IIO_CHAN_INFO_SAMP_FREQ:
 	{
+		/*
+		 * val2 is not accounted for in rounding to hardware
+		 * supported values
+		 */
+		if (val <= 0 || val2 < 0)
+			return -EINVAL;
+
 		guard(mutex)(&data->lock);
 		switch (chan->type) {
 		case IIO_DISTANCE:

---
base-commit: 7ef6c02e7230f47fc912cb0c86b7720814ae44b4
change-id: 20261227-vl6180-samp-freq-481ab2da168d

Best regards,
--  
Vaibhav Chahar <vaibhav.chahar26@gmail.com>

