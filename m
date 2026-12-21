Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846863;
	b=bSM/fEClR0Ops2H1DtzAHz/G0yocvla6gYkyYXJfcEFz0xCkLQ6jGSVjny948rPx89rl
	 ShkgX9r/9Eoq+fSvw8ZNXnlV6rXJ/jP3LLaR/MuAl5BEfj6wz0UCrAUizoN/OhrBYLzbg
	 S5ejWLJKFkoav24ICLHvQOuDje6ckygOXqmiS3wcHy8AueozpNZ3dYriq+eGXdx91XolA
	 KKP2ObV9L+LPVAhoAVArp6N35kqibPHCUBoxsCvemmJU8APnUoJSER7XDbW0rkx7a4fva
	 lREXDd9PLRO/V+CDyilSdKY2v0N/TQ9fmoI1l8/JlJyO/JOYELBeCD6j3F1SxMMNHoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CU2chYJ7yTI5pH1mP0PqVeZ61OYZABCSDUBVc84Rrb4=;
	b=cMIlgDRCTxwbuodkm2X8xvAuhKYn9mSGvA1VUdBbSG8F+ls1z33VphudwoUXZXvCukdC
	 AzUKMmlhSwPTH32UGy+LraUKbTrM2W/ti9Kh7bJyXhnJ1raDDoPTMS2ZtvOniQk+O3RPX
	 FBvQWuPNm2Dxy0PEwIup70SVpXVlczffAHzQNBIWTMMVaeanv1kxCo921OutYg7csOKB3
	 5/QsVbB7mUOZ9mc6MSY4VdpaNNYpMSzvyks4WDr+BA7ZMLKLeqEZTdJVhGNzpF1gtfLRQ
	 I/2oiCBFhTHssuyvhgqEMPRTUaMrqktG0WHzFRDr4zOSEYSCiT9MVhSw800gKdh2N+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dd8G021m;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77840606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77840606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dd8G021m
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f71330bc20so10421905ad.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846863; x=1798451663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CU2chYJ7yTI5pH1mP0PqVeZ61OYZABCSDUBVc84Rrb4=;
        b=Dd8G021mXve3gw+Pz78ciYEwnyyhk8qzhtHmhDAUdHkHrCIHIs5MsAD5VVphkzaMcm
         bCVVSAQsV2J5mqHRSVZP++isQaONn2eCWrLTfrdrtm/ABWpugxRmK9kigSlLiQx9mSwS
         VGvll2eOvk+FUUOWrZvSZ5WbsUQ4Iao/bmTS6FhdMRmLVnMboWcm9xngw34ToO6uKEaP
         obsgtUnv1IuyTwibhu3Zp0iU+KJJsZeys3OkkHs33UDX8mPyILq7StqSQ8v9tjptzlrf
         I8ZtFMJBQKb0q1GcUoArtKINGzQVYvvEeJYQOo5ipg8E+L6lxDCWcndgnamTAQrvRM5i
         rTfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846863; x=1798451663;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CU2chYJ7yTI5pH1mP0PqVeZ61OYZABCSDUBVc84Rrb4=;
        b=bX+26ghP1asNmDTcsTCDqAylpEuLBQ6cjG51htNz1zFMO7iEAzduHFK5d+rPf6ADIl
         HNw7XVrcfusCrxRrwk44DeqsfHcy3uc4BlYE74wLs91yF4HRlPlfsmKiOqkk3fSf5tIG
         K3TCiVCxyji/qzPi8CF15U3OvyyTykko/2leJ8AX3Wgtsc90my1uaIjlZstL24X3JHqj
         5S8lwo3R13XJE4pEqx0UK0BpdPa1X6DVWFbvLVy10VRXN0l2TSGhWotSWtzgCRrIBzMu
         MvPuQIzXoPxc2ek+4MbL+OmVIWNFrghImcaU27ouWV9A81rK8UN8fC15jq1KRPFgrvt9
         +9AQ==
X-Forwarded-Encrypted: i=1; AL+hErGLViM0+fy/LYMVbu0bq9WH+bYy70DIBa8mbWjDS5n39U9qAlmj7AP/ivRdy/26XGqXUsTlSRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhtgD6MBfGjVCpxEsGEV+h5oWCEDEDPf8cZJBx8cNIvfGJJ+M/
	iAW5rR1AvBT1gYfloL6cNep9n/xeVKJagCbAZn8Gt0DQs/eC3chDXk+G
X-Gm-Gg: AZFdTZdooiqhGx27w7+1MwZpOlGpw1t6hYQLQb+FTC7D0dBLXQ+2PqVyb1N27JvNDS0
	G7q5R9XYTcKpA0dGAQZUNraEOxL9ngUGCdn9gjTxUtjEl7iDhqQRObNRgGkUdwyTuzvBPM5TxQf
	mU91q/aXVikWJ3DxNcwm093T1uoW+oUhypCI/rkSjhOcVn+KKMc99zRJMLgWrEwY3h2aol5H3ai
	NWZwVULyix9CpkfNKmMADZql99Kg3m0IwGLSkj5UB06AHRsgSy16ilRnCedQZLhC+mJpMggLAAD
	WPXwU/8M+nHHb24VVYtVW97xNYqJIo82szCOuZAZ9Kp/Ti1U3AT/Mh+fqB67WAGDMgtDK1Dp6ec
	9Zxvuwja7TAoqgRWk1GCOw9zF1IOej4WIoCxeQx5UvaA6UcesAFyz9OIlKjpg7I2SIQIYL3a0ix
	SGExvT22z79xpeGaEe9oEurrexUqavTBuFgZfjRKJActIyfPHPMvvnCnwzKgbTl20HOVK18c6Ou
	BEZSEFvR/EwjIRP1E2MlU/SeA+1bPbA/BbA7VcyFwMlCjFxVzCdtZSVlBgUgj+aAZRBe2s3mtR9
	F9LR/xTw4ndoJisTSt5HLWA1jKEzn7Z/W6rg+KnnlnJ9WW1kCGgJMpiwKnSTZ8V4o8Otati8Rkm
	O7PtgkT4DEg==
X-Received: by 2002:a17:902:f548:b0:2ef:cf8a:622f with SMTP id d9443c01a7336-2f58cfc76ecmr61848345ad.17.1797846862736;
        Mon, 21 Dec 2026 01:54:22 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm4101655ad.41.2026.12.21.01.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:54:22 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] iio: adc: ad7124: reject a zero scale value
Date: Mon, 21 Dec 2026 09:45:46 +0000
Message-ID: <20261221094547.68304-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221094547.68304-1-vineet789thakran@gmail.com>
References: <20261221094547.68304-1-vineet789thakran@gmail.com>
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

Writing 0 or 0.0 to in_voltageX_scale reaches ad7124_write_raw() as
val = 0, val2 = 0. The IIO_CHAN_INFO_SCALE case only checks val, then
divides by val2 to compute the gain, so the write divides by zero. A
negative val2 is not rejected either.

A scale is only meaningful when it is positive. Reject val2 <= 0; val
is already required to be 0. The ad7780 driver, which computes its gain
the same way, already rejects val2 == 0.

Fixes: b3af341bbd96 ("iio: adc: Add ad7124 support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2:
     - Clarify the testing table (Andy): "0" and "0.0" are the same input
       (val = 0, val2 = 0), so both divide by zero. UBSAN reports a location only
       once per boot, so only the first of them shows a report on the unpatched
       kernel.
    
    v1: https://lore.kernel.org/r/20261219164054.155340-1-vineet789thakran@gmail.com
    
    Testing: there is no AD7124 here, so I ran the real driver in QEMU (arm64,
    KASAN + UBSAN_DIV_ZERO) behind a small fake SPI controller that emulates the
    registers the driver uses during probe. Writes go through sysfs ->
    iio_write_channel_info -> ad7124_write_raw.
    
      write to in_voltage0-voltage1_scale   before                     after
      0                                     val = 0, val2 = 0: UBSAN   -EINVAL
                                            division by zero,
                                            ad7124.c:879, accepted
      0.0                                   val = 0, val2 = 0 again:   -EINVAL
                                            the same division, accepted
                                            (UBSAN reports once)
      -0.000100                             accepted, negative         -EINVAL
                                            divisor, nonsense gain
      0.000598                              accepted                   accepted
    
    arm64 does not trap on an integer division by zero, so UBSAN is the evidence
    here, not a crash. Not tested on real hardware. The fake controller is a test
    harness and is not part of this series.

 drivers/iio/adc/ad7124.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad7124.c b/drivers/iio/adc/ad7124.c
index c2c1662bd10df..f4c2119a5f6cb 100644
--- a/drivers/iio/adc/ad7124.c
+++ b/drivers/iio/adc/ad7124.c
@@ -866,7 +866,7 @@ static int ad7124_write_raw(struct iio_dev *indio_dev,
 
 		return 0;
 	case IIO_CHAN_INFO_SCALE:
-		if (val != 0)
+		if (val != 0 || val2 <= 0)
 			return -EINVAL;
 
 		if (st->channels[chan->address].cfg.bipolar)
-- 
2.43.0

