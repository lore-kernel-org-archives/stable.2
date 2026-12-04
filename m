Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347433;
	b=hLZtiGNx2/bbeRAWEVPDC6JKIlOVEuzfpRcjS/R2VW3GHM/MfZziyKiZ4F+6YOO2d42d
	 AUfkIW6yEYuuJEmsqv4JTWL2/iQ29+jVotAvkav5iSo5FipdWdtcrSYYMrQlcSBFjlWzl
	 PFPOvrxMlxsJjjzGJw50wt93LCBdw1LL0xbIkSmCXw2Qz5AvSWDkYmDb7iMu4E76MyCng
	 VqOJciTyVk3U2FCwcFRzbNFL/2qBdxhmFzcEeVfXXkZUfQHtT2fU+NrwNJb5rdTuWFOtK
	 FhIiITTC/9S4QmTSADrGwDd09JRFwW6HEVTl/6Z+KOlzHvD0WK7StvfadzXyQiIm4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OYAHD1NnIwih4P0PRQYqRv331Qd3dxwdNeVGVimOw+E=;
	b=XWWxHVwijksFZj0ssRODjr+Z4be5YJiVVsVYOUz3oSADSuGlGWlFysVjczOkyV3qP7XH
	 xaUYdl+PuQlZcPuWJ4O2mcvtza+VxKIYlx2wGadjjz7uirTshUdlfs+oHcerZyFE4b2WQ
	 Rg2bjnv0QgOSVgi0EmVwWQb+ug0DRIXfoJtCT1dkD/biFxg/oMpeV65goOIfkZserO2lU
	 PFOhpbjBgXSyn3HU1epkmIdWSA5696/d7YI3M3knZPqq6fI90q3pfequJsXzN5HJRnBl0
	 BrPECm8WhJz/RJOWg9w28AecpRg1l3VgvGMHqFe3AB1Czm8S746uL2E7LK2KN80xSsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKhbQfT9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FA5606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKhbQfT9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07B761F000CE;
	Fri,  4 Dec 2026 01:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347432;
	bh=OYAHD1NnIwih4P0PRQYqRv331Qd3dxwdNeVGVimOw+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iKhbQfT97LmOlVoHT1XVtsLZRwXCP3LKG1MdkCsg5cJ5me0if2cQCO2euqXjfBU4K
	 DdgnL4VphczHGHZ20rkM8y7ddZpFnIOe0062L6xYV1MMsLrLve+1c79Ujw6stCiWb6
	 3u9YWeogLxCwPNi4AFIFhsPWjz4TmNUEdq3iGlGjRqPfp15cRUmX0Bv1auCPcWNe/T
	 GMgcL+LqFyGADLzFD2/fGoH+bHRkWLmKjJ4LdM1AYy9a2t83fD4UyBrCMFECYUHNCJ
	 uDnb5EmSzw7VTXGmwLYRf+U7uS1s3xNg5kh3pllfENE1VmH1r+zfV7QmI/leax095J
	 Inqivlz84qiLA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wentao Liang <vulab@iscas.ac.cn>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] drm/vc4: Fix firmware reference leak in vc4_hvs_bind()
Date: Thu,  3 Dec 2026 20:23:50 -0500
Message-ID: <20261204012335.1616723-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120245-tag-sculptor-57d0@gregkh>
References: <2026120245-tag-sculptor-57d0@gregkh>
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

From: Wentao Liang <vulab@iscas.ac.cn>

[ Upstream commit af200e91c7b996177aa90981b2f0e794b085d43a ]

The firmware reference taken via rpi_firmware_get() is leaked when
either of the devm_clk_get() calls for the core or display clocks
fails, as both error paths return without releasing it.

Fix it by moving the firmware lookup below the clock lookups, so that
the reference is taken right before the firmware property is read and
released immediately afterwards.  The rpi_firmware_find_node() call
moves with it: the device node reference it returns would otherwise be
leaked by those same error paths.

The candidate was found by our static analysis tooling, and this change
was prepared with assistance from DeepSeek-V4.1-Flash and GPT-6.1-Sol.

Fixes: 2a001ca00ad5 ("drm/vc4: hdmi: Rework hdmi_enable_4kp60 detection code")
Cc: stable@vger.kernel.org
Suggested-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20261106092016.2282805-1-vulab@iscas.ac.cn
Signed-off-by: Maíra Canal <mcanal@igalia.com>
[ sashal: Reordered so the core clock lookup comes before the firmware node/reference block, since this tree has a single clock and no disp_clk hunk to anchor the move. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_hvs.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_hvs.c b/drivers/gpu/drm/vc4/vc4_hvs.c
index a52c4843a9929..cb1a6d07ab419 100644
--- a/drivers/gpu/drm/vc4/vc4_hvs.c
+++ b/drivers/gpu/drm/vc4/vc4_hvs.c
@@ -860,6 +860,12 @@ static int vc4_hvs_bind(struct device *dev, struct device *master, void *data)
 		struct device_node *node;
 		unsigned int max_rate;
 
+		hvs->core_clk = devm_clk_get(&pdev->dev, NULL);
+		if (IS_ERR(hvs->core_clk)) {
+			dev_err(&pdev->dev, "Couldn't get core clock\n");
+			return PTR_ERR(hvs->core_clk);
+		}
+
 		node = rpi_firmware_find_node();
 		if (!node)
 			return -EINVAL;
@@ -869,12 +875,6 @@ static int vc4_hvs_bind(struct device *dev, struct device *master, void *data)
 		if (!firmware)
 			return -EPROBE_DEFER;
 
-		hvs->core_clk = devm_clk_get(&pdev->dev, NULL);
-		if (IS_ERR(hvs->core_clk)) {
-			dev_err(&pdev->dev, "Couldn't get core clock\n");
-			return PTR_ERR(hvs->core_clk);
-		}
-
 		max_rate = rpi_firmware_clk_get_max_rate(firmware,
 							 RPI_FIRMWARE_CORE_CLK_ID);
 		rpi_firmware_put(firmware);
-- 
2.53.0

