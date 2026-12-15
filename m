Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365620;
	b=nropEJ6MLO3vBwbs3QbFpXUSTuSOy+9pQp7dzxttpP+98MrvY492bbzakHp9d0j9MeQ4
	 PTyZO3vMWIBLDIwBdD0iAXEk/Hsbz9gNT5RPmljojm8KmUdPRc0BZ0T6HcXWwpXaddX0N
	 0duO3H7zog7YwCFrkk012rhd5vT4IYMMemO8l8QLWqNNmQGrhdpKMBnb8p2OY/49Z5MuM
	 ResfvIdM7VUsbCSds6IHRF8VPgg5gibipxIFDJgYwDp9svNSi7P5NLgDh6OYpZjZDJouq
	 216XTLgbPHVuqgoAlXeruZune/aKdERl61IXNNRESZ6lG/NAxnC+bRkv4TY0OJW4PwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DsLpolJIOBTvS6toME4CagUf4gtRx4aBvwYPel5F/rU=;
	b=s4aMaJGJk0kCsyUHSgmxL04YWXOerw4CXlFRbb8SvTCVeec3+tkGh4/Skl3YiIoypyYS
	 Obuso243lPGnF+t0lxbiWH5v5bcTydDwVt2w5+LfKipSQaOwiFxqfV64cf9Co7jWORLpy
	 5Kn6okCnVqCHAss6Kzn344rAHq5ZXn6wup61755tXPZQ54X8mpw9fIxpNvMfavKQ91BSD
	 6/AibvKSp5bfsG6Nf6353Maf/VXoRdw3HozOzkSk3w+GPqtVv1tlTi6BX+sZh2CHEjpDb
	 UrGoyjPTj/s1AbFaC9C9halxtX/xl3E9UwCAbbaIo0gb2oz/RjQEFYKi2A5dq9GjbOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOY0U4gi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565AD606A32C
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOY0U4gi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF361F00936;
	Tue, 15 Dec 2026 20:13:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365620;
	bh=DsLpolJIOBTvS6toME4CagUf4gtRx4aBvwYPel5F/rU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hOY0U4gix9GtG5whGCvyk9yIn/+RnFOO0quhXXrytrOKQVcQYZsHk7Fr+gQaIN3ZO
	 7Q/9dxu6bm00/hQTPgUdARLjNhbo7NOAcJtEus1zVtMUpF8Kc7pk61n09A8LZvbt7J
	 jTJVw8FgmE5ytQMmLbpfGZRy0bkMgjFKtY47PCLIQ/Xa1HFLiFQnfPZX/ZNnpadUng
	 lyaksnEoIBXGWJlqWvaJr1HuC7aTkmAimx6aUIIRSZBPSriC95uoVFN+3p81YU8O8Z
	 vw9sHWI9eNy2PBVTFEjpmdNbXg1FfngFxkVTGky12jPxKo4+37MnfeuApXNbtibrSb
	 Ig8NbQXk+4Btg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW
Date: Tue, 15 Dec 2026 15:13:38 -0500
Message-ID: <20261215201302.1803235-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121510-encode-corral-b24a@gregkh>
References: <2026121510-encode-corral-b24a@gregkh>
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
[ sashal: Placed the unchanged guard before the existing iwl_fill_lari_config() call because LARI_CONFIG_EXTENSION handling is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
index 968cb35d6408c..1bb2930ecd707 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
@@ -1235,6 +1235,9 @@ static void iwl_mvm_lari_cfg(struct iwl_mvm *mvm)
 	size_t cmd_size;
 	int ret;
 
+	if (mvm->fw->ucode_ver < 26)
+		return;
+
 	ret = iwl_fill_lari_config(&mvm->fwrt, &cmd, &cmd_size);
 	if (!ret) {
 		ret = iwl_mvm_send_cmd_pdu(mvm,
-- 
2.53.0

