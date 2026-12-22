Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970131;
	b=ZjlIXIzLqLVBmdyGnH8EIvRDwkQzbraxVD7lc6McWjOLH+BD+hbVLoJeRtqQh2wHdXEe
	 8/n6MBnL1U9XtCmvFVciEnHjVLGBATL4Fd4ZsOzKxYN7EE3em5D2FOwcgaC/2bt4ubJQT
	 pRYIXB+QWw9Zjq3+oulMm87kiDKv4S8ead5JS7abh+wgn4D6CGmZKY5Ksr7M02C7xDO6a
	 3N2OIXNVWybqXOMB0/kCkyweaNkvJp3tu3rrhwsOIkXztG5jY8EtTfAjU9D3gG77wy/Xz
	 vu5Qrc37atdHDUlpptzvyNsD5d1GOln+e8qtu9T5u3decDap6LLHABu+PFUdL4YjeSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
	b=nCzmPkspYYGxBhZHP+psAP9uSrRhonGdEUTFaG8trboGF8z/rVXjQrpdrQwKF8wCgEHi
	 +6gXsKgQXw0q3SLtIRxssPBjSD2G1LarLG0W92pGq4yBksU56aVnFJTmlLV8K9DTdgRM6
	 O1ViGMnprwTpzQxBzukhVI98p/JFj6WxCD5oV4BE1WWagfIziEGYsBDR9SfKK00wUXS0d
	 JerqwBnsJOkQsAR9jTkSo5Dt8tK12cHv9L40gDQVwu+RFiJdj1w/duc3K+WKBiskyqC95
	 r/BZ/xpzLEaO/pBy4rgaUxholQNDZUz87jPfsfi5ZCjqQAld3MgRZ3SGJmDXUieKlYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pY8YY9Sz;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3AC606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3AC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pY8YY9Sz
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c525b413cceso210852966b.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970129; x=1798574929; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
        b=pY8YY9Szq+d9M1rvqnF4EqAWo9BaHDKe+Rjy+9Ffbk2lE0wj1Oge0EXR338BF0m0kP
         1M5NYRPEV2xjNpoROF8PLTbNu17cP2PKGyo/aWDRupvasHgY/8F8S7wPEj0xlBUYJoow
         NNDDjkUTwFqHYQK5zuvZ55H230Y4yrrSohylkmvZyHCNgPE20/B/tpLCNmBR8MJGe7m7
         FK4xmdOoanND+MbnRpm3yCqTsqBHQsGYbbMpt03Z/CvtqwSkqU/JzCOPSaQMucd2L9pX
         BBG3UJ17teHVq/oxrPJQaCBrDU164sjLVjgAixIVBOn5NgHvFbg/YgnIq2vNBPhJvcQG
         N8LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970129; x=1798574929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
        b=x7QSX0hMLDC+seknzQedybYzINljtysDvskJUpUGtCnimDjtPj0bZjApMR6uCYTDOr
         eJDgXnRBAsEsV6eIu2nFvGds1jcOgzr/WgNYb7hkbgbInfYhi9lRTvAHY/03pzX7zlSE
         XPX1Jq40SZGQHntM2IvzRA6C7+hxgFKSp42Nd1OkaAlWqHSVUvXi9pUSHj6HnuVm/TSR
         B9Tkdrev1WSGnU6qqK8G159oAbcQyqDISTmshStkY893pdiwQXB8Zt6mfgX6LAlNtkql
         Dvbn/9sfJWaNxBMowsqJNArIrboLdUHg6Dn1c5lrokjhmOr50+LwEeLnCOxLWvGXeLf/
         XI7g==
X-Forwarded-Encrypted: i=1; AL+hErEftzooNtxeLV+rUZ6vmdee1ZWhb7oKnoiSBdw7WSEasXoO09YOrVEcaB9rvbYq4ktZeg1SO5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfi2brb1ZuEJlyFUy0zAfs07GmdUsOgep0idRBBwOLJX0Hyda4
	P0GBQIrvuGpKKiQVSNf1CER386mT8A0l6wh0tswmESrLSke5x4TdpptOCAj+pvhhQvc=
X-Gm-Gg: AZFdTZc05oko4BemY8NskUVAD0FB3vNzc8wvRz23GX62tthwz68Mt2IABChAyhf/vs4
	2SuFkeM8OhG/KPSlxoS1/Hh7PKE+9qdQIeQC5o0lmr3vDi6pTDpOgCGLBqGdpmayQ09pqrnC0Me
	p5He68mFn+yCmtB1GJ2H/+Rc1/PdcW/jsc+YkLTM5E+KKF+SpLuaVeiHJ0uDHA1pTKgbPU1zMnI
	EWAzNsMKAXq0/OBBGsFgwJTVHANKLeBfok01i/BpxkyFzgIKMmajwdPadPS6kyBixxzHI1GPFE6
	EnqSJAAmX8R4KOrVjqPKdt4zdBfnVAMxIamiDTY+mGzu96negonIZAnbEbs1+6r6BaJe9e+yZqS
	pJ4mpRNJjQf5HC8DetlP5h6xPkY6DiELv9Wyu+J2E3QcuoKQ5aI0NxP6AgpeTMa66MGIbhbULQT
	kq2q4G3xGEPT+tNXSSC59OPgdyGsQjJL1xDnvO4Lpxrx/dcIakJRMdVbVeJM1zZ9R1Na0PKxS50
	/UhKylvpQKRQh+3ahy39UkG9hRqEbZ3hLvhwSIe93/j65FhK1oQmVV28UerZnOmWWRDUGeS+svk
	GeWSpj54nqg5kC/2jgDUHytG2imhetWX0+SsmLNHjaZpOYJCfVVQ9vHoyL+f4/rpYUIEZ65j3tx
	sPzRKa56IuZcZ1SxDxbAi4W2GqM+fEbJVCOIdLR43eRMiam5A4PfC3ySURfLz
X-Received: by 2002:a17:907:94c5:b0:c56:af30:98f1 with SMTP id a640c23a62f3a-c59ea7be98cmr241465566b.14.1797970129295;
        Tue, 22 Dec 2026 12:08:49 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:48 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:43 +0000
Subject: [PATCH 1/4] phy: phy-google-usb: fix UAF on module unload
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-lga-usbphy-rpm-v1-1-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Unloading phy-google-usb can succeed while consumers still hold struct
phy handles, leading to a use-after-free.

This is because neither google_usb2_phy_ops nor google_usb3_phy_ops sets
.owner, while phy_get() and of_phy_get() rely on
try_module_get(phy->ops->owner) to pin the driver, which doesn't happen
in this case.

Set .owner to THIS_MODULE in both phy_ops tables.

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..b820b1e34ad9 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -348,6 +348,7 @@ static int google_usb2_phy_exit(struct phy *_phy)
 static const struct phy_ops google_usb2_phy_ops = {
 	.init		= google_usb2_phy_init,
 	.exit		= google_usb2_phy_exit,
+	.owner		= THIS_MODULE,
 };
 
 static int google_usb3_phy_init(struct phy *_phy)
@@ -470,6 +471,7 @@ static const struct phy_ops google_usb3_phy_ops = {
 	.init		= google_usb3_phy_init,
 	.exit		= google_usb3_phy_exit,
 	.power_on	= google_usb3_phy_power_on,
+	.owner		= THIS_MODULE,
 };
 
 static struct phy *google_usb_phy_xlate(struct device *dev,

-- 
2.98.0.rc2.307.g244b56dba8-goog

