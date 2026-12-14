Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285441;
	b=ff7vpYeKRIdhy9PqW602ScK/cqyanbfxqboviVyjtJZD4xHaqctDBrP1ScPMH9Iz4G3b
	 bcBkZOCkP9vZdUWSGcMWDZUR+M7q8UcLfNMxTKTxMYhdCi2un8WiNDfNigTLiEQXjURHt
	 RcnWEV6x+8xacH/CADnVxTwp29tYxQFvfs2X1DJuvcTQ51LvyorxUZBDsqxg4tF2EBasU
	 AQJqNzSDFpyrJzYtPgyuW+x92gf4StY+7HhwPNP8Q935l894lvXljzEqNZB0OaZ2Iaveh
	 +b+QKveLZDWT/2iGaPIJSv3iMiuaLROVERWM3xo0lkAUcvYiqgWmVIJYf6Bkm4DtCsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SsaAIdV23SpR3C2QSH4e2gAUVyBbU2XvLkFmD/kpOAg=;
	b=BvG1R2fyf0w7Tfo+eKFLBAHsnjYmEBvk5HRV+Axk7+f8Bbu2LZu8qq62M/MpOsDObktr
	 RChJkghf5/WGW2ACIBDF5o0smqxBpuUu20dQb0r9Z1Q7HY4FD8Iiu2gvB4x5uvoWpB6aN
	 QVdKDSILv/vilr2YI52TM7B6bGOCQcy+O7nHq1eS3dpe8oE3GMW4bWD4/+5MJCsMxpTWd
	 W8m+Lt9lAvg85J5ciJiuG9Y3rTsQDzsh7l0riObnnY9F8ZRYZOah6mvb0P3VyZxy1u1Jz
	 HvTxRyPrHMCR9/fIfkGvR+pmrFpZuGfwiKwaZvmXWQUdB6XxKOi9z47Um6bpy/RQeng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SI/7ggno";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D63606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 21:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SI/7ggno
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so71782c88.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285440; x=1797890240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SsaAIdV23SpR3C2QSH4e2gAUVyBbU2XvLkFmD/kpOAg=;
        b=SI/7ggno7S6A/EueuQSQG/gsamU8EX86KB4dvJrbOFTTkU116+eEIvE/k8UmfcDvSY
         kw3L+XTfzJCCFMAK1AEtAhhXBW+/gLEDgZfwYPSI6ssh6pXsr547AogG/hxbizOgYlbM
         8GbFbvBnYqQVTW0GH01tq0lrp8y9BWI5ELfd515rFEzH4N7y81P7P7CcEBFdLv4syscQ
         VzTf5Jt3oXdoOfRB5UHI/T6FukkhTxb4MwD2aQEyZ6S39rvbuNehiFj7fspszFjZhhiJ
         Zw/ExTlP5LRw5RPo1r9jeVZn0pxrBmG6A70mRq2ldDOezqqqs4GWiRhv37x4fqDLfU13
         zFcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285440; x=1797890240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SsaAIdV23SpR3C2QSH4e2gAUVyBbU2XvLkFmD/kpOAg=;
        b=E1bguAfbCNHT4mJcO2U8KEIc192uer06Uqei+Ab4q/PoA58hzTF5uBo7cf4dmz+jbr
         59zI6IqeUv8hkOs/uwwr5Rn+fZwGkDclNT/oG0PZvX4x8PgY6AuARuocWzArhiQPXqyi
         EL1SrENnfiuIXnLRI86/KolcwcGxG7/00PSRg2vDqVBzV5oqxtwSvaIIpwmiNPFSh/lE
         zO8J2b23PXSUbKLADIxDirg3BOyA42sdM8QYqS2JMglCW1RQ0NatqE3NlRuaYHz81Ike
         mv/Y1f6wmjwJRWQLcFq/DvAUl7ohcCBQ7trXbLRVo5aK+DIFgl01lwt2amwZTKXiOOWH
         guzg==
X-Forwarded-Encrypted: i=1; AL+hErF9meDbkmtJ0mPH8mbaEEYt8QLpLfITlwpjjCico0anUW1brqzE/of6j0mzvAPbhO5qvbFnQl4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9naf5f1GIVt0pL2bWFZaoGpAFrHeFesdl/Rd5ffBn+U2tlcDco
	hJcrQoAiVnCjBErZvsoQT7tMVOkU4qpWHp3AkZxixeyfNw2aj2wyM9pCxpBJFEtU
X-Gm-Gg: AZFdTZdDdm/9wGxaGQgqJ8TTP18ybRFfqNvKifNQ6atg4vji0icmt9c6sCF5wHYDCff
	8JZ9h3Siyt1zTLQ0V8zGlxOIWgo14IRigcsCFBUjIiua4jaxNrkiEyALNws32pQVAVE0TPGO/Oc
	Fq4xFG6Dzvv/4Iv6GOcWIX2BqhT4xCKmnieUdws2qwfvbpp0SB5QzzcBwEQptxiCIHADaPul2nb
	eJ5M2zaMM0NbEbAVH6Mo38jBN+GdnwyAMFhuEFdkU8y7+YTfgagr47AJtKmU6YgprQruI3YGNVi
	oY61NxvudvEOcMENyy7Mw0mYlW/Il6c7ZEEBZTbXQemJdtEJkGf3duqn2wsH2621VZYI861LssF
	fAKJvKciQOERGULgVIvBuR9l+abYOzy3aMYneWUvI3b3tzoU5e2t2khHcX1BsGbSLRRSjlPA39F
	kVorzO0x8rZ5BtQquSVqARKlPI7/zhCM9jSC8LL6bsfFjyo9xFm7HAlEx8gugeNiAE3XwsxOL90
	JmdDmhWYxG2fSoYo0LVMoaIf8kQUtex/ZJ3+yr/VMhehcbT0LKJ4WtIsaycSeHBudXaDEr+LzoR
	Jb1503jsoPe9ETl9TrIu11EiH9mcjt0cJ53P1a/EtKBhBv/rEkohPgo30cdKNYLWJVNtGJc1C7E
	q4zkaB9uSAXk=
X-Received: by 2002:a05:7022:b14f:10b0:1b3:8814:8383 with SMTP id a92af1059eb24-1b621b0e99fmr6278375c88.9.1797285440246;
        Mon, 14 Dec 2026 13:57:20 -0800 (PST)
Received: from anbernal-thinkpadp1gen7.redhat.corp ([144.121.20.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm7431620c88.12.2026.12.14.13.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:57:19 -0800 (PST)
From: Andrew Bernal <andrewlbernal@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	nbd@nbd.name,
	Andrew Bernal <andrewlbernal@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: fix data frame check for RX throughput LED trigger
Date: Mon, 14 Dec 2026 16:56:42 -0500
Message-ID: <20261214215642.3945477-1-andrewlbernal@gmail.com>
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

Since commit 30f6cf96912b ("mac80211: fix throughput LED trigger"),
ieee80211_rx_list() takes the 802.11 header pointer from skb->data
before calling ieee80211_rx_monitor(). This is wrong: drivers may
prepend radiotap data to the skb (e.g. RX_FLAG_RADIOTAP_HE in mt76),
and ieee80211_rx_monitor() pulls that data off and may reallocate the
skb head via pskb_may_pull(). As a result, hdr can point at the
radiotap header instead of the 802.11 MAC header, or become a
dangling pointer (use-after-free).

With mt76 (e.g. mt7915, mt7921), every HE frame received without
decap offload has radiotap data in front of the 802.11 header, and
its first 16 bits always have bit 0x0040 set (the "DCM known" flag
of ieee80211_radiotap_he.data1, or of ieee80211_radiotap_he_mu.flags1
for MU PPDUs). ieee80211_is_data_present() requires that bit to be
clear, so these frames are never added to rx_bytes and the throughput
LED trigger under-reports RX traffic.

Fetch the 802.11 header pointer from skb->data only after
ieee80211_rx_monitor() completes, restoring the pre-30f6cf96912b
ordering.

Fixes: 30f6cf96912b ("mac80211: fix throughput LED trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Bernal <andrewlbernal@gmail.com>
---
 net/mac80211/rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index f8cfd04c0c6c..979930ebe883 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5645,7 +5645,6 @@ void ieee80211_rx_list(struct ieee80211_hw *hw,
 	struct ieee80211_rate *rate = NULL;
 	struct ieee80211_supported_band *sband;
 	struct ieee80211_rx_status *status = IEEE80211_SKB_RXCB(skb);
-	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
 
 	WARN_ON_ONCE(softirq_count() == 0);
 
@@ -5789,6 +5788,8 @@ void ieee80211_rx_list(struct ieee80211_hw *hw,
 	if (!(status->flag & RX_FLAG_8023))
 		skb = ieee80211_rx_monitor(local, skb, rate);
 	if (skb) {
+		struct ieee80211_hdr *hdr = (void *)skb->data;
+
 		if ((status->flag & RX_FLAG_8023) ||
 			ieee80211_is_data_present(hdr->frame_control))
 			ieee80211_tpt_led_trig_rx(local, skb->len);
-- 
2.56.1

