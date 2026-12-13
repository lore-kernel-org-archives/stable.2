Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159166;
	b=MnpThD06D3/5ctLkrznIBZkqN1dBppeCqtftZE359/Bah34/pzyJ4zzIQykZFHHdJbZm
	 yyRh4z1d75m+xaoIOkiBT4jZbkH/70/4hu3LOFht6dn2G+aNnYSFmP7Gc1mhmS177G7aj
	 POU/V+NSPDZaqHk3vrntQFVFZ/6y+GW7WEyQPNcPhiJRopFMrG+Kdo3ArbOHJi6vc+oXa
	 S7rBiiEbyb0VqDSeHLrCJVWnpFbFa2C9bczeLjxvrs4b1e3nkDeZNps7coRkonouclErN
	 kGq7hH7ERpTLc2ZoltysHwfiBcXzslvGwUb8QUQmilQ0+j6Ry8TsuV1q0YUWpVDl7eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aaUWxKBq27VbWMIRZPV7Vk+BmxHqBAF6hCDu356jtRY=;
	b=qu537nq+f4PlvgOVy2sZ3WlmrmcSZC7BG/CXEMg4GRqTYXG1Gu5MuV25vx6LEvOANyKp
	 1+6KGihsgj5lvTsEn5++xSZNrY0IP53Qhpdu6odr70E3GzlSkhQE9KT9XQYflceOUcYUu
	 SKWoK85QVEuqi4HPAVrJKW66FQhzYsBBlkxBhW8L4pAJmuoRyHLJ46n5FmvYsFWQ9HhCm
	 P+qQXOH35VsGhVHbWqQmVwNr1czpw2EuevzHmRkw3tLFdE1HTo6hxMgvedSSrfkMPq7x+
	 mVrMuXJFMyqt7eAYFkUMEOXUkdBAN6kmXFh3UPSEo8UpVUZIEy8OQ20K+6WP99GaRjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtSIuYV3;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BF3606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BF3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtSIuYV3
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso3502117eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159165; x=1797763965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aaUWxKBq27VbWMIRZPV7Vk+BmxHqBAF6hCDu356jtRY=;
        b=LtSIuYV3RvmGg3aSDNRajM992Tlg6R/ZWgWJASRUlPHHi6cYzXRJD3QcX5xh9dLHC6
         /TU+xxGR15ZHLSWNC6S0IQKr+Q88D8XKD94QlE+HmeWoKhVlVIv/Us+iwR82UQRUnt/F
         qL7QXXV6UtinF+njJKF8meCgFdADpZSw/oRErG7nwFyPtjuqxBa+wi6GLHzytNjWvPa8
         0AVyzH6alVlbU3I+nUOck15UJOUBU1Dj2Fk/cCae3eaw3IM+N3yFEyOzDg8axa7GnwDT
         alPR6yisddZIIoHMD83DWwXy99v1WX9p/+BJfutz1dqTKwZjgFIOBHJW+GYbB/pZqpb/
         yThA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159165; x=1797763965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aaUWxKBq27VbWMIRZPV7Vk+BmxHqBAF6hCDu356jtRY=;
        b=Mr3rZ0rfX79kELPZQ/xO1kDkltWEP7RxDJrmvGGVTGjIOEf4wYgL7Tqitqn1ZmFP1u
         7Xnj/QBj0En9eESXZeWA+K49t3qT3qN4U4ThRkWsPyD+Lmgaolv56zqbimgxk3Df+j/v
         kcS41svBjnmdhFLCKv0g//Vl9BOypUMpel/a+PAOUfpTticMLv/1JAxxQcmiksqZABdn
         Yr8pKxkgTmna7DKsh7FRPGAC/VNsxL2NOBWmUi4HIA+MJWP6Vtr2FeLcRZyA5VuZDMeZ
         oL0Fukn+JKr/MCEcIonIg+X8KInCTMiKMUKhGqquFJhUsPrVvZToSXlA5Rfve7q5Y6Wc
         obQQ==
X-Forwarded-Encrypted: i=1; AL+hErGPEOpaE1jq+Epixx86OyyKRyuDyzq5cC+MSl/6gagbyLJqsnezKv9N0YRUO4nKscihLeWRiKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK+RkHzTW5uITxj0Hgnd5BASau+lcXOkz7Yzh+ERDPg3jg4nsC
	8o5R5P805MoqpQXeSp5zk9/gtIezLILXWZdK0RAIgH3/nD43/wgG6bhW
X-Gm-Gg: AZFdTZerVne3BiJTCTSWafxGWFWkNSMopO+GwLmKZQ1tL42mO/D7D23StsKxtBUVmNw
	lFt1yC1wnAqpUG01ltfWSRihSxZjaqJ9/VvHi2njPYHIf6kLl5E9W81nmj4DVeHzUbCKZyaH7qZ
	+iIsoWJ5IZJMn70mwhtNtvBRYam/cspNM0HoKljsKh7WxHG8ntKQWaw2JULJBFd0HgJ8zsKKuQd
	GclwEXrR7B7DGsHuCuF5+FStjaKObkQLwKdfN/sfNHrEe+TLU+9JVCYXzrJMZ8n7MMXBjPno/0w
	SVkeoUcvKCkmqOltvNfWt4SNkWZGeKffaX+13knQ0MHz469hqLh+oX8X2r32Ls970y7YmBIIi/f
	5hBzJXSAp3KBP3uU5XgjCMMXu7dBpqN51FnMxJlfxplTWCQZT/NvUGGqpNf7ZqRK22Sua34B9xB
	b0Aujmem2h4AGu33vo81x+0MvShFGJ2C6ihwTqD05yb7ko6qudc/hvGREChXetDNt3Ah1IAP6f3
	MLdGJeARLHwesCDR1sNSQckfmc0NcWoV0c5yxbP5d6bjKSyLPpW146cUVoMUWwb9Txe1aahlbsy
	SKVO3bptKGwXQdMDk3fahXn0bvh+YOU1kHidzzKj
X-Received: by 2002:a05:7300:231c:b0:387:435c:c225 with SMTP id 5a478bee46e88-389fc953683mr3261109eec.24.1797159165298;
        Sun, 13 Dec 2026 02:52:45 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d763csm21907621eec.16.2026.12.13.02.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:52:44 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	ktsai@capellamicro.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: light: cm32181: reject invalid calibscale values
Date: Sun, 13 Dec 2026 10:52:24 +0000
Message-ID: <20261213105224.237106-1-vineet789thakran@gmail.com>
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

cm32181_write_raw() stores any value written to
in_illuminance_calibscale and ignores the fractional part. A value of
zero makes every lux reading zero. A negative value is converted to a
large u64 when cm32181_get_lux() multiplies by it, so every non-zero
reading is clamped to 0xffff. A fractional value such as 1.5 is
silently truncated.

Return -EINVAL for a value with a fractional part, which the driver
does not support, and -ERANGE for a value that is zero or negative. No
upper bound is needed: with the default lux_per_bit, the largest product
in cm32181_get_lux(), with the shortest integration time, a full-scale
ALS count and INT_MAX as calibscale, still fits in a u64.

Fixes: 971672c0b3cc ("iio: add Capella CM32181 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    This is the same check as the one applied for cm3232:
    https://lore.kernel.org/linux-iio/20261212100252.119056-4-vineet789thakran@gmail.com/
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    CM32181 hardware.

 drivers/iio/light/cm32181.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/light/cm32181.c b/drivers/iio/light/cm32181.c
index a151f7d209ad..2bf2a8ff7077 100644
--- a/drivers/iio/light/cm32181.c
+++ b/drivers/iio/light/cm32181.c
@@ -374,6 +374,10 @@ static int cm32181_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
+		if (val2 != 0)
+			return -EINVAL;
+		if (val < 0 || val == 0)
+			return -ERANGE;
 		cm32181->calibscale = val;
 		return 0;
 	case IIO_CHAN_INFO_INT_TIME:

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

