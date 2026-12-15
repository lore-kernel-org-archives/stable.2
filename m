Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341579;
	b=rdlCu+e7k8O8AUYJpldsKRRUobay5v/DT7CQLkk22zbZtRof3CckuLHNFSpDoYoCyuCd
	 THxM4ajU9WSlVlyKna6m8RFfiEsezIIaQSlftAWcAZyU+vfei7KdsdgkA+lVKxH6cWbR5
	 MBiFACFZyTYpGVxZc+7efZ0ZhQYpRIZmDorH8h6CTTdtk57cy34/pq1gR7C+2s8j83fYg
	 7YF90ZQL/e13O88Pk7NWzSAfBswlG8Ot7EoRpe/M6ze+LMXe/TmHs6QLY1pLL+QcBibU8
	 PadWjOZJiUinbrrBtwrszOa9W4uXtlZgzQvAjIMLzQihRSZ2A9S6sL89CLWhtVRrgzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341579;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=inRktt+iFwKmRKKkywVadbte7aNM60pAe1rkvb+FmWU=;
	b=yXCzDToFFkkRTXc0fOwU7hCkkC29y3FkSrYZQT4dVKf3YQzwYrXnoGw6GuoPPMG3FNtZ
	 AOjkwNfcarf8iNthkhfKCZX91PWJU2mh853heXXeGfSFOinJEVsX5N6HdoVtcvFq0a4ca
	 SZDvGIg/H+N0KfgBaU4ehD/vX/sSXIv9h0nMydrPCUK/+oqusneYNKWDbBj3G9AzfHCSB
	 J4nuowgEOhVLVxCXcIIeLITtfY3jXVoJ+0P8n40hoKaXycrGFTF/9GQF098I8NLbCnYXE
	 MLbu4TvNBM9XDzP+r7wiMG/+a1pDHZ4QMLzt3sah3vohszV48yXkLpaM4P1RSNm8t5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CDes0fzA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286D7606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CDes0fzA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DAF11F00936;
	Tue, 15 Dec 2026 13:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797341579;
	bh=inRktt+iFwKmRKKkywVadbte7aNM60pAe1rkvb+FmWU=;
	h=Subject:To:Cc:From:Date;
	b=CDes0fzAPxUK1r15wAfhprUuQfPIhYcsvN1XqDdkgWu5TuJR1Mzc/3g+tcPcypqmQ
	 uD6t+ZaPCiEOako7V592S1z7jUKj4IvCrLxiaBngn6DjagokWp7nHpGwMRgRWUWN+j
	 Q5OgSuIXzMtCwWP9kLUVkkjIkH2JSxVnTFjlYYaM=
Subject: FAILED: patch "[PATCH] wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW" failed to apply to 6.18-stable tree
To: emmanuel.grumbach@intel.com,miriam.rachel.korenblit@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:26:09 +0100
Message-ID: <2026121509-props-gestation-9081@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x b1d515352b88395fa7401468e1a60087d55359ff
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121509-props-gestation-9081@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

