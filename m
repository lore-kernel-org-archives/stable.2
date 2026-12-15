Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341584;
	b=YjhrfgMV1kamoPq44J5pfQdbrm4QAB6jUKhKFHpEWBq6oQRJHH6H4tNA7GZ8SpbrKCEL
	 GzgWNyq62GxzKh6b8n3UEwfj1QIsa34AAa2wfoyJHYHSsz9e3cn5QSJx8WgduFb6O6fmj
	 1zlLtNrHO6thmOc3QZsuAak9tSMjJLVAl1sBM2Xyu2TmmLjFipYaR0AFfY9StS9GTefrL
	 Fkeif+CQ00Q4QutasomXXLn/PPAmadiwahou2eCvcl99Qt5DHt7Z4u54VW5uzGJPDb9sL
	 1E4K7ENlVXyi5WSEkhvU2pyd8vRt6MnCuCML6d00HvYBHkUcyX4YVfStdEdy2WlpCYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341584;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/6UGLtQquf7Wj9DreC20PuFLF45fLCj27jy5xdGM9OQ=;
	b=Xhd00dnZ1VWpLmO84WUnsb4JbOHBL/KLmoKrQ705AibVsHETDE08crxaJ/SDZEa87Uuq
	 iAVq/aN3KPwJkzyyEcwfXI1dRHVYn46xS112edfJXyPtCknUruRk6Cft9IsHv5yX1z2Sy
	 AASIB7UGy4x9Rxor5N9M76R8Mdj2eXm2CVCCc2I1SAnxF6r8t0R+yLCowI6ZA8UtxhpU4
	 BN+QoShrhQCJ0AdIXRdf2J+JGLHbeiYgY2/HvUBCNYf2TyKl3NEVwyLC1x38t/HGVtZeX
	 HzwVvGDc40rxqnUJQc1zqBaICf89iLoxHKi6e4xsPL3Squm95UVWdo8EfdddngDp3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lpd1lTKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2EF9606A338
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lpd1lTKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047CE1F00936;
	Tue, 15 Dec 2026 13:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797341584;
	bh=/6UGLtQquf7Wj9DreC20PuFLF45fLCj27jy5xdGM9OQ=;
	h=Subject:To:Cc:From:Date;
	b=Lpd1lTKm34mJp+XSHvHM2ugf+rXuPw19sehDtkn7BLtzWP+idIT0i5HWgqIQaLGZB
	 IQx4s1adc+c16FqKyHWRXld/olK5d5LW15+jTHI6ZRB6/HGcZBGF8Qeru7GPPUEqXX
	 xiB7eFe+3GkYXU2bISOCzbT9C+2fvNuuJJkCbJvY=
Subject: FAILED: patch "[PATCH] wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW" failed to apply to 6.1-stable tree
To: emmanuel.grumbach@intel.com,miriam.rachel.korenblit@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:26:10 +0100
Message-ID: <2026121510-semicolon-tyke-dfcb@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x b1d515352b88395fa7401468e1a60087d55359ff
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121510-semicolon-tyke-dfcb@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b1d515352b88395fa7401468e1a60087d55359ff Mon Sep 17 00:00:00 2001
From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Date: Wed, 30 Sep 2026 12:25:06 +0300
Subject: [PATCH] wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW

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

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
index ae109e3ea141..6cee41bb1ffb 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/fw.c
@@ -1553,6 +1553,9 @@ static void iwl_mvm_lari_cfg(struct iwl_mvm *mvm)
 	size_t cmd_size;
 	int ret;
 
+	if (mvm->fw->ucode_ver < 26)
+		return;
+
 	/*
 	 * LARI_CONFIG_CHANGE triggers a profile update, so send
 	 * LARI_CONFIG_EXTENSION first to make sure its data is applied

