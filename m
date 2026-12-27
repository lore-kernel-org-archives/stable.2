Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365179;
	b=b6ZBF5TBEheL++Am0d7O2ygYtomQZQkqq0/SacQA9NovPl1706UyrC1Imjktg0F3w3cw
	 Ylc70YdliP2FSiLbtccH+Q9XsBDslO0046bWcYoiDSQkASKuDTSnTD9Czxw92uTioBbTd
	 q5wtM/+hqkxs1mwA6pwz2RDDF3ANkuctVabCS6ZYi3LgZVoihhTZiitNpqylWHtAXM4kC
	 xpgxJfryzXp6aJudG2VZxEcue87HPBcuQj7Pm2ZMKCsrdO6pvkbCjPNJEdZZIjQh50YN8
	 ccAkRU1jz8vu8gC+fXoEUbE1PaJ8vVd8LwnOQzR/NP4Wl0173xkywErvkJ8TzUPJ4ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365179;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CvNXn9MwpVc0WzdtYBRkw/hr5qXxPh4uuN4VDL1D2k0=;
	b=pv3BmqnuQDH3iBDoedNW7IFOwDM3H5ohGTvV6Fe8KbVgMrsgzY+ZQ+R/28EXsfMa4l4F
	 1RENhWhvlEAIiKortZHO2txaraoBnl8fjFreeucUwFzuLzNyJTSA6UyulqYl87TRCoJqr
	 K9lPixmJ+zovmlqcRS2f5FdxzF2NocJZJ2j+g8DD3FRPirBIboT94zf7He/wY6tnqg5CA
	 dGDW0kgFh15c5jrw32Gw4Pq6W6NeBwb7HT3NNJuW/+Qpfugvf+F/vlpS2aYzAIslT+joJ
	 1p4FLpz6ZxRkLk0jv+uS7JeVkHLvIukrAlbg0+xfz2pGD46cJ0zpJqITgQINFbF9i4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VPqmgW+a;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD59606A31F;
	Sun, 27 Dec 2026 09:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VPqmgW+a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Cv
	NXn9MwpVc0WzdtYBRkw/hr5qXxPh4uuN4VDL1D2k0=; b=VPqmgW+aW65FLpitbO
	2JAWYwRmzSwWwRerq+gECs8HgCogJC6c18j83AyCDpvNxGDTdouKrPlGz6yOk0Ja
	EG0zwNSNlV+zpVvzHO2FR6KyeTMSYi+S6XN2+tpz2PN50NGKQDL6PGukOSdS1myg
	GK4mgBJrfzYso0+rS2gIQEs+w=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3_+Lt3zBrp+xIRA--.50474S2;
	Sun, 27 Dec 2026 17:52:45 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: iwlwifi: mld: fix UAF in iwl_mld_add_link() error paths
Date: Sun, 27 Dec 2026 17:52:45 +0800
Message-ID: <20261227095245.1925723-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wD3_+Lt3zBrp+xIRA--.50474S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF48KF47uF1fuw4xKFyDJrb_yoW5WryDpr
	WrGr47Kr4rXrs7ZF18Jay3AF98Xa9ruF9ruFW7uwnIvr1ayF9Yyw409Fy7XF90yFZ5C3Wj
	yrZ8tFs8CF17GFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jTRRiUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+A0arWsw3+2ynwAA3G

In iwl_mld_add_link(), two error paths can trigger use-after-free on
non-default links:

1. If iwl_mld_add_link_to_fw() fails after rcu_assign_pointer() has
   published link to mld_vif->link[], the error path clears the
   pointer and calls kfree(link) without waiting for an RCU grace
   period. Concurrent RX/TX RCU readers can access freed memory.
2. During hardware restart, link can already exist and remain
   referenced by mld_vif->link[]. If iwl_mld_init_link() fails, the
   shared free label frees that reused link, leaving a dangling
   pointer for error recovery (iwl_mld_remove_link()) to UAF and
   double-free.

Track whether link was newly allocated in this call: only kfree() on
iwl_mld_init_link() failure when newly allocated, and use kfree_rcu()
on iwl_mld_add_link_to_fw() failure to match iwl_mld_remove_link().

Found by LLM-assisted static analysis.
Tested in QEMU with KASAN by invoking iwl_mld_add_link() directly
during hw restart; not tested on real hardware.

Fixes: d1e879ec600f ("wifi: iwlwifi: add iwlmld sub-driver")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/net/wireless/intel/iwlwifi/mld/link.c | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/link.c b/drivers/net/wireless/intel/iwlwifi/mld/link.c
index c7d50ba..6979df7 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/link.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/link.c
@@ -514,6 +514,7 @@ int iwl_mld_add_link(struct iwl_mld *mld,
 	struct iwl_mld_vif *mld_vif = iwl_mld_vif_from_mac80211(bss_conf->vif);
 	struct iwl_mld_link *link = iwl_mld_link_from_mac80211(bss_conf);
 	bool is_deflink = bss_conf == &bss_conf->vif->bss_conf;
+	bool allocated = false;
 	int ret;
 
 	if (!link) {
@@ -523,14 +524,18 @@ int iwl_mld_add_link(struct iwl_mld *mld,
 			link = kzalloc_obj(*link);
 			if (!link)
 				return -ENOMEM;
+			allocated = true;
 		}
 	} else {
 		WARN_ON(!mld->fw_status.in_hw_restart);
 	}
 
 	ret = iwl_mld_init_link(mld, bss_conf, link);
-	if (ret)
-		goto free;
+	if (ret) {
+		if (allocated)
+			kfree(link);
+		return ret;
+	}
 
 	rcu_assign_pointer(mld_vif->link[bss_conf->link_id], link);
 
@@ -538,15 +543,12 @@ int iwl_mld_add_link(struct iwl_mld *mld,
 	if (ret) {
 		RCU_INIT_POINTER(mld->fw_id_to_bss_conf[link->fw_id], NULL);
 		RCU_INIT_POINTER(mld_vif->link[bss_conf->link_id], NULL);
-		goto free;
+		if (!is_deflink)
+			kfree_rcu(link, rcu_head);
+		return ret;
 	}
 
-	return ret;
-
-free:
-	if (!is_deflink)
-		kfree(link);
-	return ret;
+	return 0;
 }
 
 /* Remove link from fw, unmap the bss_conf, and destroy the link structure */
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

