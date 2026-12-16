Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430639;
	b=p/YAGGTcd7J98DHuJmG7MclI8XpJ3MTOPmLhbov24ZRshUm9TYljzOpKvQnVoZdpv6dV
	 XhZOKdgnEjxQR9962MfEUIF2B6mnNBhnSybHrwl1IsF3LM4CziXdi6uTzPkgGjwFMrwnP
	 n1GNG/Bn+oCDlZ/D3Pvma7jhvqSAzyZmZh7MD31YhsBGfJAHXAZvUeCXYoLMEzqYU2k6L
	 m/M2HiFBU+x5CRkP6OEQV6iRbhPpu9NmLCjWsWhKvQIk1quUq6k6s1jv4XyCx/iAgES9J
	 xK93pGLR1GIV30aEeGfyycM7zGbAyd2yMvcggA9XaBtNJ2as+/YLgySLqdsJnOai1/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
	b=Tdl+BOvdHGrg48+buPuX/m08yr4d8IOsUoyURljLG6wCvyI4X4Jqf4tICcE7dU75pOjX
	 HTz+URZlJqDk1HNYNwB3B6MNYFpoPuESX/1wgPtBQAenEUjg+CIz9B/EXg69MAvqrgNPc
	 CapfTr39LPX+quENUq82yTPcTeslMP8hjeobaLU1xFc8ks7bxse2/zAD9RxVT3DxqhHIk
	 bS5gwK//eG+VV6H+vxbWDii2JH3f78FcL4cBN5y0MIovhOhAno+jN5MOB/yMtl3hg/hgX
	 1RrEWQmv12AZSl+zT2AHyKJYC0HkJpFw4NePHkZPIuk+F5eKgQulGqTYOvy8WHmNuHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cC29fqfm;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAB6606A331
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAAB6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cC29fqfm
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5336a723adso146194766b.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797430636; x=1798035436; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
        b=cC29fqfmumLspWi5MdWo7gkRl9YTFatmwhq6QSycamxO8PbgzQ0Em4TX9KIPt7jF0q
         ydHW1UxM8OaLO87tbAONptwbTuVRf6/26of1w3MW9V1qJ9Q8Q0MNW6fwYoFboEyY92Rb
         /hRqs8bj3HSAY6F8OQIYKxqmSw81hxodqdRBiyZHTp0oQYLbeyGe0mnOW0qpYE9K1icZ
         C3/RXMDw7b+S6BAge6D49A22F99w2rg7sNqCG0v03uqnAPVxtqMywDHo6IhGhixRO2At
         WvpNygeHYcDwdj827xrYEYS88CAqu3H2vXgHn8gq8KIDlJmltHCrwCsfMImRtlbxAIUB
         4Cjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430636; x=1798035436;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
        b=BNiREmvtkYAVtXxKRBqgZt6H7KGsnPjxbY6YLWYUw3F8s88lsQ1C5mfoa4ulfJ9Mtv
         oDLTJfjBb9tcV00yhTGqhYxO8saraAPMH0Q5H1ndVe7aaqeYFy5u7axUv1+8YkLNrUIG
         EU9wBR3l+JsdSj3SaQhdnHr1QryBageJ7DqgOuT3fe+QnO0YxGgOjE6mxOwRRaZqRMK7
         aCd2fmxJOLm0Qt7AclHqBUNg3+TX6mJKkrhot1G+blnckLn4aXBXJ2qRmr9A03yCovS+
         w7H7uIiAGC2i6t+U+7xiPUPAaCefAC6Y4ipyYeJk6hOAYCBFrtj3exXcFH1qe0uEq1/P
         0gBw==
X-Forwarded-Encrypted: i=1; AL+hErHBUvOEwsywCugcSUZEeZZ8O4DCBX6mbTO2H20bK/UfcBunZDX7dJs/eQf8ix0OwdGAsu4ap2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfE8/5VNJS86Tj7atQ3XxMrMFKeWr10J8rbMopUfHL5ZETVmmP
	wwAXpaYC6yGBZS+ahkbK7fA3i0vbUxg/WWUItSL9a7L5Y4C1/3doIE7eCdCrFZBRAEM=
X-Gm-Gg: AZFdTZcuJNNCuDGjGT+L8GIcsZnToR+sJT53LObLRsuJtwDMEC5G0f9ZwyRF3BiqVYw
	RIjVzqOjOweGbED0Uo/HqOSuQm+TgsRqhtEBYNpenAArK/Vxr7XlaNbCqA79kQALvI7AwMdgXP7
	qBsGwizkO1iBpjZFNjVif3v5iF8/K2LV88+RcSH0NEkycEKI53Uu7AziHUjUDGQyWvXS5vcRFLK
	/MS4a1/SQm7CEcv1vTw+SEkj/5vWbIwDAaCLAJPExEIBxoE8XUDSE4PRxcFGZkXTlf5LLYqh6T1
	9JMees4bMlqdlTFy0+i9fYcXzx3d9wgAiBLz2YXZXgO5XvVC8eGaABdquQ4f52FcNCBwFH/pH4Q
	gip7Q2zNjljZilMHvsC92vYPG2DO+FyNHvk7HiVT0VZpK8aWNfZsGy5FtXBcVKoUImdzUYJypHB
	BnRrmU7Am1rSdC4SXSVandp6GaHkVsGec6OxItSlIy88Nh2E5emORbJJrTGzzQoeJc8K4gcYeU+
	iwkml3a0Wcd1nlwVHAzZAWdbx9zO8iFTYvbsa4HRyFkk4kk3DgATTQQz/1GOiRiW8He4DfRR6uT
	2MQhJ+SPSKL0WU92Va+wCiXddwa1DkqfGYJW1yOPhNpxrsyYyNZC53xDEEDSU8iC/rdzxesKrUX
	i3eevB6jEGvSNn289EQGXvgSslNFM+8u9olrQf9Y=
X-Received: by 2002:a17:907:9603:b0:c54:db09:c7c6 with SMTP id a640c23a62f3a-c566e4ef2dcmr293281266b.9.1797430636075;
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm85262166b.61.2026.12.16.06.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 0/2] mfd: sec: regmap cache fixes for s2mpg1x
Date: Wed, 16 Dec 2026 14:16:59 +0000
Message-Id: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAFudImsC/x3LSwqAMAxF0a1IxgZqwRbdijjQ9qkZ+KEBEYp7t
 zg8XG4mRRIo9VWmhFtUzqPA1hWFbTpWsMRissa6xjaOFYGncO28yANl77vZwcTQIlKZroQ/lGc
 Y3/cDfoH/vmAAAAA=
X-Change-ID: 20261216-sec-acpm-fixes-779b6e0dc5ed
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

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

