Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910451;
	b=QAimXezERt3Y9v7EG3/P0207Vwqbvtos1io1tQ+UgEg4Ij9eettmSyGUevW7wFl80Trj
	 MokqBxMslYJP81SYR/OC3COl2VRaAdsk24cnUcv+qGx0cK8aaUhTaJ2nvbnH10CplG0ED
	 EVF0p9kpIsj5pC6VSW0SVI8L9ROWBR1lLp2RMUGoXoWp7oclESoPXdQ07pjm9/DSTTuma
	 pBAo7rZbIVXlQcFBYFkVXpd6k1rGWvUDJh7Ukcnar8RbDNWb9GID/y/NVoBvfK3j5nBLk
	 SpYb3dhzY8M43NZZcZyd+touT40HiA8ohCse0Yt63Qn81wvWxOVG7YHPGyCJXmuIVJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910451;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=n6bdEoWoYR4Mr/zesYK9qdqDD74HjaDqaR/8qnNq76Y=;
	b=Aqm/PeNqBZLxRMDTe93uk8AU0EZi9H2qrYHR2q31DiZQd7m09HjlkNm14T7IKp8IEv/5
	 CBW3zAY9sgZI9lww/eTVS2cPwDKbitrM0E0k5zyUCAYiicSJv+CQpSu3ODmC+I0QhNve5
	 iPZOJsl1xHzpLps3qVrxqTH8Mb90AswyIzM6pylwY7wlc2n4g7OiN6CwsxXwAPDQ+DA8A
	 9sPVekgY5k1LlfCRzxOVsT3+a3fTtvW4BSUxi5HHEn7bToYzRalxAlbcUuHJppmE4lZn9
	 BMWnnJnxfGHn7Ab1S5R1SUVU3aUg3OJcqzESpDPHsrt42qGAN2+DsJ/WL8VU3OzpbCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxI+aw54;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F52E606A31A;
	Thu, 10 Dec 2026 13:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxI+aw54
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AADF91F00A04;
	Thu, 10 Dec 2026 13:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910451;
	bh=n6bdEoWoYR4Mr/zesYK9qdqDD74HjaDqaR/8qnNq76Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JxI+aw54F0dW0Bc2E80DISydGQk6YFhGUsBrkM7XRA76s69f4kMbDaIEI5Q7z5n4n
	 S0hkpl2VguZ4lTEAjUgX70YDAQVi1jlLCjcStepEViSag/ZoD0xSGg8kUaas9S1fRm
	 hUX0dUI/FoH9TQhLZ+a1HUN1oUicnLK+vDHw7YhQKRTl64PFvNxswhfNTfxnK4AoH4
	 J4m/dCK75UfDl9xPY6G6vdAG4ow0dyCfFYZsfHpe8aTN7cRZeb6t8zq/6ATILVIuhp
	 WZjU9f0/R3GC3IasyspmAHn5oAg0GX+63JSq2E12oo0IXqc3/ETzgwZ6FlOSLU8Awz
	 RJjb2DNfcfYyw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Carlo Caione <carlo@endlessm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/9] nvmem: meson-efuse: Reject negative or zero SMC size in meson_efuse_probe()
Date: Thu, 10 Dec 2026 13:46:21 +0000
Message-ID: <20261210134717.2443039-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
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

meson_sm_call() writes the signed Secure Monitor return value into its
s32 output pointer and returns 0 whenever the command ID is valid.
meson_efuse_probe() passes an unsigned int pointer to meson_sm_call()
and only checks for a negative return value from meson_sm_call() itself.
If firmware returns a negative SMC error code (such as
SMCCC_RET_NOT_SUPPORTED), size wraps to a large unsigned value and is
assigned to econfig->size.

Change size to s32 and reject negative or zero values from
SM_EFUSE_USER_MAX with -EINVAL.

Fixes: ad855eae6caf ("nvmem: amlogic: Add Amlogic Meson EFUSE driver")
Closes: https://sashiko.dev/#/bug/linux-0667e60b-53c5-4a5a-b9b4-bb6f8d7eb500
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvmem/meson-efuse.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/meson-efuse.c b/drivers/nvmem/meson-efuse.c
index 2b2a2c515ce0..029cad70a0af 100644
--- a/drivers/nvmem/meson-efuse.c
+++ b/drivers/nvmem/meson-efuse.c
@@ -51,7 +51,7 @@ static int meson_efuse_probe(struct platform_device *pdev)
 	struct nvmem_device *nvmem;
 	struct nvmem_config *econfig;
 	struct clk *clk;
-	unsigned int size;
+	s32 size;
 	struct device_node *sm_np __free(device_node) =
 			of_parse_phandle(pdev->dev.of_node, "secure-monitor", 0);
 
@@ -68,7 +68,8 @@ static int meson_efuse_probe(struct platform_device *pdev)
 	if (IS_ERR(clk))
 		return dev_err_probe(dev, PTR_ERR(clk), "failed to get efuse gate");
 
-	if (meson_sm_call(fw, SM_EFUSE_USER_MAX, &size, 0, 0, 0, 0, 0) < 0) {
+	if (meson_sm_call(fw, SM_EFUSE_USER_MAX, &size, 0, 0, 0, 0, 0) < 0 ||
+	    size <= 0) {
 		dev_err(dev, "failed to get max user");
 		return -EINVAL;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

