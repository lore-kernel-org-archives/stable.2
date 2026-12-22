Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965385;
	b=zyWJxc++sS1rxEEPUx+01RzkIV+QCFvcw4979yiTvbxETL4nhOGW6QltG/qqUkkf4Zlx
	 z97AO1qwKy8iT95f0b4/G795fBRAmBO0NJ0EUML2uZ0FOK1JUVdeZ39107J5JWcMkRkwi
	 uTlSkIl5NhtFugHFQ8p3jcUGW2zRWZMea+ZQqv/SzZ6QtI9WVSrNvkb9K1ty+oeyJYZh1
	 JPbhnV3kIWUY/L9VCGQuknlIReG4XPwK2AKGIRUskcKAFrZPzL9TOwNk6PJVLs2wsvt2N
	 vJAV0QrGd1eokv7mxX+SVGtXBsIIpn4gisjL84ommhfkXcayA+HEaQlWqbg7H21vzQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
	b=X/N+i5v3WzE46vqQQ70VEnD/WRY5SXD2fNSInPqUAFOJfBHWRgnqzV1+EXhRV67WqhB9
	 N6sKa3+kFClyKK/vI6WBTfV2WeXQD/GgBcc4FPsRhQ1EAhCsvEGwFSoNKLvdJiMRPy1ah
	 NOItj/RKJrBSphv5uPkooglRkCGJQAt8couakOSTAMpvuiDfIpVTAzRvk94e0tJ8jl5sn
	 gRR1HX6UXb3zBme6qENwoWtt3nhpajUOYxfd1r3EKgdmendVYQJE4IUVAEw/Usr1K6DXx
	 p9k5SuitFsvp4d+tewfhzgR4NkZNs050O/46KlW5ANFYCdEkfPUWt4uzAt47QtynM4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ7UbsQU;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF33E606A338
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 18:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF33E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ7UbsQU
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso8515205e9.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965383; x=1798570183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
        b=NJ7UbsQUKTtHhDBu4KKCJf7hD/Wx+zH/dGyqzdypRaJAXuYxBQ37pqlHfZMB2gukKo
         UN/xcXvNEVlQPSU1lDNWSAhYrFnvazKFHK4tTBkKYQHKQlHESJjhn1TafupfWCiIveAh
         8xM5cZeNKHN4L7fXLlrf6J7ijLk+uFNyY+V+QlLJlnZlykYva5ObePahDYiTQXNtIzPO
         /nCNw175+fpJfxMZhJDwW4/OixvgTVsUl47aYDt6aEAXXFeFmMhMZw175Pw8Oazu7mZL
         iRZoUw66ULrho+9xicYucBxTqsGeT8zvt+ahH4SVNVFbzrPFHzTwD+ZUnoJiKD+v2n3A
         Z8ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965383; x=1798570183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
        b=V0GPVcLSQqK3o6tb8nZj+kF+trWH84plAOOdBID6SmA61kzwcbh9tUhrWsial4VaLM
         3HxhwcFt1XDlLOyGOGwN4l56yv89CRJhgccHo3a2bC+Qao6uQH7/0AuNpCvOvjHSzAQo
         R7EvS90+/swr7QGfkLyH5n+jRqMT++WH4tsFLm8x3dESrbdI6K4U3tr1Zrtfj2tMhEJr
         T0nrOHWAHk2ncXnyeMdSE5xP2A9Fs+GQPEkuLaolmmhuX6R6QsipTT8y7zBbVCHlnqvz
         /rYAgGkEkYezClrZMXKKGatEt5dOg8aDkjUfpp5C4MriUm0Ca0TztgXdu7z1HVYbviAk
         vIwg==
X-Forwarded-Encrypted: i=1; AL+hErHG6KSoVfNqbK5xZlCij+JHzKAgJTjM8K+ocudU4Nt+ncMoS+fNnrXGlIiJ6mgdDA+uLaUPCYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+F48bEmd9DhAjneYp71nupFKB7FiUqdLOfeFwnKzkwXT/Dl2P
	r+GZdFDJfLZvIEEdmHpyfuPYyV65Mvw4wOCgAnNH7eAva2eZxqKJcAZR
X-Gm-Gg: AZFdTZfiV5rd68CX7V3X7IhjerWNRAUY8qlm2WrVmHK56nB6xxrhmUhbKVjtuaiHev2
	rivPr9XackYXITfesQXibYalyVhZ1l43f7J6GHnxQzSFgbB0Es9TaOWGZoAdqXLKTPHlGNpUchJ
	fNDlMM7tBhxoSd9vc4sF+vGvyNR7SNdb2jNlybRZlM4l8DLXa4ZFZg2q6PYVKAcifNqlJWQV9S+
	qfBT2S5UW5GniXL6IpR4TfYTVXuBLAZsk1lomVtN4NDXL4x7KYoFnHohCCaRLJ3i5jkcP5vWNZW
	izHOpeBHQRbfsBEA+tNgCxE3910kLk2+ubFnT79FKRWG+R5B64CInGirb3Ctqrw9xrpkKVpvA2G
	tSKW1KJFxiirEoAh/2flu4hHeQ5p9GKbVRb/xuN5YqXX73GCBDxRW85/7hXQ+JTMpJeitPqbD7h
	18p+sudMFaxWYJpzyaWpl8Us+fBhevNftdmhhGspqd2UytfklKjgLb3w1M+gjBB8A+ffT6iX8c0
	vpJNXnmRi54X5xFAWQI3qDI/+HeCz5Ni9xCMO6u7Qv8tzqxtkJUCO8a1VG4E4BJhPfPTofyUAIx
	CTrB8fv63mzDZhvoPZGa2XzT63rI7a/u83IqA1+IIUQ8TqHC1APtCOCnpH8FhL1hN97Z4+3RSzH
	setr+yFhzctl9wliDkdqLHXvvu1L4CwUU8ORbleD7taa/w4dLZaNDkNyMGKrOtPGySO/0ov1+iq
	CxywbrJggeEZgzzlKnimLpqZZh0pSxR79niQ==
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bdcf8976abmr46995605e9.13.1797965383184;
        Tue, 22 Dec 2026 10:49:43 -0800 (PST)
Received: from kali (adsl-218.176.58.241.tellas.gr. [176.58.241.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm236573835e9.8.2026.12.22.10.49.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:49:42 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Subject: [PATCH] usb: fsl-mph-dr-of: don't fail probe without a vbus-supply
Date: Tue, 22 Dec 2026 13:49:37 -0500
Message-ID: <20261222184937.70785-1-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since commit babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
the probe calls devm_regulator_get_enable_optional() and gives up on any
error. That function returns -ENODEV when the device tree has no
vbus-supply, and none of the PowerPC device trees in the kernel have
one. So with CONFIG_REGULATOR=y, USB stops working on these boards:

  fsl-usb2-mph-dr ffe22000.usb: error -ENODEV: failed to get vbus regulator

Use devm_regulator_get_enable() instead. Without a vbus-supply it just
gets a dummy regulator and the probe carries on as before. Boards that
do have one still get it enabled.

I ran into this on a WatchGuard Firebox T30 running OpenWrt, which
carries the same regulator patch on 6.18. This change fixed USB there.

Fixes: babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
Cc: stable@vger.kernel.org
Suggested-by: Rosen Penev <rosenp@gmail.com>
Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
---
 drivers/usb/host/fsl-mph-dr-of.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/fsl-mph-dr-of.c b/drivers/usb/host/fsl-mph-dr-of.c
index 7d46586e2e21..f2bfbcde1881 100644
--- a/drivers/usb/host/fsl-mph-dr-of.c
+++ b/drivers/usb/host/fsl-mph-dr-of.c
@@ -247,7 +247,7 @@ static int fsl_usb2_mph_dr_of_probe(struct platform_device *ofdev)
 		}
 	}
 
-	err = devm_regulator_get_enable_optional(&ofdev->dev, "vbus");
+	err = devm_regulator_get_enable(&ofdev->dev, "vbus");
 	if (err)
 		return dev_err_probe(&ofdev->dev, err, "failed to get vbus regulator\n");
 
-- 
2.53.0

