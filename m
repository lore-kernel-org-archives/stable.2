Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433098;
	b=K4h6AafT26uC5WQQIiCeB0VLZs1bxMLKSZG6ZHNjI8F137hNzxee9KTDbGqaTPJXob7o
	 UR6jOMuDF0MLG18SD8y5BAwpVcj8ywcc0BWhGh2M0QDzn7+3cYX20NmapQV9U21ht7+1l
	 RKtjdtvIKoFqJKT9Rh9T4/tLsz3faO+TiK0WNvtQs4CijMLH3/VCTZ7xMe9CM2h1Rc85h
	 DKqojtR6D2zmSBkferEIa4PqI9VqC/3ZTQdiKULBxC7P4ygo+7qrgsfYxwV3X/bnX4eSb
	 S8RioAD/WCWYJofMJAxOHWYcmDpfG9YbW9bKAiLjtfT7+TqajR/jTua+xwClMxWSTtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433098;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TEhT7ZQqRNH/wrZkip0lJ2QtjnBNeMexZ08yZ2YX24g=;
	b=BMmC6sazN5aR0oSat70MCZAKO/8xbhznbDU7rhnVbeTwWSG745xjFOu74wyzd0GZxFI3
	 patlhQ2uxNL4ZZ0pHlCfAGmtdhsVFSHXY9z2HRlCcQZN/yk3cxrk0u44hnuJ2M2Skk4U/
	 InMyCdyaNy1XtnTslonecrZtPZiuQo27VwHKa+MrQXRot+tMPvY6fuOQT13bkfqjTjvKP
	 NcKo8eBsZPsr4HlEOMR0nngq+JGyWhNkKn3d0/wxNhuDajvN+ydnRlS4jN1rtIywDiCt3
	 yry30sy9FixP0VoNH+z5jsfypnLaM/RqzsIEz1ldus/Fcs+RNhrM7BKhKLJclfB5vcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1hVSyi5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18CB606A326;
	Wed, 16 Dec 2026 14:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1hVSyi5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EADC11F00936;
	Wed, 16 Dec 2026 14:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433098;
	bh=TEhT7ZQqRNH/wrZkip0lJ2QtjnBNeMexZ08yZ2YX24g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E1hVSyi5Eh2J+hItGEem5YlYjS4kD7EUqHKD3iqIVCmO4Bx9XV/fgc1pz90dL3O9t
	 C0c/4ADMTbxpZ88N5SRBLfIHBafv7FINWhvSokbbpRWEYYacM5XBH+ZG1B6nRrmgD+
	 gNLjyaac9f91t6m4TiMFTTfum84x3vq/VnuSIMii6WWI2qJR4GhROOucHm37h9YKhS
	 /He4EGcLjnmDl/S9/QLeq6+1Qkxtb/BM2BHJ6pnRA9hwpa+FcDylHlJw/huqlOKtHV
	 EKPLH0sdrqaRTLc9sleUShou+GavcQfAMd1wOcB+z0GgviJbPVwmRmLAgirCNoi16V
	 iKEM6AZ5cZklw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Muhammad Bilal <meatuni001@gmail.com>,
	Rong Zhang <i@rong.moe>
Subject: [PATCH v3 09/10] platform/x86: x86-android-tablets: Avoid use-after-free of adap->dev on error
Date: Wed, 16 Dec 2026 14:55:51 +0000
Message-ID: <20261216145656.2305738-10-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216145656.2305738-1-lee@kernel.org>
References: <20261216145656.2305738-1-lee@kernel.org>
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

x86_instantiate_i2c_client() calls put_device(&adap->dev) before
passing &adap->dev to dev_err_probe() when i2c_new_client_device()
fails.  Dropping the reference first allows the adapter device to be
freed before dev_err_probe() dereferences it.

Release the reference on &adap->dev only after dev_err_probe() returns.

Fixes: 55fa3c9665bf ("platform/x86: x86-android-tablets: New driver for x86 Android tablets")
Closes: https://sashiko.dev/#/bug/linux-8607e323-594a-4510-b7a4-286d861948ea
Cc: stable@vger.kernel.org
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Reviewed-by tags from Hans de Goede, Mario Limonciello, Muhammad Bilal, and Rong Zhang
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/platform/x86/x86-android-tablets/core.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
index 9b9acb9c6356..f25ed4d25122 100644
--- a/drivers/platform/x86/x86-android-tablets/core.c
+++ b/drivers/platform/x86/x86-android-tablets/core.c
@@ -224,11 +224,15 @@ static __init int x86_instantiate_i2c_client(const struct x86_dev_info *dev_info
 	}
 
 	i2c_clients[idx] = i2c_new_client_device(adap, &board_info);
+	if (IS_ERR(i2c_clients[idx])) {
+		int ret = dev_err_probe(&adap->dev, PTR_ERR(i2c_clients[idx]),
+					"creating I2C-client %d\n", idx);
+
+		put_device(&adap->dev);
+		return ret;
+	}
+
 	put_device(&adap->dev);
-	if (IS_ERR(i2c_clients[idx]))
-		return dev_err_probe(&adap->dev, PTR_ERR(i2c_clients[idx]),
-				      "creating I2C-client %d\n", idx);
-
 	return 0;
 }
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

