Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322824;
	b=PwQR4+xIXnzid13RegUTsSmvo7Who4vjXcK+m4QFajLpyOd6EdkdfJXffP9iScYg8Gs1
	 FH/kgc0p23V5Y2u8gy2BDX0S4fpGcV0IdwoPn0IpBDJRYMpwtlgvcAPzal0zYSvWnFaNR
	 RaWx0QUZNdcKrG3poS8GUB7mzHOuHCTh9LLVO1Wjuq4qaaKoDanyyapM/bMT76M8+MOCU
	 EEsp9d1O3ldl4jYyTe4i/WR1fDJrevMDobuoqP7YyX3HIorcdP+YWaJk7d4sfAPkN3iuJ
	 eiJwTWGRSh16r+Lpxe9o1iyoO3xBiYuIx89ToOJY9IRjwZNRaDEF7VajXlfE4m/zl0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z1v+gGtJePVt4Jfh52KhdzB6FAYiHJjPLtxC5rbfA+w=;
	b=V/X9dqemWiLLCv+TQg3rc8jzBIRRNjl9uSGKOGoQgLrI/RY5x+RoSQq7p8aBJXntwGcL
	 TN1t+xUkBvLfJlEg/mcJIS+I2U+lBDFvREnWXvy+PIbKuahnu83muVn7sueDRZMc1aili
	 kmEtmtt3gc5HFJh+vgl2GkL+mceovCzQpxqfavXv2hyp+8kAFGQSmux8aXG2YtCnUmzAZ
	 zUpSjnQZN1Gzd9jLYOWTiXoFDo8B0DKTN9ZRKf5PRLt7aXDwwzeEbUDwny3Iqx8OTZiqV
	 w7BoR9A4FYTvaVIdsAK++BqzzW3gQUOSK2u/XUGcOqv1PGTh81lmGZ8J64bMhbcgGKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfvA2WD8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5243606A336;
	Thu,  3 Dec 2026 18:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfvA2WD8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0055C1F0089A;
	Thu,  3 Dec 2026 18:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322824;
	bh=Z1v+gGtJePVt4Jfh52KhdzB6FAYiHJjPLtxC5rbfA+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SfvA2WD8XHypT9MlQQQ6O7XbrV/pAStc2Mkt9ONzst8e4LsfFFv2Q/t3U63wAnbFX
	 FF/kRczfpQv4C2iCraADbluwTyJggyYVrjrKkziE7GlHo9/ewZ0Tr6FkUQ8nUEauYs
	 sjB2oNOZHNb0gEhFJPxA4hImNLqkG1KU6eicBQHnncamc6BoSFC9SqIL8ymYlkU9SY
	 7dcFuPzHrg9JiPIYZMqAeCfjRs0MfJ/nLGhnPTbMAMjPRqD+8HObxKHiyop6tjM4dE
	 mOwLt+hcP4xcpZItztz1bCQ2X2iGOIwnOC9QpVpyo3D6uxblORkBwrGl1gQj8twD/S
	 k4ip6HZq5Yq4g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Robert Richter <rric@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Siemens Networks <michael.lawnick.ext@nsn.com>,
	Piyush Malgujar <pmalgujar@marvell.com>,
	Suneel Garapati <sgarapati@marvell.com>,
	linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] i2c: octeon: Guard to_pci_dev() with dev_is_pci() in octeon_i2c_set_clock()
Date: Thu,  3 Dec 2026 18:31:14 +0000
Message-ID: <20261203183214.1939736-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203183214.1939736-1-lee@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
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

octeon_i2c_set_clock() unconditionally passes i2c->dev to to_pci_dev()
and inspects pdev->subsystem_device.  When invoked from the OCTEON
platform driver, i2c->dev belongs to a struct platform_device rather
than a struct pci_dev, resulting in an out-of-bounds slab read.

Check dev_is_pci(i2c->dev) before calling to_pci_dev().

Fixes: 114c69f4be3f ("i2c: thunderx: Clock divisor logic changes")
Closes: https://sashiko.dev/#/bug/linux-b92a3410-8945-4cb5-b326-12bdf64a66f5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/i2c/busses/i2c-octeon-core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-octeon-core.c b/drivers/i2c/busses/i2c-octeon-core.c
index 93a49e4637ec..206476007351 100644
--- a/drivers/i2c/busses/i2c-octeon-core.c
+++ b/drivers/i2c/busses/i2c-octeon-core.c
@@ -833,7 +833,8 @@ void octeon_i2c_set_clock(struct octeon_i2c *i2c)
 	unsigned int thp, mdiv_min, mdiv = 2, ndiv = 0, ds = 10;
 	unsigned int delta_hz = INITIAL_DELTA_HZ;
 
-	is_plat_otx2 = octeon_i2c_is_otx2(to_pci_dev(i2c->dev));
+	is_plat_otx2 = dev_is_pci(i2c->dev) &&
+		       octeon_i2c_is_otx2(to_pci_dev(i2c->dev));
 
 	if (is_plat_otx2) {
 		thp = TWSI_MASTER_CLK_REG_OTX2_VAL;
-- 
2.56.1.911.g883d8bcb20-goog

