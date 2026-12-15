Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366095;
	b=qJjeumQxQLtfXeT7ZmSoj8cCTLCeVdRJ5Cq1UKLBZiLGLmJ2V6PJ3ihF4L5i5T85Ylxm
	 5tmMGhcEQeRurKZKRlMf8+ti0BiHu58IMKtQuI1MDHHxWIHQ65Ysxt27lHw+7KyGL59UQ
	 mLeU96/ELvdvkHc+mmZF8os1Crp7wI4zeuT1LQ9FToQp5s+7UjAXgjFGBd55b7m844dhd
	 HAifh0+UcCdqIYamZtR9EZICmVNv63Mr51SaOWjTTThsZ8/xXVIXHTeckXVviSwMw6BVw
	 6rehl0RAG77vi1KPp4tCqZdPJnO9BK8CPmK/+Cza9QwpbKsCVO2kpTCUXqq3RHq7lDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366095;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YFggmqbdkUVRc24xN/HVE/w7cAm0vAc5ZwV7Ar7DYqg=;
	b=O8Wao0x/R6Uy6UQC5zuPJypS9jCuqjWxcM0TvVu7BTgaSb4I5S0R71N6oQxnWnyp2C0B
	 MmDX8G6b1NYlpjPzuWgbe4uMtBHRCukeQdX5Zfwjj+TZ/wPchRHnwipKEVKPM1EkRHaUA
	 pneH3tADdPCC1pB4lzjF2IHNJAV/2eK7fJdjUaeXm6FGqlKsW67W+8w0TotgT9+ml43p4
	 teb7ZJRFtF+J9RMIM5dw9SnX11CBKmBjU4daw1WFhF93m5yXbJFjmaNr0B7/nLVt+hif+
	 eo1X9wMnDATT3H26LpM1TCV9Mt1Nk24sXXqWMvkeGXry8ZJbC4IvSZ5y5ima1KlkjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oosUIWKD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13026606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oosUIWKD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FABE1F01565;
	Tue, 15 Dec 2026 20:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366094;
	bh=YFggmqbdkUVRc24xN/HVE/w7cAm0vAc5ZwV7Ar7DYqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oosUIWKDqrO0mv30pBfdcVIFd/FpaYJNL73Yx0s8AUB54IEPUCCNjv0BHT8a0bsYT
	 3soHQgB8g2ds06AQGQ6BF/NhtY+U/EVFIutk+d3qnuKKk8GZZ++2Ig50gZ+UmtULQX
	 V7iQL6CL2iJvwYKC62PBRdWhTKBgssHjx9dVXfkGQ2Jh1dQUMbGI0QbFRZpXGPGxn7
	 c+D0mdkYCgHRWT17eCMYFgbJW4KhdeO2RqPiuzUr/J9olI8eP+loo1qhYriUBarF71
	 Or+vTbGujo8GVS4Vqx1i/gzVqKhZyS4KOmpR+lkJfw2WJwzqQoRDnl5W2GBAktr7E4
	 F8VIOHQ3aZBaA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW
Date: Tue, 15 Dec 2026 15:21:32 -0500
Message-ID: <20261215202102.1891782-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121510-sitter-impale-7f28@gregkh>
References: <2026121510-sitter-impale-7f28@gregkh>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

[ Upstream commit b1d515352b88395fa7401468e1a60087d55359ff ]

Lari is not supported by 7260. The firmware doesn't understand this
command and crashes with BAD_COMMAND.
Devices 7260 / 3160 and 7265 that use -17.ucode are affected.
Don't sent it to firmwares that are too old to support this command.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222030
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260930122439.a23d894e48dc.I245ab48bfddddf51e5f2bd4dad7fb316f27b93f5@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
[ sashal: Placed the guard before the first ACPI read in iwl_mvm_lari_cfg() because the newer LARI helpers are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
index d2ff33366b3c6..7a3593054dd78 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
@@ -1230,6 +1230,9 @@ static void iwl_mvm_lari_cfg(struct iwl_mvm *mvm)
 					   WIDE_ID(REGULATORY_AND_NVM_GROUP,
 						   LARI_CONFIG_CHANGE), 1);
 
+	if (mvm->fw->ucode_ver < 26)
+		return;
+
 	cmd.config_bitmap = iwl_acpi_get_lari_config_bitmap(&mvm->fwrt);
 
 	ret = iwl_acpi_get_dsm_u32(mvm->fwrt.dev, 0, DSM_FUNC_11AX_ENABLEMENT,
-- 
2.53.0

