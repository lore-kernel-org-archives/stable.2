Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549748;
	b=bJYP4iok0EoJIlK9TmxDXxlKa++xB84qlD62VLzX5g4BBFp2UeJQY5X5IOnCJ2Ey/LxI
	 6+QGlT6dBE9CeAyX1s5qXz8+U7wB7jGq0gLV+oOaeasfkkQnAzwla77hFx2wD2SByUafe
	 o3FJxlUTIf7IZXxFBZIx/388JaJkqa6XYP4uZqz2Iq84gmOw4zSyZvNO4JJGimktgZGct
	 5BO1yrvgqE/G6eHAvS/0lb9qZelnaXfww4/CMLrl2iskUngWCS2u93Qdmp65NmAKhSz29
	 yTsTXShWZ1/yfO6vaJayvv27IXe/YedMrter6mBFkY8zHOXsDAuynS91xeNqZA5f3hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549748;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CquwsJuUhiq87voxxcdu85dmVP8vy27z//vwPyzQDoo=;
	b=Lf+XuYm1UQ8OXE2v8MfDxvR/MowBXHreNoDkiTaAYQaHShkSZB8n9MeT0RsRyq2CfU1A
	 uYRElrA9Y3mObLwGSNeX79OeYKHkyOJtg3B0uxChM1jFmXXUvh28iJ7LgBhi8Bl9iWJf/
	 IU8h3tBW0f+HiRfJvvtsPbpgCg4VWNj1T45J/O6CkuaXrhOjRvKsdgzBi59Ex+gPSOYz5
	 EV1uBZjp1Q5TNCmuTraK+55LOL19gXNNR1LyndYUhtjHTaQFLgLZstFRMRKMdHI96v/Hl
	 ub8XlzvXQnKf4zJ8Rhu+Q8B31YdSDcAuDd6qSeqtqLigHq2kckIVkKHhGK1MzaKfYrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkJdHv+7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13906606A68C;
	Tue, 29 Dec 2026 13:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkJdHv+7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549747;
	b=AQlyz4+hxjlefAYxGnsV/A7z7uzeMYBrgMvi0yqh5D05k3QJyOzSYyIqSs6f4QXPL4HL
	 qyyoZ15g5MeLlt1MTAPrCS+PHyDILKXJn5yUUIU2cdH8Tt3Z34VC5YE6KisoO6phkP5S8
	 4fDu4E9fVbFR0OM+FOckwS2ZgKeQIjtPKX4POqgP6jwDm47BvJUvnHIx4CmucufLrg0Fs
	 HT6bWto1IGjnOFVJXJWgh7ibT7Drahgi8S8YR8YH5CZQHIuDcSGF2xZzacum61Ytrivmv
	 WBxbkAOkhzAc7Rkfb/9EPyj+R3Ui8/V3GqfKJyLZOttSNji+n+vG5sTvMsAhxhOeKww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549747;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CquwsJuUhiq87voxxcdu85dmVP8vy27z//vwPyzQDoo=;
	b=yN0CrBJrZnaE4WDL4WKHDCuhAne9B7OKM9DG1YBAZVfnBhUnqagYYreBjPSK9VroC01s
	 S8LrAhqKSYL8N4mG01PJtg7FSZ3vOC6ZB6DQwVaZ7OD58nwptDMxswTz8TmhhhmsQOzba
	 OojEu4gQ847MruxnEW4ALZMIO0N+So77HgkSN1b6Gl3xyNgT+nrmdWigQL0S9vPFStKmK
	 f6QhKfD8tHFw7NPMQSzKPV4VHzOIJU2ea2d4/olCvMk28C8A2A5EKhgoGXj6dhNUr8B6I
	 mXMzMsAA3dmk1Sx6XH46JhUfqGugdZ6upf6+yREbShnVxDNIALFZOyoEPnjxuzVDNPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6AED01F000DB;
	Tue, 29 Dec 2026 13:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549747;
	bh=CquwsJuUhiq87voxxcdu85dmVP8vy27z//vwPyzQDoo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FkJdHv+7ANDEJiboDxyCPCmji/FruJexo9oGg7JI6rDjG9N5EeR/wOJGZZMjR23z8
	 HOAC+DsOp5N4js3nIkQO8ReezrlQAE1rxxOFEMeKnPZS673sjZcAvlQDgTV4LGgYdX
	 lXppRseELdOt6RvRStPFQaJJHPDEhu9tgE66OYBi2MVS4mYt7gxaCFGJ3wdKST2v6x
	 tG465pkCJz1i9PiiBrbCwh3BIRBmDI9aNtZTCRsUpLEDy5mBXcMM4fyMEHrqRC9U+T
	 6XGSUBsCFKob1IsM1pCXMn5kD4MBoeor2nyAuKWEoUlqjtmmfbwyIBTB68b1vJyMEn
	 vQAzqrFX41Ssg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5BE8586B8;
	Tue, 29 Dec 2026 13:09:06 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Date: Tue, 29 Dec 2026 16:09:06 +0300
Subject: [PATCH rtw-next 2/5] wifi: rtw88: turn the AP beacon back on after
 an aborted scan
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
Message-Id: <20261229-rtw88-hw-scan-fixes-v1-2-d74a1b17213c@protonmail.com>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com>
In-Reply-To: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549745; l=1412;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=WCjAaiCPapt3xRvY0/SlvXO29FTIhxSlwwfD13Q7Um0=;
 b=SLNwSSSZXGzVlhFf3Nak94EWPcXQK094Ts3WBaGGEED2tCjKahfMaX5tcnnVlh95PfTLDcpsq
 99j+UmfXuUkDXUcipGPobTMbhmeXspuutDoyL9rcyEPpZfk2ChH0sTQ
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com
Content-Transfer-Encoding: 8bit

From: Eren Özen <erenozen@protonmail.com>

The AP beacon is turned off and the high queue paused when a scan leaves
the operating channel. Both are undone when the firmware reports the
switch back. If the scan is aborted in between, that report is ignored and
the beacon stays off until a later scan.

Turn the beacon on when the scan completes.

Found with the help of an AI assistant. Tested on RTL8822CE with "iw scan
abort" at different times, reading the register through a debug parameter:
BIT_EN_BCN_FUNCTION was cleared after 3 of 5 aborts. With this patch it
was set after all 5.

Fixes: 96fbb84de4ff ("wifi: rtw88: handle station mode concurrent scan with AP mode")
Cc: stable@vger.kernel.org
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/net/wireless/realtek/rtw88/fw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index 3e7d3faee..d715b1ca2 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -2441,6 +2441,7 @@ void rtw_hw_scan_complete(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 		rtw_store_op_chan(rtwdev, false);
 	rtw_phy_set_tx_power_level(rtwdev, hal->current_channel);
 	ieee80211_wake_queues(rtwdev->hw);
+	rtw_core_enable_beacon(rtwdev, true);
 	ieee80211_scan_completed(rtwdev->hw, &info);
 
 	rtwvif->scan_req = NULL;

-- 
2.56.1


