Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549749;
	b=JvbxIfbgNgiGSRpJrtfvxvsGvvfc060NwJn9ju5Yah4vmqU6A0wfRUnWUzOB8zPGEZmw
	 AY43lnKHb4iK/OfeELAS0qWXCyaBiXTllblQEVAqO2UkR2fAh7MHf705/wb3lprmEXOIC
	 pwgm4grskuG7Xg1crcEhqHWrq/puFELoz5vok71uGB+Uaj17HEGoJwwTgUbMncIRCyUmC
	 S3gEHePI0uYwFzE0Rcko12OICQ9ehq8YYbN+2mZAvnZWAypmgJMvByI2THoiVZ7qfVhzw
	 ZvQfKy8oKIjGBXqJfMW2vtmzQB/UZ5Zpfy1Vh6begMcKK+NZvVlRwEAHmDSdt+IOL5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549749;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HdH9+IRlDv2RsY+nrgAkcz3XGZdqAlrw5zatY2E45EQ=;
	b=31bMfcgEz0D7NZ36lr9L+jOL237ofc1o5POcauhu/wVUBRpm+ABelJPJvJDD6ofhE2ZZ
	 Q95TeEhZP6+byvSTn5M09HnoIIZ7ziDxIHDKl+7UUOD+0fGs0N9ZwItw11oBE2ZPLa9/P
	 P05Gq3BxUATalAnsgEaz8V/d8iddQa07MFXsfu96BbCmvR6EiB12yUJdRGoUJddVsWlAp
	 N2Xp7YSfwCNyPuefyMP7xhxJqBZbNseRmukVC3TCnxnrdt7TfHAvteYLfx3MRyZKsJYgC
	 eJe+GDsodjtkVA0bttYYxGNLKhQgZ4fzXdIlPeqrtOUwjLt/kQch1hVWb0i7EaLN9Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0WL4ogu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C0C606A68B;
	Tue, 29 Dec 2026 13:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0WL4ogu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549748;
	b=ZRoRYCmGpX59AsOj7YrKWxb1Lf24Gu6OhvHfB0f/myVcFPaI1cacIGTrzdFty/+Pv2/e
	 5Ywaj4AlAxr0+rDj3UC2seL9mxQWKgQLU/eJQwVVCmKNuxyF7kbm/kNE6mmu9ZeiQNFi4
	 aDRuEUCNTog7TLqKbusApPRR8nKjTJOTIX+rP2i9AMSR4hBouhpHr2Z5ZjTV6Ef2o4dzl
	 EgNtsx2kBoxIv91qgjUmRNUfZCvZyvx0bp+dR0UG9lh2ADf3qqIj/XrihMlJrhJmqaX1X
	 JuwB+bQSR4i/4IjAbYf6eNVStHinasu0n6GX+4mn3xnyJkIOlUWYqvFnJfOrwWRfRLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549748;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HdH9+IRlDv2RsY+nrgAkcz3XGZdqAlrw5zatY2E45EQ=;
	b=3KhKtAlT3UcP0gKwZJHpklGcEJMIDNJVB2BQQO4RctmjqIfyH57NHZjY0eEe5MJCWiMf
	 /GZ6pjS6gUEO3ec37i/Gh3ymrb64I+clIpNFHrOcndY4bKCsIIrONk7vlY0gvSX2izTfs
	 wOSBgJxh1LWhlDlmM5axD3lZSsyGDtMptIZKZeEpjeZ0H90ZuBYGUR2mSh+6fXMkcJOkP
	 ajECHfYEIqZQYVSDU3G9P9Qiheamg3kk9vXRlG/KHuoOQXKs0vfrotmaeJcXEPe7AXAz3
	 w4K0l4oVfuDM7qSGgYR3uLDz6+dX9uh86QHfINpKIqSo11KVAcwnVNlMMsdfW0La9rw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6EB491F000DD;
	Tue, 29 Dec 2026 13:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549748;
	bh=HdH9+IRlDv2RsY+nrgAkcz3XGZdqAlrw5zatY2E45EQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a0WL4oguujEvnliBwtRY38cdD8SbLBI6dzy803wGYYQrjjo4FnRNEay1oPPKQNOip
	 koMRexf6K8oUcriH8vjux9bVJNegaRMhHSC+tIZzmhoNKn2yz/dl6oU1OTNwPqISYX
	 qybJ98w11byyl/VF8D9vz5442jQ/lRRyVaC+fq/LzZQ9K7qker8EsetlvS9EPGcjMA
	 +c9zXflHZiL/dXosG/wYiQN/EnyMdRzw9sO1ZMh0/PteHyA/aPoG66uSY9lqMItuGA
	 TZm5Y0GghIhYaWgk0p6YHjiBgmJPvaOZ2qB6YQB21lNsuuaJxPhfvFT/O2PJeIL7H/
	 3bTk+nTkC7u+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 03E16586C2;
	Tue, 29 Dec 2026 13:09:08 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Date: Tue, 29 Dec 2026 16:09:09 +0300
Subject: [PATCH rtw-next 5/5] wifi: rtw88: keep receiving all beacons in
 monitor mode after a scan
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
Message-Id: <20261229-rtw88-hw-scan-fixes-v1-5-d74a1b17213c@protonmail.com>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com>
In-Reply-To: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549745; l=1318;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=awXJgZmeu32R0wQGL5QF9uZqcLXnF6Gv+lgEy5rUULs=;
 b=HNF46NmZzHFBAFmQcUrMjgfnaZinAXUrhaD/AQ8FqZjgNJtyGKD3IwqZfkuwDZG2Pqof+/T1J
 /leTrcmOkwyApvkaBEFY6yjGm789/0Z+J1r+6qghW0E74oC3NU06SvA
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com
Content-Transfer-Encoding: 8bit

From: Eren Özen <erenozen@protonmail.com>

The beacon filter (BIT_CBSSID_BCN) is turned off for a scan and always
turned on when the scan ends. A monitor interface needs it off, so after a
scan it no longer gets the beacons of other networks.

Don't turn the filter on while there is a monitor interface.

Found with the help of an AI assistant. Tested on RTL8822CE with tcpdump
on channel 1: 18 beacons in 3 seconds before a scan and 1 after it. With
this patch it was 19 before and 18 after.

Fixes: 10d162b2ed39 ("rtw88: 8822c: add ieee80211_ops::hw_scan")
Cc: stable@vger.kernel.org
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/net/wireless/realtek/rtw88/fw.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index d715b1ca2..e5cb42829 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -2431,7 +2431,8 @@ void rtw_hw_scan_complete(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 	if (!vif)
 		return;
 
-	rtwdev->hal.rcr |= BIT_CBSSID_BCN;
+	if (!(rtwdev->hw->conf.flags & IEEE80211_CONF_MONITOR))
+		rtwdev->hal.rcr |= BIT_CBSSID_BCN;
 	rtw_write32(rtwdev, REG_RCR, rtwdev->hal.rcr);
 
 	rtw_core_scan_complete(rtwdev, vif, true);

-- 
2.56.1


