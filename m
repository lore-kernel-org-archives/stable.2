Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672958;
	b=D8ZQ0t4PSEv3i4RBzt0zndkKMFcLgBWVqMwhldS+wAtmeU7fom1QuZXa4+DtvoL7YVoi
	 y2zYO1EZfj0HatQSNPIF614r98zDRgtE8uXOahb1tivdVBOE2GHNuj/YgIla+0ps1KKbV
	 vWsvAvts7CcQF4r1hWW0E1xoo6i/R9+3QUNcfN0xQvh/4R6TIr1IJHJaaGGFYxBTkZboW
	 sB2Id/IzooYVtdha9CClC7EYHI8WSMKiREWidQw5EqTWneiLQah8BG//g8TeJA3ZTGNTG
	 s27XCR8UopsQjDI3ODyLJ9iqF0oKU/mUOvaEQ1ywNl+oHXS5EZmd4rNRfRdZdYs06GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=73ZsxSf5Gm5Eg9mxgdlplWT4RvdMp3ZytZE2lZVT7Cs=;
	b=4SoQ5L51/+/2n/2VcIel+2e/APO/cLW6+rj5BNt2phLpyGuj7q9sNtXGHvtQfBEWTzkZ
	 uIPoA6D5+SmLXLMgP0DgNCitTxl6a3gFyC1PYsMIEVXrYsrds0Y5LBRrLTgb1AEHHYbvd
	 USVkutHRZjILVj2hpitqFCr2fHNi9uoo0uhJys2XYzx0jbEUVG8uhpluUBHpFEDSh2p8S
	 Fp2wH5OWgMM17SWnkyg4/vNFnJfYSIbF5rji1q7DOGKdAM/+x+gBfveHHZ46mFoc8tasM
	 a7153sR3pgc5tp2aaHT5h7geZ6tbFOLGPzYrEL/vHq++43Dz7DIcBerb7EFLgdzsrIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ty5oQb1n;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1C0606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ty5oQb1n
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so3077501eec.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 11:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672957; x=1797277757; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=73ZsxSf5Gm5Eg9mxgdlplWT4RvdMp3ZytZE2lZVT7Cs=;
        b=ty5oQb1nSoduqNXMwVvKgksy5FhNt9kiE4PiR/5rJYYXrV60soEppaIlzzJh4kTwvB
         yBbDF2Uelb/VOQ6zF9rvipdaDBYrHSgdmSJizfnxhdfMgzEGUqFLOGBSJChppQXgvP3G
         CEgkHeIMhz699xbkA52Y/p96xmjFsuH2CKHA23bV4AlM/6zTJGfDau6LpDTV8WkingEB
         ZlIMb1NwtqjyCRgdu3iy7OpRrp4fpnQt7cV0r7X6U/RnbPJspn/lqPOMsbMEBaRKuIrd
         GY/JKcSDpVyhKbCiAeXNZC8v4EKbLm27pKe2KqFdhjonPeKPtCjWQOuwXLzLEcOXrvhi
         E54Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672957; x=1797277757;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73ZsxSf5Gm5Eg9mxgdlplWT4RvdMp3ZytZE2lZVT7Cs=;
        b=s/X0uihZTQZ78IUrXT071bcRylDMKMJwhjrVRId0Nx9d5LUN2XHDJ4fw9Htj6Rzlxs
         m3dt2aOnVnP9FZ3MwAu2+xdrJqolOQ7EdI6g4GhiI8UeTm7f5yk+iPgxXl6pZEeVZBCr
         WXYQyV6d4UDqPZhXf51j+JNvz+nFcYiEHJSK6Ox5MvB7g/EW+vNBVxAU4+YIOgXqQMP8
         YCJzA2BCzhiUrCLHY9cKbHrnV16DRARGtbPSHLAiHCbi7A3NWv/GDZUTuma4gpM+pNr5
         eWgw/4Lii5sRXbtw5smEaZ4VbqiONTe1dtzM95ZvU69efrDfpolIcc4/sW5xIqn+YDGi
         ZekQ==
X-Forwarded-Encrypted: i=1; AL+hErFXX8bw93io0tBY0VBbBl1RiK6LedomHOUsLDRcC41hwM1RwLATNsqr2Wyp85GfftNmxdlyzsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT46MX/yz2vdlP3hvILx2P3A/d51F9aC7Ce3KvDjHmselZDtms
	hyce4fFQKyoXtQ4ixc6y/APX71IImduXGs3DBHa/zrCdHmQrIa9LP7cT
X-Gm-Gg: AZFdTZdHtrwCcL736K8ZbVSCKHY0z6ldYbourszZy34uMHsvrZXX8/zKJ9B8gsn4TZF
	55QzkfhkJbfAc64I34l6sKnwahDnc+ZeSJU3GCd78CHIlqKfG+y26mKBoKDqR4phOyDsf0PGrEO
	WuGqnJ0CaOU6xaDQhJ6ClDV839QtJYvt3FaBG7M5rP785tmcduYwL8yJNhr3if8yeX14mSBoZ/5
	Mhh+sSC9bUg1fSPXf7o2N/ONmVPHYyieUUkdRI3g/JhewHIaL87QfkRtKWUeMpbFke+5zJuC805
	OsA9q6aPgQTlRGqEOhv5UDpm1Ajjax7otobsok4y+08az+cY/ebxS6CnbJfWkdehNW1j7QQH7kw
	Dsy0Huzb2sHC3YBzkkBYSBHlX7sOlKpZz6Doqi9u+ghgyGouV6r6LfZH9XEv28tupekoH8bG//7
	r+OkLINXxPwQCNifZD7Xh9UD7K1vyFe6+8EmHka3qPJs+ioUVffQ1A9jN/L4qIks7jHdLSMxZsF
	A8cS6dE+HbIq6gSNd3Iqa6nkRBfgTOooj+jNo7ziyDfo7G6zl+0tFKKQI16JNG4287ksriBf0Sn
	x/aAmXfm9v8Z3UNNqQQ3CoV3d/cDwBNcPwWal0BWLvzQB/iCrQ==
X-Received: by 2002:a05:693c:60c6:b0:385:774:fb23 with SMTP id 5a478bee46e88-38752169a4fmr11664092eec.6.1796672957002;
        Mon, 07 Dec 2026 11:49:17 -0800 (PST)
Received: from Mac.lan ([2409:40d2:10e5:5fa9:c8f6:b74a:12ee:e81d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm46561908eec.22.2026.12.07.11.49.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:49:16 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Kalle Valo <kvalo@kernel.org>,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] wifi: ath9k: fix out-of-bounds read in ath9k_hif_usb_rx_stream()
Date: Tue,  8 Dec 2026 01:19:10 +0530
Message-ID: <20261207194911.67934-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <87v755sznc.fsf@toke.dk>
References: <87v755sznc.fsf@toke.dk>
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

In ath9k_hif_usb_rx_stream(), when reassembling a fragmented USB
transfer, the code copies rx_remain_len bytes from the new skb into
remain_skb without first verifying that the new skb actually contains
that many bytes.

If a short USB transfer arrives, the memcpy reads beyond the end of
skb->data, causing a slab out-of-bounds read.

Add a bounds check to verify skb->len covers the expected
rx_remain_len before copying. If the new frame is too short, discard
the stale remain_skb and account the drop in the RX stats.

Fixes: fb9987d0f748 ("ath9k_htc: Support for AR9271 chipset.")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
Changes in v2:
- Added RX_STAT_INC(hif_dev, skb_dropped) to the error path to
  account for the dropped frame in the RX statistics, as requested
  by Toke Høiland-Jørgensen.

 drivers/net/wireless/ath/ath9k/hif_usb.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
index 7d2f292e20c5..3f1c57453055 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.c
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
@@ -568,6 +568,14 @@ static void ath9k_hif_usb_rx_stream(struct hif_device_usb *hif_dev,
 		if (remain_skb) {
 			ptr = (u8 *) remain_skb->data;

+			if (skb->len < rx_remain_len) {
+				dev_kfree_skb_any(remain_skb);
+				hif_dev->remain_skb = NULL;
+				hif_dev->rx_remain_len = 0;
+				RX_STAT_INC(hif_dev, skb_dropped);
+				spin_unlock(&hif_dev->rx_lock);
+				return;
+			}
 			index = rx_remain_len;
 			rx_remain_len -= hif_dev->rx_pad_len;
 			ptr += rx_pkt_len;
--
2.53.0
