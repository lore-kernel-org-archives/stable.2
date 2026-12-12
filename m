Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060688;
	b=2L4DOkld2o0K6XyDM/vSFHaUQ6a4jYCEC1BH8xPW4YM4bnCr3AD7bjJesW6rwsBmq9K2
	 9hT1GwwQApf8xuSah1fKDJjY3rt5TeFpcaWnwTQNsev2renJ6FVe33A6IeKhFCw8gEBbX
	 oGnapquTGZm6+M6QqH+BaD26+0bLGlGJNekWkuiBnvhlGgGYOWKxPGx/+ptcVR/HnTPaB
	 X3rZSICdNLIFZMfX+HzHwkEwPiMTNRzFA4fnwYF7JUihClQKSTQk68Asa1Pj9T6f84RaB
	 Enz4PlbSbEfnG7xUX8B9lOm/FNEs/R32oZpcjou7B8LyRGj8TNkVSJH2f+rT9FWIomQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZbmPavSYFTmPTCjK965Zrkj7F4KzubnNW4rd6lbwaOI=;
	b=eBown0B5HmEBz1DSJkCsDhZ7x/hn3/xZlqASqEHgq/ycvJfAcvB0Kbfeysg0mgqjdSmU
	 5s722ub+dAOlMPyzHXLu1D3atMtlP+1bbAoWSfngiRDRMQz0vUeid4mg0F0YxNUIZS4to
	 vjii1pQKJoH3ugdGGsZZB4isKstKXI7wt6SOOC2jEbyvQOV6ccMOvG7yFU6Q9ut4A9eRm
	 Swa25KVv+yWgz/ohO2g0LLrdlNTfxJ3BlgSdQ3RdAzKplsQSpJEOAMK9U4agrI+z5fHGm
	 CmfYN/nisOtCn0NJaWQagyFKU9mYU4YU6QPdKV/H2vqSfLjapkTAPGgmlg2so2EXtLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R97UlP2m;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34788606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 07:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34788606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R97UlP2m
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso2366872eec.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 23:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060687; x=1797665487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbmPavSYFTmPTCjK965Zrkj7F4KzubnNW4rd6lbwaOI=;
        b=R97UlP2mhCmTnSLw4AoXqVKrT+Z8yWcMHaqytD9q3uAgwzLbpI8gOUgLvRtIL1JXcA
         cae71vwO8oOpruszVBOV9Hy+rBHtATFDq1lAg9eEz9QMw5XfkwaT6a6SL8w1ZRA9NjAy
         4OiMnJIbJIHgPkZ6fPasrO3/ssJK8QmrDsBu6UJPTv4SO29oGl8BEpOFHu4tD4FKc5So
         EjkNxgzP7ceIL+8zNP/i4LFnDQ1mU+TDvvbEjRJdyXyEjJ2//kLqMk2SpCOLwTvfsFD4
         EuZ0id7/cpDBAYGpHoJUq0FAKycMvRCCRiJ3Ajjhke0ypiE39ZbGqI4A2Jxgz2dowfMs
         CgAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060687; x=1797665487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZbmPavSYFTmPTCjK965Zrkj7F4KzubnNW4rd6lbwaOI=;
        b=oiHJysUkzidbM5CuShuYIKdds3o/bErPiBNRGy/Nj+/iE3vConDw/IYBfD4mVu3nKw
         zAvyBw2MwhUlNgYV07OtmwO3JC6Dil/1NxJ2XcTWfFkyHals2pDV94DqUarDB4ds444i
         UDJT1vMsxvo9iVaUQPg2mrK90EbU1f09eACGZIkM+pz0ApYN/RQVt8aNNnGmTjJt5IRW
         NjTOPX8nOztKKagSAyCUHY0m9YsLQKjB/r5CDXliF6jBawc2u8Qt3jEZJRYWasiJC3No
         l/8faMXhhSvmAocjWRvSsh1JVDtXi+VlisBWKZ/yDIbx8mRbSWReYJ+pQ2DHlkXfgtL8
         X5WQ==
X-Forwarded-Encrypted: i=1; AL+hErGydxwSqf/q4M0R30Na/brRAVVYSeESC7M9xcvk+wAhYlIOmcpyV+Z/0Rawk+HLEbuqJOZBvK4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tBipGDqqvQ6+daoRC7jcWL8ZhSlQcqTFRBNYa1KDQ46tv+BtI
	maR+1pOxcfFPtnB3j6NemxpfF6a7GZUTY3qVgppEQu/A3ElH4YkvVz2M
X-Gm-Gg: AZFdTZfCJjOmBGzZqS7LrLvX5xfjIaD/PAiA6VDOx8U3mQipLcHBIxKzLhM8mH6KGB9
	ndsqbGJL2UfqnKKn62h3BrkS9kGp6+bwvU1Da8cl7mI289mZ5ecWdB7u5Wtdi3l5wmbX5+MeI2O
	qUubK1fWoiBXrPIY9oM+sJwiz/0+MXR5aBsxQdx4KVW1tjmNvoK7BJ1kl7otLpCRR2Huo1VqnAD
	o/SQPNtxs4KJosjKxGM5FJY1cb7GssLGaGmDDIQSLEzGL2G2u3nt1dsZCbwD1aL43iBYRUO9VWh
	vNueiTdq+VXdYAjOAfS56PcYAtpdWmcQA1NJ9I5XiRGATT/DeBiw0rUVjiCfAQ9ZII8YbfQWoD/
	ifX2BMK/1NNtC4lWOErNZOc9MqUSVvOXhiCGZJWTvjnNN9Om1ycRm3h6eCFlsfPWmbNxOpUWlby
	pvaWEvtrp+ihVtnoiOt7WQRMXNINprSfJvHiJAZ1Dov0OnGQ+TwvK8iqs53pkvOyvUjZOH5Lqou
	sMOwmmShNus1ZFS4PrH7wIqw2kTswU9HUATw+3CBwzKFc7x8+xceLZSbgMugHgNOtv0M/z6Th9E
	teQJL85IrqhGBZRu+ystCpnB4w09yGoDrPpbLBRv0aAyZDLBfEtyU1N9
X-Received: by 2002:a05:7300:3b1a:b0:386:b494:8642 with SMTP id 5a478bee46e88-389fc90a273mr196897eec.13.1797060687152;
        Fri, 11 Dec 2026 23:31:27 -0800 (PST)
Received: from archlinux.tail748631.ts.net ([182.48.213.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm7774401eec.14.2026.12.11.23.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:31:26 -0800 (PST)
From: Gururaj Naik <gururajnaik166@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Basavaraj Natikar <bnatikar@amd.com>
Cc: Basavaraj Natikar <basavaraj.natikar@amd.com>,
	Sandeep Singh <Sandeep.singh@amd.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] HID: amd_sfh: Add DMI quirk for Dell Inspiron 7405 2-in-1
Date: Sat, 12 Dec 2026 13:01:09 +0530
Message-ID: <20261212073109.16992-3-gururajnaik166@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212073109.16992-1-gururajnaik166@gmail.com>
References: <20261212073109.16992-1-gururajnaik166@gmail.com>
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

On the Dell Inspiron 7405 2-in-1 (Ryzen 7 4700U, BIOS 1.20.0), the MP2
firmware does not respond to sensor enable commands when intr_disable
is true, causing sensor discovery to fail with:

  pcie_mp2_amd 0000:03:00.7: Failed to discover, sensors not enabled is 0

This matches the behavior seen on the HP ProBook x360 435 G7 and ASUS
VivoBook Flip 14 models in dmi_sfh_table[]. Add a DMI entry for the Dell
Inspiron 7405 2n1 calling mp2_disable_intr so interrupts remain enabled
for MP2 commands, enabling the accelerometer, gyroscope, magnetometer,
and operating-mode sensors.

Fixes: b300667b33b2 ("HID: amd_sfh: Disable the interrupt for all command")
Cc: stable@vger.kernel.org
Signed-off-by: Gururaj Naik <gururajnaik166@gmail.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index 25a5210..875f414 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -335,6 +335,13 @@ static const struct dmi_system_id dmi_sfh_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "VivoBook_ASUSLaptop TP420IA"),
 		},
 	},
+	{
+		.callback = mp2_disable_intr,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Inspiron 7405 2n1"),
+		},
+	},
 	{}
 };
 
-- 
2.56.0

