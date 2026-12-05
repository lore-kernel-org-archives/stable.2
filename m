Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796515052;
	b=X/tKiWUOmlb+G0U8CVV7tLPs2ji26YbEFPQjEEyTRLgq0KXTVaOEhMIDJAlRVG/+EhhL
	 a65YyNGetVPvJrxPclDAXUJV2r7xhO9/Iw3SAwcMNxHl8KLFdS5mDpxMHJAVDBSjha6lL
	 bkGCDWPhYwGidq+VWCiBx3a74f9gewg4sha+KJwQZYE48s5a1fvRVG3AJYohbxcbDFxX1
	 i3oyQMvL+t83e7wvuXCWkTZ5OJtkANPb/BaraHiWbkj5FLa2kYEuHQ/kOvl09h++ARLf9
	 aiSShzM4zhwXmwRj9N2KyPG3JamAAHAFqoVcxEZLKpZqgq2rn+5O3h7Hw5ZKIfV/66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796515052;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nPQMcjwzm1yr464B6GlfSf2eAMnMA0pZTiqsFV+xkXg=;
	b=bcMs9d5d7Hi8uQeMz2IuTDxv9HlqSpd5fooTs6G0IlHYiUxF3MbvGQcanHQExCDWOc/J
	 se/UuvWXQrRDpwXWVMuxPbUGKsh8ITv2TUcr99kbUHgPYnCkW7LjRzFJ6NWoD15xOTLHQ
	 2n0EIWKWTdZO+NEL6ansCOqRg+GvNNzD5yRxq31KtJcjQn9IPrWWjsho3UkNZUG9/DPfg
	 OKDhR5h1Wzeg3zqyEV7JoCQLHFQ9o2EhIOA8ovIbax0JSDKZVDFeLWZVjIlKbmMSwMgXb
	 4GDw4mFJniLrEr5bYZlUqszpEzL3oh9WfYJt2RQEvFniL+uT6NGoEtdSBoJ8PJCJMGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iQ7WFqik;
	arc=none smtp.remote-ip=91.218.175.238
Received: from mta0.migadu.com (out-238.mta0.migadu.com [91.218.175.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097E9606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iQ7WFqik
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=81oNLO6BNeVqm3k/n5HStgKdNTdS4Vntcw2ow7HCUAk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796515049; v=1; x=1797119849;
 b=iQ7WFqikT4XLiE8n2bFKpOHgCG4+eK2pue5TURfRAvmvmjSSRvBP+7wUyW/1g2c+k2UZOqPm
 cOrxRDrpJuiqT+UK4ZntQ1bzqlv0Kz89JMKruOGSO6p2PKhtEvcZwhOwzs1DE6mekyNkMduLEUd
 Kdz/+EBZd4BYGIAKvkdClv2g=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3e333329df7f3c18;
	Sat, 05 Dec 2026 23:57:29 +0000
X-Mizu-Trace-ID: 3e333329df7f3c18
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Kalle Valo <kvalo@kernel.org>,
	Yan-Hsuan Chuang <yhchuang@realtek.com>,
	linux-wireless@vger.kernel.org,
	Luka Gejak <luka.gejak@linux.dev>,
	=?UTF-8?q?Pablo=20Mart=C3=ADnez=20R=C3=ADos?= <pabloriosmartinez@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtw88: fix coexistence setup for 5 GHz authentication
Date: Sun,  6 Dec 2026 00:57:16 +0100
Message-ID: <20261205235716.66066-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rtw88 selects the 2.4 GHz coexistence path before authentication even
on 5 GHz. This can prevent authentication, as seen on an RTL8822BE.

Select the coexistence notification for the current band.

Fixes: 4136214f7c46 ("rtw88: add BT co-existence support")
Reported-by: Pablo Martínez Ríos <pabloriosmartinez@gmail.com>
Closes: https://lore.kernel.org/linux-wireless/CALTviDkEWERPrtc51WFB1K3Sn7wLdt6YhB=_Ck4PwBPdLcojBQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/realtek/rtw88/mac80211.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0e4970d65958..69e8cb09b2c5 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -731,7 +731,10 @@ static void rtw_ops_mgd_prepare_tx(struct ieee80211_hw *hw,
 
 	mutex_lock(&rtwdev->mutex);
 	rtw_leave_lps_deep(rtwdev);
-	rtw_coex_connect_notify(rtwdev, COEX_ASSOCIATE_START);
+	if (rtwdev->hal.current_band_type == RTW_BAND_5G)
+		rtw_coex_connect_notify(rtwdev, COEX_ASSOCIATE_5G_START);
+	else
+		rtw_coex_connect_notify(rtwdev, COEX_ASSOCIATE_START);
 	rtw_chip_prepare_tx(rtwdev);
 	mutex_unlock(&rtwdev->mutex);
 }
-- 
2.56.1

