Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496703;
	b=qeNh/8RzquTzEpTSD6+dZ1kAbCGxPVAlG9YE//nctsBfxjHALlPdHHdLsGViVMTbnBZs
	 Ncz224O1NEP0NrgOkug496e+sGe36Z7XwjNDoX1fjU3FoHWXHbCDlLg8uzYX5yYtMnNl7
	 WSS54EcQh5kRi7cE0ZScS2nLd3DWyNMaYfhaeh+1H21Wp13Ofp7goG9YXvqc8Sp8PxB5o
	 OZAjeEXX9uxMQU3izNR6OtBlKLoAFISPrvc4/E1yueKlc9lNM9mECBjYOqoqCw0F3z16T
	 t6n1Y6SQCefeW5bp5esJfup/P8wtRIGVO6m+dfjLOcKRkGMyp/BRkLFVHO2eLec7Sow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9MF/LReh1y06dJ9dm7fr2LZ8w+YOuAq5dBYenAfuAQ8=;
	b=lFU7B8tVvpuPIjqc7JV0Pbf7iOOog7WUcJh9ehBV+4iUIiDxlFSQgtWFgP45p8pYeyZI
	 TIL4PyYeqtHeziRrVy/fJi9dYMSYFEmX9PAupmKki7AJSTUkjVUvGAkB3rY/q88aNO8NQ
	 0pvPjonM9aO+8/JywSFtNYxP6MU0wUbIr0e2jS5Afcv82OiOFN8Tr7qEjQzlxlBqqq9Np
	 cpz05iBEKLd0I4b/BjMJNvFvg1xGjhXKr++y7esSuBbeEXK5AUm8dP5wci/6YwTjUGw10
	 z0aJtKZMdhks57po/U5d4SThY7021EWsQQOp4sw63GVQplg2OyZGmVUQY7C0/xpNT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuZ+9pcG;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C677A606A69A
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C677A606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuZ+9pcG
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1579078b9so2457704f8f.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496701; x=1799101501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MF/LReh1y06dJ9dm7fr2LZ8w+YOuAq5dBYenAfuAQ8=;
        b=cuZ+9pcGr+oKh8bmj34m68vjJ5dM2Xgf+/QDwHFzpo6MdLub1RQhiGOlKJ+ReKSAdZ
         vBLmLIPb8vyeZM40Kyt3kk+M3kPp3Sf9NbnbFdVch3/NIUtY3sD/5xFk7mRF0J053WhP
         HlwV9M1CVxtkpb1v7BSvSZJVKjMyvcJUVWUyq2dXJWrLyJEIH1fXKa2Vm7RuL/MNDC9g
         qn5LVK80vyZJXmspc77AkCYJPTBwkZGYgEyVE4+QAspS+ecNZGmNmWyMtqUzrMFPWCRq
         /CeSa3KGtxekKkjPVsebI54F7HZaoU6gOK+WtGn1J6PYBI8xCmk4l0a4vMcssk9MHna0
         cg6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496701; x=1799101501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MF/LReh1y06dJ9dm7fr2LZ8w+YOuAq5dBYenAfuAQ8=;
        b=NHRp6Fs8scV1NYKrDecizl6nf6mGRzMW5XlUOCYFjgkSv9r4lTqU4ExjMK1Dp+s51E
         UFKf/BwUae+G7ayLPtkx0ClaTjba0U7Lc8kkRREL5i5o4jhxiylsUkneO/Ja1rqBzyq6
         GOgdTIXKZRQbzxZwCI/qQha6o5G8zOG2ma+EA7k44yNsJz/kxmQpy6RsTaIKOSlexTyE
         WHhdQqhOf2dWJWKuCJRZPoKuaZCogxdRvCLGizwgKjXy8CCwGMW3aXjMYbHGpIANzCTV
         m590mtnoQYhKzU7qXGIhHVtPgE63B70e0xko0IGVGFDt9aHt+sQayVMOhXBuLIZeNsPC
         eRpQ==
X-Forwarded-Encrypted: i=1; AL+hErEkjBGUnAAt//e1AmMldNcxYXU3X1XC7WeE2AWmf2A0AwveAhwlb9D/BuBDJmo1pMdFW7Gd8Bk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi4uzcWKTFRk+rJOumlwbfehF1bTz4hCMccfDzijWhV+n6M9cw
	MbW9YDdehmhS7fF1LPTNTI8I+BcCaGCv0deARi2BZc4mscJozRVSggxUpwM/dn5s
X-Gm-Gg: AZFdTZe8Efp4NSsQt+2Vns/cK19nyXaWuFcH7NT5lOsRq5IivJSH0Sn7MEfzFPhlWWE
	0slzdSe9EA/atku/QYJhikQhHI4JyhpnHUiNiiMs0SVsNrk0KSkWcOhkpR2PB0iz6O2DWztRGpW
	OFPbspRVeEdqYxV4DqxLwBfHEUj1WBltZSrp9dAOs5fm4K/qU33y7YAtSBgLE5Gt6eMgO7ZfJlc
	3EBCHh12jLCHdV2MqqGhd+Iwt79iGkrT3xRcX09LwnWkr631S+4lcKTwbxezJpZSYk585kFFYZ8
	F800qhfWyuHpHJhtq/XdMuJlvr1f1olRS6Lv2yZybkpN9OHJWbPzSc+5L5aHhkc7+sxMbpvAt5z
	GOxEg3Ifdart1LPRtYB1r0gJVsX2fCYpS9g7NkYHD83jtLBbm1MA2ZWfx1S/HGFjkQtbj15resJ
	W5C4I9X1ZacXV4Ma9VX2expSyrRQ3ZpNZo+vlXvcgwCSOmtS2y1Iv2SWbZk9MDXV7nJ+C2LZ4S5
	OZ3jQas4EL+IwRkMSM2jUOYVelzTnpTh0cGeTo8xSHHS8WuaOWIOCsDQVHQKXxd1s9s5HH2emLv
	lSR/Si8ifojobJQuF9tFK61bX34kzmv29hqKCtRNN5YQjr7JK8isx60Qz4tub2kkqQdQix8X
X-Received: by 2002:a5d:5d86:0:b0:4f1:37a2:ce2 with SMTP id ffacd0b85a97d-4f137a20de6mr27779611f8f.40.1798496700885;
        Mon, 28 Dec 2026 14:25:00 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:25:00 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
	David Lechner <david@lechnology.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/4] drm/mipi-dbi: Fix buffer overflow in 9-bit SPI writes
Date: Mon, 28 Dec 2026 23:24:51 +0100
Message-ID: <20261228222453.624081-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
References: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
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

Without a D/C gpio, mipi_dbi_spi1_transfer() converts each byte to a
9-bit word, stored in 16 bits. The length is in bytes, but the loop for
RGB565 pixels handles it as a number of pixels, so it converts twice as
many bytes as it sends:

- it writes up to 32 KiB to the 16 KiB buffer, for all the updates of
  more than 4 KiB;
- it reads after the end of the pixels;
- it skips every second block of 8 KiB, so the picture is wrong.

This needs an SPI controller that supports 9 bits per word. The code for
the other controllers is correct.

Stop the loop at the end of the chunk.

Fixes: 02dd95fe3169 ("drm/tinydrm: Add MIPI DBI support")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 1583f7248573b..463dd72f35dd2 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -869,7 +869,7 @@ static int mipi_dbi_spi1_transfer(struct mipi_dbi *dbi, int dc,
 		unsigned int i;
 
 		if (bpw == 16) {
-			for (i = 0; i < (chunk * 2); i += 2) {
+			for (i = 0; i < chunk; i += 2) {
 				dst16[i]     = *src16 >> 8;
 				dst16[i + 1] = *src16++ & 0xFF;
 				if (dc) {
-- 
2.53.0

