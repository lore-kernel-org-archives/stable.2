Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914571;
	b=L7lUVc+7PRm5B4RnrtpGoYt/EHFvoAkgDVaF2mpqEHNFRzjsVPrVTRv/ZBXJdM8igSqu
	 Uz+lqbpyHeAa6ZBnA9mk/2dqa/Q9yERtcmFwbpESH9PWlA1LCTpB5fCLQURwsE77t+pGG
	 BZJEmw0nTtUOmK5zSET2DkIiSZOMLqUYelRxz+YZ/Nx6Tjy66XjxCyOoa0d5qJpaXopDB
	 if5wROkK9wr0BX+SHRhF8JbRDVhiK6AemE3d2IICx39DMv/+NqiVff8BMkanAglJxGR5u
	 fpSCnOEMLq4YL2Fd/lZPDLOoEiZcvj7BXpIBnWYDRibbqAUIZt6CtREQzZElQki4/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+wJRzahedALfm6KkfpmVOpnNpLc/rs3jcUU9PbDgRxQ=;
	b=UZq7cAlOcWXsfahINkrUghiJXHQyT0sUTTibYU+Wqnlq9Z3fnI2WgxAXXO6Egf8JKefN
	 6sQgXvWiPoZXsEJNPYlSH2y1kIZX4RVsFBvFqfwOT46G/DqSCt7S6PGvHxYSaS0YtMwax
	 lYR36/4D4cxfo0vK14SMhXyNRHfcUPWwj5j+mdUkmRY1pAGhqemmYbXdoQYW6QggcUUl6
	 CfHSeIVWg8ih2eN908lgM3MgB9hmROsGV5FR4XmaOlG9d5I6wrrHjbnohuYwnB+0mh1aU
	 gI4cub7tF2ZnlpLJmOXSQg45uLAFsdRNoR1SyiFp0bHW1ouTQYRGud4H25SzXpXE8Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlcaRAni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5307D606A31D;
	Thu, 10 Dec 2026 14:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlcaRAni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0711F00936;
	Thu, 10 Dec 2026 14:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914571;
	bh=+wJRzahedALfm6KkfpmVOpnNpLc/rs3jcUU9PbDgRxQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hlcaRAnicIQ/z+TuZ4xQlSAXN+7YEXy3iWXXIBZYAcbcfBj5MYEN6wLpmMMOt8dSM
	 i37y90fc5iY7TKQC9Q7mwbYGj9bzHz1nxBmq4DI9bv8uGouKR6JjatrIUIUgUaMGIw
	 hxJDucl0tDYC4DtTc5wnEO17ToRvIoRMEH2t5qmpngyVEppJ1DK0V8BoxfsducSoKT
	 +DR8Ag4DdpsU47LnvB1mtjJETCoKWnaS5Q6RWGParpcGOBBPO2Li69EUGiLkCGs+Lw
	 Vkj3yIi/GhLRkLHfJC/b9qhs9Cms7J0lGbe1poj6/ijd3MR5tHadoQFtJ8zlr+hclZ
	 uIFd8/p0o5rIA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 7/9] regulator: core: Respect is_locked when disabling supply on enable failure
Date: Thu, 10 Dec 2026 14:54:22 +0000
Message-ID: <20261210145513.2606807-8-lee@kernel.org>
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

When set_machine_constraints() is called with is_locked set from
regulator_resolve_supply(), it already holds regulator_lock_dependent()
and uses _regulator_enable() to enable rdev->supply.  If
_regulator_do_enable() then fails, however, the error path calls
regulator_disable() unconditionally, re-entering
regulator_lock_dependent() and inverting regulator_list_mutex against
the held ww_mutex locks.

Use _regulator_disable() when is_locked is true, matching the enable
path above.

Fixes: 8d38423d9dea ("regulator: core: don't fail regulator_register() with missing required supply")
Closes: https://sashiko.dev/#/bug/linux-e745c649-52f1-4f96-966d-49c3f8addf7a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/regulator/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index bf22c57ab8b4..d3c0c28a9376 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -1687,8 +1687,12 @@ static int set_machine_constraints(struct regulator_dev *rdev,
 		ret = _regulator_do_enable(rdev);
 		if (ret < 0 && ret != -EINVAL) {
 			rdev_err(rdev, "failed to enable: %pe\n", ERR_PTR(ret));
-			if (supply_enabled)
-				regulator_disable(rdev->supply);
+			if (supply_enabled) {
+				if (is_locked)
+					_regulator_disable(rdev->supply);
+				else
+					regulator_disable(rdev->supply);
+			}
 			return ret;
 		}
 
-- 
2.56.1.987.g2ec0ab4260-goog

