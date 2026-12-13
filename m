Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177166;
	b=D5Vwcf+o7EH2xnl1b052qgCT2tmdGwX05c11cCaP/YCVzdsuCzsv88CafRp34g0F/gF7
	 t/Gd6jtMantqD7zRzIZDdOISrsTocZVR0K4LYNZ9wuI6EqLFLPdv9kSdcVRI1IKye53G+
	 Cql0xCrgrVdg6KnflbJ+cD2DRmPXTk9AF2bB484cDybAjcBMAi0NmOZZnclejhtJA2z0M
	 enTDNco6QqcASUu/VtTfTmm5CGHFsokTGDNx47SHqflm46TvqKlHok3zC5+JwCBmaD1eo
	 TiH0i8I6OenJMcm5Xurg6lUEEkaQUX7C0lxl/QIlpIHEb5hoVn3SuNqaUwaDpILSHWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YTiWaarl/+9u1iMZUfjy0RU9E14LeFV9URczsChoIeI=;
	b=wL1QEFLqF782kqOFQ9dUXmQB6l1WpXMIdAdbetWHJLjovJUTC0Y1ps+s4KYBeKsQYh0y
	 fZ0qAKAxq9tAZWYb0nMQCNGEpj8WvOu4/ImUFGIog59AVOKI/jlpvOxprS1ZXv5reVo9y
	 pvFcsYghgZdAi/jE2rYu638TxPGz5NZr1eEBmwcXERSQQZ2axWDuAYBS3ShqJ0whsNmhZ
	 CJYjbz+jBRKnYGwq0c2X2i+Cb3LBHRZVYDSvKO/5WxjD5OohWvevfWfwyGvRxLtE08lXj
	 CwiWvcWo4kQDlVseL4EoaI64mc2k7RHd1qopBr7eA5p1zpX6iki7X29sxGnyT+/glsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QixypDa+;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9083D606A688
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 15:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9083D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QixypDa+
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9213f004a14so34901586d6.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 07:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177165; x=1797781965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YTiWaarl/+9u1iMZUfjy0RU9E14LeFV9URczsChoIeI=;
        b=QixypDa+UFVk2Wk91HuqZqF5b3YNS5Yh2n2FLbnE2HTWNeN2b/huX19/zIv8e1SrEE
         5I2dSOz++jFmBTHZwyx9Ybo6uSucPyNxnnAIC1qZS450Q2hT9iex8KcU4/Yn5jkbIJxV
         eMszpHuroXJlSLnL0Z/rLON05myfFft++RWszDygyJ7e22WUaOeO677fUdjn+fEaFrth
         RwSNlVk/SSvLus4QCKxn7YDHEN7nNXNSr0bxyjK8OXZQOuOBZRAVLM6OufwNFUan/55b
         WltGYvcR/TAbSjub5naEVOvOSTJlh+yNUtBP5yAnjigocOaGf3DlLWIAVoR8i7zRL5qV
         Tzhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177165; x=1797781965;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YTiWaarl/+9u1iMZUfjy0RU9E14LeFV9URczsChoIeI=;
        b=opwZCCllclgKR3Kvx05zc4IE6+A2SUFHm0Cyb3IApLy/jSCyk/xXfDLae8ynvZYaJ1
         ZorRC/OCN4lFUf14Vk0jcaghrsYB2WxbGACIMGif9bJK9H2JvGeXyrXEn0qy7t0zTOK/
         yOn3MPPcXjErK7rynbrKM2vU8NraAc/ctBjW38wDVfiXdnr1KWks281g0HYTDvUZRLPG
         wVAclaJo6XhRPhNogCgDkB3fIQi6voKJymQUexjl9R6ZYEkr+ESsH0HVD4qedBqfg/aJ
         TX0oX8mart0yVwMESyo/yyDX0Edxy6NaMOjKe887uhLsP3FUSW4yINZwYbC4M939EgIX
         klzQ==
X-Forwarded-Encrypted: i=1; AL+hErHzgyulHoC+nURcB2Ybkuyph3KYGJXCgW+/R8lKXR0gjXTDYR3FGeH+hSbt1Q7sadbcpibbV/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqOmXunCLYKQQPNKVokLMq1TvPi4cAzkmeOGjqdGlovfOeBkY0
	bx/R5gvfe2IgtVBvi4mqygT5fkwh2LKw6n1UD2s2cPKh3ZpYZNNydvuF
X-Gm-Gg: AZFdTZdPzBAzhAOQ1lCQqgFgBAhmbNKUqSfqC7Q+gqbjpjn5TZKYD6PuI4BUhoc2SP5
	DR33jWkjblGTqpXxRSL/QhogY/RxFw09NJj7QyuBQ8kUw+qLpR4IrScpsear7Fybw9xPkza6tXY
	jVGsEY6cXOmvsv+UQFYSCyy7JIH5Gx/zMVPG81LJ3wxEK/hZkUZrcoeYxtco48+Jx70Hizu+aju
	PNmc6YGDe8AWIcJ4d5dqiH2nLoRXzsd54XMXag2YqD19ku2RoiLBkvaTnUOy4+0rcKYpASCa1fE
	4jRBTizRVSWFfK9tpWMTiwm1vxuvPC3pcLAs8c0uIQfyVEBlqf6UoKfGPY3FuvibsDz0y0sdV1q
	rEwNmyfCn8g4+dpUgkmpNNFFTmXKKG82TO58vYzkd8LbhKon3cAmwUSagKySdwnCP9RfS0oJ7od
	Xv99+U96uhFeCjp8+OO09qsi5vnoSzY2Pbe27PllUam0fDJ8hV/ZcU52pOsZJQrTScc5I/x+3aC
	7LoM2agML2UiazwsNDUb7q9nwwAv6E/yRNbdzqEuUuotUckP+E4jLZeHvbd1oCotDLmc77884w1
	pK6+si51c6i/VJe49fhdFHPNaqWwN6NInOk=
X-Received: by 2002:a05:6214:5f12:b0:923:d255:49b8 with SMTP id 6a1803df08f44-923fbffebd5mr69080136d6.19.1797177165576;
        Sun, 13 Dec 2026 07:52:45 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-92407c6a40bsm15782076d6.35.2026.12.13.07.52.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 07:52:45 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v3 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 10:40:52 -0500
Message-ID: <20261213154052.08361014ae20f8bf@gmail.com>
In-Reply-To: <20261213154052.eebd759fb7418dfc@gmail.com>
References: <20261213154052.eebd759fb7418dfc@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
pages match a registered shmem buffer still returns
UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
buffer index and offset in iod->addr with the server's buffer address,
while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
The server decodes a bogus buffer index: kublk fails the write with
-EINVAL when the index is invalid, or if the bogus index hits a
registered buffer, the server silently writes wrong data from that
buffer.

Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
Documentation/block/ublk.rst.

Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
Cc: stable@vger.kernel.org
Suggested-by: Ming Lei <tom.leiming@gmail.com>
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
---
v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev()
instead of skipping it in ublk_dispatch_req(), note silent wrong-data
corruption when a bogus index hits a registered buffer, and document in
Documentation/block/ublk.rst.

 Documentation/block/ublk.rst | 4 ++++
 drivers/block/ublk_drv.c     | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/block/ublk.rst b/Documentation/block/ublk.rst
index f07611b0d4..b182835fc9 100644
--- a/Documentation/block/ublk.rst
+++ b/Documentation/block/ublk.rst
@@ -599,6 +599,10 @@ Limitations
 - **Contiguous data only**: each I/O request's data must be contiguous
   within a single registered buffer. Scatter/gather I/O that spans
   multiple non-adjacent registered buffers cannot use the zero-copy path.
+- **No NEED_GET_DATA**: ``UBLK_F_NEED_GET_DATA`` is not supported with
+  ``UBLK_F_SHMEM_ZC`` and is cleared by ``UBLK_U_CMD_ADD_DEV``. Fallback
+  writes use the buffer passed by ``UBLK_U_IO_FETCH_REQ`` or
+  ``UBLK_U_IO_COMMIT_AND_FETCH_REQ``.
 
 Control Commands
 ~~~~~~~~~~~~~~~~
diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 3ab4a5e91b..5e0ed5afb5 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5030,7 +5030,7 @@ static int ublk_ctrl_add_dev(const struct ublksrv_ctrl_cmd *header)
 
 	/* GET_DATA isn't needed any more with USER_COPY or ZERO COPY */
 	if (ub->dev_info.flags & (UBLK_F_USER_COPY | UBLK_F_SUPPORT_ZERO_COPY |
-				UBLK_F_AUTO_BUF_REG))
+				UBLK_F_AUTO_BUF_REG | UBLK_F_SHMEM_ZC))
 		ub->dev_info.flags &= ~UBLK_F_NEED_GET_DATA;
 
 	/* UBLK_F_BATCH_IO doesn't support GET_DATA */
-- 
2.53.0
