Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549749;
	b=o/R82ecB64YMHaQypawjjV1pK/UM6ue9Zf9XLWfRqSwrxMxIHWj00QMk024mJuCPLci6
	 GMIc5WOsGwS5MHQnk65Ayz4TzQJ8IGUxAnZnkYG7pkF4NU6yzNcVi//1hcrumQ5pcpqkt
	 +miXZ+10JlSRMzqoSddWT9SHlJzsZh5RGLp0yA+H7JEOA04FgbKyxUXcTgwUpDOM3NGDm
	 qIEm84FjONmFqKQBDwrcabRISfTiJzancI6ypZ+r2UACa3cZiMGnPDTQumwNjpECKNggJ
	 wj5uDqZf1DqKQTUUhSpMh6l3lSXoRD9LZkw3IjNRimVK2IMQNaR0bzZsnq9ORN8C1tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549749;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UTx+i3ZDnaQQAxHqcw0LGhuVRBKLC1fkPGSkd6ubM64=;
	b=J0tDii7ZmZSelIB/QK0pVoPjApwOKkTEkK4WcGovtXegwr537MSv2YtK/puC+7H0rJZn
	 A62VLf0awKsFmSjrDfjh35wvISX7etKa06ekhUWJlxIfas9OP0VfI/k8WwkHrDOz/RXOo
	 NIYzFU97DDf3yTisv5kANZSEbaGeZ+HG3I5dxwX23RqghUQZui0MKdy3+WJxDSxuDBcym
	 SFX9pXMhD001pBs2wfCnGyf55MFl/eRXdgPCPNEI2TM8fGhclJLVgTzIgXzXkh5MctBdG
	 pXS2zziI9ZeHr84Zx2SpTjFuobQBn5cRNEpuYVD6YhYe7BTjYjI1ZxGDD9C1QROomoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Reg/Mpbz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B7F606A683;
	Tue, 29 Dec 2026 13:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Reg/Mpbz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549748;
	b=HSfCr2ZDMsnh/2AQac7J7QEqOqkwOh6gQpZh3WTbS0pdPxFYdkOdHiefh1s4bVSq2FGQ
	 f0u6dVNfw06PNsqDpxxuTaft9i8QeiGnSZGul/tfc5BMYtrc+eJXpwT1Ms6swID9+OOvw
	 7rLtmNGluxMug2UiQzpACjDPu8XETtKg+lM+OKkHVpAwlvnqetj1D3UuBamSYYJwRQ2F7
	 n0+Iuqjo8aQ3zO3VHb4M0LrD/FkhZ8K2HgeDKa30cHZBcTU2RSq4JBHPcPRANDtXBiPpq
	 5XlG5l8BGFF8uhq2RtWtAAOIT02oJ4ockj3CbVXc92xTeO6Ssex0HBvZAu0/1Klrhaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549748;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UTx+i3ZDnaQQAxHqcw0LGhuVRBKLC1fkPGSkd6ubM64=;
	b=pSL/da1sBSD1hANzHesYKwA3UT2b+Q/Po8ZN9cmN1CfPL/6fVUfYzMRfghYMCx084MCF
	 WJ/5Ntx8BY+U0xUxIYfXW4upBuK8jm6Dujc2s4k1t7OwUHTASm4a9XEGcuUNA0vhUNHpK
	 tg2ajZoewGk7yesfPOzYl7f1p4oRCbgprOWNDsPMgGZPxoRFDJMJwdfqOQ1xke0i7ms1v
	 NSqpvYNuzpuhzvSQ2fxxlGgHdx2/WTd8YahMMVHTunMVz42mCBsWOZDZ/26iXCgQzzth9
	 8F7FAXICziCRYe+J5g5SFzfhsMHbKxX0LFiQfRoyrGFgRp8sLHlqpEi8TWOhJkBTNGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 277C71F000DA;
	Tue, 29 Dec 2026 13:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549748;
	bh=UTx+i3ZDnaQQAxHqcw0LGhuVRBKLC1fkPGSkd6ubM64=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Reg/Mpbz8eK+SOihlP6sLFSdGuFl+2s0CauSaSwfaM/7+Acy5Km8RAKo9ph+31Kbc
	 ttHieD/L/XP1ohSrdmBww+72G+wxSTeYCV7UxPvm1LW4f0FX1vhYf1HhZ+sMSH83wl
	 kBI1jJzv9jiiLwaSB6blWjlPgS0hxyLCQ/QnPFjPUbvESP6tVxdjL0AiI8olbWYm9o
	 NChgTsdXer0xfUlst/TmIfXhHAiAUPdniBLwjDt6G6s1+zY6qkxTnInEVUo+j16gDD
	 1bEY3jTqY4zDgzE7Vjjs3PGe9hQWk/4vpHuw/tVyUJRsRtvT6QqWLTyl1KV/Jlmw54
	 VGPexOPxd1CJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEFAD586C0;
	Tue, 29 Dec 2026 13:09:07 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Date: Tue, 29 Dec 2026 16:09:08 +0300
Subject: [PATCH rtw-next 4/5] wifi: rtw88: stop a running scan before
 starting an AP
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
Message-Id: <20261229-rtw88-hw-scan-fixes-v1-4-d74a1b17213c@protonmail.com>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com>
In-Reply-To: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549745; l=1745;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=7TmIiGOIsIHV/VN5o54iu9n3mCIchadge6kidZsPcA8=;
 b=etmuy668XAntEMoWNmkqVgpQpd4cBjGTRiHhDtVjGJftXB7WIsOrKEp4SgZ+MM8ue14CZtQXR
 zn1ksVjRcs9CTvuo80cjp43wKVgAT2fteRmrTbg60uAnK40Sh/jvTAa
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com
Content-Transfer-Encoding: 8bit

From: Eren Özen <erenozen@protonmail.com>

If an AP is started during a firmware scan and the station isn't
connected, the scan goes on and leaves the radio on the last scanned
channel. The driver and mac80211 think that the AP is on its own channel,
but its beacons go out on the wrong one.

If the station is connected, the firmware goes back by itself, but
rtw_ops_start_ap() can save the channel being scanned as the operating
channel. This is only from reading the code, not tested.

Abort the scan and set the channel again before starting the AP.

Found with the help of an AI assistant. Tested on RTL8822CE by starting an
AP on channel 1 after "iw scan trigger", while not connected. Read
through a debug parameter, the RF chip was still on channel 140 in 4 of 4
tries. With this patch it was on channel 1 in 4 of 4.

Fixes: 96fbb84de4ff ("wifi: rtw88: handle station mode concurrent scan with AP mode")
Cc: stable@vger.kernel.org
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/net/wireless/realtek/rtw88/mac80211.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0349fc5bc..9fb37525f 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -514,6 +514,10 @@ static int rtw_ops_start_ap(struct ieee80211_hw *hw,
 	const struct rtw_chip_info *chip = rtwdev->chip;
 
 	mutex_lock(&rtwdev->mutex);
+	if (test_bit(RTW_FLAG_SCANNING, rtwdev->flags)) {
+		rtw_hw_scan_abort(rtwdev);
+		rtw_set_channel(rtwdev);
+	}
 	rtw_write32_set(rtwdev, REG_TCR, BIT_TCR_UPDATE_HGQMD);
 	rtw_write16(rtwdev, REG_ATIMWND, ATIMWND_AP);
 	rtwdev->ap_active = true;

-- 
2.56.1


