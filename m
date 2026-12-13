Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183959;
	b=qHCyTirfm217g4dqTbKejv6DAIwURUmWPjC6PTR7NmmPhh6zMZ/6c4ZK9HKmTV3xU/cO
	 hZ9J24jWIu74RXP9pUgnQIfgmNJAdl7O3Ik+a6vL9dz0tjDGYrb2FY/dwyIl6XsDAAZ27
	 h8QFSD3OSZk+HZJpdSMXj2SnajNofXeOuE8ZsNyoBAIw/MOtX9ooUIoOUzLn9tUZQ+sED
	 07pyCpG0zQ5aj5JIPmmoQOMyf8zKeORdOfxQksuJm60qb97AUVUrnk/rWtqP2CCNDgyZr
	 nCnfYhHYkGt9Gp1mSD8nzJMyYgSa704PSQJ1eUrY9lTCfijPMLBgw9KbxFM4gWg4egg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183959;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Uiz/BHqF310FLgEVVBCS6N+QAFN5zuPHbi9lTZhQ8DY=;
	b=pHbWLCTM6Vd5R2Ym6CfocLT5j7hG7OJnfjfHEP0rM2K6d6iUeL7NBjsy1jdMaxLvj0QZ
	 jF5n/e0DE4GfM0KAuSKkrALjGa62pcas4S9OySg0cQ00V5Biztvy7BpVcDmbiVXBsHYPI
	 XXI8x6bGbSJA0I/Lh9Kfaid9N8TI52GT9Pg2dRx4lY0ihxyXNDTt/mUIK7Zx/IH7zSjcG
	 eF0diTy2U0dwFKTW6+i9FpaO19Iww2efTkh7TMBehdB1K1bUZ3Zdza04nfzeJDYncJqBU
	 Z/vU8xgSl4dHGCc536EBN7vQtZCahs2Mod85GXqaPfSjvt74+FESMz2fgNkf/tihbbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqKRjZwb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78113606A31D;
	Sun, 13 Dec 2026 17:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqKRjZwb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D201F01562;
	Sun, 13 Dec 2026 17:45:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183959;
	bh=Uiz/BHqF310FLgEVVBCS6N+QAFN5zuPHbi9lTZhQ8DY=;
	h=From:To:Cc:Subject:Date;
	b=ZqKRjZwbE37nAoruE7fo0nYYbNvjeW/pSiUapk03s1Jdod74PCG8fF1xthGMJ0fU0
	 2FnfGGvlrElTM7tfwK7tdCDcljvCju58Un5RbzoRgLt0PdTs08MvSlIEIJs8oS7xUb
	 jq57M3umxSi9mHnngbB+nfRyJrCoI7I1bMzt+IK8ifyerL9dQQjg8ZnfvMRfj4SXFS
	 uNqB/5rVYu2Qc6y1bEyLI6peGJ24PiB6WfC0uvSwULCljgrqQ5/UpbeFM4xqe5B2ef
	 MPIAbQNl3jlQ33/YdLElX2+RGbvkVtCnGdgIUCjel5mkthE9c/sZhF0ZxFXJcxqori
	 LFZuE4+/32jSA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3] regulator: core: Respect is_locked when disabling supply on enable failure
Date: Sun, 13 Dec 2026 17:45:44 +0000
Message-ID: <20261213174555.3591943-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next and submit individually per Mark Brown
   (no functional change)

 drivers/regulator/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 8b734c2d9c84..5d6c29d1d52f 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -1691,8 +1691,12 @@ static int set_machine_constraints(struct regulator_dev *rdev,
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

