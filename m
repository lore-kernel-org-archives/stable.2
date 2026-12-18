Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568421;
	b=ov4lqkc88hwthz9xYbgEXaU4tqqp7WxFfLOH3hmqLi5/qX5LSMf+BxLA4Hn/lud48WOh
	 rtN9ri9B5+HkCAertDjafThjIa4cilcR8Q89sWaLVZml9I2nOWBhQLu5LkKIyFFHoRieV
	 1QohgCh2N0n5u5gtmWfnPztY33BJwBlw+3q8qRmBLKcuCO8oOrAKbvRC9/xSlLDzK+CDX
	 WmJs79pKrbikD6kYFk3IeMpiTWthHG6/+gHADeuyKiV8zmueGDQsze6ADR34ziWqVlMWf
	 dAveeULBmOBDjnGjIb5Lx5/F8yAtCT1JqhdrLhp4nQjwoSn9/q8oI0jBHJGn914pIzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hkb/pynq8HowoMdtwNEY5tFPqV9zkO/knc20oDOXrSw=;
	b=ZflccHxXHl04DU92HpL/1b9H1tGOD0HRZRbdkLaZrZ/lA/s7KRFrDsy35+kS5Bcq5hw2
	 EENEFHwVS1N9PB0fWPILqkzbvcUtmn4Vs7UtU7Grj5dZtzEQet8WaufpTOtQS8XsjGqXt
	 Ilj6dX70+OaDLkYYJ/SeugQ6wWtXaBwMK5pTYF3jQSyHInhLO3neSSZSAqM7/Vp0vBXnd
	 8aZ/unqjAazweowUmRqPjpyl+b6ZSe5VRAqySD1iCkj1YXpG+etuKYbOG8MjWOXJPu4HY
	 O1Rj/O8MdoMk+VDjICNFC4K10eq+Air4XlSXpiukv4rYDjVJ6xCRT0et6KZmsKDwVTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRKB4E0q;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3757B606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3757B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRKB4E0q
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so8737705e9.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568420; x=1798173220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hkb/pynq8HowoMdtwNEY5tFPqV9zkO/knc20oDOXrSw=;
        b=bRKB4E0qe/nGBrLMx61l5VXMailtAUJCiRin1RsA+Vn5yckBPdDowMdcpuAgN43nSF
         0WrDzXOjdwj057BrGOdZCsC7Yf7sURQHvueMVov9ea83+pCirmjD8vYR6CMUMOilW9lM
         bs38Ev37gUafse4LLOEpDbJ+FlR8FtoOyVgzIkt1j+UdKpWuGVbzL4dW9BX47/YIpsrm
         wTRBZLs4OgdE1hEel/kNrFkyldZ2CsNBdy0K0NCwSoDaIQ4TDZT7z9Ywa+kNR0FZK+eH
         v6ZmKAc+/me6HXXTvQH+uTx0WX51fXPCboQKiy1f3NceXXWqv2mLGaKqHbREMEbtdpH0
         7QjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568420; x=1798173220;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hkb/pynq8HowoMdtwNEY5tFPqV9zkO/knc20oDOXrSw=;
        b=AGnH0b293/lL/69QkdDF0J/6czeAi4TGeG0hfiD2aSF3kO7xKiOzHNDf3CZhgcosfZ
         qTWYQ0n+X026/myevSd8xyaU3v//KsTueNg0T/lxs0ruCgXyXWHLHM+TZo9HRSFKSZGd
         Ty6TG1OXrFINyrkOl0IVocKOjn3KJUjWWI+Jdv4Hb0X/Yn3fbjEDq1MbCCq8+bCdCQ9U
         GKF56MnOw2qp82dObsqxlBWVnDf61aoCKT+rdxCR6wdVA4q8qLL3x32j56QQ+1CkeU83
         0WN2UxVQcgExuFwZZqihfgsRU6jdvUpjL+ag4GgJi2FwdcpsDSjz4k77irJEMpx2oBkN
         zfdw==
X-Forwarded-Encrypted: i=1; AL+hErGGVuyQS7M14TKwpsu6hmBTv2H1UM0x0K+qPpnEeRp9YKtEoKNNmzw/iQbC+kuxX33r7qXqoO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZPvJkxfojxNywfNVq7hfSEmmZkR03lYKyYBuSP8//W7gL4SOI
	9lZ/nlIGQv4A8Cin2pfXa1xUtn3CpGnM2Vkmggyr5tailM8Znlirz27j
X-Gm-Gg: AZFdTZc2zAD1p3fJj7DZfhy24+8Me0xkNTQJLcmLZfgVKYNQRj5mnJFruqbks/nA/qw
	98WNu1CEa1WTGvjFn4mpkNE+U1w6hXF5kKaBe2cf9MsYbk62RYI5foMNuhb4LvQmgVltT99yr8r
	eZslUxc+lUoV1jQvWjIm3NLk7OPdRE1J26RqKtTtmKC3CR8r61fdThipWg1ZephIkZKWjQ6lhYB
	x1oiHSXORpThW7A6X3VN8S+GLWwoV4l/eWgAb4kZhVM+UgQqKDTkmaTzykyCLobKfVQvCXuKUYx
	OcLHUivRAvIeYXGUBz9u07QAoeGoenLhDVA6dwop+8pWY5nZzAHDhwkGIzaefHOe6ZSmmnT92ZE
	FlUi7CoZzwk5KMIbyzG4BY7M2xmnjwsX30hPjlZWoOWpAUiY7xKav6znmN3BCs7MNq4Sf0+9H2Y
	aY8IGluQ/pLN78d31BTSlNHa6c1/i+tUWbeioI5BxHEN/2x8BELzPJdnaOvGXhNkORcWFLCevRF
	0XCHt+2+NgGkahD1BpWDjO3s6cL4GWf4nyOl3VUK9UBxYpOSNqIwUdCmviG/ZLA86ZYTVlpML5u
	pZEo2WFcq9/Gsjh+IUib14lHlZ2WsSD1nGxx2pjkDIk9MeAQ08iOHOh1eyAVraObfZ8Yqwb03Fp
	v3X4vJpUdboqYjjCh5ATwOIbP0zGlo/DdcR8WAp4rLrap1vHeyVaizgqpyIsEJwRg5X13BeDFEW
	jkMijCsJ33mi99QpjkHH4XLLZfoTYROIW1wo2cTpxMOn0EgtR/Ldfy/V7rQqgBgk6bdNxeCVuyY
	zeHgZH01JkTANgbASXbogc9kBsFKIQ=
X-Received: by 2002:a05:600c:34d5:b0:4bd:803c:837 with SMTP id 5b1f17b1804b1-4bd9e0fde4emr67903575e9.17.1797568419475;
        Thu, 17 Dec 2026 20:33:39 -0800 (PST)
Received: from fedora.tail7e968b.ts.net (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm16920381f8f.30.2026.12.17.20.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:33:39 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org,
	Bruce zhao <zhaolei@awinic.com>,
	Weidong Wang <wangweidong.a@awinic.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: aw88395: Fix firmware bin header array overflow
Date: Fri, 18 Dec 2026 05:33:38 +0100
Message-ID: <20261218043338.53554-1-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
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

aw_get_multi_bin_header() reads the firmware-controlled bin_num from the
ACF blob and appends bin_num child headers to bin->header_info[].  The
multi-bin header itself also consumes one slot via
aw_get_single_bin_header(), so a multi-bin header needs 1 + bin_num free
slots out of BIN_NUM_MAX (100).  A top-level bin_num of 100 therefore
writes header_info[100] out of bounds, and a nested multi-bin header can
exhaust slots already used by an outer header.

Reject a multi-bin header when 1 + bin_num would exceed the remaining
slots, and check the slot count before processing each child header.

The out-of-bounds write was reproduced with a QEMU kernel harness using a
crafted ACF blob (trimmed log):

  UBSAN: array-index-out-of-bounds in aw88395_lib.c:182:19
  index 100 is out of range for type 'bin_header_info [100]'

Fixes: 4345865b003b ("ASoC: codecs: ACF bin parsing and check library file for aw88395")
Cc: stable@vger.kernel.org
Cc: Weidong Wang <wangweidong.a@awinic.com>
Cc: Bruce zhao <zhaolei@awinic.com>
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
Testing notes (not part of the commit message):
- Reproduced on a QEMU x86_64 7.3.9 kernel with an out-of-tree diagnostic
  module calling aw88395_dev_cfg_load() on crafted ACF blobs; no physical
  aw88395 hardware was available.
- Repro sources are in repro/ and raw QEMU logs are in logs/.
 sound/soc/codecs/aw88395/aw88395_lib.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/codecs/aw88395/aw88395_lib.c b/sound/soc/codecs/aw88395/aw88395_lib.c
index 7d0cbd3..cdaf0cd 100644
--- a/sound/soc/codecs/aw88395/aw88395_lib.c
+++ b/sound/soc/codecs/aw88395/aw88395_lib.c
@@ -163,6 +163,11 @@ static int aw_parse_one_of_multi_bins(struct aw_device *aw_dev, unsigned int bin
 	unsigned int bin_start_addr;
 	unsigned int valid_data_len;
 
+	if (bin->all_bin_parse_num >= BIN_NUM_MAX) {
+		dev_err(aw_dev->dev, "too many bin headers\n");
+		return -EINVAL;
+	}
+
 	if (bin->info.len < sizeof(struct bin_header_info)) {
 		dev_err(aw_dev->dev, "bin_header_info size[%d] overflow file size[%d]\n",
 				(int)sizeof(struct bin_header_info), bin->info.len);
@@ -193,6 +198,11 @@ static int aw_get_multi_bin_header(struct aw_device *aw_dev, struct aw_bin *bin)
 	int ret;
 
 	bin_num = le32_to_cpup((void *)(bin->p_addr + VALID_DATA_ADDR_OFFSET));
+	if (bin->all_bin_parse_num >= BIN_NUM_MAX ||
+	    bin_num >= BIN_NUM_MAX - bin->all_bin_parse_num) {
+		dev_err(aw_dev->dev, "invalid bin_num %u\n", bin_num);
+		return -EINVAL;
+	}
 	if (bin->multi_bin_parse_num == 1)
 		bin->header_info[bin->all_bin_parse_num].valid_data_addr =
 							VALID_DATA_ADDR_OFFSET;
-- 
2.56.1

