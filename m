Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183584;
	b=WDu4SS/oH80lnhxSFjdMC/TfJ2TmWq9NRsIrLS7Ag3brnCPr60h6LNUwe0ss9Pfyr5NV
	 4GpbG0BWFU7HO3GLeg6dRWRTZ5E9s2A5C0tZMaELVrWqELpdsDm1UN/ckDb0gXhuSKvUm
	 B5OqiltpPAHSP1cp2uQbC0Y0oDRFJmMhV2ReixgD1Nh4KeHrng83A80KurZnIZKMM8HwG
	 vVKBxBOE68JDsH/xwWOEwPA6kGWgxsEboD12PZux06d16uUeV5SCyCkK/++dvDJhlmb/z
	 kr64dW1dVwV1sVif0jGCXkRGtXsZdnS9TgA1ji5SlghkW33ivewcVdcxqhmzykhJpzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M2xBF9ZuO4QNSgd/7+9Viaszi5BMrJ2AMojeZ0RQPWE=;
	b=yED0Dzfigap2lzkWiLP18y6GfV97dIQS1Oo8E1LPuPyRZG64YCghP/D9qVj9J+C4+pyH
	 Z7geeNpHq1hoHyMZQQJAEtJofL9/+UMXLHmM/WTfi9SGM2vv52Zik7mbQk6AXZoft7xwM
	 jsbyCOI2tF8XDwqRmQVH8Sh68jIggu4g3FIVqfgq/RRAEpqkQ5Kpziv3Sg6Q6Q5mdfdro
	 8p8TkJof6jZAtaGTEcTzAmLeeFZH20yMe/qVGkYAV1ks+UhSkoW6pu5lJVHpP7M6i8bEx
	 BnsZcAZR+kFnG+7QWiEqmv5MX+RZFwDt41H+pIqApWl6sRxH4NB8nQQD8ONJwOjYPeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp0RoWbr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF65D606A31D;
	Sun, 13 Dec 2026 17:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp0RoWbr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1351F01562;
	Sun, 13 Dec 2026 17:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183583;
	bh=M2xBF9ZuO4QNSgd/7+9Viaszi5BMrJ2AMojeZ0RQPWE=;
	h=From:To:Cc:Subject:Date;
	b=Lp0RoWbrobSHWapTBB3jDqyo2b//T17KwUZEMl9f2UEQgyZ4Nyj80mh03uOWr9Dej
	 Bh5AgPfYoVceN7AA8B+5vP5xqJFxjPjpcKsrojRJK31J5E39ms+yTT3vl2eW5jUSzh
	 NI+Nrk5tLrn4A+6EPuExLONb6+1JBSIBg6VqfR4E+MKpLp/fGlQi62qU/m2SbXT271
	 mIr6TdwducK0HFwyxX3QOy65n4rzYDufLAH9QXIowQw9VHPwE8tg5LnFRM4i4zG/bq
	 G7LVjgI9+ryfSpMVryW6K8i65lu6JM8+q33Vw1lxbJp+nKu/1wL8z+B8oRrv6fXKIA
	 Lj+x4upoaktGg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Gyungoh Yoo <jack.yoo@maxim-ic.com>,
	Graeme Gregory <gg@slimlogic.co.uk>,
	Eduardo Candelaria <jedu@slimlogic.co.uk>,
	Stephen Warren <swarren@nvidia.com>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3] regulator: max8907: Duplicate of_regulator_match table per device
Date: Sun, 13 Dec 2026 17:39:28 +0000
Message-ID: <20261213173939.3576603-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

max8907_regulator_parse_dt() passes the static global max8907_matches
array directly to of_regulator_match(), which populates init_data and
of_node in place and registers a devres callback holding a pointer to
that array.  With multiple MAX8907 instances, a second probe overwrites
the first instance's entries and subsequent unbinds invoke of_node_put()
twice on the same device nodes, causing reference count underflow and
use-after-free.

Mark max8907_matches const and duplicate it per device with
devm_kmemdup() before calling of_regulator_match().

Fixes: ffee19091a4e ("regulator: add MAX8907 driver")
Closes: https://sashiko.dev/#/bug/linux-295d0600-9849-4e47-802c-7e7a883167aa
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next and submit individually per Mark Brown
   (no functional change)

 drivers/regulator/max8907-regulator.c | 57 +++++++++++----------------
 1 file changed, 24 insertions(+), 33 deletions(-)

diff --git a/drivers/regulator/max8907-regulator.c b/drivers/regulator/max8907-regulator.c
index fd227fd13612..7781901ed115 100644
--- a/drivers/regulator/max8907-regulator.c
+++ b/drivers/regulator/max8907-regulator.c
@@ -186,7 +186,7 @@ static const struct regulator_desc max8907_regulators[] = {
 		.driver_data = (void *)&max8907_regulators[MAX8907_##_id], \
 	}
 
-static struct of_regulator_match max8907_matches[] = {
+static const struct of_regulator_match max8907_matches[] = {
 	MATCH(mbatt, MBATT),
 	MATCH(sd1, SD1),
 	MATCH(sd2, SD2),
@@ -218,54 +218,44 @@ static struct of_regulator_match max8907_matches[] = {
 	MATCH(vrtc, VRTC),
 };
 
-static int max8907_regulator_parse_dt(struct platform_device *pdev)
+static struct of_regulator_match *
+max8907_regulator_parse_dt(struct platform_device *pdev)
 {
+	struct of_regulator_match *matches;
 	struct device_node *np, *regulators;
 	int ret;
 
 	np = pdev->dev.parent->of_node;
 	if (!np)
-		return 0;
+		return NULL;
 
 	regulators = of_get_child_by_name(np, "regulators");
 	if (!regulators) {
 		dev_err(&pdev->dev, "regulators node not found\n");
-		return -EINVAL;
+		return ERR_PTR(-EINVAL);
 	}
 
-	ret = of_regulator_match(&pdev->dev, regulators, max8907_matches,
+	matches = devm_kmemdup(&pdev->dev, max8907_matches,
+			       sizeof(max8907_matches), GFP_KERNEL);
+	if (!matches) {
+		of_node_put(regulators);
+		return ERR_PTR(-ENOMEM);
+	}
+
+	ret = of_regulator_match(&pdev->dev, regulators, matches,
 				 ARRAY_SIZE(max8907_matches));
 	of_node_put(regulators);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Error parsing regulator init data: %d\n",
 			ret);
-		return ret;
+		return ERR_PTR(ret);
 	}
 
-	return 0;
-}
-
-static inline struct regulator_init_data *match_init_data(int index)
-{
-	return max8907_matches[index].init_data;
-}
-
-static inline struct device_node *match_of_node(int index)
-{
-	return max8907_matches[index].of_node;
+	return matches;
 }
 #else
-static int max8907_regulator_parse_dt(struct platform_device *pdev)
-{
-	return 0;
-}
-
-static inline struct regulator_init_data *match_init_data(int index)
-{
-	return NULL;
-}
-
-static inline struct device_node *match_of_node(int index)
+static struct of_regulator_match *
+max8907_regulator_parse_dt(struct platform_device *pdev)
 {
 	return NULL;
 }
@@ -280,12 +270,13 @@ static int max8907_regulator_probe(struct platform_device *pdev)
 	unsigned int val;
 	int i;
 	struct regulator_config config = {};
+	struct of_regulator_match *matches;
 	struct regulator_init_data *idata;
 	const char *mbatt_rail_name = NULL;
 
-	ret = max8907_regulator_parse_dt(pdev);
-	if (ret)
-		return ret;
+	matches = max8907_regulator_parse_dt(pdev);
+	if (IS_ERR(matches))
+		return PTR_ERR(matches);
 
 	pmic = devm_kzalloc_obj(&pdev->dev, *pmic);
 	if (!pmic)
@@ -315,11 +306,11 @@ static int max8907_regulator_probe(struct platform_device *pdev)
 		if (pdata)
 			idata = pdata->init_data[i];
 		else
-			idata = match_init_data(i);
+			idata = matches ? matches[i].init_data : NULL;
 		config.init_data = idata;
 		config.driver_data = pmic;
 		config.regmap = max8907->regmap_gen;
-		config.of_node = match_of_node(i);
+		config.of_node = matches ? matches[i].of_node : NULL;
 
 		switch (pmic->desc[i].id) {
 		case MAX8907_MBATT:
-- 
2.56.1.987.g2ec0ab4260-goog

