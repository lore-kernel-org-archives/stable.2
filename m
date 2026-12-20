Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774190;
	b=bTw8qS+Pu1KLPaDz87JjjCHZZr6WfHKtV8nLWoHOdAqfullfHYbF3ZuI1Hw1uA2ldfyO
	 Dn82q7UWh2uRQFA8YfKlQmzi2mr2ISEqgSVR9G/F2+YiibhRfViQEj/RSKhpUr6+zqKgH
	 UbZWCtxY9scareAYQRs1YTq4HKq2xfA58VjZiL4yCLcsmS/NWz1AdfAR5Bp0nTW4ojIJP
	 Ep21lZXBmb75JIr+N2z2u0AOiYsZ5HIGl3xrYkbhXvwy8LROSiBN8ns9LyaAKfJzRwQU6
	 R8LhttsEWVGKFKwcH3b6knHMHFkZdkUlvrihSPrminPQtcEBMmjTWdGnG62v5Rxrvug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774190;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=04FFH0oZG0L0BJGp9u1b1IIZcrMLk7QCYtpfeUs7EzU=;
	b=Ut0QC3bl3kPtz9BMkU9mGYDTf7wvUuFhxMTYixrC057EFsVA2qWReJBrTHbav0t7ajRd
	 TCi/qTLqj+4Dmo/iUc30P67tM+lrtIMzugYA3JxfA4dfB2XTWza1gFgDg4wBn5tA28T06
	 56TBOq4ti/ugLNcXAp1iWg4d1vuYHgfLv6EgMTlxL4sJNb1v9d6SXFtt9gjE+GL9IAk4h
	 8CCteouTTSdzdFA7Rc4k/uNC4o1jI4x/bjIJgIK8IbnHMJf9GOsKZP3BQlbcX7lo82mYN
	 jWeRBfDk7qEEoQQEsRKd0rvhW1Q73DfUhhO6o45WNGz4fvQiubhyYntU2vRgzHooDrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=KWmYcefS;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6504B606A32F;
	Sun, 20 Dec 2026 13:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6504B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=KWmYcefS
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71925e3ab;
	Sun, 20 Dec 2026 21:43:04 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Brian Norris <briannorris@chromium.org>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	Frank Huang <frankh@marvell.com>,
	Amitkumar Karwar <akarwar@marvell.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Nishant Sarmukadam <nishants@marvell.com>,
	Marc Yang <yangyang@marvell.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] wifi: mwifiex: Hold ra_list_spinlock around mwifiex_ralist_add() in join
Date: Sun, 20 Dec 2026 22:43:04 +0900
Message-Id: <20261220134304.4173901-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa293b111f203a1kunm33c0d75cb4ded
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0lCVkMYHR9NSkgfTUNCSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=KWmYcefSniTwyQyXEVRk91kzkWGINU2iIFGpA4SrdiGBTZwD954DM+mGK+QtB1XklbxSbgK9JaP801kqm8YDzkmXokInP0EKSriuk37MZcbbc5VVQCj/2y1kyiqNHew1+VEFcIS2KPBcZiJAd7I3osYpY1QjWzjrJgogzplH9io=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=04FFH0oZG0L0BJGp9u1b1IIZcrMLk7QCYtpfeUs7EzU=;
	h=date:mime-version:subject:message-id:from;

All other callers of mwifiex_ralist_add() (via
mwifiex_wmm_get_queue_raptr()) and WMM TX and cleanup paths accessing
priv->wmm.tid_tbl_ptr[i].ra_list hold priv->wmm.ra_list_spinlock.
However, mwifiex_ret_802_11_associate() calls mwifiex_ralist_add()
without holding priv->wmm.ra_list_spinlock, racing with concurrent WMM
TX and cleanup paths.

Acquire priv->wmm.ra_list_spinlock with spin_lock_bh() around
mwifiex_ralist_add() in mwifiex_ret_802_11_associate().
mwifiex_ralist_add() only performs GFP_ATOMIC allocation and acquires
priv->sta_list_spinlock, matching the existing lock order used by
mwifiex_wmm_add_buf_txqueue() and mwifiex_restore_tdls_packets().

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no Marvell mwifiex hardware
was available). An LLM assisted with this patch.

Compile-tested only (x86_64 allmodconfig W=1 build of
drivers/net/wireless/marvell/mwifiex/join.o with GCC 15.2.0, zero
warnings).

Fixes: 5e6e3a92b9a4 ("wireless: mwifiex: initial commit for Marvell mwifiex driver")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/net/wireless/marvell/mwifiex/join.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/join.c b/drivers/net/wireless/marvell/mwifiex/join.c
index 259140395d353..dffa93012122e 100644
--- a/drivers/net/wireless/marvell/mwifiex/join.c
+++ b/drivers/net/wireless/marvell/mwifiex/join.c
@@ -822,8 +822,10 @@ int mwifiex_ret_802_11_associate(struct mwifiex_private *priv,
 
 	/* Add the ra_list here for infra mode as there will be only 1 ra
 	   always */
+	spin_lock_bh(&priv->wmm.ra_list_spinlock);
 	mwifiex_ralist_add(priv,
 			   priv->curr_bss_params.bss_descriptor.mac_address);
+	spin_unlock_bh(&priv->wmm.ra_list_spinlock);
 
 	if (!netif_carrier_ok(priv->netdev))
 		netif_carrier_on(priv->netdev);
-- 
2.34.1

