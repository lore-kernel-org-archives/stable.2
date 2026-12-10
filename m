Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869259;
	b=Y2M7Lb1IdlRgwA7GzSuoVuj6hl8w47B4i6t8a+K+6PC0Ctgb7rPqlA36gnrqhSN8pAgt
	 6tiSZTEaR2GziNfYkKkhuoU6COK+YtjRj7mOSw6PMlEGzZVywRf1PdC9GpRk+CjkMZFir
	 fxmzV6MssG7EPVKfWhTSJDCzC74trGp17ZF/xcxDjXXsfSZDM0eSaRX8DU06uELvmZtQa
	 oyOLUQwakw0/aRIBZLm2OUQM8qtM4HpQSBkXYTzk1gFbWxbB/Lj6i8CZG0eHJbS9zILoS
	 8MC1s6vC+tXGiQT63WPadi99r44PmP6qYNgDLU0h5ShSK/8sQ3ddMmynipeIF5OU79g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869259;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w9eodRQVcMHQ1z/OWFRgoB59UxJsfN67USD5YVYlI8o=;
	b=EWjSvdK4vbFsqC6c3/bfNDVzdWEP1FjgZsue1HVSSyG2Tpsm7TMdP9vzQedzXCANXpYS
	 9ZVFMOLiQ4bZCEy7NlBNvw1CunQYvnkFR2ErkoAUXPqsT0ENP/Anp3YkFW1KnwVtGF4N/
	 MHww+KP7qzggAVe3RiWKQG0UI5gdekptp0HwiOorAWwmZo4PCA7HzSlGESdXfJs8wwHxb
	 b1XJxehQFSXkgOwMUGvYbvQL76XXTG+v4IDjqEw7nC/pcNlcrXYakBJ0cvmWvK+mk8gtJ
	 6S9BzWJR2fHcoSwIP/QXYZdNRLyvZmAFYxWCIx9XyfFXFmQUkjVEJBsUMRSFS6HMH9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VjnWhpeX;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12612606A31A;
	Thu, 10 Dec 2026 02:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12612606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VjnWhpeX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796869249;
	bh=w9eodRQVcMHQ1z/OWFRgoB59UxJsfN67USD5YVYlI8o=;
	h=From:To:Cc:Subject:Date;
	b=VjnWhpeXrPjtb9mTJ2mPvkCoQsjxuOVmnJZeh4iOPHF7J1FSRK1QW7W4Fbzgqd2LI
	 vKg2S59i2vaMdp1egU4C6LZAWCkUmAalKVFlsjCoEw36CzD1EE97KWKTg+a8BdReTW
	 SrXi0X9fG5Bd3nEHz94EgPD5plfTeFfuaYPWOrxI=
Received: from zhaodongdong ([116.128.244.169])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 52F12413; Thu, 10 Dec 2026 10:20:47 +0800
X-QQ-mid: xmsmtpt1796869247tawey08nd
Message-ID: <tencent_67A8B13B7406B78B42FBD59D47F1C78D9B06@qq.com>
X-QQ-XMAILINFO: NAOky/E1C/Nc6QK/qOz0ptzu4PvWjvjzA+GJppfq49tGUKDfe89t9hBdrPcOkr
	 HWjCa6s8YppPT62eZBEDZ3knSSxWSewm8sY0AH6i5MvFLVYGAY6dQwTD/kCQBxc1zGAeYU7gFkx0
	 Dp7g/4bwXINE18GHej3K1IG/JfK3IbrDeTHGjnbs2PUogZUH9/laSJebM5Cft7RFwTCucwTDwevm
	 Gh7Nyx+3DymusBNCgNgC+HBRtMWxUdI/pIdnz1gglHis6q0xvbP5+/1iirnQBMaQFOmD3dfoiTnC
	 cYCQ1YizXDCU+4V1HaBoCCTvt5sex9E/3R5re6cJ2Wt0iUzV/cnuqlKwWK+gev3Emviy+bNRys94
	 QgNvhKrWQROYCBreo9yjZqQ/pAyIkQQB0Nv3X8F00nsfHEtqQ8hj7hwqNf5KmtXDyMLQuINVW2zO
	 Cq7ieXpTIBa23T6Xqvu8ab4xwkYHtnILbrsmkzFF1JpwLktToMAfJxh1rdvdD8NZaSQquQ7nc8PR
	 Ft/MrkZynUIbQ2YQJVRrYSHJUFkYqRbbIiSwMOjRNFtohbdRSm52oTtrDsftVFduj5dSrKVl7U+R
	 Y9RPjdLA4UgB6CxpAj4K9G2u543+SZvhze+PahFvVKlNAlqjU/GRiJ6m/IDeGEMLyPXkIZXSZ3IB
	 qeLeTe8va/Dbw+QuLOuRApehZ9r+wany+vjV/48BDrGzktzNXriTGi4xKc3hmbMmWWddDvbneBFZ
	 wIrw8L2vHzN3Fu3GRsIb7ssxzspjgzOoMzhbfFitv6zzBY/f1PW5ZxqgaYSBzAf/tFZWIc89g9Sy
	 52Wcov+Jduizeykyc9Zi0UZRE2qImzi9vLLIXt5Sssc6TpnVNOzgSXoq9NVhgFKfVlAZaQMPzQfT
	 OgP/wCM7MOW0dqhluM9eTBokhIVDUOAd/5P1jKHaw5gH0KQ8y7XJCBWb+OUpuaPP+f5RQaOGedU7
	 ZG0xYMQSvFj7iCBw4X0GoUM+evgCwWsVjEboLi14AdawdvSFMBkz5ATG6PvQCwze2EmzZiuABd3h
	 oiq3QNHA==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Zhao Dongdong <winter91@foxmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	linux-wireless@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Ilan Peer <ilan.peer@intel.com>,
	Sara Sharon <sara.sharon@intel.com>,
	stable@vger.kernel.org,
	Zhao Dongdong <zhaodongdong@kylinos.cn>
Subject: [PATCH 0/2] wifi: iwlwifi: fix process-context TX dequeue (netconsole WARN)
Date: Thu, 10 Dec 2026 10:20:39 +0800
X-OQ-MSGID: <20261210022041.84107-1-winter91@foxmail.com>
X-Mailer: git-send-email 2.56.0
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

Binding netconsole to an iwlwifi interface makes the first kernel message
trigger a mac80211 warning:

  WARNING: net/mac80211/tx.c:3988 at ieee80211_tx_dequeue+0x10db/0x11d0
  [mac80211], CPU#3: pr/netcon_ext0/5040

netpoll bypasses the qdisc layer and calls ndo_start_xmit() in the
context of the printk caller (a process / the nbcon kthread), so the
mac80211 wake_tx_queue callback runs in process context. Both iwlwifi
opmodes then call ieee80211_tx_dequeue() synchronously in that context,
violating the mac80211 contract that softirqs must be disabled for that
call (enforced by WARN_ON_ONCE(softirq_count() == 0)). The frames are
still sent, but the splat pollutes the very log stream netconsole is
collecting.

This series switches both dequeue sites to ieee80211_tx_dequeue_ni(),
the documented process-context variant. local_bh_disable() nests, so
callers already in softirq context (the normal qdisc transmit path) are
unaffected. rtw89 already dequeues this way from rtw89_core_txq_push().

  - mvm: iwl_mvm_mac_itxq_xmit()  (reproduced on hardware)
  - mld: iwl_mld_tx_from_txq()    (same pattern, fixed for consistency)

Testing:
  - Both fixes verified on real hardware with mainline v7.4-rc5 (this
    tree) as a QEMU guest, the wifi card passed through via VFIO, and
    netconsole bound to the associated wifi link. A/B with the same guest
    (unpatched vs patched opmode module):
      * mvm: Intel Wireless 3165 (fw iwlwifi-7265D-29). Unpatched triggers
        the WARN (stack iwl_mvm_mac_itxq_xmit -> ieee80211_tx_dequeue via
        netpoll/nbcon kthread); patched produces no WARN.
      * mld: Intel BE200 (fw iwlwifi-gl-c0-fm-c0-c109). Unpatched triggers
        the WARN (stack iwl_mld_tx_from_txq -> ieee80211_tx_dequeue);
        patched produces no WARN.
    In all cases netconsole still transmits after the fix.
  - Build-tested with gcc 10.5, no new warnings; checkpatch clean.

Tooling: the issue was discovered by a human; the root-cause analysis,
reproduction, fix and changelogs were prepared with AI assistance.

Zhao Dongdong (2):
  wifi: iwlwifi: mvm: use ieee80211_tx_dequeue_ni() in itxq_xmit
  wifi: iwlwifi: mld: use ieee80211_tx_dequeue_ni() in tx_from_txq

 drivers/net/wireless/intel/iwlwifi/mld/tx.c       | 2 +-
 drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

-- 
2.56.0

