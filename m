Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748966;
	b=M40bKXmNRd7ITxFZNlfWHhMtDtDTqUuGdaWmefPek7+zIfThbIWUoslakP5n3sJTEgoW
	 ikfG/cDIS/nt4PJgNW3Bs9UUJrYajv+u0BupdAWFPs/aaD3nywkxKdomn61RX0GFyYZlw
	 iZEdMInBYKF/A1zTsxGFCPHarAacuDwCT7zGtWu2t9h0o0NMhwqSqF2m0aNEQklab0UFV
	 6eNH0WXXPzj1oaUtsqvgSvQ8kCXYcyM8Yf6NYYwX6Ikl+rffLjGCe8c92J+nTY25tP9Lf
	 G9Vp9B5MXsJ+FGLpMg2g0GVWdNvJVUnKt4vdML+4xDuP7pfLryOexr1dwHPX6JYEJyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gFuRLJG5Vv06UwkaZVeai5SEiybBXB/U2F77WRImdCg=;
	b=qKH8cGOZLhpjcmo5/ry/6bWHYLnB/v457nucUu5EQShdLlQ8o/9ueXU49CJZJCCXBkYq
	 M7peuHLaW002eRu/5PjiEy1tPaAzQ8BfVWghCsqeiqG9LKPXeMCn6F76cYdOmNuQ0Arvl
	 i7DAY/Vcdopup6oS0lYBITaSbUhuTTXNKWqmBrupp6oFGwFVJ+p0T2+mKzJByrCYlz498
	 ImPh/E1UnIhnbbca3gOafpCxDgVQfNF511w//v/oHlkau2DcZlj17QTwKDSUu1KFpkD7F
	 oR8u+8+Kxbfgbd8psXGmIdLqqcECDCVxrGgMLqkQfAZ6nWK3CXczF9bq4JrqWaUE57w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv9uyrdN;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9517A606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9517A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv9uyrdN
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so17159355eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748966; x=1799353766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gFuRLJG5Vv06UwkaZVeai5SEiybBXB/U2F77WRImdCg=;
        b=Fv9uyrdNtodtAQgr3l8pGXINIhEUqfdHZ2R8uKEjJpvDYRVvHuQGJvob99qhY5naD9
         waBKRQOoX8SmayIe0AKPwgE9+Y1IGeUmZeMQQ5Q078Ke+QvCHiX/3Q1tpTojW4lo729t
         EuQXyIe4AJ3JUUjlWUHhuefL28DQpWh7BWERZCRs3lbJDfPGiNF8QHfpysriU96LfBZX
         iDEfF0nW9Be9yzo34Cc+8mVSuFLEFicq9XkdibNSDGL5tX0PV9jVOdLk+EdFqX9bfIM+
         2p1ljEdyvYEiE8HNLQurzqKh4fqJvgE55W05j5ywBEiW9BGLkmaFYymo8FbGbDqkovws
         GH9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748966; x=1799353766;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gFuRLJG5Vv06UwkaZVeai5SEiybBXB/U2F77WRImdCg=;
        b=du1hKIKs5TmufQfTPtvyO9QddTJmFjuFYOTlFY93LaaB5kPh8WjLwSWOD5zeLJVIwg
         s7qMsT3vyVQPe6ZVzQQ168g4DEKothQvO7rDR/Ki9uf9K2eBgvp4byRrLyRRpAGJf0F9
         U1jngeszQzDHAgL3+3lRcRJf2g3juCMum7nxzoh5fjYsOUXXZk3PE2YAjoq0phLVu/xW
         OigL7Rxygx+J9eZAhVQY/jEId6z2vgkYlgi0FXmQg4VifMNamoll7bsDxlcLiQpct4/2
         cn5Nj9WuZUl8VyWNSZvKcK4J+cLMTbbkAcG48Jc4iQKFstysn2E8Ymi5cPPBwE9anxcN
         V7TA==
X-Forwarded-Encrypted: i=1; AL+hErGv5hCGB63AaI6HKbVj3UjsM1lpwe4zlgR4NthQX6Oc5cZEIZHyN1qqTs8S4IUqwTZIS514HB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFILqh4+x2oLvlpPecaUm7guVPeLCJO/RGWq4SGMRtV3Ffdixlj
	CofjQHS/wObEa3jt0jXTvUySs0UdxU6bgD8IiVXu1YfKqgbJqrkI4YqB
X-Gm-Gg: AZFdTZcgc7h+drc6kINCDYit/Ku406CW1FLeecGpajwqEPa/RalDTZtQzqh57RC1Dyj
	5XFs4KHCFJBrXpkezl2NffRtiC6rAD/R/86tS16AgyuLu2IAOEU5mv2+dRTiIUdqWoSnbxQJskX
	nkebJ7P0w+PRp9ToSfHPVqGcquLgSHR1I/iVR8HuGlQAk/gHz/ayBZSzpRve005/Fw2lmhB/BzW
	7K63kFQNDDISkTBT1hrkOoBxIpCp3GTe6vVewa5G1iamQjHZGxzrelCQryz9uP6BxoEcCfLEO51
	tPjMoLNCgoqWbcf1jlZxmTqnp0cYvBCw7VAkhkVAJnivcJkkUvTBtYVKIT2Zq5ShWIlrsp3S0bA
	St+OZPb5MbgoiQSUHZOaW6dOuzdnoG9CxYaLqhoK3FbhITp0kvQca3k0qeLHyZHDXSfX3HwgVZM
	x0SoA/iKH1KlutPp257Am6LicJGEbix5kzx6QKqtD0KfQcttP6O8Bo1hfPnd154uxJ5mala5Lnm
	c1xmBvZkfsPxUpsy/Lx+O06FbZKVkCLe6giz1XCqHtV59Jwibx/7DFG4VEq8jPhjPnX5B7/hX09
	4RBHOqqBmlgs1rqucRJVhbWsPJ3rv5vsFl4=
X-Received: by 2002:a05:7300:1345:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38d7240d5e3mr12187158eec.1.1798748965666;
        Thu, 31 Dec 2026 12:29:25 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm88782324eec.12.2026.12.31.12.29.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:25 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: rtw89: fix txq_work teardown race in rtw89_core_stop()
Date: Fri,  1 Jan 2027 04:29:21 +0800
Message-ID: <20261231202921.3225915-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

rtw89_core_stop() cancels txq_reinvoke_work but does not cancel
txq_work.  A running txq_work can rearm txq_reinvoke_work after the
cancellation, and rtw89_core_deinit() then destroys txq_wq while the
delayed work timer is still pending, leading to a use-after-free.

Disable txq_reinvoke_work before cancelling it, cancel txq_work while
the delayed work is disabled, and re-enable txq_reinvoke_work at the end
of the stop path.

Fixes: e3ec7017f6a2 ("rtw89: add Realtek 802.11ax driver")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index a2e6716..af66860 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -6848,7 +6848,8 @@ void rtw89_core_stop(struct rtw89_dev *rtwdev)
 	wiphy_work_cancel(wiphy, &btc->arp_notify_work);
 	wiphy_work_cancel(wiphy, &btc->dhcp_notify_work);
 	wiphy_work_cancel(wiphy, &btc->icmp_notify_work);
-	cancel_delayed_work_sync(&rtwdev->txq_reinvoke_work);
+	disable_delayed_work_sync(&rtwdev->txq_reinvoke_work);
+	cancel_work_sync(&rtwdev->txq_work);
 	wiphy_delayed_work_cancel(wiphy, &rtwdev->tx_wait_work);
 	wiphy_delayed_work_cancel(wiphy, &rtwdev->track_work);
 	wiphy_delayed_work_cancel(wiphy, &rtwdev->track_ps_work);
@@ -6868,6 +6869,7 @@ void rtw89_core_stop(struct rtw89_dev *rtwdev)
 	rtw89_hci_deinit(rtwdev);
 	rtw89_mac_pwr_off(rtwdev);
 	rtw89_hci_reset(rtwdev);
+	enable_delayed_work(&rtwdev->txq_reinvoke_work);
 }
 
 u8 rtw89_acquire_mac_id(struct rtw89_dev *rtwdev)
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

