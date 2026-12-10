Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869261;
	b=lmwgJWn/lWNPHsNZ7HdUtdZyxYpMPzNx2iz9hKhR/+e0Yxnxhup7KPGCB47H4ZjBDO+1
	 eHv7roB7/nXbNj3IqmIObclB2gOqO4hTezcXsaA/TwpPAHaSqsCKprF6lq4mo/NrMvh5t
	 lNgn2iMoVZsH323Z702/feozuScJ1DuI8kTYUxC1tfcEeAOwOwW1CdmtnQ/x2Ac9+94uW
	 H51jd2JK9RkEVXiOt8C7SDZ5Z0Hzg1xyD4P9peCkHVNPpo8Pk3YACM4IiIOnXJKq9iOao
	 3HVJkVH3n5lQSNuJ/9k6LjnzP37i8BxYg6wYEJK1ZVSDTqlGNyOZURIZrYcoG8PtgUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869261;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V9hvKPxIqRL54z4ljz/27gqGMbcH6BuxcMyLxBZI3Ts=;
	b=Mrmz0A6ldKD+BN1DaFeW3kNvN6B1rVmICtTerbMamPkOM7UULpiQAssvW9dbpJCO4Vqb
	 iKQonpjBfXoSvnsIEeUdxmBtYPqhjBMtYqk9qxurqRRm7kjL/lPpWXs8BTKaMbiFUm8ii
	 gFQGGtKmobgj/ZbDxmZHAJeucfYIHtNb3pTMpuwYxoxY2WcsPvhq6MAb7iMEY67XOlm7Q
	 WimqJugMMSBilKbLqsYNvh4SuZNMDxtdh/N86kjBF2qQUHUsn+w39J2buethCmLeyBlTa
	 UrSE2CLEGDAfnwmYgznkKCkQPT53XY7+zwO9s1Qnzl+sWYBK4uNvGC/a7fwDtCwmytw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=EW27UbyF;
	arc=none smtp.remote-ip=203.205.221.173
Received: from out203-205-221-173.mail.qq.com (out203-205-221-173.mail.qq.com [203.205.221.173])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01259606A329;
	Thu, 10 Dec 2026 02:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01259606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=EW27UbyF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796869251;
	bh=V9hvKPxIqRL54z4ljz/27gqGMbcH6BuxcMyLxBZI3Ts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EW27UbyF5vdjnkUFdye+yZ6CDGXVYYVxAlullStk575tS2V4RZVMqyvh+sfrUqk2k
	 lO35NKt+VzO4T3+1Jqpvkm4tiodynCxMTVQNbFPiyG2rYRDo55j4hSXFZ303d+vDsI
	 /NZS7vWQIYTGsCpwNkFpH47ZvX9zZQCW3lvwsq7o=
Received: from zhaodongdong ([116.128.244.169])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 52F12413; Thu, 10 Dec 2026 10:20:47 +0800
X-QQ-mid: xmsmtpt1796869249tcxszn4y6
Message-ID: <tencent_053789A253EE5519462E41ED4F7720C58408@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3Ju5REQO/YqXr446r/kXQa8D2t+m9bvSz0CgqVcm6XcB1C9imj0R1
	 NjFQOEJZd5kdYxZMpzNPjO1jp/r0oN6pkK+Y1tupwIK/6l/tFV3o2upqq5ARl9BJEYPnEo3UNYEh
	 UJU/+lyse+7u5ZlMnzrPx0bgMAbeJxVWWRpKnMte5M1Dy3RMzO3GVw/oH6JFs9QBplhfwyvwZzBi
	 DmrbZFb76RGVj5+qV702/jM8mZ9S+Agg8xEKx8Kfbboah16Mi09FkTQcbddLjG0RzXDBLFj3VIcd
	 dDNbbD37QVdO19cl9UHpxHJ8OcJM6uxTre+sAuxefNi/033bJmiUSqhFnQe3qHkRPfOsfxj0tisc
	 Y0WhYQVdMOMWNO6cxzlUDZaA346MxJTTN9tmnJMb1yfJO38BW5yYkyQeeMvyxi0gM42uRGaPNS5k
	 Byb9OY11GCZPHNHbZF88o27R4QlfvUFZGkmIVJmwuuuePdOn1Baiq4wUbL+gtD41z+EE9FUZ6bzT
	 RaAk7mSugFC0AmIe6AR8zbQpcR5fQYioFYi5Z2znJoR8xQrLmSHx/iKRr1svep4orFLSRqGqj9VV
	 BghIxoxNJTlAyXpX1qA67MThNdEcsZcNp/sC/3G3s7oOzgZHifzNGNy8zKMks1iYpLS0/AdBx8zB
	 6hOGYRsltJ2k+Re6Le0Ppz9LUJFzd5RZ6cetGO/dvzA8DHy9aX5yEYK4h61xgnj/X7dPG1wduwzh
	 Qc/itkdI3jvjXzbo1ElAVDCrwJ8D3KoQFVbntT+7CQ/HjcDNSEe/XkeUfiU+s+8SblFs0wFTkfS4
	 nQldG1ozVf7fxyPT1iNs0xKLa6DKvFBZGinsk8z4yHbRhjaG3xhOcBf/LokVKeUGffJOeAdOaR6y
	 2bGlhUPu3sZwqsgIsnnBthCgcezXAZfCk7RJ/jzGx2NPIA/+tJ490RArrv2ylGD8Cgl6i65Il6Mu
	 a6H7AN/yIHtzScXfI3m4EkUp+SGLSls352ZmZfLtDMN4XmH7ALHHhwvv5NFxrxQ0qyIa0Fiw7mPP
	 1FwsmN9/0gF9/i0hoM
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Zhao Dongdong <winter91@foxmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	linux-wireless@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Ilan Peer <ilan.peer@intel.com>,
	Sara Sharon <sara.sharon@intel.com>,
	stable@vger.kernel.org,
	Zhao Dongdong <zhaodongdong@kylinos.cn>
Subject: [PATCH 2/2] wifi: iwlwifi: mld: use ieee80211_tx_dequeue_ni() in tx_from_txq
Date: Thu, 10 Dec 2026 10:20:41 +0800
X-OQ-MSGID: <20261210022041.84107-3-winter91@foxmail.com>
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

iwl_mld_tx_from_txq() calls ieee80211_tx_dequeue() in the context of its
caller, but mac80211 requires softirqs to be disabled for that call and
documents ieee80211_tx_dequeue_ni() as the process-context variant.

Like the mvm op, the mld wake_tx_queue callback can be reached from
process context: netpoll (netconsole) bypasses the qdisc layer and calls
ndo_start_xmit() in the context of the printk caller, so netconsole over
an iwlmld device triggers the same WARN_ON_ONCE(softirq_count() == 0) in
ieee80211_tx_dequeue().

Use ieee80211_tx_dequeue_ni(), matching the mvm fix. local_bh_disable()
nests, so callers already running in softirq context are unaffected.

Tested on an Intel BE200 (iwlmld) with netconsole over wifi on v7.4-rc5:
the WARN reproduces without this change and is gone with it, while
netconsole continues to transmit.

Fixes: d1e879ec600f ("wifi: iwlwifi: add iwlmld sub-driver")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Dongdong <zhaodongdong@kylinos.cn>
---
 drivers/net/wireless/intel/iwlwifi/mld/tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/tx.c b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
index 44aa317b8e7d..7de0c22494b5 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/tx.c
@@ -1153,7 +1153,7 @@ void iwl_mld_tx_from_txq(struct iwl_mld *mld, struct ieee80211_txq *txq)
 	rcu_read_lock();
 	do {
 		while (likely(!mld_txq->status.stop_full) &&
-		       (skb = ieee80211_tx_dequeue(mld->hw, txq)))
+		       (skb = ieee80211_tx_dequeue_ni(mld->hw, txq)))
 			iwl_mld_tx_skb(mld, skb, txq);
 	} while (atomic_dec_return(&mld_txq->tx_request));
 
-- 
2.56.0

