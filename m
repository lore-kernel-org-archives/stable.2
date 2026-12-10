Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869266;
	b=NSIrCHFjjefu0skXRP6GlvhgcIme6shaEz2CO8Juwj646vv4Bl5lQ3QhCqPInQ0j+iIU
	 reisulR+Gql7S1jSV737FtRfqB6izc8bHT9T3DVniZMlQMhfaGnzQH+L7qI8eO37vh3xx
	 oBVCz9zIQZI25RrH0+UeoIc+0ynxaCa1Gv6IeyLCQGkmglE8Rz9tiMlCsgaC/Z5x2qyG9
	 aGC/pgeKX/N7ZxXq+EJR5n+nyrk5j7WNqw4KWrTPed8uD8aTyemwyiAi3k9hc0QdkdDO2
	 d4cvzxyTEUU5n26VPU6FBSxmlylVSO18gTuTJx9aYh7eL6qXRbB2efk487koQiFuA8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869266;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BYLdL9ToZHGI4uSjOGaP3MS/pfcKlAxMWPaSglP2uAQ=;
	b=dHXyF2n3nu45ZGTb4X+dmkkNvx1Rn+eCMR4JEb6OOw4oSXp3bVFe6FWwTT6SvBLZb3D4
	 zB95pjwHXSBVtAoPvZYKMfYp5PlsvY4Tv+b851l09FmKRD+1qxGmS4ZaBkQIl0EDQparz
	 hUJFv2yJsSFCQ0Ik0UDvkxMCR4fhzFv08PH3AbW1cLPOHZxTWY3/ebixs94ETcrLG7Di1
	 lH2DFDyG3wu6Vd6Fcq+8zpt6YMaI0QsW9PbCUfUgXw7XV8NNIMY9oGdTlhOPKsK48lFnP
	 7OLyFsZH2mwqakmHSA+BxgthnHkbXgtY0GuYgOjXUrczH+WHL0zIAvFo5FXxG7XoQjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=AQ1TSKW6;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E34F606A31A;
	Thu, 10 Dec 2026 02:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E34F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=AQ1TSKW6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796869250;
	bh=BYLdL9ToZHGI4uSjOGaP3MS/pfcKlAxMWPaSglP2uAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AQ1TSKW6vLq+zpi7O/qLQjwB5oDnu7vqpSCpj2n4PE7EUydP01ngmd9CEdx7R/X8f
	 25S4tAVlHgJjyeVQT08VnFu1p8Ld+/KvfDHS/KH2ZbUHiVGSRHEbWAGKG9GBmyMEWF
	 R1WDvk8i8k9wqx8kIa4oKpqLGHhGhlouWw58peMo=
Received: from zhaodongdong ([116.128.244.169])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 52F12413; Thu, 10 Dec 2026 10:20:47 +0800
X-QQ-mid: xmsmtpt1796869248tr1subsn4
Message-ID: <tencent_EE9976C73BC9628F1B245117F7D40C181707@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+UBol9KVgBSNnfqQyQ77njrcBQTYMJuY9wiK+/hS6UK2LyqNxth
	 iJy/Yr6pyaCNPvdNnaXhZHYtWhNJ85YkAlLHOYCbM3vBsSary4p9F2pv/u5xZx8HOOrale1qIgtT
	 Ws0avcGFoYfT7c94GEi4McIZVOHBEg8Bl1atEXR4qSOww5saslwQ8Z9B9TA/5x04MkdloNTAOT/4
	 GCEsZxLJmnbzCEiQkHwmqungDM3xB+LvOd5gdVulJbBnZuOJYDWIHfWkH9KQD6rRmQv/gGmhXDa4
	 oY4B3MtekBtJ75SBZ0OsuGdcbBk8OX8Qm8eaWftCoKv/VtFtQjtYkBA0p7uc18/3kuYMt7qiuCfj
	 /Oiw8VY5XgLm4tFyUTV36p1Jgwi7yydzV2S2WLOCGs+hZDgUh3JRisFlcqnvRlH1HHzVpJi4qfte
	 mQ85fHxd6QjXLqeoqxPw/Ib56Blc9q+idyGs+Pat76QJQgKgdRXnFwQWcoMl4EtfFInH/RdBO/Kg
	 zDO5JdfHqHLj94XmaAg3iEeffOS6SGvXDs28s4WvQmGv/8vPNH2Y0QPNdUW83IFEDcvsMpa9D9Y4
	 CdXC6sIOjIvFt14sx6i3rOQPvrsGWMBod/z7K/UROPjAVycjS60bFTNHsBpangCY6po/HJrcZTck
	 1FtM113qKKXUhCE1MWHdyNfbvvPikCeiB9K95HDVUKnsKrIJRDjtBtQZJ0rpgj+Yqmt7RDJDvawI
	 k7wKq1OaoBa7hazSzdFwxj2zeCDC++dXPJDcWfeCanAhBLsrMIpKj9Hiv4uyU7h5gJ2FsWG9Z7po
	 KFJf/T1VtEoQ1QkFXXqK01LJcVoGLrbG0Irb9CU+JaDb3McXWBGa3Xd2ZTakWS9Ycax3AOajRMMF
	 4LD91fAK07DDYNkz/hH9SugiMtNr4BZLBW2HeenwboMtB4HF7Raq0bS1xwl6LFmwoYK6ZPIEdyGq
	 4aHmbv35nxda/N3+blDoLIFZ6n83rsVaES4dXIrc6QQxyzS1UeCWhBryMVvs3sNwRZVgUo2o+WPN
	 ZQABTfERH7+vvkoVQx
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Zhao Dongdong <winter91@foxmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	linux-wireless@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Ilan Peer <ilan.peer@intel.com>,
	Sara Sharon <sara.sharon@intel.com>,
	stable@vger.kernel.org,
	Zhao Dongdong <zhaodongdong@kylinos.cn>
Subject: [PATCH 1/2] wifi: iwlwifi: mvm: use ieee80211_tx_dequeue_ni() in itxq_xmit
Date: Thu, 10 Dec 2026 10:20:40 +0800
X-OQ-MSGID: <20261210022041.84107-2-winter91@foxmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210022041.84107-1-winter91@foxmail.com>
References: <20261210022041.84107-1-winter91@foxmail.com>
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

From: Zhao Dongdong <zhaodongdong@kylinos.cn>

iwl_mvm_mac_itxq_xmit() calls ieee80211_tx_dequeue() in the context of
its caller. mac80211 requires softirqs to be disabled for that call and
documents ieee80211_tx_dequeue_ni() as the process-context variant; the
requirement is enforced by WARN_ON_ONCE(softirq_count() == 0) since
commit fb0e76abe34b ("mac80211: add tx dequeue function for process
context").

The wake_tx_queue callback can run in process context: netpoll bypasses
the qdisc layer and calls ndo_start_xmit() directly in the context of the
printk caller. With netconsole bound to an iwlwifi interface, the first
kernel message therefore triggers:

  WARNING: net/mac80211/tx.c:3988 at ieee80211_tx_dequeue+0x10db/0x11d0
  [mac80211], CPU#3: pr/netcon_ext0/5040
  Call Trace:
   <TASK>
   iwl_mvm_mac_itxq_xmit+0x82/0x110 [iwlmvm]
   iwl_mvm_mac_wake_tx_queue+0x1a/0xf0 [iwlmvm]
   ieee80211_queue_skb+0x54d/0x800 [mac80211]
   __ieee80211_xmit_fast+0x234/0xb00 [mac80211]
   __ieee80211_subif_start_xmit+0x3b0/0x500 [mac80211]
   ieee80211_subif_start_xmit+0x43/0x2c0 [mac80211]
   netpoll_start_xmit+0x190/0x270
   netpoll_send_skb+0x270/0x2f0
   netpoll_send_udp+0x3a0/0x490 [netconsole]
   netconsole_write+0x6e8/0x9e0 [netconsole]
   nbcon_emit_next_record+0x295/0x2b0
   nbcon_kthread_func+0x185/0x230
   kthread+0xfd/0x130
   ret_from_fork+0x2c3/0x380
   </TASK>

Reproduced on v7.4-rc2 (nbcon kthread context) and on a v6.6 based
kernel (printk from arbitrary process context). The frames are still
sent, but the splat pollutes the very log stream netconsole collects.

Use ieee80211_tx_dequeue_ni() instead. local_bh_disable() nests, so this
is equally correct for callers already running in softirq context (the
normal qdisc transmit path). iwl_mvm_post_channel_switch() already wraps
its itxq_xmit() call in local_bh_disable()/local_bh_enable() for the same
reason; doing it at the dequeue site covers every caller. rtw89 dequeues
the same way from rtw89_core_txq_push().

Tested on an Intel Wireless 3165 (iwlmvm) with netconsole over wifi on
v7.4-rc5: the WARN reproduces without this change and is gone with it,
while netconsole continues to transmit.

Fixes: cfbc6c4c5b91 ("iwlwifi: mvm: support mac80211 TXQs model")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Dongdong <zhaodongdong@kylinos.cn>
---
 drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c b/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
index daa05339e3fb..a6d1b198a94f 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c
@@ -908,7 +908,7 @@ void iwl_mvm_mac_itxq_xmit(struct ieee80211_hw *hw, struct ieee80211_txq *txq)
 			      !test_bit(IWL_MVM_TXQ_STATE_STOP_AP_CSA,
 					&mvmtxq->state) &&
 			      !test_bit(IWL_MVM_STATUS_IN_D3, &mvm->status))) {
-			skb = ieee80211_tx_dequeue(hw, txq);
+			skb = ieee80211_tx_dequeue_ni(hw, txq);
 
 			if (!skb) {
 				if (txq->sta)
-- 
2.56.0

