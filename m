Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366490;
	b=G2pIHApcuqKuBp1/iu/rdgCNT3QTQdRFTLyfTPGjs/IdxRy+RiBqK9EYlZZj0utXJJda
	 mQkqLflsFx1xLd5ERsdPmzSmBDZaR3n+dn+2/gMAHu0ryR5ZD5Q2z1IRWrZhkjHNxkoTN
	 bufUysAkgPiqp3I4cUDNUQ57aF2BrnEDxc6eu64yJVfdFOKSLUCkCP6+J0bDl9lhNrQz5
	 DrFAnl8/VJ86g89CzOtFNwyCN4yaFxuOANu8py2HhxN4pPKjN4yns6g6AGRwClI6LUY60
	 t/Im0ZsYzm1klOSKWHv5dWQ6NnrlcLE2ZN3MCtiNAd3xSD1s56u3tTKpmvjjlWEj5bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VNHGmu1H3eaBn1L9wwXy1DSOaidCR4rZO81oTABPc+E=;
	b=ql8+vGNrhqZkOrz/909Jl+9b01IAlC1I45zNIbU4imDOCZc+fq8pnY4NcUClVIojf20p
	 Jwv4kZM41crzQNzdYu92t67sT6YukUBqlbxe+OIvAsxshAEnk2+UggUNE14bszQQOgYoM
	 MazJw9e7QcD043NloTSSjEEMu8kzsnOM5EdlpQgkNRotprgVLZK2jOeovRWbCYFEtTYjB
	 aFH8pIm2xj+75mYh8eCj/mNWHMOg4lTh/rAxspsd8N4pO9hTcTi6M4zIt5v8+TwX2znlZ
	 RfkgczsVFcYYVFg04M286cBxQrSzT7AiAWkBn5E0t2cslWfoeimfQbLToulUmhilsqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e90RYeMh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B81606A329
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e90RYeMh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16E561F0156B;
	Tue, 15 Dec 2026 20:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366489;
	bh=VNHGmu1H3eaBn1L9wwXy1DSOaidCR4rZO81oTABPc+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e90RYeMhrbKKkplgE6la/p+pZp9ENesPtvX3WQ2H0GXB10Ky9jl333NIEwEUqlCiF
	 ODR1KNobbu3KYYL4FQvJNAPPjXuCurMinZl/7FVkUrsBlYoY91m54kvNI4o4wD4dHm
	 FgzsUtNpDRNiUVW9TJSlPbV0qaB10k3oBlmsnrsv5PWFG72cN/Z0r7hzEDCi9OXdIv
	 1JqxjY9GKW0hElViEb7k/7UgggKjPZKcfmBchEzQUj1c6mCC9fOFN0bRt4bqYufEpL
	 6ZXetP1YagFuL+9uZZu/OXl4EgXwj7rJgv5qdbGUQLCyQBX4E1wSLjBo9u1BuFBiFm
	 Y7E7D3Sw+Qcxg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW
Date: Tue, 15 Dec 2026 15:28:08 -0500
Message-ID: <20261215202747.2042250-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121510-semicolon-tyke-dfcb@gregkh>
References: <2026121510-semicolon-tyke-dfcb@gregkh>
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
[ sashal: Adjusted context in iwl_mvm_lari_cfg() for the missing LARI_CONFIG_EXTENSION block. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
index 4706df3ae81bb..fc89c93375215 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
@@ -1162,6 +1162,9 @@ static void iwl_mvm_lari_cfg(struct iwl_mvm *mvm)
 	u32 value;
 	struct iwl_lari_config_change_cmd_v6 cmd = {};
 
+	if (mvm->fw->ucode_ver < 26)
+		return;
+
 	cmd.config_bitmap = iwl_acpi_get_lari_config_bitmap(&mvm->fwrt);
 
 	ret = iwl_acpi_get_dsm_u32(mvm->fwrt.dev, 0, DSM_FUNC_11AX_ENABLEMENT,
-- 
2.53.0

