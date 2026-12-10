Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914542;
	b=t8aKoDpMufMEIdt4u1GDItTzp3JIjAeZDAPv0gsagqrlL26e+U7oH41Be1GqDrYAcxH2
	 55uPAHO4NjBr63Qev8WSOJ2wWlDMHonzE+fwvA0yUaQSLncsPwtrPKluzygRkEshJNrB0
	 xxQNzqHU0hGRe+ZMVoXU+9vxNPQBcdghQtH6GI3p2zO7kRHolmHpQnpCRqSWy5FYQylnC
	 RBspT9W9V54v0idYVKItBW1BXcwKfDPeDhbBIINlVt7SxHrYh022S1tsEXLejU64E7Hyb
	 3l+oKHcYyMCRzyUneMie9DQqPsWkzKFP/+MbY+FdCr2Iz8FNJ42l9g/612/Ri1KaP4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914542;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UASoM1pFJbqhMLTj3xADhq+qJQjUcspaNuvLgm8rwV8=;
	b=bP3MXpa0kQixgHb4zP3qG1QCMCBizQV5Amm9fnE4xvrMuCCrXoC1j3Xe0Qm3f6bM6AJZ
	 1h22/JaMvIOG7fItVcHyrJSMMtFWvZooARaGKb6EhLWfTBpFdFvb/bmvCvTsAqtzxrgEe
	 iGtAcnKcD3mtWGWNVStXdzz4Y5LRzJl/yGgd7nhAaspgbqTHx+XdALlTVeeOrGdSDQsl6
	 pmP9+KC4kioizcBzk3snyCvziMODB1LFnV98uEOocTnUSWnSyT6fq2xs4ScvEULAq2ri7
	 7d0HdSay+hWPDf3Q6OzCvt9WD5vFs+2nceQpSEUfQ55QLRO4WpCI1f9ZqLvZelPWQSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cb14IPnP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE3C606A686;
	Thu, 10 Dec 2026 14:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cb14IPnP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BDAD1F00A06;
	Thu, 10 Dec 2026 14:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914542;
	bh=UASoM1pFJbqhMLTj3xADhq+qJQjUcspaNuvLgm8rwV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cb14IPnPEQJ6bV8BSU/UfAmpnxd+Awf+JVS7vCsZCsuxrPAp3QAm9uErauhoZEinw
	 15dnlHUcYJ7HhvoMvAWIrgHFrJiER1qRieWUtIFDBi0SMuG8pL0IyVaQk/ONU2leb2
	 drPk7xVBO+n2a20Dvtgg66MCvfXMHpTqXRSAc5hUTMygMCQkYbaygpoIg5YyfSW59o
	 KNdjALJ7OdIjzVur/qOLbuw8hNVY6aUN/SVqaKpCTt/WSl4UKReAREJ+DO4K4I0vuu
	 GFbgxCMEtGxIbg+hnbKycAG2/Tf6/WGO1tdb3qqhE/nmMag0V2RQYpvFaMNF70Sjae
	 qjmzVUhu92rMg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Gyungoh Yoo <jack.yoo@maxim-ic.com>,
	Graeme Gregory <gg@slimlogic.co.uk>,
	Eduardo Candelaria <jedu@slimlogic.co.uk>,
	Stephen Warren <swarren@nvidia.com>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 3/9] regulator: max8907: Duplicate of_regulator_match table per device
Date: Thu, 10 Dec 2026 14:54:18 +0000
Message-ID: <20261210145513.2606807-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210145513.2606807-1-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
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

