Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879555;
	b=Wtxjlrin8DRF0eAmNowHigQojyYxkvI1mTVYB0sNh16LHCtDQ77um+P+HzUFiHQasYWs
	 v7+K9PCPr0DPcTG+5Ev1sbDDllWTSojZI5nNw0wszuLM7cjIqpaPVl4GjKHtGcnvh7vi3
	 To5Rh/0GNXm0wIgQiUoSP3bJ+xT2QZMbYNCrkcqgDmmUXJlpbzpHlSYaQedXETbglPEPu
	 jC5MIjA4tHZ/aZC2fv70WcEtB9mMd8e5+8YlvvFMSBOzUtSbTckiTkpHrHdFoZNdEHWVj
	 ETYMDDpRz0sdULVhkRhMxgk1GgCgeW+LEQEXBmqzZC+d2rbV96zt1avBUyEq21V0DOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879555;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ThywWxBC6/7QsETAbNeOT66XKcB+AoaT82ovJCxT94E=;
	b=vOBoAt0/qQ4jv6troaNyI9pD6NwH2VDCKRCP0e6w09vgh3eRxNGbvf88lpa9afzj+EwM
	 aEUGt3Mz32x/1SLeJ6fXQQaj7eNzcwAG/cxf7QTQZQQGsz+NRQDCQQnSzAPTYkGo2gaQf
	 r3iy5yNHOEnUQJqSBm8BfcDPKRIbsjbd5+4xo2W6IIR8YiodSMLl6ZnFdz9eUlkXrbfUC
	 aI/s6dEDOVknoA5PgJ6VUcp1pQXpePdMjjEA3jEuFSuJZpQVgCP32D6selWYBnVUAoyeP
	 5eDKvs9r5j/xyV9B/wSouyvbZuj6vEtEq6HyarAEtli9eJiaIqgLU7QufZ3esoFhU9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="V/3qmYz2";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9949B606A31F;
	Sat,  2 Jan 2027 08:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9949B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=V/3qmYz2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Th
	ywWxBC6/7QsETAbNeOT66XKcB+AoaT82ovJCxT94E=; b=V/3qmYz22kuvu/fvXo
	V7VUig7AFys1zv1bDseeXqcV+MVVl0krKTqAbZms5IMgMDoyNaKl94BbIrTHqokw
	NIIk16iCTnX0qOd8VfFjmr83GeVISABFEcjrD7e0RxwYbi3we6CviC8YHH7IUQZo
	o/WRQlY2MUxQja037RwaV0Vlo=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wC3vxgyuThrMaULSA--.32423S2;
	Sat, 02 Jan 2027 16:45:39 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: miriam.rachel.korenblit@intel.com,
	gregory.greenman@intel.com
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: iwlwifi: mvm: free ptk_pn with kfree_rcu() on key error
Date: Sat,  2 Jan 2027 16:45:37 +0800
Message-ID: <20270102084537.3262854-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wC3vxgyuThrMaULSA--.32423S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw4fJF1UtFyrtr4rKw4DJwb_yoW8AFykpF
	ZIka47tr1UGa1Ig348GF4fCa4DJayfKan3CFZF9wnxC3WYgas5Zr4akrW3GryY9rZ8J3ya
	vFyqqFZxGFyDJFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U9a9fUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hNjs2s4uTNn2gAA3J

In __iwl_mvm_mac_set_key(), the SET_KEY path publishes ptk_pn into
mvmsta->ptk_pn[keyidx] via rcu_assign_pointer() before sending the
key command to firmware via iwl_mvm_sec_key_add() or
iwl_mvm_set_sta_key().

If installing the key in firmware fails, mvmsta->ptk_pn[keyidx] is
cleared with RCU_INIT_POINTER(..., NULL) and ptk_pn is freed
immediately with kfree(). Concurrent RX processing in
iwl_mvm_rx_mpdu_mq() -> iwl_mvm_check_pn() dereferences
mvmsta->ptk_pn[keyidx] under rcu_read_lock() for incoming frames
carrying keyidx without holding mvm->mutex, which can cause a
use-after-free.

Use kfree_rcu(ptk_pn, rcu_head) on the SET_KEY error path to match
the DISABLE_KEY path.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: d066a530af8e ("wifi: iwlwifi: mvm: fix ptk_pn memory leak")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
index daa05339e3fb..a8d34f275d63 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
@@ -4385,7 +4385,7 @@ static int __iwl_mvm_mac_set_key(struct ieee80211_hw *hw,
 			key->hw_key_idx = STA_KEY_IDX_INVALID;
 			if (ptk_pn) {
 				RCU_INIT_POINTER(mvmsta->ptk_pn[keyidx], NULL);
-				kfree(ptk_pn);
+				kfree_rcu(ptk_pn, rcu_head);
 			}
 			/*
 			 * can't add key for RX, but we don't need it

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

