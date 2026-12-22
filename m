Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932184;
	b=MTwmxjoixLsbXbOKq6IlnZNmXfkGqpzSFvKQpqzX/3PHOP+BhmNjtnzismqErEO7ryhL
	 dZDKLlYAXhP0y1SS+ict5dqJfQzwOhSd75VY9VyfXqCKsAPbkMw6acX8ypxTyhKH+1CE2
	 TAGFIT+ril1EQenxqPrHyQ2FvYMvthjBxzchQcMJIfs6CcmK64lcIz+Q5L5GWmEj7UtuH
	 lyN9Q/jMi2BfChOi3Nxq24MqxQNtL/+4t6zHra3/SC6WgXpVYbnnz+QJ7MtloO4LBP4tY
	 9RYUHXfaZ1Cg72fElS8kLNfczK9JUqfLt1lP1RAcZ/oZEoUnt3wKM+OmREY3C6BsFGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932184;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=50uIV0TN6Hx5jXV6WuIpmSF8al0CxBXu4nY/kLDH79Q=;
	b=QKZf874EA4V9lE53ddjE376Fl048vP56l4WusKs4EgyWyvcj7GXr+9ykMUDmaghnjoC2
	 KSGPSrIzu86N14wXtI5JbJDFEF40n8nDc6hwPNJd0Af2coiXA7+bz0HhHHJv+ptuAMJIU
	 aiho/nm7k098DfScBqQZmFpE+koDorNDiNFwpugwDReqWiegd9RJHDMwuFivWivUKdglR
	 taOZA8xIMO/V+IXBRYqT6ydL6xhxsxQ4B4K8ZjGuqdnkG6hhaD9Cw9d3sX1vNv4HkjpSE
	 7ugqsdL49jPja01T8I0n8Nk2sKJlv59e8z0xscXVCBmJOkuT9gpR+PTNj6XCQNwXHdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FA7606A333;
	Tue, 22 Dec 2026 09:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65FA7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xfuZw-000000004zx-38Hz;
	Tue, 22 Dec 2026 09:36:15 +0000
Date: Tue, 22 Dec 2026 09:36:11 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ryan Walklin <ryan@testtoast.com>,
	Andre Przywara <andre.przywara@arm.com>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-sound@vger.kernel.org
Cc: stable@vger.kernel.org, Marcus Cooper <codekipper@gmail.com>,
	Philippe Simons <simons.philippe@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH v2 1/2] clk: sunxi-ng: h616: Fix the audio PLL sigma-delta
 rates
Message-ID: <bda63b6bf8e81f9f91c91fac57ee481f863a1ae6.1797902264.git.daniel@makrotopia.org>
References: <cover.1797902264.git.daniel@makrotopia.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797902264.git.daniel@makrotopia.org>

The sigma-delta table of the H616 audio PLL holds the PLL_AUDIO(4X)
rates of 90.3168 and 98.304 MHz, which already include the M0 output
divider of 2, and ccu_nm divides the table rate by fixed_post_div once
more. The PLL and the 4x, 2x and 1x clocks derived from it are therefore
reported at half their real frequency: N = 40, P = 5, M0 = 2 and
pattern 0xc001eb85 (a fractional N of 40.96) give 24 MHz * 40.96 / 5 /
2 = 98.304 MHz for PLL_AUDIO(4X). Store the rates in front of the post
divider.

Fixes: d0c322b6e4bf ("clk: sunxi-ng: h616: Add sigma-delta modulation settings for audio PLL")
Cc: stable@vger.kernel.org
Cc: Ryan Walklin <ryan@testtoast.com>
Cc: Andre Przywara <andre.przywara@arm.com>
Cc: Marcus Cooper <codekipper@gmail.com>
Cc: Philippe Simons <simons.philippe@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
The H616 codec was tuned on top of the halved rates: apply this
together with patch 2, which doubles the module clock it requests.

The real rates follow the PLL_AUDIO_CTRL formula of the H616 manual
(3.3.5.12) from the register contents (0xb9042701 with pattern
0xc001eb85 for the 48 kHz family, 0xb9021501 with 0xc001288d for 44.1
kHz). The same halving made sun4i-spdif play a 4 s file in 2.01 s
whenever the codec had moved the PLL to its sigma-delta setting first;
with the fix it played in real time when the PLL already ran in the
rate family of the stream. These S/PDIF runs predate commit
d0cd486a2b64 ("clk: sunxi-ng: h616: Let the S/PDIF clock set the audio
PLL rate") in linux-next and were not repeated on top of it.

v2:
- split; the codec change is now patch 2 (Jernej Skrabec)
---
 drivers/clk/sunxi-ng/ccu-sun50i-h616.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
index 8f53605eaafa6..f18a025d20275 100644
--- a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
+++ b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
@@ -223,8 +223,8 @@ static struct ccu_nkmp pll_de_clk = {
  * frequencies with less error.
  */
 static struct ccu_sdm_setting pll_audio_sdm_table[] = {
-	{ .rate = 90316800, .pattern = 0xc001288d, .m = 3, .n = 22 },
-	{ .rate = 98304000, .pattern = 0xc001eb85, .m = 5, .n = 40 },
+	{ .rate = 180633600, .pattern = 0xc001288d, .m = 3, .n = 22 },
+	{ .rate = 196608000, .pattern = 0xc001eb85, .m = 5, .n = 40 },
 };
 
 #define SUN50I_H616_PLL_AUDIO_REG	0x078
-- 
2.56.1
