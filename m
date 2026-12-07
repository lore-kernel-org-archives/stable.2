Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628839;
	b=FXMEhBYPIRaoIoMvwrdSCRve87GqLe6YpPngdGLOQLBYJX8IbNV08b1jZ7e8ybH9aZv6
	 6aatAzLUSx6BDA6iWt6v452DrJ2oJUz4W4nxwJaHxJ0Wr5fvieFIIxWTWN/92BqXqdWOB
	 ebGGn0l1uVDlO98IeAjC5DcOYcSyn1oTLqUIEJdMoVXj9RTwJf+tWx/To/EWEPrHVDt7T
	 Ny2LyxE9qHjQ0u79a2/o6b4GtOoAedc0Ub5NfvuAXizzdfy1jvmy9yBEVWSuFfjg8hpk7
	 kDmYachK1+21CHar8MPLjJBC0uPo4Jj5JkM90iwGyq5aVt73PaYAmNzh7/rnyaMhHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628839;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DpXFNd18WjWg/CYUNOo0ht++Jz45vEAxRRh/DjhnIFA=;
	b=FQwY7M1oxqcNEmLwmGlo5Yj0D4n7xRmfdMxhdqyzbN6y8UFgWr5aePd415rQG2eBxey+
	 3Yw9pOgu4oRfrlqd1Jz/H9C4NGcY6b6rhr56Ha5Gqda8dYNW0ePlSLtc27dVkTdUa+U0n
	 PjUY+uUDCbpxFyvnpHpYUmLQhAUGZRIQjZhitxh5JRLACGLDwXrA8skbUgNeGIsrgscxn
	 3qeqCrJ04mjAa9mcRQD84A8hjgMeN8DemThjnkC7UcEfG9Oub/X7G/Xmthp0xI7zL5tCI
	 K6kM8YdCvRmWKKgUnjntv7ihd6xDauBf2vonvRpOYlxdiINMEIl3P9NaZ+aESpS3MzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PZXiq98q;
	arc=none smtp.remote-ip=91.218.175.13
Received: from mta0.migadu.com (out-13.mta0.migadu.com [91.218.175.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D252606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 07:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D252606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PZXiq98q
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iNqaa/tyJoTHm34LSOKH8eiLa+22gL7mfXjImj+nTt4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796628836; v=1; x=1797233636;
 b=PZXiq98qmjoIB5weujkovpi529Sij2GVYR5FGlf6vmqp+omwm0/qFgMmTUj+aScKlDbq+QHz
 DKqNCTcS3Z9MFV1HJs1jdQXaVvUxxcM8CG+FFEhniVAcqh6LdgVgKtcE4ZruP6g+g6m1x8UgEjl
 zvPAI3vKRy46m35EEWb9FQ7s=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ecf12eb88d55bc9d;
	Mon, 07 Dec 2026 07:33:56 +0000
X-Mizu-Trace-ID: ecf12eb88d55bc9d
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Kalle Valo <kvalo@kernel.org>,
	Yan-Hsuan Chuang <yhchuang@realtek.com>,
	linux-wireless@vger.kernel.org,
	Luka Gejak <luka.gejak@linux.dev>,
	=?UTF-8?q?Pablo=20Mart=C3=ADnez=20R=C3=ADos?= <pabloriosmartinez@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next v2] wifi: rtw88: fix coexistence setup for 5 GHz authentication
Date: Mon,  7 Dec 2026 08:33:51 +0100
Message-ID: <20261207073351.774514-1-luka.gejak@linux.dev>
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

Select the start notification for the current band. On completion,
COEX_ASSOCIATE_FINISH clears the connection flags and runs coexistence
with COEX_RSN_2GCONFINISH. That reason uses the current band, so the
finish path already selects 5 GHz coexistence on 5 GHz.

Fixes: 4136214f7c46 ("rtw88: add BT co-existence support")
Reported-by: Pablo Martínez Ríos <pabloriosmartinez@gmail.com>
Closes: https://lore.kernel.org/linux-wireless/CALTviDkEWERPrtc51WFB1K3Sn7wLdt6YhB=_Ck4PwBPdLcojBQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/realtek/rtw88/mac80211.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index e2fe5e303bae..0349fc5bc5cd 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -771,7 +771,10 @@ static void rtw_ops_mgd_prepare_tx(struct ieee80211_hw *hw,
 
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

