Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076325;
	b=3ndE4rbkp8PGy1g8NaHdzwf6n++TNACaYfVxqtR7suzvCZ33pBZz5lNP+X8NRZpjTwd7
	 xi7xX+UcUZ4IqoMbGZ+LkwYoE2zBG2UC2PhIfGKlt+K+QTUPa7k0EM5robbJn+bFh/QZf
	 wruqjseKSpvzIL2zyqmqV5IfiZiBN/OQhWc/xb9SfIrijIXaZqO/i9L3KPkcq2gIpiN5b
	 uGdJ/hpwiCamW3toFioHP7I1UwoNACikU7fjPKgEsft7lVPh2yA6q/eD6Gb07mXEeQ3nC
	 baZWqclr2r4kETZzxv1A4ainJBLs5eyymM4h4d/bfrMKSzvy3sOhl/EAcMXfnuxUOxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/k22/fZGMaZbI2t6zdJra1Ejy9UaVXCZU1K32fuojEA=;
	b=Nlz1ZkHEbGwQcHrRA9z7hsGA4bEEsYBnAU+hO0ef5mls13Av7snnV1eQHbxW87GMiOza
	 4Mvq48lWw/TA2IdlLYxg9o4Ouy2y9xCPnZ86t9Q9E8nFBmfD2MS6/3VnNWLildknr6WHt
	 kQW2R8But3TXxJvPIId33FNRPcWpSi4sj0oFniZ50epFm0GfcBi8bmeldmWdaGeeuvpxV
	 DAxlisUYDIgMUeOh0ifcgK3wFmSCaVpeE6vzYzQL/St5JGoYJQYlBcLvAwz4f7C1lOf9O
	 uqJkCr3BgHZsuM1y71zuHXF+njq3DdygGQZerxTRpR0fqZGkySOh89uIpvlgCB9lzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmSFXCIF;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996DA606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 996DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmSFXCIF
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so22447225e9.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076323; x=1798681123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/k22/fZGMaZbI2t6zdJra1Ejy9UaVXCZU1K32fuojEA=;
        b=cmSFXCIFJVHNbui53n+NCBf6yApMZdPtYhziZE+WxuRIoghc7N3BKgG2J7vvUatEEh
         jj941ryjYPp+HnZmcH9JLLKrJOgclpvsEZresFVQPxK4A+r33EzVSDNpsBGewEYAj4FZ
         QkrzjmQCxiFo5snCupUOPnGZvXc+YDNwGc7oDrHuPz2jT0nqayasGjlG+gPOblt53kBQ
         vQwayM8lwHFWHtn9CH6sFuumGe1v5/YpLy89+q9CBSs/vnoP2O/7q8FCzoJp4OMvnO58
         Gdx+lOb/ZR9c9JrYba9fhlShjIx2lHMw+UviSYnsiTjvtQAMYNQFF0aq4qTOhGKJEPdx
         lGHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076323; x=1798681123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/k22/fZGMaZbI2t6zdJra1Ejy9UaVXCZU1K32fuojEA=;
        b=fV+GCwO/tIYHvULcHKliy580VI6ZF0qlldPhEBNC4mIfz9thougdLnw/h6waSHnGja
         sAqTC2iGsnaAQbHgcnBnoE9tZjsyHaxQ1ioWdRv1iS71JCRukmnRWzb0a3fXgyU5JCFI
         z6E3Q7xUc3TNoa5uAQtXPvfXRMmsr7YvNi7/dt89aNXWT9F2a+YpTC32WK2XYa2seLkP
         r2b9JoCQAn7C4Xjv6Kog2YWs9daBr1KemtprqcHb9lyRiZNtci7p3XHqhswjp+xKuJmv
         yt489iZkur9bWI2ijvAC66sBWf40tUXu1vV0O4f3XJ8t7m7E/pNedP17I3O3FKaCFfVb
         zSkw==
X-Forwarded-Encrypted: i=1; AL+hErEmj3I3aIo/vYHUP+Dn7Er0sBGkp0lIY19LgUpQ8I8DB57Kdj02PhwbaWCNtXxdfmAbBUjwyXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/PBYgpH3oovVsEfIHuYHX7PP9/nZzNB94PmaXsu1JxaPals6X
	noDf/DA0zqGfqweVu20g93BXIxcAR7F+J9hnm1ZM2G+YnHZ3AyxApZiRElyu
X-Gm-Gg: AZFdTZdEMW5+jV22JuOc8K3ld7vFFtxib6RmFxsfR93e+sZMexdZWlfQPxvhQlbQI+c
	lmWsG36+lKCWHPw02SLnevGVnnoQ/5Hf8/Q1TUw3zFDfbYHd8ttqvus/b+Tuihd2E0Ty6ZCz7cQ
	LImrZX732pzU/jiDu+AHZaBUpTGofMymi2kNn/3KpWqS0fHJ66cD1pWoXTr9g7rwTVVCUbj/n5O
	27+M9o6dAY3SHhN9dJOTGnNN2NJUMGgGNpaYNgCUZ8npyc1UWjnQoNV/K9X0qiEWpWcDXVdar/S
	mH1m6q1y9X15AfxNNyUEVuXyrJq1+hNxpRNiyi9VFPfhYkX2lhl2DSSnr+AeCWIei0ul9ax+e9J
	h3Gmxmlv88FFt6T4YXjzyHO0ETdLuzSd4ju2pSgtnIZFJ72HP4zfkIVrdLEeXm6+3hBAMFeFeeI
	T4IqP3jBh2ptkQYA0LAQF5MUdU205OXBYtc4ffy6qsnVtk5WQUY1RCBq9NKTFkX/ShVAcgrHGfd
	vCPxZKB8y4R/K5gZ/oJHvc7O/p94H1N3shVLf7PVHKFLMI1hc85PdsCVeS2pG8vddeBu63LE7oM
	TdgCMHoFxWut5PVwF53owAPiLzJ91CWXbzrU
X-Received: by 2002:a05:600c:3b1b:b0:4bd:d4b0:d9bd with SMTP id 5b1f17b1804b1-4bdd4b0d9fcmr104576995e9.22.1798076323029;
        Wed, 23 Dec 2026 17:38:43 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm150025245e9.3.2026.12.23.17.38.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:38:42 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Chaoming_Li <chaoming_li@realsil.com.cn>,
	"John W . Linville" <linville@tuxdriver.com>,
	Larry Finger <Larry.Finger@lwfinger.net>,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 wireless] wifi: rtlwifi: tighten IE parsing loop bounds in rtl_find_ie and rtl_find_221_ie
Date: Thu, 24 Dec 2026 01:38:34 +0000
Message-ID: <20261224013834.2535682-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260904084940.3885379-1-tristmd@gmail.com>
References: <20260904084940.3885379-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

rtl_find_ie() and rtl_find_221_ie() iterate over information elements
in beacon frames using a loop condition of while (pos < end).  When
only one byte remains (pos == end - 1), the loop body accesses pos[1]
which reads one byte beyond the validated buffer boundary.

In rtl_find_221_ie(), when the last byte happens to be 0xDD (221), the
code passes out-of-bounds data to rtl_chk_vendor_ouisub() before the
bounds check can prevent the access.

Tighten the loop condition to while (pos + 2 <= end) to ensure that at
least the IE id and length bytes are within bounds before any access.
Additionally, in rtl_find_221_ie(), move the full IE bounds check before
the vendor-specific processing and require length >= 3 for the OUI used
by rtl_chk_vendor_ouisub().

Fixes: acd48572c396 ("rtlwifi: Change base routines for addition of rtl8192se and rtl8192de")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
  - Add comment explaining >= 3 check (OUI length) per Ping-Ke Shih
 drivers/net/wireless/realtek/rtlwifi/base.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/base.c b/drivers/net/wireless/realtek/rtlwifi/base.c
index b6dcdd03535ac..7374523c35127 100644
--- a/drivers/net/wireless/realtek/rtlwifi/base.c
+++ b/drivers/net/wireless/realtek/rtlwifi/base.c
@@ -2373,7 +2373,7 @@ u8 *rtl_find_ie(u8 *data, unsigned int len, u8 ie)
 
 	pos = (u8 *)mgmt->u.beacon.variable;
 	end = data + len;
-	while (pos < end) {
+	while (pos + 2 <= end) {
 		if (pos + 2 + pos[1] > end)
 			return NULL;
 
@@ -2597,17 +2597,18 @@ static bool rtl_find_221_ie(struct ieee80211_hw *hw, u8 *data,
 
 	pos = (u8 *)mgmt->u.beacon.variable;
 	end = data + len;
-	while (pos < end) {
-		if (pos[0] == 221) {
+	while (pos + 2 <= end) {
+		if (pos + 2 + pos[1] > end)
+			return false;
+
+		/* length >= 3 for the OUI used by rtl_chk_vendor_ouisub() */
+		if (pos[0] == 221 && pos[1] >= 3) {
 			vendor_ie.length = pos[1];
 			vendor_ie.octet = &pos[2];
 			if (rtl_chk_vendor_ouisub(hw, vendor_ie))
 				return true;
 		}
 
-		if (pos + 2 + pos[1] > end)
-			return false;
-
 		pos += 2 + pos[1];
 	}
 	return false;
-- 
2.47.3

