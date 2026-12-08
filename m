Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747658;
	b=XNDZOlp1gRYMGTGVup/ooj3foh3KvJ2Ba0edAHbx1Uen4VrxuYN1S4psEZkVLD1HpLP7
	 TUPTxqekFidvv7EFAachwf3d2WvsZutCpFuudG1j1xH+7dVAGuhfc+dwf3pzRpcX7eY+Z
	 4hR1BvqHITIyjGOLIH3EU1C2pj1KZVFntJnn9TloI9OUjXTHSi/2v/OpzIblbkQqwzFc7
	 N/IemVsbVM0AFuuzbRu/9Y1grghcWruYN8KKRi4tvy+gEyiiJrhad+X+LshlgIaTzymau
	 aVVK7V8NIHeQP1Fy2i+D2BWj0Jfu5pPb+GhnNj05K9Oe+qeXr9RQUu8M9Wrn1+Ga+Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oKODejToKs0AE2hgTgT1nz9wif4JvFQK8hcsL21xYjM=;
	b=Xx+3LKfMnVDb0aTPubF9Oyg1wUtwTJtsFPVjn7VLOr4to/BMWB8BfxT0Zg+MWiPntNaR
	 vAXhZpQZPbu0S5GzN5B6cHTMB7iB7LvmHebBWPBnvmDAlVs8nEGqPQ4cuiF0fWq7ArbKq
	 4/qLSbHWVsv0RvjANusIUoBiKiGEQ0exsSU9jFkw7rvj6vK3Z3z8zSwidQlfnXo5sq04O
	 rLmaoHGFdjKdzHiZm7uF4pvPnajYXb7KUdaKOzVCHA4f4Ip4s6NPxwbRHRSbAkURO2wbE
	 b7DYMlh1aIMryTdAZ5hzWbmqLpmBigm/jioOkLiwFKEpUSlcKcEve4eoSawQUsLVCWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAtr9+6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4059A606A334;
	Tue,  8 Dec 2026 16:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAtr9+6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46ABF1F00A10;
	Tue,  8 Dec 2026 16:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747657;
	bh=oKODejToKs0AE2hgTgT1nz9wif4JvFQK8hcsL21xYjM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QAtr9+6KJaMU8rLhpZtzqnaOWydc44yHjH0QcQ4BtqG+fSlqxhqogoSthS9U4+DTd
	 fZlWlxFZ+GsN7fBaLHCrULhTUmTGlwiEBEvZG3+2g5gjl+7QkNxGhunAB3JbEhW0jj
	 XzKYesWdn3y9QvKs03Xav96PYtIDx37VUVADaDnZoW5g+WqQWJeYrM1aYfRfV+KNV8
	 we14GvNb1zCSLAe2LXzPAhqK9lI/roGpckPsx5TaDAbulBDIsm4mFbXo19AKRrSjOR
	 aCRWtiSJtlvqn02YSic/5Ca0gjsCIsbEqHD7CCk54x78XdbpjwOBkp360KBkGRIiYA
	 Dk130LTaei8eA==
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
Subject: [PATCH v2 9/9] i2c: octeon: Guard to_pci_dev() with dev_is_pci() in octeon_i2c_set_clock()
Date: Tue,  8 Dec 2026 16:31:52 +0000
Message-ID: <20261208163248.1658285-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208163248.1658285-1-lee@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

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
2.56.1.987.g2ec0ab4260-goog

