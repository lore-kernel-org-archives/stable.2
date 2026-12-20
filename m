Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759343;
	b=XHX0USUx7jkXxmKYjdJT4DtsXxsDcDh4a32sRUS0EhYsq4mQFc9yBVyoqnaHc3zl7o4T
	 0xlAPo2YQ1Ye1eGP5wyguSaqykEJlxGEdI7CEPAShxSdONx1YynbUzN94K+Qf4D+BGHL4
	 DD24x/HwwEf67x0e9B7dGbSPyoASq5qYjwR9fEku0bPqtG3wobLHjVy5VMBggIgw77v+m
	 nurVKpJ7IAzkNTz2GIlrkjcicbbkGK6Df1cSF+pZf292mQOGuFiYy+oz5ExHC3QEMBNY3
	 pPdjw4JFCIyBiUMiXDINlxtkb9LKiE11K9mDmOtyk6FbKhhmgnUg70GpPnTH3k/emCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759343;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Qoealh7UWkW2zvDMMHm/5V5K4i23exGpZ3JvEGRk8vw=;
	b=CVHrQeguaWk7FI0G2+ZTLBkno82V1p+sfHumIgJoMyL8muTNks9Yqq3dvi1w2rK01Ort
	 QCDgqvmNspfVMTkguZRFNI0v4ChP89gB7oQdJymdLJHIGqpuj2V0mB6iItTwC/0VNqQ+0
	 PvNwn1CoRp6NK9UftmLVEM1rMR7sVHcy69c3CNgsreGOd2I8OJYPcEV2eCqjRMPlgSrAB
	 5Y5X/FiteIUhhDFSWaxhLhNMgK3/H3BiNDLm83/0TCMQc1EmgrO0VFXFDVA2G5ZLIlgO8
	 x1pGqLGdUCNVzGCgcNyya1mM1oFNQ73s3oDohmlt415NLB9FtGvnbMNllfMQYFkTDdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="RRYa3/S3";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF9A606A33B;
	Sun, 20 Dec 2026 09:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF9A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RRYa3/S3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Qo
	ealh7UWkW2zvDMMHm/5V5K4i23exGpZ3JvEGRk8vw=; b=RRYa3/S3gNg1jZXsq0
	nOlFg2WN3FuIMPxNd7mav3zDkHzswYcuQjLJOsp7+5pMxSCu+LrnUvcQtXsZB4CQ
	YdXRQ4tKwZb81BwRYYyMcGAcHnEviiNKgRbzY2eRUGT6aAlsaRizt5xLLAcqJRlQ
	vKuRvS9u12pESXfmPIuU07oWk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDnzyZkoSdr1wqTMA--.33806S2;
	Sun, 20 Dec 2026 17:35:32 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: iwlwifi: mvm: keep RCU lock across RX station use
Date: Sun, 20 Dec 2026 17:35:32 +0800
Message-ID: <20261220093532.183574-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PSgvCgDnzyZkoSdr1wqTMA--.33806S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww48Kr4DJry5tw18Kr1kuFg_yoW8ZFWrpF
	WUGayUKr4jqw48u340yF4ruFy5XayrJa9xCF95Kw13CF13tw1rAw1I9FyUXa4rtFWfW3W3
	ZF4qyF45uF15ZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-4SrUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+AQmuWsnoWT4vwAA3t

iwl_mvm_rx_rx_mpdu() looks up sta under rcu_read_lock(), then drops
the lock before calling iwl_mvm_pass_packet_to_mac80211(). That helper
passes sta ? &sta->deflink : NULL into ieee80211_rx_napi(), where a
concurrent station removal can free sta before ieee80211_rx_list()
dereferences link_pubsta.

Hold the RCU read lock until after the packet is passed to mac80211,
matching the rxmq receive path. Also unlock on the invalid-rate early
return.

Fixes: 43ec72b75a88 ("iwlwifi: mvm: pass station to mac80211 RX where known")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
not tested on real hardware.

 drivers/net/wireless/intel/iwlwifi/mvm/rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
index 8c197a090c2b..91de63a666ef 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/rx.c
@@ -457,7 +457,6 @@ void iwl_mvm_rx_rx_mpdu(struct iwl_mvm *mvm, struct napi_struct *napi,
 		if (ieee80211_is_data(hdr->frame_control))
 			iwl_mvm_rx_csum(sta, skb, rx_pkt_status);
 	}
-	rcu_read_unlock();
 
 	/* set the preamble flag if appropriate */
 	if (phy_info->phy_flags & cpu_to_le16(RX_RES_PHY_FLAGS_SHORT_PREAMBLE))
@@ -516,6 +515,7 @@ void iwl_mvm_rx_rx_mpdu(struct iwl_mvm *mvm, struct napi_struct *napi,
 			 "Invalid rate flags 0x%x, band %d,\n",
 			 rate_n_flags, rx_status->band)) {
 			kfree_skb(skb);
+			rcu_read_unlock();
 			return;
 		}
 		rx_status->rate_idx = rate;
@@ -539,6 +539,7 @@ void iwl_mvm_rx_rx_mpdu(struct iwl_mvm *mvm, struct napi_struct *napi,
 
 	iwl_mvm_pass_packet_to_mac80211(mvm, sta, napi, skb, hdr, len,
 					crypt_len, rxb);
+	rcu_read_unlock();
 }
 
 struct iwl_mvm_stat_data {
base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72

