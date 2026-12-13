Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178510;
	b=OTBMG2iIsCKwGyZO3RWgbfbO/Rxnfho+MDH1Ffd83uRC8z3sK5T18IYtiQBwtki+N53w
	 ppsfCz29t8j2NL46K6ndIueg7tghom15kJZO7I9S8bRAO5O+xRmRqAnNt8k1kxfk29m4w
	 Rpw3AFgG5UGykvDbe6uyYS0u8V4Y/xIqsjwMYd6H+Xi9ExcMpMAtroK8jZwEFSEnMMUpw
	 7blTd2m58daIE28SYZsDhI47kLPWMo7tFfQ4R+6c7tG3YPUk6MszvJriNPb2CB8mSRWca
	 LyVLJ9T/FbBfxW1fo/D4q+9+FUDbARJ4V3OPQtb0paBTMFoDA/IpjqwodoV9NNM4FBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DrQprGWILwCUQV8IAWKN/eww5S+Ku7ss0RTZFomPATE=;
	b=BsoODINW2P2q9qQpwNzSzL1q7NzKrXcZZSzuSJPuG2kw/nKMxV1vHPXdKxAkJZ9wFohB
	 ufBKXmQ3F9A6/FqE6FQksXKh1Us6LUiTgFR08W96uUrvNY4BpJD0JYAyVEWxyHdUBUDDH
	 DRrXancGQ6rTLtE7MOxTwuqvuEK7XQzDpwbTw1o8/cnHzyPr5nNblmjoyHe6/q+qwlUht
	 ns+MLtd/i8QoRstdA/kgS0HUuBsWdvbWmtfx9l5Lz1lvD/Gzb5XLe/QBV9BrHS7V3+6Nz
	 C/MPam0ITbTOSTW+IBMGNPpKOChDnXJA/aPCzTeu4RNEcCALB1b/wqFBggOH2TloLPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgC80BpU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C39E60A2603;
	Sun, 13 Dec 2026 16:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgC80BpU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042841F01809;
	Sun, 13 Dec 2026 16:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178510;
	bh=DrQprGWILwCUQV8IAWKN/eww5S+Ku7ss0RTZFomPATE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DgC80BpUoKYi64Gl+FB/rXvz29IEaXDl0Lxm8UJDroPd7ry+cH3bIKl9SXou2rCDt
	 3znEJ0sbcXq23qIeN4nd+SxM2WrNKDVpMWHghx00d5PUgKW4dlqcy3IZgiZbBkpdD9
	 9OV5wyacNJuULnDpjn14576J559E6SiUQgo2M6VEh3TBuYpEdxBfs03Po0Tl9cZW0l
	 2tbg42E5pCAYgn6a3mz4luA0RdSCK1qWt7SmxxMEN0gJZq7j6U9uhwEzbia0juFmEC
	 JNAzX4CmDy7S414neEncuc1MLwtqkPaqbS9o4+cF7pqznIzpatS22SxeoQ9gZKaPfV
	 XiJdbvzEYDe1Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 02/10] platform/x86/amd: pmc: Check SMU command errors when fetching DRAM address
Date: Sun, 13 Dec 2026 16:13:20 +0000
Message-ID: <20261213161447.3225155-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213161447.3225155-1-lee@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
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

amd_pmc_setup_smu_logging() ignores the return values of
amd_pmc_send_cmd() when querying SMU_MSG_LOG_GETDRAM_ADDR_LO and
SMU_MSG_LOG_GETDRAM_ADDR_HI.  If either command fails, phys_addr_low or
phys_addr_hi remains uninitialised stack data, causing devm_ioremap()
and memset_io() to zero arbitrary physical memory.

Check the return value of both amd_pmc_send_cmd() calls and abort on
error.

Fixes: 766205674962 ("platform/x86: amd-pmc: Add support for logging SMU metrics")
Closes: https://sashiko.dev/#/bug/linux-cfe7dea0-bc1a-433c-82ef-375312d66622
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/platform/x86/amd/pmc/pmc.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/amd/pmc/pmc.c b/drivers/platform/x86/amd/pmc/pmc.c
index 67731cd7c02b..de1256fa5db6 100644
--- a/drivers/platform/x86/amd/pmc/pmc.c
+++ b/drivers/platform/x86/amd/pmc/pmc.c
@@ -275,9 +275,16 @@ static int amd_pmc_setup_smu_logging(struct amd_pmc_dev *dev)
 	if (!dev->smu_virt_addr) {
 		u32 phys_addr_low, phys_addr_hi;
 		u64 smu_phys_addr;
+		int rc;
+
+		rc = amd_pmc_send_cmd(dev, 0, &phys_addr_low, SMU_MSG_LOG_GETDRAM_ADDR_LO, true);
+		if (rc)
+			return rc;
+
+		rc = amd_pmc_send_cmd(dev, 0, &phys_addr_hi, SMU_MSG_LOG_GETDRAM_ADDR_HI, true);
+		if (rc)
+			return rc;
 
-		amd_pmc_send_cmd(dev, 0, &phys_addr_low, SMU_MSG_LOG_GETDRAM_ADDR_LO, true);
-		amd_pmc_send_cmd(dev, 0, &phys_addr_hi, SMU_MSG_LOG_GETDRAM_ADDR_HI, true);
 		smu_phys_addr = ((u64)phys_addr_hi << 32 | phys_addr_low);
 
 		dev->smu_virt_addr = devm_ioremap(dev->dev, smu_phys_addr,
-- 
2.56.1.987.g2ec0ab4260-goog

