Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072279;
	b=oplZsSHjwQ9xctTBb5mOKmhjO+4gYpvf5fWD21EGqhaIUYM2fiuoyOI2cJvQRPv/obsn
	 UCqBtiZH67TUHCoFp22tDt9MFMxSJstBHNbFB++5uGXmwXv+GFQmI3Z5PNtZxFPBgqx3v
	 4xFrZ5v/EJ86+N7EibQNV3r9OB1Cq4CwlkRWrTE/d0JG/bRirEWvmF6Trd57PzLqOTRTc
	 tJ9tnNsMQYI3nceNvW33k8vsZaREengAZxk798sLxzDn9pVN04XuKea+H5I88URJRF3xi
	 thNLBSXqdLP23DDz5gyOxTYEDAKzW/UjsyDYkjmbpQhkNLMBmwTqXQ62TfygUicLoQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1abNSk7U0dc2IIY9uL653rAdcoCOzWy3ta84DvWoJDE=;
	b=2rjGgkDghntW7eik+Vs2DVSd6+aYCDGGrslkG0lt1rPKT2EbG++sFPxae7zauCk2tPyJ
	 95TsACtn2BGi7zkgvhLl0FoDzqdr+LV7ZBglrBfrEmyfo0d92TiKRE3aD3Bh4jFqywrAW
	 ACsg6B5imA/BNmRPoa0j3pPKHt3YY+tUS8XqlhFeytUFXqgfrqWV2xzU+5oqOwSvz26Tz
	 fxsGug7mKBksmoZsx1hv0J6rVOlPeHwduz7WeBAz/eldu5VIQLmy7HAKnsx96m/G4unwa
	 bxhYwkHTauQNtUCvU0wUUry0zHL5ZnasamubLW8CKMQ2VAlKDiU5MZnau2V6iExT0jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJk3i+7k;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D113606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 20:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D113606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJk3i+7k
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3866a784546so15471586eec.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796072278; x=1796677078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1abNSk7U0dc2IIY9uL653rAdcoCOzWy3ta84DvWoJDE=;
        b=jJk3i+7kqEbQJc/w3FFkjdRuRBsErFNC5rWFXW+TqC0AZ6Om1XecyCQe+7Mh+hxid1
         5bYZ2HtFm+Huo9OTEJursloLAYFEeHhvsp7VhhGjt7zvvbg6PadcVYflO75HuyEa0886
         U8Ge4WjCzX7JyDt/ATYeBUBRkkEJRkL0H6TkVdbspgqnvFFTjl1yVCGTL/JL0j5YpmMY
         6g9DYTyn1omfoXCOjC5QG1EeH+kaZD8yqrA5Kh312VVD03RRd7fgeoZ2/0Wv/cbnm5g+
         6a5EXFWyexYRzyhz8ZOG/rg20fcyQH/FkZhW0ELs/neN2Wg2nnzxBWFB9V7qObHftnLp
         bC3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796072278; x=1796677078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1abNSk7U0dc2IIY9uL653rAdcoCOzWy3ta84DvWoJDE=;
        b=NnIEMqxwIp4kOisOK6E0o2mkIrt4vJD3RvwEL43GR7IMWr99QlET25ESp3knQU8i3C
         e6604nR9E637EiKCdCwavC5HopQl9zDE8JcZp/dBoFIdX2T8VIcdSazLmlrOjbBLJYzd
         uWkrwRjJXsspIw7G9bdX/u3yyFziighwDrL8E38OpF2W2jtcHwkx6DJm8j4tdAxmE3nh
         lb7j58zkxy/Gi5/kxC+lUTWqFvaSZE/q4R2NG0G0dfxwRx5sLemS52o7o7wlPApM97dZ
         aqU4H+Gz5K/6MMjq4J0QygPaLtt6ryLpnP2HzjqT7lzHllJnzBREkc/BqTxFq75ZOrcG
         HBJQ==
X-Forwarded-Encrypted: i=1; AL+hErGuoQrAd3eh/Gr1GTkRxuHRdAzKrxKNmJ8Y7t0Zb430bnaCBZa7D0KJjUK/HhwIvTqBeuKrsJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RTWQH9b6pQeMwUtQkUayHMKjxkiHsTkkxLjSf/RvQVdY4R0eW
	4UgSZHoujJ7exi7Ys3QS4B5wK65x6amW4uXzzsAvPXCFtE6K1suA/X6x
X-Gm-Gg: AZFdTZdNRnM9uiFgGU+AuzL/gT5Og8V2jDGGdAUHHywrrpgKLmw6Ua530mQk+lu4xFG
	eDNVBQRnDZyheXFgx1vjLwC45gJxO03eCENka+4WAUfk97F0meF76OBRICZZPrbfs4a4cfUKsbS
	LW9Vkw+lXDZQmU3OpsktyBp7v/D0qJL1WL5W29bJxduFjcu0XNCZBjN/opfAsP2Ju6ehSrsw7HQ
	/2ZKmb+SN1RR1YqH9Ds0Z91QQgor3Tn0rCJ6tac7NhC3Z1rYxbh+xOb7HHt8KDrKdLjHAARWhTw
	T/cJysBWTPcH778foIW191eVemEAoSbeRNGMs9BsdN5CkThF68Q+P/Q5fEM4cLYxS06O6uqkKt0
	+ofmlTjtrkkjSKl5gJkyqXQbx9Dn2AZJgdsyzgos0PtlvNcL71JMyblFLFiTy9ifhAA6Xm8949h
	rlp7B0ay3zFAHrBFQws0PEzR1M0jpulGcG+Yq6FHHGdCBxR1FTef9pVW1ZtW0o2sNEo67faeTli
	kUrMcBuxu9fJk8K8wsrSwAYnLqL2zQLeus5ZC30BDKX0wj19Auq+da3m58DZjaVSYoad5JGR0Si
	3wui5cI3lTmAt/Cxa+1OGlbIaXCD1YWjWVhRgWh0Ds/bjFDw
X-Received: by 2002:a05:7301:78d:b0:385:bc4e:dbbf with SMTP id 5a478bee46e88-385bc4ee6c2mr31737270eec.37.1796072278158;
        Mon, 30 Nov 2026 12:57:58 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128491893eec.11.2026.11.30.12.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 12:57:57 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: pkshih@realtek.com,
	rtl8821cerfe2@gmail.com
Cc: security@kernel.org,
	kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] wifi: rtlwifi: fix P2P NoA bounds check using truncated length
Date: Tue,  1 Dec 2026 02:27:50 +0530
Message-ID: <20261130205750.64080-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <d2a222a066a1419a89d1c8b2c119066a@realtek.com>
References: <d2a222a066a1419a89d1c8b2c119066a@realtek.com>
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

Both rtl_p2p_noa_ie() and rtl_p2p_action_ie() parse P2P sub-elements
whose length field is 16 bits (little-endian at bytes 1-2 of each
sub-element header). The code reads the full 16-bit value into noa_len:

    noa_len = le16_to_cpu(*((__le16 *)&ie[1]));

but the bounds check only uses the low byte:

    if (ie + 3 + ie[1] > end)

When the high byte (ie[2]) is non-zero, the bounds check passes with a
smaller value than the actual length, allowing the inner NOA descriptor
loop to read up to 26 bytes past the validated region. Use noa_len in the
bounds check to match the actual length used for parsing.

Additionally, the while loop condition 'ie + 1 < end' only guarantees
ie[0] and ie[1] are readable, but the le16_to_cpu read accesses both
ie[1] and ie[2]. Change the condition to 'ie + 2 < end' to ensure the
full 3-byte sub-element header (attribute ID + 16-bit length) is
accessible before reading.

Cc: stable@vger.kernel.org
Fixes: 8c55dedb795b ("rtlwifi: Fix potential overflow on P2P code")
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
Changes in v2:
  - Use 'ie + 2 < end' instead of 'ie + 3 <= end' for the while loop
    condition to match the existing coding style (Ping-Ke Shih)

 drivers/net/wireless/realtek/rtlwifi/ps.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/ps.c b/drivers/net/wireless/realtek/rtlwifi/ps.c
index 6241e4fed4f64..807d88fc5c6bc 100644
--- a/drivers/net/wireless/realtek/rtlwifi/ps.c
+++ b/drivers/net/wireless/realtek/rtlwifi/ps.c
@@ -720,9 +720,9 @@ static void rtl_p2p_noa_ie(struct ieee80211_hw *hw, void *data,
 		return;
 	find_p2p_ie = true;
 	/*to find noa ie*/
-	while (ie + 1 < end) {
+	while (ie + 2 < end) {
 		noa_len = le16_to_cpu(*((__le16 *)&ie[1]));
-		if (ie + 3 + ie[1] > end)
+		if (ie + 3 + noa_len > end)
 			return;

 		if (ie[0] == 12) {
@@ -815,9 +815,9 @@ static void rtl_p2p_action_ie(struct ieee80211_hw *hw, void *data,

 	rtl_dbg(rtlpriv, COMP_FW, DBG_LOUD, "action frame find P2P IE.\n");
 	/*to find noa ie*/
-	while (ie + 1 < end) {
+	while (ie + 2 < end) {
 		noa_len = le16_to_cpu(*(__le16 *)&ie[1]);
-		if (ie + 3 + ie[1] > end)
+		if (ie + 3 + noa_len > end)
 			return;

 		if (ie[0] == 12) {
--
2.43.0
