Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365275;
	b=r5zNM0ujOaz0jwz18NB96pKk9oWX9ARt6u5sASZ+YwOpG+b6AErKh2S23s9Tgoy4PDKH
	 4pz3SLlPxgcS/lZBHdY44O8ouMTAJFObPEfa5sk47xCz3bfUnd4D0oDjJ0yyVL4zUoji2
	 o3Wq+WbZ0u+oh5t9OZDSP0RZrZnghdMWnkm2QvASPAyGx+F1+gBJgMoYplXxk6AxO92j+
	 e/tvPejN4l/8seB6qeeRlJ2D99BJoSjNdxyLGE1pvlN88gDQomGz5pMVTeySLa1jKrBBr
	 pHT+jlTlxxZzP0hW7RRK594tNWs2SJ1PPHcCPOzZSE6MN9rIhIh5SY1XTtVgdASxPYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dcyNR7my5wsBFnkt+XluOnnWiT14pqL2ASgcyomwj/c=;
	b=BbByLQw0JBuodx0Mxln3a0h0UzvuTCYe+B2fXzuusbf17QK7wvdix2CqykEvsIOtjkZd
	 fmQFI4RliVC8w7wIww1hjUWyx3EFLtvLBXed/Tn1XkbHiI+zMepBWvoQ/h5DH54fPc8bO
	 fmVLhCoi6IVo6F5UL3GqxqfJSUONMlqfRM4wBrIX1Dw72lm7aLivY1cI26bkN41GQT6iv
	 q6qsxYEK207IBa/egYUMJalxneyHFxkBkBwrnZJX00pSGKTopRQwt7giwARkyZY0d9noG
	 BK5WWnpuUIUEoY4sx6UtnV/Vy7QZ2m7UxvuIyMCXpgQSNFvHLHuXtbkp9aZMdV92xeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkolNcBo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D763E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkolNcBo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F12471F01566;
	Tue, 15 Dec 2026 20:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365275;
	bh=dcyNR7my5wsBFnkt+XluOnnWiT14pqL2ASgcyomwj/c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kkolNcBogwEWPEG0GQK5LL4UTrb/EJoHxdZUBdz0HH/iVYb7Sri6PXPuyWMWdpcg0
	 Y2PKWVAyvwrZ8L8D3hq0JufikWQ4m25FG00a2nt2ImtKCon5qB3AFQB4i7hRgzKJ4N
	 JJfd3n/bmV8MbTwwg07XscKb2xgp4oulkgBSLIKjeymFSBPaCphfIClnqHxu9syBhX
	 U/qsxXyaxH94XHzZLySxXxqRFSR+t9tNHMo4R98eAZm77VoYGCm5ONikYErXkijHzu
	 3LdtqHsiZ/ZjQeUuJsA4Yc978deKe00HKy7XgBpjm+JTA0uAcFJF1XCyFnUwU8af7M
	 AuYqe/oO2PJhg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 5/5] wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW
Date: Tue, 15 Dec 2026 15:07:50 -0500
Message-ID: <20261215200714.1711203-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215200714.1711203-1-sashal@kernel.org>
References: <2026121509-props-gestation-9081@gregkh>
 <20261215200714.1711203-1-sashal@kernel.org>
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
[ sashal: Adjusted context due to missing LARI_CONFIG_EXTENSION support. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
index cb794af5b699d..3fb0726d699b0 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
@@ -1338,6 +1338,9 @@ static void iwl_mvm_lari_cfg(struct iwl_mvm *mvm)
 	size_t cmd_size;
 	int ret;
 
+	if (mvm->fw->ucode_ver < 26)
+		return;
+
 	ret = iwl_mvm_fill_lari_config(&mvm->fwrt, &cmd, &cmd_size);
 	if (!ret) {
 		ret = iwl_mvm_send_cmd_pdu(mvm,
-- 
2.53.0

