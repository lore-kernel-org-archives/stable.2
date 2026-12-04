Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397872;
	b=pf692inrCEfLlOOs6ogneZSusTcRkJzBgn8yDyEteAwRphqP7+xNielBqQpj1+plWwKx
	 uzOb5DeyuL2UkLUZl9wB+XJr5Vv6JgccSg/Knk2E9nhvd2WJN4DWmyuKdiDF/h+mG4KCy
	 v+osbS+VfeW9FIIm26eFVbjF6jkfCXvR6kX4ZWYvC6vPBZ5jwYaU6u0T+XiPHf1Hq8+Nv
	 7Rq5unSNdNfERkyxcyssfk3jJcW7wZet4HyV+jskcBSzlcqXDa4KIK6kS/I7L19L6sAD2
	 j2e3fmUgop3TU5o2X/0fm5BzEecN7YBZwuELlaEpa8yVNHvnMAgydSR5u0I/RzSOUpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/MNFF7r0wvlC+wgJuqGkscnxqLcShKVuAEfP+5RNxJI=;
	b=dMeWPNgQFvs3R/2nNGCLpqV4bWGU1gd3cyZMkCuJ9MrlTQs1AeYKw8NlNXKNCZlUfmDy
	 f0F7UcnkaYL6eblm74Mcioe5EOpncgz1ymoIF0jwX9j46AHTFBLxfkAS8waqxxqQAb1xM
	 2VJMCBDLNP6n8Vz4z6VwWRkrUP6fUm7wixwEBeFNdlqhVzpuFAvew2ryWxrKpn/MQhTwh
	 Gv6xIDUwW5/O/UdnCwGGBFUu8+7tRDY+iH71EI+kzjnG3njzAWm7eH8LpQqZIR8faaa0V
	 xigY7qX2zwtS4NlqNFN3+601Ur1u4uHOUmKCHYdffraPj83nYIPW0rcX2KNSiK0OtlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKbYX0IL;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D89F606A33C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 15:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D89F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKbYX0IL
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1530515f8f.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 07:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397871; x=1797002671; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/MNFF7r0wvlC+wgJuqGkscnxqLcShKVuAEfP+5RNxJI=;
        b=EKbYX0ILtQKczsNU25bUfqzXlJgXE8QpocaywxWoa6ze78rRnOjj1EoXM3QvwTUEDC
         v4+UDNsKkjOFR93+m3TWMZWK4Izngf+hTj8lR4+DU7RpKNVH9dIYEY75vaBIqy2FSawx
         wplv25Ea7WFL1ygsVNZLiEWoGmo7Aa9fZ8brOeQT0F2G5YUzakT8iFEbacZeZr5BD/Fn
         Uaex3iyBffEc60JWnt91Ubi/5o45Y9hFd8abzQA42R/Rk1ztnhvRH9j0Uaxor1x93lnp
         MuZjwhfOQb7g7mxfC73X8kNqDoQGKrNa+kiHSNnjfn+9+tgpuzZqXpNaXTFPYjO1vOsa
         +jUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397871; x=1797002671;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/MNFF7r0wvlC+wgJuqGkscnxqLcShKVuAEfP+5RNxJI=;
        b=chSWljsZlviuwkoR/YntlZFA5zkdkczyHC9bjqvPgWqORZ2+vIZSKnpa/qMaGkFjKx
         7MlG0nqAdWMcSjpKgqA6NXGTBb9k39W2NaRH/4lhKJ1VLHscOusHEHR4uueQE7uu9N3O
         XyaUb+Nn9EApxH0tUTO5607ds+9VT7cbryZEupGTqCLJfJGmVzVxa3ms0WAbWipBlYwZ
         Ad3js2D06eQdp2uLD8qb2nC9hXhMqucipR1sAX8lVfIqDIKbofti5tGFYLKYGXS4/4w3
         uwUCKjI9u1Nphi3eR8zG8moDuqGSvXKbzCGjO5rJmoicTVKZCTtMBT1Yp0dfJDBZdnhr
         CPQg==
X-Forwarded-Encrypted: i=1; AL+hErEaweqK0mUKMPixC29Llh86JjMmTPXfiAYRuw2zFvu39oyERTK72KpcI5lvJm0MAqIrmQ4BnbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU/VTzk+0otDU/hV9FN8c1QSaGksyrdIYx+O74eBBLNTKIqB9K
	BuzNsipWK8z7RYobdvS2thNFA9Qt/qbQseROJkqxdSdgSjd1djZdIZxN
X-Gm-Gg: AZFdTZfOHfbC2BNTb8O0ygyyeIIxK27sclUFycspKYiS8OehXzth7EXUBbP0ocwqNkx
	DO0UDgx5Gpn2Ufhtxoewt7tz5iKs4RW2gOnat4efKUFnQ3KtE+u/lJd2MeoCwVsQZbU60oTg5Mv
	/+Z7yK/T58gSG1n9fLbohEbjTV7IEmI/rLRebTbFa0OMmfvnfSxdD5LaYPvYJBKq04bhM9LRyB/
	wMoy0ekQBhK3hehwtqA/SpGnOeV7nT+FKja+DzBihmKkoSYmmvp+lkSpcDky6eRx9TDob+GJ6Qe
	+OBB+YumQ0cu5/p8C/wy6BiwmiVeWspEWeWnidpwyCnyPsFG9Yq6Yq4jPaZGZJCpOEw57lmDvq3
	E+Cj8hgi0oag2kDmxwyu8UU1Wb+HTAO8h86O0LBuyPH2m/SeQ2/ShmVFfgN5WOfN0Tujhkf8mJn
	WYbjf9OCWOLeLGBdtDegYCPbvKLcs5gbNdDaUZcfOsO3C0a/cs02mupG9PBnm2cdR0y9PAXzOro
	FW3Sc0mvNjAC7Cey22S3mCdDqeO8drYVXtUtsS/i7U25XIojxoOS89ydx+a60Aj3i8ihk9WgQ6u
	P82mSlggcPgaosu3pNuzsV87/97U5kdRkMofXNUFrYqkJ7S94BnxE1E3Z668eWLIUUuz9AIW06c
	SCq7yCk9zUAUIY1InKXzOimLsNMnR
X-Received: by 2002:a05:6000:4510:b0:4a9:6c58:1799 with SMTP id ffacd0b85a97d-4cf498ba905mr8454578f8f.13.1796397870445;
        Fri, 04 Dec 2026 07:24:30 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm5808420f8f.23.2026.12.04.07.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:24:29 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Fri, 04 Dec 2026 16:24:19 +0100
Subject: [PATCH] Revert "drm: bridge: ti-sn65dsi83: Remove NO_HFP and
 NO_HBP mode flags for LVDS stability"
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-sn65dsi83-revert-v1-1-8c20f86fa254@toradex.com>
X-B4-Tracking: v=1; b=H4sIACLbEmsC/yWMSwqAMAwFryJZW2grfq8iLvykGhdVGhVBvLtRN
 w8G3swFjIGQoYouCHgQ0+IFTBxBP7V+REWDMFhtMyOj2GfpwFQkSu4YNqU73eYmtYUrHYi2BnR
 0fsm6+Zn3bsZ+eztw3w+tkD0pdAAAAA==
X-Change-ID: 20261202-sn65dsi83-revert-0b0a71528f9f
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sudarshan Shetty <tessolveupstream@gmail.com>, 
 Andrej Picej <andrej.picej@norik.com>
Cc: Francesco Dolcini <francesco@dolcini.it>, 
 Marek Vasut <marex@nabladev.com>, 
 Alexander Stein <alexander.stein@ew.tq-group.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 regressions@lists.linux.dev, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

This reverts commit 4af021a97773 ("drm: bridge: ti-sn65dsi83: Remove
NO_HFP and NO_HBP mode flags for LVDS stability").

Since that commit, the DSI host sends HFP and HBP blanking packets (mode
flags 0x2e3 become 0x283). On a Toradex Verdin iMX8M Plus (LCDIF ->
samsung-dsim, 4 lanes, burst -> SN65DSI83 -> Riverdi RVT101HVLNWC00
1280x800 LVDS panel) this makes the image unstable. Andrej Picej sees
the same on a PHYTEC phyBOARD-Polis i.MX8MM with another panel [1].

Results on drm-misc-fixes (4d6d0a4639a3 ("gpio: tc358762: fix reset gpio
handling")):

  pixel clock  hfp/hsync/hbp  vfp/vsync/vbp  before  reverted
  71.1 MHz     36/24/64       8/8/24         broken  OK
  69.3 MHz     72/32/64       15/8/15        broken  OK

Pixel and DSI clocks are exact, with DSI at 6 x the pixel clock, as read
from the registers. For 71.1 MHz, the video PLL is preset to 1066.5 MHz.
Without that, clk-pll14xx picks a 4.55 GHz VCO, which adds occasional
glitches of its own. The SN65DSI83 reports no errors (0xe5 stays 0). A
longer HSYNC hides the problem. Dropping NO_HSA or zeroing HFP in
samsung-dsim does not fix it, and dropping BURST does not fix Andrej's
board [1].

The root cause is unknown. Andrej found that a faster DSI link works
with the commit applied [1]. Luca noted that the commit did not fix his
or the author's panel either [2]. Restore the previous mode flags until
then.

Fixes: 4af021a97773 ("drm: bridge: ti-sn65dsi83: Remove NO_HFP and NO_HBP mode flags for LVDS stability")
Closes: https://lore.kernel.org/all/3hfae2i2i2toxbo7hg2if6pztaswgnfj65xfm2c4ofljc6jhua@slaqoewn4mxq/
Reported-by: Andrej Picej <andrej.picej@norik.com>
Closes: https://lore.kernel.org/all/20261127124012.3664549-1-andrej.picej@norik.com/ [1]
Link: https://lore.kernel.org/all/DINH3J2SM26P.3KE6GE9VPB1OC@bootlin.com/ [2]
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
Luca asked for a revert with these details in the regression thread:
https://lore.kernel.org/all/DMTXMG427D7Z.MVUAQQE9B08W@bootlin.com/
---
 drivers/gpu/drm/bridge/ti-sn65dsi83.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi83.c b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
index eb5b249cc43c..e802d48c622a 100644
--- a/drivers/gpu/drm/bridge/ti-sn65dsi83.c
+++ b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
@@ -974,6 +974,7 @@ static int sn65dsi83_host_attach(struct sn65dsi83 *ctx)
 	dsi->lanes = dsi_lanes;
 	dsi->format = MIPI_DSI_FMT_RGB888;
 	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+			  MIPI_DSI_MODE_VIDEO_NO_HFP | MIPI_DSI_MODE_VIDEO_NO_HBP |
 			  MIPI_DSI_MODE_VIDEO_NO_HSA | MIPI_DSI_MODE_NO_EOT_PACKET;
 
 	ret = devm_mipi_dsi_attach(dev, dsi);

---
base-commit: 4d6d0a4639a335df10598e6a4373299bc3f167c0
change-id: 20261202-sn65dsi83-revert-0b0a71528f9f

Best regards,
--  
Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

