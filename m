Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184351;
	b=yjbT8P7KN4UYp0FzUckzjxilDskAXvuE7Clf0VPu5iv+j0bwWhqFZygeuMjod/S1huCr
	 nlYnYvw2Yb3HT8Z9y6sMJHI7NKagbEVBZgIvFvsFx85D8r+XPUzxM3MpzbckDqf04CqzF
	 xRwRhNG1VerSjEGH0wCw7BCvJ8zfKgNtqfR2D9jGBNkjluoKn21dZCh6ISW+zj/FHq8cr
	 UJAMrMmtQ9zXulfHb3xDrEno5EEugle6IN0UjMUncTxgFhaGIAa1IHkhFd8nJ5wtOwPn3
	 n4LybX69W5K+0VQ0Sy7cZtVxK5XWPA2Px/6H1AoX7+GWOwqwwfU2eWJYa+mskRJpgtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iml1NzKgjL5JDFDc5i26CzO2g+Wk8ipWGigizM1smYw=;
	b=1TkWME5AYaofM/qjLJTMwuHWbz9loU7brCXfGTDMlyK71TJzfzIACjUU+4C4iJlE6oJB
	 0y0oPB940hFTQ7SSUZnWqhoZAMESnOvARAxAXOmveaxsN++SZd01GdmY4I1tPjstGYHak
	 CUuEuhOHCheDu0hERhDKZ+PBwpteWTX1dKjFfprbIMN20E+/6jy+/bgJAS5N05sLTl7BF
	 q08sOl+rgqfsiVK/PolFb0mrBasNsO/DDCU2skmBWyv9tfcLEKzhucYz8Xd869po8uZCB
	 cQAEkO4lBJunkxCTXytNwloB5MDQRpmAuMHmo2W90NqMNtAO6x/ZmcF4ND1+W2QCeHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BITmm3Wj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F89606A32E;
	Sun, 13 Dec 2026 17:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BITmm3Wj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9E01F01562;
	Sun, 13 Dec 2026 17:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184351;
	bh=iml1NzKgjL5JDFDc5i26CzO2g+Wk8ipWGigizM1smYw=;
	h=From:To:Cc:Subject:Date;
	b=BITmm3WjCCETJAh85SdPgt2Tkbll/LD3+k/fn+507NU8gwpNTb9fMhwoYh21iTr+G
	 NJP0rVe7e1P6JTlYCXYIcr48+x/IbaRAf7jVRNcy2CnjI5tjQLd7b41K7G/iUmUilg
	 1JffsGQTOhkCbF3e/a+MoovPSFqJbd79cqdhg7dFAt57eulW3VlpFuxKzebmgpG7pX
	 OvgybGpLZKsquwPJP5j7M7PmLKYhoGXtffdZJZn3IKgtJpF49T75CuVLXN5Civn82s
	 PGapb2Y0Hlv4efkGBZkqYn4yL7Kxnh7uZhE0Nv89lvMc3WOvnNk/lXxhX5v5+s6tGH
	 Q3E33LwHqjodg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Jin Park <jinyoungp@nvidia.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3] regulator: aat2870: Duplicate regulator data per device
Date: Sun, 13 Dec 2026 17:52:16 +0000
Message-ID: <20261213175227.3606620-1-lee@kernel.org>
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

aat2870_get_regulator() returns a pointer into the static global
aat2870_regulators array and mutates its fields in place, after which
aat2870_regulator_probe() stores the parent MFD pointer into that shared
entry.  Probing a second AAT2870 device overwrites the first device's
state and leads to misrouted operations or use-after-free on removal.

Mark aat2870_regulators const and duplicate the matching entry per
device with devm_kmemdup() before registering the regulator.

Fixes: f7eb6c5e8e5e ("regulator: aat2870: Add AAT2870 regulator driver")
Closes: https://sashiko.dev/#/bug/linux-6f356dcb-fbbc-487c-8fb3-0f765ac5a4d6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next and submit individually per Mark Brown
   (no functional change)

 drivers/regulator/aat2870-regulator.c | 30 +++++++++++++++++----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/aat2870-regulator.c
index 52c08e6c4803..326886371e85 100644
--- a/drivers/regulator/aat2870-regulator.c
+++ b/drivers/regulator/aat2870-regulator.c
@@ -114,26 +114,33 @@ static const unsigned int aat2870_ldo_voltages[] = {
 		},					\
 	}
 
-static struct aat2870_regulator aat2870_regulators[] = {
+static const struct aat2870_regulator aat2870_regulators[] = {
 	AAT2870_LDO(LDOA),
 	AAT2870_LDO(LDOB),
 	AAT2870_LDO(LDOC),
 	AAT2870_LDO(LDOD),
 };
 
-static struct aat2870_regulator *aat2870_get_regulator(int id)
+static struct aat2870_regulator *aat2870_get_regulator(struct device *dev,
+						       int id)
 {
-	struct aat2870_regulator *ri = NULL;
+	const struct aat2870_regulator *template = NULL;
+	struct aat2870_regulator *ri;
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(aat2870_regulators); i++) {
-		ri = &aat2870_regulators[i];
-		if (ri->desc.id == id)
+		if (aat2870_regulators[i].desc.id == id) {
+			template = &aat2870_regulators[i];
 			break;
+		}
 	}
 
-	if (i == ARRAY_SIZE(aat2870_regulators))
-		return NULL;
+	if (!template)
+		return ERR_PTR(-EINVAL);
+
+	ri = devm_kmemdup(dev, template, sizeof(*ri), GFP_KERNEL);
+	if (!ri)
+		return ERR_PTR(-ENOMEM);
 
 	ri->enable_addr = AAT2870_LDO_EN;
 	ri->enable_shift = id - AAT2870_ID_LDOA;
@@ -153,10 +160,11 @@ static int aat2870_regulator_probe(struct platform_device *pdev)
 	struct regulator_config config = { };
 	struct regulator_dev *rdev;
 
-	ri = aat2870_get_regulator(pdev->id);
-	if (!ri) {
-		dev_err(&pdev->dev, "Invalid device ID, %d\n", pdev->id);
-		return -EINVAL;
+	ri = aat2870_get_regulator(&pdev->dev, pdev->id);
+	if (IS_ERR(ri)) {
+		if (PTR_ERR(ri) == -EINVAL)
+			dev_err(&pdev->dev, "Invalid device ID, %d\n", pdev->id);
+		return PTR_ERR(ri);
 	}
 	ri->aat2870 = dev_get_drvdata(pdev->dev.parent);
 
-- 
2.56.1.987.g2ec0ab4260-goog

