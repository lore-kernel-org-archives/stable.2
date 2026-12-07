Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666110;
	b=G/mLY1uIaIi9mE7Xm1RqCAWW8DcPs114bHCH+oX0zegFOvDFLnZAUIgCOP93kXPYKPkG
	 eUm+RTrmQWkWMIlvV8wXe2JkevJPe/xbcU+hjCv3I5E5VtIbQi+bKEARLRMmoA+6HrY1C
	 eMt07hbHTg7TUB1LXlXcy6ec8bWkzpwennG94/+Inzt2PySwYoJDGsBpNHK/5rGaswYVV
	 iQGxZ8Pytg/xnTbPAs/93TijKQ89JjLomjdrHxxHEAxcxVuSQ4hbWAGD6BmBLObQQW8wn
	 Y0lsxMsj8Vybgww4aeHUaegXS/xDFNv+vYBq1gTYg252o4bhAU7XCQ09I+zSV7fmq/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bQ+6GeiN2+GY5jjIagyrZIv3bayZc8S3jMt469TUIdM=;
	b=c0HXrNt1B6hReNWyIZYw8YcCe8GRwcsFzH27CCxhJBSSU83iqHzifttPlv3gQCQCxUgS
	 l12LTFOblIqnX0p9jBGAuxc4cHiLKvKh0G6Mnrjx9aHg1ifEQpeSe0YFZLxOCko5rr0D1
	 hyLmCQHUj54S5rrN+q7nGU8nHAa9Uq5kSoEh/LU7a3IE+8lfiYDQuPySx9+KCQsHd91SP
	 BBYYjXieYBD/CnU0q0k2R007dHetTjlE4lwJoiq78mqfcYaR1zJEIcglkG/uLPJYl9/tW
	 01VTozqnJgGbuMwKJ4rI+UjdHRTU3gCZCn977nJfBxdujW6TkP6pY+P5yA8fnOR7GMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jh1eF0rO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66521606A32D;
	Mon,  7 Dec 2026 17:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jh1eF0rO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0BD01F0093B;
	Mon,  7 Dec 2026 17:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666110;
	bh=bQ+6GeiN2+GY5jjIagyrZIv3bayZc8S3jMt469TUIdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jh1eF0rOAuMrgTkx9r7SjUPzqNOu5IRmATMFGv67jCKaUNrtlOZNudZfaWk74y+XF
	 KEYfYt1eBjZ+ZUkB62Qjg6+gNQfxLBIQU+8Ql1iw545wUMzxMb1CKmF8ABWFFDhRR/
	 Q124PJKTN3nsHhAQknpkezRPunv3sqSaql4Yh+AXmdRNJb7GCaNW099tH04DpOSOP3
	 mX2VCwgb+e1UneD1ujxd4tV/smLZc2TwNulgQiVypfeXHd4VknwlBLqBaZDCPZlAyA
	 5P7BYnPNjKn7XjOEwOcOyJwuCpA7bfRNF9AlLfgNz0/exw7cppJqoHhr6eRaFHyuqV
	 1JxYWXjFD8lrw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/10] platform/x86/amd: pmc: Check SMU command errors when fetching DRAM address
Date: Mon,  7 Dec 2026 17:42:49 +0000
Message-ID: <20261207175250.1097664-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207175250.1097664-1-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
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
2.56.1.915.g69d5ec7298-goog

