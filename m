Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366275;
	b=LCex1koRSLn/i4SQKWJ9d0GrPWyZLzCp8i8VUv6CftLXbZZPEKlJ2OND2PQ9AxmfsRLS
	 +VSUXUHqJsajzhe8oM0mNHGtjx5mmlB2CAr3DxynPWKmpAYpCSiDK3oydlQXvKUZ68fa7
	 XUYiM7XVL9J8E6Q1BdkPBRtOAnBSvP5m0L7qpT8IJe4R1iGKZqlbAQ1PBEmaxNfNlyHco
	 2RU9QUvzwCyJiGpJzU1q2zhxIWaPWPkP1FjcMgZI2rfJBbajBZ5xFKmx3+uLl9Ss9y4lH
	 ERw5WRSlyrosEKLUxZ8SduvYfq1QMhxoZG70QxF32urz2+fEfTc1wCRXO6WSR+lbDbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DgWnGMbiNC4Qzu37sYkjLfNp68q2I8d4x+rLu69ciSc=;
	b=4vWgV/CjZwcm+VMSOauw3CCgCDp45JaOiA9zf38RW9NYxAda+Tiu17F/lwNHxLYdVa6o
	 YHJo6LLnUfv7w4Tgh6x4FQblo0qunlqWI9QqRJsxymzvwhGWMs2oL99+jrZWZ4Y6Q0xAP
	 DQIj98tWcYv97ABus8uD8XJo4Ga1bja73xikUz+SUWjdwWzp0OUd/Xgr0+8Fcslz8k5qk
	 6pnVydt1IUygcg2A8OaCdUDTpb6pbjJtnyfFP6ezyhCgFAdLtrhLMVRQvWMQoSi2vUrW5
	 T889WQT36R9P8be60dotTgJLL9ijcUmmQE5XOSZYS9fYuIGe0Jhj7woRd7e73PQwymA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRJNPpZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA334606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRJNPpZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6CFA1F01564;
	Tue, 15 Dec 2026 20:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366275;
	bh=DgWnGMbiNC4Qzu37sYkjLfNp68q2I8d4x+rLu69ciSc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dRJNPpZ532+uO+MaIiEV9CGC/ATBpMwKjS1Ubd6Mnq6ptzRfDuAmxAwELGGNB4uqD
	 CAuC20tkb4ne6CDt1urnNN7W3SXYmSFCQE4Uy4UfGqeTtJt/Q9BTiYYpeRKzfUkLUe
	 RYU5hPV1NxfZJrnRpieURP5PYYO6OEhd7og8+mqk+a7BRdErN9RXS8tda9JlOgSnWk
	 dF/AP8VCuaDRiLkrT1LHVH2oSJMqhGkwEjDEu+fao6mvSMS2cOENcwmgatkZvGM82e
	 bzIS2A1AYK2AIA43YzefdNHH4Tr8dePsiw4BwnO+S+Wz3+6QTuQooRFEydX5Hi/4+3
	 fDW6AJjwq3IlQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] wifi: iwlwifi: mvm: fix VHT NSS reporting on pre-MQ devices
Date: Tue, 15 Dec 2026 15:24:33 -0500
Message-ID: <20261215202420.1892640-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121541-onset-coziness-6127@gregkh>
References: <2026121541-onset-coziness-6127@gregkh>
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

[ Upstream commit f77034f1f5b11fa4b2312d21668655fc8bb54145 ]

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
[ sashal: Added the missing RATE_VHT_MCS_NSS_MSK definition as 0x30. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/intel/iwlwifi/fw/api/rs.h | 1 +
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c    | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/fw/api/rs.h b/drivers/net/wireless/intel/iwlwifi/fw/api/rs.h
index a1a272433b09b..951f185209595 100644
--- a/drivers/net/wireless/intel/iwlwifi/fw/api/rs.h
+++ b/drivers/net/wireless/intel/iwlwifi/fw/api/rs.h
@@ -375,6 +375,7 @@ enum {
 
 /* Bit 4-5: (0) SISO, (1) MIMO2 (2) MIMO3 */
 #define RATE_VHT_MCS_RATE_CODE_MSK	0xf
+#define RATE_VHT_MCS_NSS_MSK		0x30
 
 /*
  * Legacy OFDM rate format for bits 7:0
diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
index 8beedd2e4def5..24d45409302f2 100644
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
@@ -504,7 +504,7 @@ void iwl_mvm_rx_rx_mpdu(struct iwl_mvm *mvm, struct napi_struct *napi,
 		u8 stbc = (rate_n_flags & RATE_MCS_STBC_MSK) >>
 				RATE_MCS_STBC_POS;
 		rx_status->nss =
-			FIELD_GET(RATE_MCS_NSS_MSK, rate_n_flags) + 1;
+			FIELD_GET(RATE_VHT_MCS_NSS_MSK, rate_n_flags) + 1;
 		rx_status->rate_idx = rate_n_flags & RATE_VHT_MCS_RATE_CODE_MSK;
 		rx_status->encoding = RX_ENC_VHT;
 		rx_status->enc_flags |= stbc << RX_ENC_FLAG_STBC_SHIFT;
-- 
2.53.0

