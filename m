Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224672;
	b=FsV9j/2BnlC64vrbQ9timqEqK2i9bxQMBIty9fcwTXbaXMtWLyyR8Le95Hf3+7aK5zVy
	 LDl7bnKZKLf9oTHJmDc5paQ3m0SKhKbO6R7sUOSfA8moEezB6OIOBa+V5ky0ha0ouD+ph
	 LNbLfXGbqXJXZaEewtFh8ZUjalxECGF8l+7xi7x/QVi3zYw58KLpAEmPFXNJxg1/SLTi9
	 VOzuAH8AO4AL+h53pZrdu1evImCQGmjfJDrizvWt6um10nVWqulX7pzn4Jzsl+RA1PvVv
	 pcvjsL+FsplRvr9yqtae0f6a7mLO8h/0JohejJPVtExw+/qRnZ7S/cTwHUflsuNby5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VE19CAWZjuy7XcwIc7/D3s2P+coMRJi6Y3yIX70U4qw=;
	b=SricANv7rf6NWxpBFdXlUNJaIjeHzglRXXTqW19ga3/TAM6s6fatuVjgTa1/zTH577BE
	 +o6Jskjz4u2GJD8sxu7ckvcW0kQQT9y5zeSv7ceEEY7oDWI0CnydP5RoAdrxGGixbVKjs
	 QLoBuD4dUElekakE+963Ljg6X/UVzFNDXuBjumhydAN55B/A01Y8J8jJsF5gO7gJyCEpt
	 1KPlqtcxlX8x2yzjhaTqmjJEHG6iohzHTxggc7BkZxBO2Uqboapjrd79MZc18w2N3Oi1K
	 yxzdKna8tMOSx2LZqGFRBIW62m6T+wXkvDyGVgLWLvd1mP7gvXsb8MnSx2PVO6yR/nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvREu8rt;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01302606A333
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01302606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvREu8rt
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38692f62b22so3105783eec.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224671; x=1796829471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VE19CAWZjuy7XcwIc7/D3s2P+coMRJi6Y3yIX70U4qw=;
        b=ZvREu8rtf9MiRflmmMadwdWLzvNxzj5RBIhBv4dIIqmiAHUvuyEfeBpRdLM66iR+Dc
         eATwsYUiVJn21fVyx/iAdDF7nJhdAG9S4opCzny1VnD2VVPDOyhla4UqjJrxQRm7a9XD
         KxneCMnM7cC1uXd+RoIcyphZj9h2CyaNIPJ+PM15CEYPbSpTQSwyreQQvlAV8BCsnMbC
         VCcVMsks5hjlw2pIjU6ROwMqVNxYHToIKYPdajXD8Q6125bWxlxN7h+CE48xFRkSbERy
         M46RE0jQgAtVOWpc5lAnfRSrcSVdavR2hTypExn6y52HB4QkfptSznpwBTKEl58G7Kp8
         xH9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224671; x=1796829471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VE19CAWZjuy7XcwIc7/D3s2P+coMRJi6Y3yIX70U4qw=;
        b=ibM607KftoRq9sJtVwHkMRfqACgFAz9m+5+6ww6k7GkLvtZHKR1LxQ1fs7M4Ly5eKX
         /1pOsAn58Cdyn5/VH6ChseVyC49OxDB0RGLUku+Avu8i25FF28SR5H93Ufd3DLIfaLnU
         fJIWlVgAjuNkBKKUrkIzD2DKuxc1jJoemTc3rUtJGg1v6fxI56hiycdE/VmQ+LS50Bni
         ClcwJdtCLdVUT/L1Lc3XrBqKS4j55OuWaO81pxqPsdJZwvlffNYRhutvtfMi/nW8GsmE
         l82YhAxhyn6zGb6X3MXu4oFc9zQCQmXdu2jRIrjjVnkDSXxXbZ40wsrvBR63uxnVB9AQ
         028Q==
X-Forwarded-Encrypted: i=1; AL+hErEfbOFtl4bEQ/rsALjNVqwqjjuf5gHBuySnCWdssaD/TeoLQcAUU4OOeyCq+dukUM0OcR/+Nhg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tn/ubW3+2PiDCfkzeFsuoZC7WVW8EoBphZ67vP3f4ZgKaWmqy
	Wyw4nG0gcV9/scDcVp95Mh7cvSsND6+DnZf3Ztj1bSleXHVsFk8PmdW5
X-Gm-Gg: AZFdTZfXlEKEBcHvCH5G3GMd6ESxAE5/gOCzr1RBvVIsZjWACz85UdOW+VomIRh9by1
	XzGdG6AommgK/Uu2UdMBeHT29ouesEgYyAPkXZUYQ6/mkBEanIs8HP7rdjso5G0UvKCSpS+faOk
	bGI0H3TcSXDR8Il/sgA9MZxsxO0aC5x+1++oQNJuJk0ALnmv97n+tgFVVM4qKyR29D2A4KAkyTh
	t5Mg4x4dKgTBaN1bduCm/pRN58J/qJV5lB0uNVo5g1xrM3fEbRgE+z3wn7TqtjnNJN4m8TWZgQz
	6utVt1A0dQpnC+tq8Z5fuLiKg6m5t6UY3R7wzqXRf87/h1RV55ZZVe1relBMPFb5OMlEQIBjTTh
	2hBC4p185eSUwJ4v0h/bRG1O9xpeSJR4mI+UZAypq4KDE0YGNnL7QopG6UzO2OmDyqpGruiouVt
	zdg3ZmEWsT02hJgPQBNe3+c+UJViDW4gb8UTC4/j9GY1hOVLfIOxHvlevWvJaianazIV/nMPsGH
	xJbZXfG5UOZu0E7DE5riZ+xjUokHkKWQ5OR4xyoIcMbOi4E253NX/DPV0ZhnSYOHlfDHSlptOn6
	hy1V3DdZr7sm22WLRDSn4MlYJY1kOxNYbN72ypnmP8vlzYGBck71yNHu2DI163cyaW4WdoeXi8U
	J0WcreYefj9r9d2vMlN1GWYhoXSosHihasyI=
X-Received: by 2002:a05:7300:fe4c:b0:386:9b1e:dcd2 with SMTP id 5a478bee46e88-3869b1edd57mr38231067eec.20.1796224670956;
        Wed, 02 Dec 2026 07:17:50 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm83959681eec.18.2026.12.02.07.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:17:50 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Thu,  3 Dec 2026 00:17:17 +0900
Message-Id: <20261202151718.694973-2-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
References: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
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

risp_io_params_buffer_prepare() fills the ConfigDMA buffer with
address/value pairs starting 8 bytes into the buffer, the first 8 bytes
being reserved for the header. The bounds check in
risp_conf_dma_prepare() compares the size of the pairs alone against
RISP_IO_PARAMS_BUF_SIZE, so it accepts one pair more than fits and the
last accepted pair is written to bytes 16384..16391 of the 16384 byte
buffer.

The number of pairs is controlled by the parameters buffer queued by
userspace. v4l2_isp_params_validate_buffer() accepts repeated blocks of
the same type and a header-only block still results in register writes.
For example 171 header-only RPPX1_PARAMS_BLOCK_TYPE_CCOR_POST blocks
with V4L2_ISP_PARAMS_FL_BLOCK_DISABLE set (1368 bytes of block data)
produce more than the 2047 pairs that fit.

Include the header in the check.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core-io.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index b60b91f43d42..5c6018491160 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, 8 bytes = address (4)+ value (4). */
-	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	/* Bounds check, 8 bytes header + 8 bytes = address (4) + value (4). */
+	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
 		return -ENOMEM;
 
 	(*desc->buf++) = desc->base | offset;
-- 
2.34.1

