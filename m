Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504958;
	b=BNqjW5uQdk/UFZG4gZJY6ft9hatA8dVdF+yf/981LbD1xsE37AqsDkMzZr/GEuH3bJm8
	 edYVUjDn/SKUGuBDgl/6z1gvgGeWjkFkRhsM9rJWfx/jErCTO/MBnOpngRuSltsJIwnhG
	 Ygd15bFKH2Db+RUE0y0pKCIQW74lEmSgm+dG6MBFuJkm2vOmcVzXQRnJ0M44H6BW4KpRx
	 6z5kiQY4uRtNmBdhtb4l7NNAasuVjHVQHfUUJ4jf94DkwS6iWLbN+9yJb5gDqUcoNg6wL
	 6ZuZ+Opiuua17+aaizAP3X5v5FANIuagSRwxkxnOUwe1IzlVseqXhPhJUkSweehOURg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
	b=lpGRYY6Iek+JctJ/sNUmK01dg5A3lOj2UTQMgeheitxhbM3W5e7/nV1u3HSqwnuE88Ui
	 fRAFAhPgIPhlRJoyiclM5oBYvg/Af/eFDRb9wkQiiBYijAy1ULarEu7bo74cJ8XkRNQhp
	 rnSqoRVE0gXxurMqzsKXfwF/66/f78Bvl3ZDmvUzqF2IMg/8+eLCuEpg+wcJSm2lzY/nM
	 NCDesg9+QdCIeSU3moZ58FQ+um6QxkOX6UpgL97atzRfnKsPkDOuDWetskOdiXS7cvy7D
	 WrIQjQ/DChDjTsGrrvoQejdBjU6YOSqE0pWIzZy5dh0DF/BXAp+2QhEMSDXih4AxDjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlIlTm9M;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB3B606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB3B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlIlTm9M
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so714702a12.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504956; x=1798109756; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
        b=FlIlTm9MRXi6MYzZB0+v+EJprhMDrFpyQZoQmGgl7saUpzakZRYGlYlsUUre3LUvUy
         PFKO7It6kDkjlA+Tz3arGQIVTZpI9lUW4JM13PS5xAKYtI7DXEb53FiUkLlz7V720eOP
         XTLPDWlaMcZohaWtFwQFSR8S3x06WZu2v8qUpT+0978HDG1yHBo3AqCUB+l7ZeU60JaA
         BgDlkfksl4nPkL9nDCVb0V0x6X2QqqX8HfYJIszh90yE4JbljswF43n/FuPxT/iuE+u4
         FZjgmJZJ8TpcZNOaYp8BbrkmAxxHnknyhjqd41619pL2ZqfHatjVnKtfWxkmAelsj8QE
         Vxtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504956; x=1798109756;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
        b=pnwnqdXt9PCsvfBmKgzJfirSyq2BQXXzxBaHngwYTf6wIWB7pwu5Iom2Dqn2qI+AM1
         u094WWr3nryX4O9AKGoOe2EG3sS427+wMN62NWAbQhisClQL9S1OqHxASgfAslReNzHP
         4ozO+byPJJDy4oOJPfKiLqUVpSvTH9fOaI+9ianPDnFqmxsBhcj8LOygrZqB+2OfzOAj
         YbAn2qey3Kt0/Ab5ItmQv4MojUHXkOshpM5A5VanP8k5+14W3uD09EQJEgzPaC19Um1A
         MKKNUf75ETfN9+y1+72wrQIjnEtMMAWCnlC43cCrB+fnvG4FQPmFrQE9/wX7YcZ7rACf
         /9FA==
X-Forwarded-Encrypted: i=1; AL+hErE1ek5OmjXjryWnCn96T3uxw9bfnRMpBnuYFj5jnSEMa+lq1+arx/0qLIo67Rr2+z9pVAsdFPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAQvtgFk0Zf7GPy0iLIEm1qQOS4cBlyfCOAMilHnl7UGWsfNzN
	2FxqS2jnEiQ7u0LSRI8oZmUCvqIf6C7uKMpDWwyVeq6RF1PZj5QMdm7YKnwSI7LAjV0=
X-Gm-Gg: AZFdTZflHXO/HyAlbsoZxPW9lAkEQ22PkPAEKarqDoX8JjXXDRO7Vd9DBia9DtLJvGf
	7r5dhQcyKuouEFynkvXgO9gf6a3m3vYY1n3EKXfOGJxJ83Zg2CRy0+alqYzLv+qtAAIrF7Nzh3W
	I5sIYt3Szwae54nK3nCKuexoINZl2k1M1hEgVRKOL4mYPzbQEg4TTYCbjCiZVNvtbgEcTKkFuVj
	U89657S0LerLojxcWixCoic/vMQ8k1QuAEd7ZxfmBbFBT5830bXkFLrvBKeTEQGaVzw/YkdLLjG
	/6p5NnzJ5dNTuf14RijbFNuD46us4QfacmOHo770Vvs7dC8U7Hmp72nkSgPjM5Cu+QifZ+zBqan
	VgCp3VpHyIGL4l3UD9d2lUhJZRB4WdbTPp9NHTud7tYjXn5cD9jrarQMeuV6j2ng7CJ8GKR/5Bj
	EzX/8X0Hr4Yht16ILjOAGvmfjJyK1sUWHS6l8yHyGfQosgsVIsq6JspwEd8bQdElwV8AXYcQPf8
	3yWKZ2eFj2HTVwv/u7ripPSLpEfN6i592gDWWH3uEipcpQ8TityReQ0Sxma/U9b2rasgPyhaj7h
	mk78afpNAvjybqbGPch0NwaqaYa7JSTX56hb7vUouJWYWUMv+hdBK1T0LrkbN2Q/PzD8VoyVf0X
	r8VW3iFmXlgsk5yzuWpUdgA0XvtRP9gT6zYdVT1A=
X-Received: by 2002:a05:6402:5d3:b0:6c7:56ba:4bae with SMTP id 4fb4d7f45d1cf-6cb354834d8mr850029a12.29.1797504956020;
        Thu, 17 Dec 2026 02:55:56 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:55 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/2] mfd: sec: regmap cache fixes for s2mpg1x
Date: Thu, 17 Dec 2026 10:55:46 +0000
Message-Id: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIALK/I2sC/3WMQQ7CIBBFr9LM2jF0VIiuvIfpAmFoJ9HSgCGah
 ruL3bt8/+e9FTIn4QyXboXERbLEucFh14Gb7Dwyim8MpEj31GvM7NC65YlB3pzRmPNds/LuxB6
 atCTejubchsaT5FdMn61f6Lf+TRVChTqQ8vroORh7fchsU9zHNMJQa/0C2JCMba0AAAA=
X-Change-ID: 20261216-sec-acpm-fixes-779b6e0dc5ed
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Fix two regmap cache issues in the Samsung S2MPG10/S2MPG11 ACPM MFD
driver found while developing the S2MPG10/S2MPG11 power meter driver:

  * Mark METER_CTRL2 as volatile so regmap does not cache the
    self-clearing ASYNC_RD and ONESHOT_RD bits.
  * Switch all seven s2mpg1x regmaps from REGCACHE_FLAT to
    REGCACHE_FLAT_S (and drop .num_reg_defaults_raw) so failed ACPM
    writes invalidate the cached entry instead of poisoning it, and
    unreadable register gaps return -ENOENT instead of warning and
    returning 0 in debugfs.

Both patches carry Fixes: tags and Cc: stable@vger.kernel.org.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- Collect Reviewed-by (Peter Griffin) on both patches.
- mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps: qualify Cc: stable
  with `# v6.19+`, since REGCACHE_FLAT_S was introduced in v6.19 while
  S2MPG10 support dates back to v6.16 (Sashiko).
- Link to v2: https://lore.kernel.org/r/20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org

Changes in v2:
- Split out from v1 of the S2MPG10/S2MPG11 power meter series into a
  standalone MFD fix series.
- Add patch switching all seven s2mpg1x regmaps to REGCACHE_FLAT_S and
  dropping .num_reg_defaults_raw.
- Link to v1: https://lore.kernel.org/r/20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org

---
André Draszik (2):
      mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
      mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps

 drivers/mfd/sec-acpm.c | 39 +++++++++++++++++++++------------------
 1 file changed, 21 insertions(+), 18 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sec-acpm-fixes-779b6e0dc5ed

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

