Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341581;
	b=Ct2ocaZNVLTQ55rcdEhwg+Oxwwot1wYCrW98eHeuG/iCk0ChGK2DiNWMXZ6LvoN7vuOb
	 SHEQ0GWwwKStsRkLS2ZtavsRpT0Cf6J5JbbNNl69ReoW0I9mOVCqeuTsHi3wMtOT9G8Z4
	 KunuL1HvyD41x4z950kjnhRAvN7NOvke2Uk72L+j/IJSy2gnMRsh7x/nT1I7gozGQCfWK
	 ryPVhIeJjyfIvyE9uY5cH7iSTr8gsdZ62lCzpxMWpv7VdGa0U0OlSpE0mLJl6gFLq7Fme
	 pDfDZRmSA58mFSl9vqgQos9/9z0QhwpmH2mC7yLjGwdY2wsXjmOzlPxB7EYwdoeVJaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341581;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cdmGiugezg28NKorJs+SkGlEmhCqP5qGdSuFNatVGpg=;
	b=xCFQBq5mty8wc/kM6csdSzeCMvwhdL0DFJ0UIqpbHu6zqJis2scgmEi2UdvZuqoXoNeJ
	 3iff+4yanfgAKmtOXEh26PPOEpEGmyGl3q9mFI7iJGLbQSANbsaNyRaAnimA4m8kEX5aY
	 f6Wd+exQcc2DxLNfLzSUvSvEqVI9rLTLk87ofvKzPtgAezOJ4IDOPS9F+B0BDj1bQgH4k
	 N5hSIXFsJO//d6pFFn6SEw3a9pUFmidjjGWW/v2nH/dnqzqWmOD1FKZaRAlnQi/ju4BpR
	 +/eQmgP15ku+CRmkg4hpOAqMEDDCWwnfZILMzlvsV3Kf4qVPtd80idmbINW5JLb8uXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9Xdku1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6FD606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9Xdku1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1B11F00936;
	Tue, 15 Dec 2026 13:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797341581;
	bh=cdmGiugezg28NKorJs+SkGlEmhCqP5qGdSuFNatVGpg=;
	h=Subject:To:Cc:From:Date;
	b=h9Xdku1h7mMteGCs1qlO1J6c+Ga5SOnsITYSW7yrARou75LJ8nG4IsTf3kqCitFwT
	 lygYtK50Zkm7TgBsu+D/Xs6g64BAWow17FXvMQ6jCBO20e0G2m0AIC4Uy8+s3X8DPH
	 BzHJUh2TKRKutX95fkCypYEABm8nzJV/hzyhltqg=
Subject: FAILED: patch "[PATCH] wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW" failed to apply to 6.6-stable tree
To: emmanuel.grumbach@intel.com,miriam.rachel.korenblit@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:26:10 +0100
Message-ID: <2026121510-sitter-impale-7f28@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x b1d515352b88395fa7401468e1a60087d55359ff
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121510-sitter-impale-7f28@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

