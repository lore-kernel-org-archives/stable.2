Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966815;
	b=zzibeBcvQqXFyzN1pIDC+EM50aQvKGIAHPc2PlYApqqvcQ28AOBZCyVQlca6fZRruyFM
	 EldhYVP2ed3IDNraMsQCVzFYjfYg6xkIdsSHUw5DzvRnsOlLuSRtCxqfuSBlKvpieNetm
	 emCoya8FNoAHUYp+PKsungot7IcLlEGot8VhOXI/iqIUapIqFq+YUr4qwjIiIIgN2DkMb
	 Zd+H6RiXRMj4DmPpLaokxToyDaxWeIP/HVlfitCH1a0xiJds1adPSR2fb7JSIBfHQDSjb
	 xube+yEmHKig0AZau6iWw7dcn23P18jxXgBP0mTRoRJ+KZvEEYuylbFHRxx5KGI8RGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
	b=ZyFkn8MFmu1mCrRzKU9s4Wx1SRxLxV2DKPFG7/AIy7SMkpEe4V3muORVdtMX5p9bzOZH
	 tdulW+e0U2B8qt96ZDYyFgTaxpXbfIardXCFg0cPmt/AiwIEQMs8B0gPQ7WcvvszAajg1
	 SJdzUh6m0d3+ufiQa3w9fL+Mn7HHXpndYuQgon9LeJi6zuykoMLTqZTa8bC62btoz/7j+
	 AeSbiSKjKWFNRGAovi0oab8Qx3fu05ZR3vClt2x7uWdMP7uoypEdBgzjdRxCuYeZXcx9w
	 zW4ZnO89M8TV8eUhK1tAx6DsyJ3AQE7ZR+7AAmMntQzvQ9JT6H6J/ZjHNul/+K7IM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w6/XCE2/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43BC606A33A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 19:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E43BC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6/XCE2/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd84544573so8560875e9.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966813; x=1798571613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
        b=w6/XCE2/kH/V8Esn5n73DKDrlwtBKnsZ3B5IlKbTSaOFBSt/kgzr8uIM/e7Zfk83oq
         OEJsWBVK+Mq/JLqq1HT/eDFctPTJkhEWUGrDGKFEkHDi+NYOPmEW0B9Yl9T0bCI4i8IF
         q2H1zrQY6CD3niXBrac8EkVh8457ePFjKpZL5B6EoLO6JKpeTSNYcm0XjudOGNUiDGfT
         ROafld2cwvwjppdXSgwQgk0GFuZl0Hy9xNabLuV8qdp2TUuqkCPzfA+YWTn6yow+7qpU
         Ujz9Oxxa/Ib+t5BtgbSe7q06X1dMgf0n+CoDJwxurepEJtM2UASbTt0xSDtM3QN5kb/R
         JCRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966813; x=1798571613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
        b=hn5dTLFFO454PgqoirfoWpqZZriQyfgSbfYChL8U7As3jMOdLfiK55LG7VnetOrdTH
         jfbexM7SDjas1g+ejICbVwQz08/cCBqzoGoC6ndrNGp5xoMZSmOFHC8pppAzIcggA+Df
         XmkUXtYnEcmYoS8LDngrGhZnTPJdBpJ8h4P8cRVsDEFDpyMW+6b7PtmwLsMX7XbaSZC5
         X3VEf/r1ky6SgBlUKCZ0bdQJtg/XE/ktKb91hdRlL3TIZ4QOR59r2vxsvt4eN1Uz4DeX
         0oSEynkdYuS0jsqBKr5UXTydGAkM6aHUY2/KgVlh+zwsKYm67AJ7d5b+6+eukaKDjXkD
         PX3w==
X-Forwarded-Encrypted: i=1; AL+hErECqn3rGIaE0tIajtaj5e0ouhE3u8i8YD8Yh1Ptu4IsP87YkYUd7Zan2rC7hpiziqDx2fd8Bt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkBa68vT0HhIVEKTPFZHbb45diEI/nhYeNYad13wN4kZY+n8HG
	zLmuITddRLf1+j6tAYAOPc9TFhKOmJ+K8hI/qm/SwV0K9DHnoEBACdZV
X-Gm-Gg: AZFdTZe1rOXKJ7f0DK8+EwZIamWM+uwvv1IIN0rhR/iahVcxWJZIgVfgFPJw1F4weCq
	hNbh8rtr040CtYd4WqmlKOkyphfVcNOtUCvoJuuQ9SdjfG5nbfpfdZcd3h45UIXpPHm7FCREiV1
	jkyChxQqXdLBS5FoR4gELhRc/0Ptj3NC6hKoWlPSXMfMApAz+gTS2mjv1xMW/5FbhwWA9RE3EHT
	TmV9WIkkaCKi8g8UXvvKxly0ynGU1hQOoOLpQeipwSag+om1RC+UtZu6Q+aRCldiWM/UqKfo8j9
	GKbtbIc1QCWP36QDAChJEEbBiHWdcWFlYNX567UiDtfjNPydTO8cgkbG6ZMskRgY7Tp8CQwnH3u
	IecP78ZcP7dQ/DO3XCOmfRWzMdSAVB+0VD1tpANFaCRVtdTzxfI4PnlL7LEgVCmd5MS6QmPYtdv
	f7w6zCOk2SzwAvcpCaypGbkJObGItXmpRFWG5gz0GBkLdBqOBy04u11WRsdlAKBq2xzKcdLh9Ec
	iUk5DNYgUj5qgoiSDkuKPTTWdy4oCnAbEcNdftCm7DItWPj//obeJI+PdcRTwpPeSv2QuiRryXD
	E8ESfmUVtNgaVNfchs1ZvF+3KIv+30NDZEXInHS+erl+JPb7aoJMZUpP4FgTyz7dxtbQ1jqBU/p
	mVIXk3nZo0ezsj5GpnQds6jsI78h3k6ENMAOsVDcgB08SEfysaKyDW6WYE9N4USwUdgY4RCGQyx
	dG/Why6Z0ms6jxGwoKlaIUc1KFKUvCQxh+sw==
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr58696265e9.13.1797966813201;
        Tue, 22 Dec 2026 11:13:33 -0800 (PST)
Received: from kali (adsl-218.176.58.241.tellas.gr. [176.58.241.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm148840555e9.4.2026.12.22.11.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:13:32 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Subject: [PATCH v2] usb: fsl-mph-dr-of: don't fail probe without a vbus-supply
Date: Tue, 22 Dec 2026 14:13:22 -0500
Message-ID: <20261222191322.89219-1-lefteris.koutrakis@gmail.com>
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

The supply is optional, so just ignore -ENODEV and carry on, the same
way dwc3-generic-plat handles its vbus.

I ran into this on a WatchGuard Firebox T30 running OpenWrt, which
carries the same regulator patch on 6.18.

Fixes: babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
Cc: stable@vger.kernel.org
Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
---

Notes:
    Sorry for the quick v2, the Sashiko review pointed out a cleaner way
    to do this.
    
    Changes in v2:
    - Keep devm_regulator_get_enable_optional() and ignore -ENODEV instead
      of switching to devm_regulator_get_enable(). The latter falls back to
      a dummy regulator and warns on every board without a vbus-supply
      (Sashiko review).
    - Dropped Suggested-by, since the fix is now done differently.
    
    v1 used devm_regulator_get_enable() and was tested on the T30. v2 is
    build-tested only, I don't have the board in use anymore.
    
    v1: https://lore.kernel.org/r/20261222184937.70785-1-lefteris.koutrakis@gmail.com

 drivers/usb/host/fsl-mph-dr-of.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/fsl-mph-dr-of.c b/drivers/usb/host/fsl-mph-dr-of.c
index 7d46586e2e21..f8d44a011ba2 100644
--- a/drivers/usb/host/fsl-mph-dr-of.c
+++ b/drivers/usb/host/fsl-mph-dr-of.c
@@ -248,7 +248,7 @@ static int fsl_usb2_mph_dr_of_probe(struct platform_device *ofdev)
 	}
 
 	err = devm_regulator_get_enable_optional(&ofdev->dev, "vbus");
-	if (err)
+	if (err && err != -ENODEV)
 		return dev_err_probe(&ofdev->dev, err, "failed to get vbus regulator\n");
 
 	for (i = 0; i < ARRAY_SIZE(dev_data->drivers); i++) {
-- 
2.53.0

