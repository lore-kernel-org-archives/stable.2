Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671203;
	b=c6MGK5XGtNPKNLLaImVe9SKO6YmBiK3rQDkbYgE7tEqHZoxpua/os/HHxgbFNkwz5mAH
	 7+JFIuSPipgJmHEMEX29S62uwqejOh5Hx+muVL/Ju09FQAGm/9I5bGzuGbSLvM2t6xVOr
	 Sm7Q4+4pDQZc+mtRbaMLXQkfWXZN4tj/dONabSkoty++7waw2x4f/bvJI3FyTMem+7121
	 DHXpFilTXqEMXfnAXeRagixoqpXV/TdH/iiMQ+BmHU3NkiQLuccWR768t8hKOhA7BOYN1
	 pipjOqZgdlBaD+hvNhsbOCSYj5bFNRk/2eMjdWVdLzNNkrocTNv8SkfqmSw2rXf4MfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qZZrryltP9ORlSi2IMI53I+HQDrz7Ifi8MP/cr1lduA=;
	b=O8OofJSVVinwqOHlxkghtjdOo7qsNRl9/PJmqbT0noUZSB5XDL2NWkIRgZtJ/khbVMyf
	 gqV0yjIa/q1/XwaFJY/bRKHc/RsmP92HbbHKUrPvlv4Zl3z05v8ILD573OYFIw73cLLbD
	 U2AET0muVLi+nJx5jZdIJO+QdvWG57U1EqpubEUdfMn9u1F9YTpimfRWo9bY7A3SbRjnT
	 SDLOd7+3sieGfbCvFrwr3HOyTrQZ1ESrsyUypS54D+aMSu19DTyJMdWSzbB45E1n001oe
	 77B9Eb7Kx24sqWH5sDOU253T3fxDnbO8YCNus6mTYOOt3JQZgYNL1TQLGS6d/FfH8Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sz3iuy0b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A389606A31D;
	Mon,  7 Dec 2026 19:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sz3iuy0b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B391F0093B;
	Mon,  7 Dec 2026 19:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671203;
	bh=qZZrryltP9ORlSi2IMI53I+HQDrz7Ifi8MP/cr1lduA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sz3iuy0bwJnfweHR+ImVsCLwkIidhJJVAMG3cW7k1hQblgngH0qAyYOPAT+b0eoc9
	 YZzv0qrKPz0XOEXdugefezN7kf+aGDqKwdj6ORfEqeUzMu6/qiNFRxJpO+kd84rP+Q
	 IQTsC5Vk/JTXegCyqi2mWBUlBIxIT2AYX4dQRISxkgQdw6jOYHhzAkr82SIT+q9jWh
	 FuxctQ6CqLMtpJ1jZs4uit3sAheJkstf9EWAfCYg5Bb4g2qA6aHrRAVIXY5gp+hBQ9
	 ZHZDJOPKwM47oPhCWrwWAI3U9ZyZthozcldubH9a5X8KnqRbUcDXrDgtyL51D1sP+N
	 pzXlF5xqjvsOg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/14] EDAC/versalnet: Fix channel count calculation in init_one_mc()
Date: Mon,  7 Dec 2026 19:17:20 +0000
Message-ID: <20261207191843.1919506-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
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

MC5_NUM_CHANS_MASK encodes the channel count zero-based (0 for 1
channel, 1 for 2 channels).  Passing the raw field directly to
edac_mc_alloc() allocates zero channels on single-channel controllers or
a single channel on dual-channel controllers, breaking DIMM layer sizing.

Add 1 to the decoded MC5_NUM_CHANS_MASK value.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Closes: https://sashiko.dev/#/bug/linux-bf7d13c1-5ad7-4f66-b0ae-5b954c64d24f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/versalnet_edac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 70cc35acb4d3..9ac4747ed3ce 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -796,7 +796,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	int rc;
 
 	config = priv->adec[CONF + i * ADEC_NUM];
-	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config);
+	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config) + 1;
 	rank = 1 << FIELD_GET(MC5_RANK_MASK, config);
 	dwidth = FIELD_GET(MC5_BUS_WIDTH_MASK, config);
 
-- 
2.56.1.915.g69d5ec7298-goog

