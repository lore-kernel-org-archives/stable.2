Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341802;
	b=47AnVcgHVxeejuiiRwxakwLUE4I/F6bPKn3FUpmPUfHlZO7DXxm13SpanpkWc4rpSExK
	 yuECsPKVktkby3VrxbB/YbyfCD9vyk1nSDhzUFIkEi+pjPNnv4HwG0AukaVG5Zlm6hSXh
	 ysrbBRFhBNzGGrRT3Nj9pK8BLnDKetyZDG5+IBo3PoOK6VmdzANb3YWJFFdH0hXSV5a9n
	 MnmR8IyC/g+iyaAyj9IDwy8sQ5QwmUUK8GM0Q5UeVPg0lARBUZezT4uRIbP+5TSl/s76F
	 ImXgP93zfSIrKq2ugE4Ga6t5fZgAkYWuQ3wyh/zPc+Ef326+678iFPfYXi6KbT6uzXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341802;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a5pj9bpQg4gXXXbrj8vGoQu93qLeO1Cfe/d9Yy158N4=;
	b=TuskRhzTSAL4UuViaw7Jk/BF9Fe9PNy0YLhTYh/du4uyz4CtGVhJ18nPJ7rLkeApY6Lm
	 +KvrjZhSZ3OzmVzK/wtLayfN8ERDT1glZ9z5yhLEx9/j6eKB2maukV5yuIhovdUSoaX2C
	 EQTfNKU8R50sOWRkQpFzFZnXE4mUTxEKYd5LVMkvtv4DMADl6yyvx1oj4om0AvagnnDD5
	 Zx1CCkgBPFbjC7cDpgcnxGCIqlRy0UGi4J74D7L0s7OrrN9a0B9uDvghKNidG1NtV4xeb
	 8F5Lwrjo6XAJR1fELXGeUiXFwYXALlVGPOnCt1y0i0O+v8SH7yu8pvXR9Q7oK+LxGww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="E5l9wPy/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A33606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E5l9wPy/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6831B1F00936;
	Tue, 15 Dec 2026 13:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797341801;
	bh=a5pj9bpQg4gXXXbrj8vGoQu93qLeO1Cfe/d9Yy158N4=;
	h=Subject:To:Cc:From:Date;
	b=E5l9wPy/7K1mzOnzTxb2LRMle+zdpw76wO/8cmeLJxyIl2KqxcJ9056Nyks8U/I4y
	 DAbzvPJCxk9bef6obLNY9b3bE4ZVFUmi4MojVB53aaZiBPnQgFjV9Cx21qHBJ0m6ly
	 6nwPjLTrGHudgj/O5PqXAZK4uk4OGiGS9GzOTGP8=
Subject: FAILED: patch "[PATCH] wifi: iwlwifi: mvm: fix VHT NSS reporting on pre-MQ devices" failed to apply to 6.6-stable tree
To: emmanuel.grumbach@intel.com,johannes.berg@intel.com,miriam.rachel.korenblit@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:27:41 +0100
Message-ID: <2026121541-onset-coziness-6127@gregkh>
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
git cherry-pick -x f77034f1f5b11fa4b2312d21668655fc8bb54145
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121541-onset-coziness-6127@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From f77034f1f5b11fa4b2312d21668655fc8bb54145 Mon Sep 17 00:00:00 2001
From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Date: Wed, 30 Sep 2026 12:25:07 +0300
Subject: [PATCH] wifi: iwlwifi: mvm: fix VHT NSS reporting on pre-MQ devices

iwl_mvm_rx_rx_mpdu() and iwl_mvm_rx_handle_tcm() parse the rate_n_flags
they get from struct iwl_rx_phy_info, which is in the version 1 format.
There, the number of spatial streams minus one is encoded in bits 4-5,
i.e. RATE_VHT_MCS_NSS_MSK, but both of them used RATE_MCS_NSS_MSK.

This used to work by accident: RATE_MCS_NSS_MSK was BIT(4), which
overlaps the low bit of the version 1 field, and that is enough for our
2x2 devices. Since the version 3 rate format was introduced,
RATE_MCS_NSS_MSK is BIT(5), which is always 0 in a version 1 rate, so
every received VHT frame is now reported as single stream.

On an 8260 this shows up as half the actual rate being reported:

	rx bitrate: 390.0 MBit/s VHT-MCS 8 80MHz short GI VHT-NSS 1

instead of 780.0 MBit/s with VHT-NSS 2.

Devices using the multi-queue RX path are not affected, they convert the
rate to the version 3 format before parsing it.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221685
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Link: https://patch.msgid.link/20260930122439.67a780de1fc6.Ia9429e120ea269c781a36d5fa2fe601c7deb1a39@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
index 8c197a090c2b..0be307ae92f6 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
@@ -257,7 +257,7 @@ static void iwl_mvm_rx_handle_tcm(struct iwl_mvm *mvm,
 				ARRAY_SIZE(thresh_tpt)))
 			return;
 		thr = thresh_tpt[rate_n_flags & RATE_VHT_MCS_RATE_CODE_MSK];
-		thr *= 1 + FIELD_GET(RATE_MCS_NSS_MSK, rate_n_flags);
+		thr *= 1 + FIELD_GET(RATE_VHT_MCS_NSS_MSK, rate_n_flags);
 	}
 
 	thr <<= ((rate_n_flags & RATE_MCS_CHAN_WIDTH_MSK_V1) >>
@@ -502,7 +502,7 @@ void iwl_mvm_rx_rx_mpdu(struct iwl_mvm *mvm, struct napi_struct *napi,
 		u8 stbc = (rate_n_flags & RATE_MCS_STBC_MSK) >>
 				RATE_MCS_STBC_POS;
 		rx_status->nss =
-			FIELD_GET(RATE_MCS_NSS_MSK, rate_n_flags) + 1;
+			FIELD_GET(RATE_VHT_MCS_NSS_MSK, rate_n_flags) + 1;
 		rx_status->rate_idx = rate_n_flags & RATE_VHT_MCS_RATE_CODE_MSK;
 		rx_status->encoding = RX_ENC_VHT;
 		rx_status->enc_flags |= stbc << RX_ENC_FLAG_STBC_SHIFT;

