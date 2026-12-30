Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607850;
	b=oBCTv5MPWIsBbTvVeECEsX2CJP6HVKPbrtkxQNcqF1Z3rFHpSHDUEViQ5OKhCqQFnIv2
	 32J3N1xj+dB2F9171FnS0ROG2mxX92drBl1LGZqExcdn/MO4n0FLyAN5CPFu/gT5iofL3
	 N2FvQO/XsFUT78sRUjtuWCVMn9jwB9fzsIOAz28Auu8EDPvU6G7RW/k24FeruFBYZh889
	 H1mTGIRNTlsn/yQneqsht0p8euO82eUJOC+lhcSpL9ok5XaRUYy+fo/FWHpukPKLIWfHE
	 SVTqLqGR/PUNvjnPyesK5KAZ2SqnqirWx40l/P3Ethg/xxbKcispZWW8q0QPno+8MaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WpjktWVvAqZ/MyPTeQgqWC11ohJKWV56qgcj0fJcP/A=;
	b=S33glZS3MD8dMIrw1aBqqXPkyhUu4u2v0WcfSoBKQmr/+WZLyscANtJDq5jK7TudGGjK
	 N6W/AWK183tirNUDCULcXLv1ehnzWEKNUxRr/aMk2HmBkHBoe2gcCm+wX2Ah2CV7KWjr3
	 B0gxlxxcpOjU2H888SK9o/unI2Y0PtowcYIO3m0PoZe1zcZbRU67R7o4OhoWoq7EJEg1T
	 Ub9eAcq2PHVd6VF4sFZIXo1feCi4LiCjXVJbPeCakI2KSx8hGbRrr/ffJgJPcUfX9qI21
	 ldyaMgjqwRP1row5HB1idGQxHokI4f/6AX+0V7yx5rh1tm9XVukS4gWetkhkg2E99Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6I4sWqa;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0BD606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E0BD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6I4sWqa
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso47271395ad.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 21:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798607850; x=1799212650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WpjktWVvAqZ/MyPTeQgqWC11ohJKWV56qgcj0fJcP/A=;
        b=J6I4sWqaYa/GElkmthCvFrFTE0GpsgXJlIG0QwJR5d5WJRwWO6DY2clpH0sgRHw08P
         nCJCSH0NlZzYyncezmYGIRBkb8Fc/fKOvqcYtnmhPTd99GHISK8WiyzQiehJ5D+Ahsby
         WSju+PbKSeq+21LXtqJLpGZC0wfP0/COpg73pHRX7PvtBMJXaA/bPGbYvlHrR1RI6br9
         qN898yQVI4VZCKOHQmVwWWl9+eAABW8d8Flp9jvRm7DmPtXnSsUILCzfrrQGmlWDb/bD
         umOtbx8fUd1R8Qeevg0g2Q+dFOn717Gn4baCN2X1BqjL5dQuK27+9WqVJhekGD77QzhF
         RdWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798607850; x=1799212650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WpjktWVvAqZ/MyPTeQgqWC11ohJKWV56qgcj0fJcP/A=;
        b=nHtZwhLTtaF0i341yX6Dg+O6pFMILwKZ/wpECNJRFkB+9knmc4qL6Kbq/WFo3d/WXe
         lGVoPr5jGOInD/KcwHCzzs0G9aW+TG5gkiSCOQdQWUJDVuw4D/sA+upo+McdYoaEOWpJ
         Dvtb113Ty/8hsB/i+YkU5Jb1ovat1vzW7RwfP/kmWFIigCce9Bhn303B0CICTQXUNRaF
         Dq5d5SP3WvD6zLuQejxrNyezPi1HynU/5Hjlbo4l0YJUGzdxzD4C8wEJEJ55Car4rqtN
         cPu6UxiaEYfsAkLG4grkJ+++tGHpdh3cDDeDzG6yfg4fcQqgKwIYbGIPXxgPZ2V8/wYY
         zG1A==
X-Forwarded-Encrypted: i=1; AL+hErGnNDODKeoDvnJEfwqvXHKJekLmBfCfNcSFToVkbuCGojSklcRJoQvy6UXdhSUnVN5No6yPoqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmzd0TCtxwbyUp7xnBhsqRqv1wF+BjkUsb/ktJJo8hr1qgizO7
	pvh6xclkRMovKiS1+RNuFS3QC5EaYV/OBM4NyaVxKxWFBSuY9oevCYQQ
X-Gm-Gg: AZFdTZe4WVb2ODlomOdnp33i85pOq3Uz7ijgUV6NIzEacqA8LtmBtedEsYeobWJRs2H
	RMQM+WKwIskKXhrzMmmD/xG6waMkS/9jPLBUyaqf2mgHll1AImEcbr9tOhHW5Ie2JskOXtvZ24u
	OcfpzUJ9l6MOk3PYMgwwis1RQweOVf7NNVp8qEw9lO90UDCgFU+efFZ3c4dEFl8HoS7PQkqy99A
	kiT7NhB51qNslzkIfgskACFNFsCdLKtumH5IYrPZ55j+AuZGYFjAEKxcnf8Vtd+7wEY8lftt6Q+
	AE0TQDJ9+PAT23WjYVHivBzSTbXFLY/2q2g8/jNYP5S6j2Qr+IE1PyduACIScVXAJ6pJbxpqsKU
	y69tBEIE5jfJYRHdR90c1m16h5usu5qoF8pUjK3Bg0qGMU2rDMTgTCXNJ0hGy9+CVV7tv1b+HZ4
	IldipXXl5U+4jPjb4JAkOWYnAIbzUGPVeFIEqLtTVVb+eUTryJ/9I4TwjpXbEx+Z9kAi8vtCYrs
	91W2TjTB6ylhju4NQyKorWjGmy27Oq1aHnIzs2vD5R2/M5Z4sDEW0jSkCPskkd4sWbhgXQ4AdmB
	lQZ5A5XwOg5wEB+fGdEi27TBmoWcrcLtQf6d4iovAWKJXltZfyrc4yPAfusBkuiees7hxzVxIeQ
	Xr0OEXoCnqTUXuKmtTHLsGg==
X-Received: by 2002:a17:903:1663:b0:2f3:fec6:6f04 with SMTP id d9443c01a7336-2f7722fea6fmr221255735ad.27.1798607849740;
        Tue, 29 Dec 2026 21:17:29 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac1:7680:450::57b:20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm213627485ad.49.2026.12.29.21.17.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 21:17:29 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Andrea Merello <andrea.merello@gmail.com>,
	linux-hwmon@vger.kernel.org,
	stable@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH] hwmon: (stts751) Use the second high byte for temperature reads
Date: Wed, 30 Dec 2026 13:17:20 +0800
Message-ID: <20261230051720.16346-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

stts751_update_temp() reads the temperature high byte twice to detect a
conversion between SMBus accesses. When the high byte changes, it reads
the low byte again, but then combines it with the first high byte.
temp1_input can consequently report a temperature corresponding to
neither conversion. For example, a change from 25.9375 to 26 degrees C
can be reported as 25 degrees C.

Use the second high byte when converting the reading, as lm90_read16()
does. It matches the re-read low byte when a conversion is detected and
leaves readings with equal high bytes unchanged.

GitHub Copilot found this issue during a source audit and assisted with
the fix, reproducer and validation. A scripted I2C adapter exercising
the real driver through hwmon sysfs reproduces six transition failures
before this change. All 13 cases pass afterwards, including steady
readings and failures at each temperature-register read.

Fixes: 7f07ec0fa17a ("hwmon: new driver for ST stts751 thermal sensor")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 drivers/hwmon/stts751.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/stts751.c b/drivers/hwmon/stts751.c
index 7055102750..4f45b9ae5f 100644
--- a/drivers/hwmon/stts751.c
+++ b/drivers/hwmon/stts751.c
@@ -192,7 +192,7 @@ static int stts751_update_temp(struct stts751_priv *priv)
 		}
 	}
 
-	priv->temp = stts751_to_deg((integer1 << 8) | frac);
+	priv->temp = stts751_to_deg((integer2 << 8) | frac);
 	return 0;
 }
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.54.0 (Apple Git-157)

