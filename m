Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549747;
	b=FDQJ3StmE7wCGlzJaqKItapTsknQrR3qPNF3wZtzjx90yHq2d2b7JcTAKIGft62vVZq+
	 N5vtD8YBcMVpA5CPESR2zYDFBzwl/e4b2zsnE59pv2BHgo6vT957DUZBM2QF2+eYpO1/d
	 nyXDg7sRJIdr0e2yAypWNN0Dq6Qomwi1k9GKNqUalHYGP+0xbNjGZ1hwprjeix+7cxeal
	 6EZ05hETV1rktz0XTPnojbLPWHHTT/RwRRSv5t0/OJD+r/6iAW34AmMeMsYRNApp8Pp7v
	 0kVflcNjuD06C/uVoV8+PJ0Cu6Y7fRgmIQ6wpG1u4WVSP2nyLbI0epBonv4ulyGvmpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549747;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gex9TE7ZcpTGnlF7NYR876DCwhNU7VG80EGS9ZcmYgc=;
	b=QuogmB5qigbn4nEtAgFGx+ofB0qA5Uj/WvKr+4zqyhbPvWcPgya74IUqMhLSC2ECUjso
	 esA0VK6+Ww6usi3g1Ue+shPMN6/o+A8qOTrrDkhnzOy0ThgOx1N8EDAwxnMWhkH1Eqpkf
	 9dX9lfBlyolZP3PSn91m6SxCIAsNdwShm/qRAjzJ8oj8aEDfWpCIl1tThaTiDe3sDunoR
	 1n9gPnl5KFjqQgdCkmPCoPLyjdhId1alvAs6NNjDUFesQxVUb874o4M0IeAoY2156WejH
	 FB6S8hYZ0elg461Hw5MjPIB83R8BpnxRsLIMEet2GG0GupHXJ4exXnLp33+355vCgEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvhhulXZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E864606A330;
	Tue, 29 Dec 2026 13:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvhhulXZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549747;
	b=RvzK1cvkO0gisZA5+G5PXwm8ZeC2W2a6uQASGdiXgqjd9egBKw8J1aEDmJaXteJIejKc
	 1qD5rlCfLyqy9ewdZ6i3E97BFzdjwBmfsRAqhRFzB/F+KznrNoHDpTuoxkOhr7nr61LNi
	 GF9kNBgoSzhLJcjEjRogt7vOGIiu+DjEi+oS9IzvJrJMfz8Pe7P+elfddWXlwrvKKwDPK
	 5drbdHGKZQxo5hLrbwSKxQNNZXZCE5ywUL5Qphy1vPQAQcXxAAF4E9iP1Jm0jrNEIZsSU
	 GDOF0cGifYtPXQgK8IGdyWXqfJKvX/xJtiGAX5llfL/FZLXpB2udw2JIc5PJT1gm9hA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549747;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gex9TE7ZcpTGnlF7NYR876DCwhNU7VG80EGS9ZcmYgc=;
	b=gJL0AbAGtU/eU+LK0h7eMZlJ3CIVROYRxGapMX+QBMqbeODh4qMUhsuAhafHjAqPOWOI
	 ql+Imb83hmeZklritoMRhw/7HmiRUPsiTjJG/YK48a5ciXrQinDm+5eTmqryVEc9zs+P1
	 LkUPmBsn9ODtaPX1q1IhzVArmYIMl20qSeRw0Xe3ms79bhCd4wt8WnfJ6TCgEsKVz68Bd
	 1ij8FONHoiT3eVGXjihW9uTY2FlWHU5ygyIl5fLOJdrzuhb0T5n289HcFzoQ1zEkIHr5p
	 0Squ4vXMp34HTx9ibEItnPqLpE7vdyZ5yV4IVR5BmoJtiavYyxPr4INlGoOhcTtpy1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0539E1F000DA;
	Tue, 29 Dec 2026 13:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549747;
	bh=Gex9TE7ZcpTGnlF7NYR876DCwhNU7VG80EGS9ZcmYgc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NvhhulXZL8Eo9qa5v9VkXkroTEqS8NFfsNylwzdw7A0sxJZi5FQS/qbSrPb/k80hW
	 wkZ3W8b0iDt3Dx3mNuK+/lJsvFFnaj0+zcatOR6J50Q+62Oz93Tak07MtSZnPJXFVI
	 GBUei/LS83L0aWyHTzz1Ps1F2l2hXiVmpn6A9ohz9PRTmQyKyMmB8fXCYJJmRDBYUY
	 Ss5j7Q0x9iIb1DLb/zrQJzthfppmnRibxhVymlUxEchFA/PPYHsj1xFS4dRcXtgA45
	 OK4Lr4UTcrOCVQUyndx4IL0qw+ywB96BeQZBFnJA4dMdh1GK/O879ZKZ/Ok055smJG
	 /yK9TEdbk/pOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 84D60586B3;
	Tue, 29 Dec 2026 13:09:06 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Date: Tue, 29 Dec 2026 16:09:05 +0300
Subject: [PATCH rtw-next 1/5] wifi: rtw88: don't lose the hw_scan error
 while an AP is active
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-rtw88-hw-scan-fixes-v1-1-d74a1b17213c@protonmail.com>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com>
In-Reply-To: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549745; l=1541;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=VCO9Bx1ACKX0futfzznlm3Io8CLeebSpFalKg80397E=;
 b=8OejG3hyTuFLJQt2BLNfLqftkTn3D2SwzgjugEM+HfgasbVuOOrrYDz7zUmHpF55mTLpCjObR
 9hDSGSomR57C6J/TvrdRTHL6H/c2vBGYcF2G93Rg7IY62O6o3l9PMqG
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com
Content-Transfer-Encoding: 8bit

From: Eren Özen <erenozen@protonmail.com>

If the scan setup fails while an AP is active, rtw_hw_scan_offload()
returns the result of the beacon download instead of the error. mac80211
then waits for a scan that never started. All TX queues stay stopped, so
the AP can't send to its clients, and new scans get -EBUSY until the scan
is aborted.

Return the error right away, so that rtw_ops_hw_scan() aborts the scan
and wakes the queues.

Found with the help of an AI assistant. Tested on RTL8822CE by making the
scan setup fail in a modified driver: the scan never finished and the next
one got -EBUSY. With this patch the error is returned and the next scan
works.

Fixes: 96fbb84de4ff ("wifi: rtw88: handle station mode concurrent scan with AP mode")
Cc: stable@vger.kernel.org
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/net/wireless/realtek/rtw88/fw.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index f13c68e62..3e7d3faee 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -2493,10 +2493,9 @@ int rtw_hw_scan_offload(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 	if (enable) {
 		ret = rtw_hw_scan_prehandle(rtwdev, rtwvif, &chan_list);
 		if (ret)
-			goto out;
+			return ret;
 	}
 	rtw_fw_set_scan_offload(rtwdev, &cs_option, rtwvif, &chan_list);
-out:
 	if (rtwdev->ap_active) {
 		ret = rtw_download_beacon(rtwdev, NULL);
 		if (ret)

-- 
2.56.1


