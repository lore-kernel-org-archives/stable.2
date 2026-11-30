Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073862;
	b=adxharR63pS9ryVqR/nf+rFrDf3dSWQzDD1J5DMx9f6OKOUNo2qVuE0d3C0DQ0/0zh8a
	 p21l81pfABvfTx3mylYmKLGldED9jWTFThFHKcvrHoLjsHBartg3xW36Gz/IKxPUSd4v4
	 k5h3THwqE/husiAp4h0pzRn3LcFPih7i766+F4aNQTn/hdhfpbJmotoE0xkM4I+G0RDOC
	 AzINwMv+TgyzJeFf4zWXqez4QEzVL6h9q4FOWn+l31dctr1rfJdGArvwV+Z4tBDm+lb+I
	 shdYXAYm2jGqHI1t7G5vIxv6nHPZCsC+xYnJ5+H6iMqbXTRx4it01h0l/U6k4G3klBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cm2gAS+DcJWj8LY6wvOhwNYtbOYymCMk/CWKHYw+1Ok=;
	b=0ldrklDejrsspttseC7g4Ytukfoc2GTlGPO8z8HX7r7vDA1fnpIauIio80SL8IWYB0DU
	 mTp7UL8JoyQwuj4thguwDlt9omEkH4jp+NU/AlnK7Veze+c1/g2tcAgdB0XNo++GG68+Z
	 I2/CZIw9v5DdTdKgfKDDrUXcWVrbcmLYtvOUEfTeC+A76ga8ANd6eQrWWKMl63ws6GxYT
	 /zgc68TDV7mhfb/X7U5Zz7ZvukaZpR4FA9bI//kExpr68vC4T0y/A2WnLTGzcYWIyzOje
	 eA/dCDuQcQS7LYVEBQneG7A/dPjTVEQqLdOHR+LDMnURvL66Yiq5v147JpiGE6IsQKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvAVHiJ8;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ABE606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 21:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0ABE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvAVHiJ8
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so16441190eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073861; x=1796678661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cm2gAS+DcJWj8LY6wvOhwNYtbOYymCMk/CWKHYw+1Ok=;
        b=gvAVHiJ83YGflPXX6h75XW+1ziOBrGSFCpY3qI+576EHR3JjoFhiOTNx+TpXJkFytB
         CGprZmfwYg+ZISwUeiwvJI+Hxaldd2IMHn2ywJ2ZfOwySELqQCn2kBmyIjKf+m9sT1/w
         1OabIR6mcJjnYtcb5dZW6mZRFW4BTuUYxHuSxM3XTHl0m0yhsbv/0Bwbk71dAwnROono
         3yv2ucdAERtjBdtrAi5/+vlN1/lfD80dUtNXZXgMhZNMG3HZFLesIAo/m3BEYesGwkkk
         GUrtIXAhhya1DD5fIe2MY4RnHwHMzN5j8J0WknuJOyITQJy0cpcdBbmuFY7p53xOy/rv
         MlbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073861; x=1796678661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cm2gAS+DcJWj8LY6wvOhwNYtbOYymCMk/CWKHYw+1Ok=;
        b=sBkQw28ZyrXHSBrsU9VoCAKcrEa3fYz3R4LNXJWgCstDsm0vd8amrprcBKH0yT7GMz
         e4Tl++CD0OW7oHVLC816NrBLrwX/l1Q5p+rF5i1uFtTsAwfZZtmghNClTedPPEjAZrkS
         BMJ8duStJCvy3Fl4C6rnPlAV6EOnG5AAO7ShMGy2tQ+hBqppTvGu84fsuXOrllFy7I1l
         bQu28tIyiXabL02cFXMGdtPXRZtKAWObddoStobV4tTH/W+S8Hpyza0m76N2UknR+I+u
         jhaqqAdIYP43Qu/pyL5KhfDKhACJze11cCt8lLcIWlaRUGaweXeGcwyMWKBO68keGIGo
         AOyA==
X-Forwarded-Encrypted: i=1; AL+hErGcsxxPurxJFhU6uY1oxRrjU48Lol94F06tRanHIp5EHidUwv2gjr57NLP0EJKOjuXxUU+LdDE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/S4kXLc+LtDbexJUlH4RFNemrE5DYWINbjXmpgu5CoQzu+PBGI
	k8oogPmtJ2kb/bc7M3h9b8QpJHPXYU+UpVDfteQBdEI4V0N4kYV1rIWd
X-Gm-Gg: AZFdTZeSxcCXtZGv8y1yOI7WjUnKMnJuVPBVZlZ5r4qGtzQkpCMorOlclS77dKCsJ7R
	cy5ieTuPeM57RNhvWSAsLOgxRq8QE1IvjjS9/rZf3X3Z0IBopAR22OcducMDUnWcAlOFHnqwuYv
	PyOrMd/tEHgH5ADHghx6qu3ci25U0oXoAVhal8sixFvyaczzS5Ytk24RL/Q1nU0mWx/+bpSbkPC
	yZeOA4jvox5qe1nO/T8dida+Nfxj2QJIrspbYnL/k7GFF/yfIF8M3JqwPNay74bC4hh9D/XE1bA
	AyaU4swF8jhJuYlMgwiPoaFbcFhRWI0ccBAdtle+nj7dowMWpS5SykuyUBP9An1+AwnYuVUl9AI
	Mw8wePKF/jn2rYOIbZqI+uS5HXiZSOPf4ubEjaFgjxVtt+8N8VQtkRC/kzBjqHCX7ptH956Nfzo
	F9UkOWHg4DTbU8Mf3qduRqL/UwFtxG3Gy1iVs6VyNtdk8D/ErJEBGsZvijSJ1wxrMRISQadxk9Z
	keK8pVznEl3sw+hyysY6SA4y6/pTKE5Un0TX70RdDtrwo2Un3hjO2OCcx30pVJ85mMDFpWNh7Q9
	zFBKcrzJ4ZR1JwGrkyEqv5vL761eLktwpvuJ8D7VKca1iQ4q6w==
X-Received: by 2002:a05:693c:60d4:b0:369:fe81:a575 with SMTP id 5a478bee46e88-3857111f203mr41775859eec.35.1796073860710;
        Mon, 30 Nov 2026 13:24:20 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm102261205eec.23.2026.11.30.13.24.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:24:20 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: toke@toke.dk
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ath9k: validate skb length in USB HIF rx reassembly
Date: Tue,  1 Dec 2026 02:54:14 +0530
Message-ID: <20261130212414.85571-1-ertanuj96@gmail.com>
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
Content-Transfer-Encoding: 8bit

In ath9k_hif_usb_rx_stream(), when resuming a partial packet from a
prior USB transfer, rx_remain_len bytes are copied from the current skb
without checking that skb->len >= rx_remain_len. A short USB transfer
following a large packet header causes memcpy to read past the skb data
into adjacent slab memory.

Add a bounds check before the reassembly memcpy to ensure the current
skb has enough data. If not, discard the partial packet and return.

Fixes: fb9987d0f748 ("ath9k_htc: Support for AR9271 chipset.")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 drivers/net/wireless/ath/ath9k/hif_usb.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
index 7d2f292..79396ac 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.c
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
@@ -570,6 +570,14 @@ static void ath9k_hif_usb_rx_stream(struct hif_device_usb *hif_dev,
 
 			index = rx_remain_len;
 			rx_remain_len -= hif_dev->rx_pad_len;
+
+			if (skb->len < rx_remain_len) {
+				dev_kfree_skb_any(hif_dev->remain_skb);
+				hif_dev->remain_skb = NULL;
+				hif_dev->rx_remain_len = 0;
+				spin_unlock(&hif_dev->rx_lock);
+				return;
+			}
 			ptr += rx_pkt_len;
 
 			memcpy(ptr, skb->data, rx_remain_len);
-- 
2.43.0

