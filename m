Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204124;
	b=W0gq2l4fO6wNiroHnMEzs6bjMLBImR1l7Z7iVer70iVdMPpnYSPG36h1QZpGRlAfddl6
	 bDg239G878FWuK3TZjZ9I6jwreixrJXjoaGvBzas1mHLF+ngbjZ0StNlu2Dd9dcTsUUot
	 sRslLsTZzTzU7yDT1cPnfdI57UjJJv1Fv3WR5xSjUXhtgA0sYZ4gQRB+PLRtNRXbJ4gai
	 p+muPgPTP0JEmxbZChFMb3XZPYJF85Hi2IqvVeSGq/rn7o6LwiAckCSUbIj+JNegLAak3
	 SZ46Ct696N3GgVDJ2GYfHDnOHrQN0XqUPPvR0/EcE+4XCSC3YrGlVBx41P7F4g556QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204124;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OFKH3FBbgkk008Pzq2rGSG6qkKsFlg7X+eE30uy/ElY=;
	b=ECzhJf2oUP1D4/pCWdYrlV7LxKQvfXoTC2ZWIGQHi/HNeBgXtX5s9l0R8FGnP7MGfJ7c
	 l73v4MKvxswmxKTWe4leddbhf1Bi0r49pNKMMQpZz8MLXrH6X3NjcBENY9eswksPh8mGW
	 Xj2+FCqazVLdfAu6qHY7vfl8ZmvyB8/1FKbt0XvkeIzpGZLehULMmM660ugVdVVKIfczU
	 GEm8SvzQievj4N2U94AtQLnUtp4o5mzXi4DrFQYU9uJyHOtcMos4BtDc8JTtqnqYPXPOn
	 KtdXSzw1Opl29tI59DqvVhWP6OiyKxdOCVVZ9pEd9O9f5yEdIqXaaSv5Ssc7x9h7YNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOvVX8L6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035EA606A338;
	Wed,  2 Dec 2026 09:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOvVX8L6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B751F00923;
	Wed,  2 Dec 2026 09:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204123;
	bh=OFKH3FBbgkk008Pzq2rGSG6qkKsFlg7X+eE30uy/ElY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UOvVX8L6kkgumarEArQjDEhWQcBn6DbCQbun8lSDvIbAW42Tepe7dhXRDNOWE0mce
	 iTQi/4XBMRq36j0eiH/7GZYTgp4wzpw+zW1yYmyQWsxpPOgAL2hIX0333gHwTvzikc
	 hNDRZsruGpCxxy9+8VRBXY0z/JdrLcc7IthosweuneAct+TqVcDjrsKJYPdF7s3mm8
	 kLPr98vJvBxyrxDG1xZma3/bFv0T8r7koNaZee+SIMWXWMOPlnqy2kmvfgYF1TmUt4
	 U+e7jky2SOJfhKqPKwBZnMEEApwXsyBRs9xxPPUWejwxp7n+LKIeL2YsDXyY3zmci8
	 go/KDI773XYgg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH 6/8] memory: stm32_omm: Shift and mask AMCR value in stm32_omm_set_amcr()
Date: Wed,  2 Dec 2026 09:33:53 +0000
Message-ID: <38de9a4431c4d997fc56cefda75ca8d6ae01c56c.1796203994.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203994.git.lee@kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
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

stm32_omm_set_amcr() passes the unshifted amcr value to
regmap_update_bits() and reads back the register without masking
against syscon_args[1] before shifting right.  In addition, if
syscon_args[1] is zero, ffs(syscon_args[1]) - 1 evaluates to -1 and
causes an undefined shift.

Reject a zero AMCR mask, shift amcr by ffs(syscon_args[1]) - 1 when
updating the register, and mask read_amcr with syscon_args[1] before
shifting it right.

Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
Closes: https://sashiko.dev/#/bug/linux-c5113484-83da-4bf2-9016-a95d3bd37a5b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/memory/stm32_omm.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
index c6f605531239..211ef9bc59b6 100644
--- a/drivers/memory/stm32_omm.c
+++ b/drivers/memory/stm32_omm.c
@@ -49,7 +49,7 @@ static int stm32_omm_set_amcr(struct device *dev, bool set)
 	struct resource res, res1;
 	unsigned int syscon_args[2];
 	int ret = 0, idx;
-	unsigned int i, amcr, read_amcr;
+	unsigned int i, amcr, read_amcr, shift;
 
 	for (i = 0; i < omm->nb_child; i++) {
 		idx = of_property_match_string(dev->of_node,
@@ -105,14 +105,21 @@ static int stm32_omm_set_amcr(struct device *dev, bool set)
 		return dev_err_probe(dev, PTR_ERR(syscfg_regmap),
 				     "Failed to get st,syscfg-amcr property\n");
 
+	if (!syscon_args[1]) {
+		dev_err(dev, "Invalid AMCR mask\n");
+		return -EINVAL;
+	}
+
+	shift = ffs(syscon_args[1]) - 1;
 	amcr = mm_ospi2_size / SZ_64M;
 
 	if (set)
-		regmap_update_bits(syscfg_regmap, syscon_args[0], syscon_args[1], amcr);
+		regmap_update_bits(syscfg_regmap, syscon_args[0], syscon_args[1],
+				   amcr << shift);
 
 	/* read AMCR and check coherency with memory-map areas defined in DT */
 	regmap_read(syscfg_regmap, syscon_args[0], &read_amcr);
-	read_amcr = read_amcr >> (ffs(syscon_args[1]) - 1);
+	read_amcr = (read_amcr & syscon_args[1]) >> shift;
 
 	if (amcr != read_amcr) {
 		dev_err(dev, "AMCR value not coherent with DT memory-map areas\n");
-- 
2.56.1.911.g883d8bcb20-goog

