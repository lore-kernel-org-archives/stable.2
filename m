Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914535;
	b=YY1mPtvgx5T8rFI3fxlHJ9LXDMovfC2jJvIbTydpGmbYLhzvasZaMC7/uPntAmPFLrMH
	 390Bag0ps5IsgQss50rY3+Q98ZyHGMnpDa+Qr9+o3lPkkg73MWRiPgaIazXFNnzaPihvx
	 Bv3KC3acM5ru5sRCQsF99hYLecKpIJo/OKa8gFEXw8bc/lndtVievDmj65WstaCl3b008
	 HbYlf/hwDey2RUrbyqbkQQHyaJAde3uVQdLFL0XxEwksiHipYDgP4WtbpYP0f5n2JNLWJ
	 q9bdJnfCDLy43MxXYjFHPnwnQSY0+xj43a33IeRe9bA+pp0QD+tYjZVB5pINEGPO0CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gPl7SHTk2x53Q/X4niG3cxAv+dAV+Qvb6UwAr1bszW4=;
	b=X3B8g9BPXbg9pX6JZ9MGQr9pqHhakgOA5iwwkRB90IIlYSON+goz6t6dJzb2cskrI2lW
	 6vgBMcnNIsUhQbrBfFqkeYWePgi7xZ7IOjon1JGE46Ilq/+94wQL9shxv6JxOxTA9g4YT
	 4womzfoQx/0M7Y9UpPxltsOO8XBQMuXJBhd4QZAIRGa/qcoLm8Jfwo4cPVfVADyDulIgx
	 6o6lR+zFrg03HJzlhIiqq+f1pomKQCKuSDJGJ1WDz8ihDl7yO0xzHhD2k8NhxnsR6Hxye
	 0owdCdmOLwtaFQOM0xWMjjMS5vUVBrS7r1EHvdvUZD5xT1RwvIsrbCXj488b+LaXl9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H80BTDA2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5D4606A31A;
	Thu, 10 Dec 2026 14:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H80BTDA2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E3AC1F00936;
	Thu, 10 Dec 2026 14:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914534;
	bh=gPl7SHTk2x53Q/X4niG3cxAv+dAV+Qvb6UwAr1bszW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H80BTDA2kG/U3iCEfmmyQTAFmEcApKx18xpDrLXPD1bfME4hUmzA6Yqx5e0acxgOE
	 5CZh4w8ctCOyXdEWCrNqz0ZtKk/sGDm+X2IXeQyoFCfTPbsN5FBoALE7BoRypyWuKn
	 JeUMYpNyWtTXVxI5nR9IZIoqIoIoXjNFYqSlPZJjWLO8yCCYqdeqrEvEHEpxjQ7HQf
	 ShmZPqDJfknAsXRk025NGrZ/jA4tndFwAy7fjJdRp1Y1ENkHKoFE1rzWALYGrDL1Dj
	 7gMgmvcUWNa7V6kI4vgknCqA+3My4r7zhr4Tfil8GHRqml+NyuWJ36RDF69p+R0wGC
	 sTH2fnwpRTs5Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 2/9] regulator: core: Defer supply cleanup on set_machine_constraints() error
Date: Thu, 10 Dec 2026 14:54:17 +0000
Message-ID: <20261210145513.2606807-3-lee@kernel.org>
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

When enabling rdev->supply fails in set_machine_constraints(), the error
path calls _regulator_put(rdev->supply) without holding
regulator_list_mutex and clears rdev->supply to NULL.  Neither
regulator_register() nor regulator_resolve_supply() holds
regulator_list_mutex here, and when called from
regulator_resolve_supply() under regulator_lock_dependent(), clearing
rdev->supply prevents regulator_unlock_dependent() from unlocking the
supply chain and skips unregister_regulator_event_forwarding().

Leave rdev->supply intact on failure so the callers tear down event
forwarding and release the supply under the proper locking, and remove
the now-unused forward declaration of _regulator_put().

Fixes: 05f224ca6693 ("regulator: core: Clean enabling always-on regulators + their supplies")
Fixes: 8d38423d9dea ("regulator: core: don't fail regulator_register() with missing required supply")
Closes: https://sashiko.dev/#/bug/linux-c298f465-43b5-4d9a-a205-248c300f31e2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Split out from v1 patch 1/8 into its own bisect-safe commit per Doug Anderson
 - Drop the now-unused _regulator_put() forward declaration
 drivers/regulator/core.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index bdcb95009470..bf22c57ab8b4 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -116,7 +116,6 @@ static struct regulator *create_regulator(struct regulator_dev *rdev,
 					  struct device *dev,
 					  const char *supply_name);
 static void destroy_regulator(struct regulator *regulator);
-static void _regulator_put(struct regulator *regulator);
 
 const char *rdev_get_name(struct regulator_dev *rdev)
 {
@@ -1680,11 +1679,8 @@ static int set_machine_constraints(struct regulator_dev *rdev,
 			ret = (is_locked
 			       ? _regulator_enable(rdev->supply, NULL)
 			       : regulator_enable(rdev->supply));
-			if (ret < 0) {
-				_regulator_put(rdev->supply);
-				rdev->supply = NULL;
+			if (ret < 0)
 				return ret;
-			}
 			supply_enabled = true;
 		}
 
-- 
2.56.1.987.g2ec0ab4260-goog

