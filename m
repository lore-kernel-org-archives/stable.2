Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357502;
	b=21EiZlFuVj0Hh03AvL+Qix3EXOBjpITBEpHfhIqHbcXqBIy/T+T08pYRA8BMqZsaD1Zt
	 qYMZIBDAB8AbTSjArG3joVGfIfvaA6PJ23dMZ4FTdEDLAL1P5V0AsD0U9+qpJNfQNlSgk
	 1uRDeA9ML0jQIZDVzwWT0oH3oc5Bwa4EZ5dZAWI+4KAAtIlH/JG0R1E5nQy8yIlEHw+aM
	 M3vlAVCWo8jXK1Cuk/ZENGtMtOh+2LOS/9rwzjbymjkW0qFcLzyOswt8GsG3HpE9hRz+I
	 B+l0JoK6czdozfVuEYlVsOjgADR0gGJ+8OesDTEPtYbgpx52VpcYEcHkrQEJCn6kl1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nk4I6XW6YAuO47uNj9cYZEnc8J/33r6ihE3eDY6Od34=;
	b=WVzPgx6u/E5mKCQMdr+oXD/Z41nKoyBEvNd5dXsuxjsmcidNhTGaAxHF4xkeVahF3l+x
	 KYHbn3KDGFjeKQf2/QIvynHnCEcB1yyeiKfVVPa18XNUKY2Y9SMvcWPDnXEr/pZ0uc9L/
	 k/xKEIf2Oex0ykpJEr142kIlykx+3KULOAFvil649CqfKRr/qNloo5vDUj1uODYsAQEsK
	 MHdyFOtM2c0AcI8LpK99Az0dZNdjbdKPmVTTXaJ23iNe6wa5qZEL2BcbAVJ5Z5JZCZsR/
	 zEYbuJ/evb6LvJuGkNy2o/zZ/D2OdJ0eBoHl/jaMJBgjj+HbRWLCybFX7A4Rn5p5SsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbV6ZqYr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E00606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IbV6ZqYr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 176171F01564;
	Tue, 15 Dec 2026 17:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357502;
	bh=Nk4I6XW6YAuO47uNj9cYZEnc8J/33r6ihE3eDY6Od34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IbV6ZqYrCH0nctA+bBo3LrCUYxIlnyDRziwygpFi75xvmsHdv7vpqzz0HfLTGFX6C
	 sXf2BRhdyNXNAyD+ZhyXgZA9LjZuwmRp6kD9WRyvI13/CoC2Qt+U3maajHJIzASVcP
	 COnepeDxkqZvJoIOeFNRExG8/5iD287FPVSjg89sKM1t4Q+eIjC2QWzbtIcUdySU8K
	 ljb8s01Z3kPwLEEOFa3CQEyNOUaPTrPTHa9sYQkQoJtemXWPjtCGln4Yz7JsgXnm7i
	 YUqyW0mE6h0TPIzWpBCWw3kY2wTWDftSsv1zgp3kqiId64S+3omaGe+etHO4PRutnn
	 WbzVh8wW/e4mw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 4/5] memory: atmel-ebi: simplify with scoped for each OF child loop
Date: Tue, 15 Dec 2026 12:58:17 -0500
Message-ID: <20261215175809.1265490-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215175809.1265490-1-sashal@kernel.org>
References: <2026121534-stalling-manual-d3c3@gregkh>
 <20261215175809.1265490-1-sashal@kernel.org>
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

From: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>

[ Upstream commit 50e40b71598cd19d59683c989bc5b89140e70d28 ]

Use scoped for_each_available_child_of_node_scoped() when iterating over
device nodes to make code a bit simpler.

Reviewed-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Link: https://lore.kernel.org/r/20240816-cleanup-h-of-node-put-memory-v2-2-9eed0ee16b78@linaro.org
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Stable-dep-of: c3cc990de568 ("memory: atmel-ebi: Disable SMC clock on probe failure")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/memory/atmel-ebi.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/memory/atmel-ebi.c b/drivers/memory/atmel-ebi.c
index 50f474abed527..00ea70214b00c 100644
--- a/drivers/memory/atmel-ebi.c
+++ b/drivers/memory/atmel-ebi.c
@@ -518,7 +518,7 @@ static int atmel_ebi_dev_disable(struct atmel_ebi *ebi, struct device_node *np)
 static int atmel_ebi_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
-	struct device_node *child, *np = dev->of_node;
+	struct device_node *np = dev->of_node;
 	struct atmel_ebi *ebi;
 	int ret, reg_cells;
 	struct clk *clk;
@@ -592,7 +592,7 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 
 	reg_cells += val;
 
-	for_each_available_child_of_node(np, child) {
+	for_each_available_child_of_node_scoped(np, child) {
 		if (!of_property_present(child, "reg"))
 			continue;
 
@@ -602,10 +602,8 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 				child);
 
 			ret = atmel_ebi_dev_disable(ebi, child);
-			if (ret) {
-				of_node_put(child);
+			if (ret)
 				return ret;
-			}
 		}
 	}
 
-- 
2.53.0

