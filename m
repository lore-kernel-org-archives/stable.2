Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183207;
	b=HVBkqjTBAEgnROOwkUagR5QZfSFiuYepn/TscLU+dU6IUjC02mRG0CYmqFgyBB/KSzCe
	 c8b85otLxePi6ZFLrI/1Xve37XOIy8PtbpJM8BoqhUBUy82N6usXr+Q9fP0XngvgTbgK4
	 cP63TnXYyb1be+2XOozJ62/Php9KplMh7N1emECL1qPrMcmuqFIrTrZYv2rZ/jxYD4iYf
	 XckQh41mz7zvfZiyuvkcTRy5Ud43cUdCSOO0bMSusb5ucE9z0t/0nHeXv2bAyhbZ1fam3
	 zuVeLE77qePlEaBLBEG/56DubJ8ifoihDmcetB/ZLcQGgOFK6CGR685HiZS9ktrDp/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VeA2Ahtv+wykaM3eXaaX9+5DUC4s6/PHiHc1WglQUe8=;
	b=3tL3fQpDjKgJbpH7WQwlAzsQRHY0VFIADXF/Vs/5QN5tqfVItjsKMaMZ4k/EOvb7qXkO
	 OiIFRY+dIwivq5r+msuYiq93QP8pzjfTl70h+HSd/7SFWz67C4i7tAQBwISuJs5eUswgm
	 mSZj22IBdLc9Z01IE4SqAS/6e1CqOVhHiEB8IRSjRFFn1K+1WTj0hpeNUSAb/1gpTgODn
	 ZcwODj+KMjee299h/0k4rc1JA+cy4y8Mk5+B1ECjX16lNy/WkXdCbXl855cTL9KiGmq+F
	 SWEjOf3wLaRge6HsCSzJ/mrnLhN4ZFsqYV320WOeFstam39rs2VyO4ewPZ2gYBr320Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFFKbNNb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF75D606A31D;
	Sun, 13 Dec 2026 17:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFFKbNNb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51DB41F00936;
	Sun, 13 Dec 2026 17:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183207;
	bh=VeA2Ahtv+wykaM3eXaaX9+5DUC4s6/PHiHc1WglQUe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XFFKbNNbFgjw5XsLiaX0O8xKnYnSQxUMLLikEfUGu+31o/8f1y/3IIm1yUS2QSfTn
	 MEcXGYdBO121VnDQrWpvFIHVaM5iDlfhXUtF0rolnMyS2PB7MPqah/SyzMSUwmJybm
	 roIuEcaQqiuz0cEYtKzr1nf/ScXt8RZI0wq2g+fRRoCAfH8T+AG4rlI/OBBN3v++dx
	 pqTX75qxr38jApIie5qzVfWmJRHAsT6SG2VD0n6lrmvpsLv9sneYLPP1SLVNaFyVyO
	 sMeV9glbpvcUBdCzHt3W3mvyRVlcgsHaRXCzbQC3lSrrAcyuWeGNUlo/y4cJpS7lfx
	 pzPoZjchgjxuA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3 2/2] regulator: core: Defer supply cleanup on set_machine_constraints() error
Date: Sun, 13 Dec 2026 17:32:46 +0000
Message-ID: <20261213173303.3561761-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213173303.3561761-1-lee@kernel.org>
References: <20261213173303.3561761-1-lee@kernel.org>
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

Also register rdev->bdev on regulator_bus in regulator_register() when
rdev->constraints_pending is set despite rdev->supply having been
resolved early, so deferred probing retries set_machine_constraints().

Fixes: 05f224ca6693 ("regulator: core: Clean enabling always-on regulators + their supplies")
Fixes: 8d38423d9dea ("regulator: core: don't fail regulator_register() with missing required supply")
Closes: https://sashiko.dev/#/bug/linux-c298f465-43b5-4d9a-a205-248c300f31e2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Register rdev->bdev on regulator_bus in regulator_register() when
   rdev->constraints_pending is set even if rdev->supply was already
   resolved early, fixing probe deferral retry

 drivers/regulator/core.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index fe667f56d16f..90566e0d5eca 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -103,7 +103,6 @@ static struct regulator *create_regulator(struct regulator_dev *rdev,
 					  struct device *dev,
 					  const char *supply_name);
 static void destroy_regulator(struct regulator *regulator);
-static void _regulator_put(struct regulator *regulator);
 
 const char *rdev_get_name(struct regulator_dev *rdev)
 {
@@ -1667,11 +1666,8 @@ static int set_machine_constraints(struct regulator_dev *rdev,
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
 
@@ -6356,12 +6352,13 @@ regulator_register(struct device *dev,
 	}
 
 	/*
-	 * If we have a supply but couldn't resolve it yet, register a device
-	 * with our bus, so that the bus probe gets called whenever any new
-	 * driver binds, allowing us to retry matching supplies and which then
-	 * triggers (re)probe of consumers if successful.
+	 * If we have a supply but couldn't resolve it yet or still have
+	 * pending constraints, register a device with our bus so that the bus
+	 * probe gets called whenever any new driver binds, allowing us to
+	 * retry supply resolution and machine constraints and then trigger
+	 * (re)probe of consumers if successful.
 	 */
-	if (rdev->supply_name && !rdev->supply) {
+	if (rdev->supply_name && (!rdev->supply || rdev->constraints_pending)) {
 		device_initialize(&rdev->bdev);
 		rdev->bdev.bus = &regulator_bus;
 		rdev->bdev.parent = &rdev->dev;
-- 
2.56.1.987.g2ec0ab4260-goog

