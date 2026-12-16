Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433037;
	b=L+O5vaqomSx255tgeT+iBPzVKv7IzOOL6f0fpXT1+AvYxq+PFsLEKSUghIcMNc0SstH1
	 AV/pIUkIqfOrw9aSs4FakaIrpGio1vN3lqpyHzLNYuERfRKmp8XRLb8Fg9Z8LxFT91bZf
	 5jTeuzDliPyD1ruRzeLutLmaE9JR7uglxkBo6OhNit8H2QhuaWLYEQdAqDLApngAzsmAa
	 sSNHFww938P9K5cPVqHtwnxNLdn7t25DS5IcvHA3v5HfMvhMM4KhDCqPoBH+QehPHSySj
	 rF0gtGhwprXFzma3qI2MMdbWNQb1z5/61cZEOVr6jj+2Nh2UIM5nNMs+EUL73mV2XtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=u6IUrbskD/f2jvIgXy2N3Gdt+QjFOHl7Xwjd6T21C9U=;
	b=KzGx/nOUmg3eevh62U9PHPBzwkyLUEQHgexG+3EjZXFNmn5+gxVi7+OxbelbsOiEDMw4
	 kF0btWDvHFcw8tWnrkg5dXlMU7rjogoGlmf01yHonAm7fb9iVvLvmmNxY7BU4qojyX3lu
	 GrfsL6IK7hc65Nj9yoWxjsiLVSbe7a//zdbEqcnMCO9vCf3HIFg5OtNT9MmuBGUxaTd5L
	 VcGdglY7C92+fAqaA7XUZqEuOKpw2rcN2sZsgc3drQqptdPrCITIu6juS47P20g/+R4ME
	 Kjwj/kRgnWP+BN+Y73u3ySkr/irciuoU4Ddre4ucALg5aZE+zwIe8vDEL9Sf+QlZfBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozgT8kyB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28124606A31D;
	Wed, 16 Dec 2026 14:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozgT8kyB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8DE1F01565;
	Wed, 16 Dec 2026 14:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433037;
	bh=u6IUrbskD/f2jvIgXy2N3Gdt+QjFOHl7Xwjd6T21C9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ozgT8kyB1xwEpBtBAAypanzSmCOrGj5Zcy3uhMblCsQzKfMgi8Skva8MOm5qooIMx
	 fbPaTA9QN6aSQoonM8hvSE8cTfEQmeV8NwR/XO8yz7tr6GbJy4auroBSxm+za1+fHh
	 zJZV6mLWhLJka2qLKymFsccpI6iRCGh7avngvLj/JBuhCwaY4tWxI1aSG//UStyZZL
	 SSeEuDGFsNZnlo/wf85cOiLQGJbWxibrVAdZcT4mYfCrW3PaOojZajozAIoOxXjYF+
	 fJxPkPwLPgH/jrCip/wYcj5gpyA8USEE7jdA7RTf4DNxdt+CptSsGQ4RjVcqHAaEir
	 Elf6zoX2q4AFw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Muhammad Bilal <meatuni001@gmail.com>,
	Rong Zhang <i@rong.moe>
Subject: [PATCH v3 02/10] platform/x86/amd: pmc: Check SMU command errors when fetching DRAM address
Date: Wed, 16 Dec 2026 14:55:44 +0000
Message-ID: <20261216145656.2305738-3-lee@kernel.org>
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
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Reviewed-by tags from Mario Limonciello, Muhammad Bilal, and Rong Zhang
 - Rebase onto latest linux-next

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
2.98.0.rc1.278.g4ba0cf19fe-goog

