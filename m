Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901815;
	b=E5mx02qknWB0AMrIH4E0auulatltVhzsV+0B12kNKZ5pouNgXf5E6u4DlFw5ih16mXJ3
	 2DEQrqnaCHHa+B3VzrvzDN9DudCRq6PIf8e/JolEOmMOHLx3ljYbFM2Pghz71FG31kO7e
	 5y8EJMxboDSVvu/zNiG0hq9/P5hEA0ka28MLwsUZPsy9PY4SYzUO7aoCPq7xJl+w45hc5
	 zeeuGIZmulgH1VOivaWSMe7BNTRQHjxEqq708+USGjZFRpGn/QHmHnAv6uCIZYnG7rnTK
	 RpIn+I/eqZg9yoR6xP9QeafilPJuNJobv7eYsYm+zephTvXXYUsmvohuv7VBMVwlrHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fufxlBwWahcIOtfvbRHP0TIPaDspSwZsKNUi9l26Wow=;
	b=iJLBkelMDkquKK37vRR0I5Tw/ZsU585Av1DNpQKIWh954g7w72Xd3ZeCb6NE9R2wztFX
	 OC9PFdAl66YFs4pp78EKIEtf5X+4WGim4uza4/YgIeyyPCQshmK3PTBhl18wbJ39Lxa94
	 0qbdR+rBU7c9BdRDKnPwmN5Svmz7HVkQyfj8KSejmyCpGuRx7hGeuE7yG+nAtIWRrU11Q
	 +FYLtphtF3XpWo5PvJTXTvRLO/SHhtATFiaz6JLR9LA+uN1fyRWRBgLrqkz8VIv/h42+u
	 zhc/x8PeQcq0vQvajFC1flaTh1DGNlg74gD1NPZwBjt/sYwh/UW+x4AIIblmmnRmZ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CacGc0Ut;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578B4606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 01:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578B4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CacGc0Ut
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so288269c88.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797901813; x=1798506613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fufxlBwWahcIOtfvbRHP0TIPaDspSwZsKNUi9l26Wow=;
        b=CacGc0Ut7wpsGK55niTWtx88EYTdLKcWKlxOKp7UguGYMYKSAPr2ivaK6R8wE8DXt1
         FMMnmnDBtWJbWxyCda1HWFhKEhHZY/fj/kLceHsenrIXKOpCEskIfNBOZur7xf5GTEi8
         /DT6Es0HvuMy2z+CH5OtwbV7dOnJA/KYhUUFWgATt8zonlTlRjxQLPIzeh/zPyx0JMSi
         hsK+U7dhaFbsYIw2iSdQLpW4BReypDCpL9GJjMsoQ23K6ExNrSEs3pL5Eu+QRUPQN/tO
         kXd0/YtRxm2/AVvGIhOrM46tMmxq5Wf0JN6AnoBpLL7gEuxdtV+k9Bu8LB2XDI7da5hK
         7xjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797901813; x=1798506613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fufxlBwWahcIOtfvbRHP0TIPaDspSwZsKNUi9l26Wow=;
        b=LVgn6I7KIajD1104pyfDDmUBCsGbyXoNR1XIoh0UnJ+O+KMHaRl6KypZOy7d324nQE
         BmuITnI65N4asMkJgTbsAACejxCNVTvCBkS460/7nT9My1DFBM6qmkg1yU3cNd/6AvBU
         Ifa40AMu+qP4xzo0xc1W0RK+iGBpL/Ct9ssjN9jCoZ8w7+oLhCzMFrGn6xxYNIjDiTH3
         mjxIIeOTclutsDr7EfQzxsK2V3Vxg+9MzIOpSsnD24AWB8AGuZWMdw/wpfxnR5MCCM3E
         vN3ZD6INgB5KgibH8pktU1nZ93REgmIh6vs7+dghcsSCqATj7iZmBcn2zdDJiKkaKInu
         r/mQ==
X-Forwarded-Encrypted: i=1; AL+hErEF88dXPXX+EWuBX5Hsx4lGHFzaW6gakT8xMFlK42pUyauqNW8oRDUSsoRHm++U1CSFAz2O7K4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiS+upjYUOdXznzrY1/gqu0Ppn1ZFhT2iSjme6RX2cxKdo1xIs
	DwEQi3ZKiNoy9lt2CEULYqY1r73YR/kbtgpGJszzlIGcRtPZyGs/yI0qr2VYOso/pnr3xx5X2R6
	/KGiKpw==
X-Gm-Gg: AZFdTZcXj0V5nd1UetjDS6us8Fjq02F2w0vkJSkGztJ4yZ55p9Y6O5F0QdQAhMiB1ej
	UeLMihRwgGFRUsUxw5IqCURj9iOQHfwV4wdsTV/0g5+ezAPEfIodcI1vL5rhvY5mpAg/N7AEyNB
	pJhmJUeXFWSqwob/kH7q++ag1+ESvmLlH/XgoqFZDu55CvliTM7vj2F6vszEUCJ8HVcL4dU06I0
	0yAtlPvdWzSlhAtYpJejZL4zGZCPZC0GKitEDIVtf0INsmVxrK4LPE0Kxjt5O0Bab0FYpqvmViF
	5O3kgRvoOqFoUeLybhv7Kro0SA+2nTxAKZAqWWgoS+fcURJ/H9N/3hG0DteQJHi5C+jQGQcmsME
	Z4cAYOG11O/VFByGz8YsZj+aGeD1CoSApbjWDS32SXSLe8Fq1tRqzsE837znW4eUSHV5PvjSh+i
	SxrIgZnEaQ7j3XfzIOzDAIgL2OgD61B1a75sM2g3Kt7TC11GCdHatf5j9UR9iwsdoezzGSpcy4j
	hBjntqVi7HDZsTQ2efNis2oSMDkEUjhMk4BvNork0JfoC7kyCvtHlAfaJQiw7MxqP2DnSzQbWBL
	SG2hnRjONbAz0TGMsTd2sazocWcYM5mQN3y1w1NHzEB76IbtQUaJ9vmXmIs1EkcOp1uBoT45iWl
	FQhLNwgPpZ+s=
X-Received: by 2002:a05:701a:cc9a:10b0:1b7:7b8d:ad4e with SMTP id a92af1059eb24-1c9b6d54ae4mr400810c88.15.1797901813186;
        Mon, 21 Dec 2026 17:10:13 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm30424364c88.10.2026.12.21.17.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:10:12 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	co+8d67dfe36ed9d0bf@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: cfg80211: don't reuse the A-MSDU skb past the 16-bit header offsets
Date: Mon, 21 Dec 2026 18:10:11 -0700
Message-ID: <20261222011011.2175724-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

ieee80211_amsdu_to_8023s() hands the last A-MSDU subframe back as the
receive skb itself, pulling skb->data past every preceding subframe
instead of copying.  Those subframes stay in the headroom and nothing
bounds the cumulative offset, so the skb_reset_network_header() that
follows stores skb->data - skb->head into a __u16 that can no longer
hold it.  Two leading subframes of 14 + 32706 bytes accumulate 65440
bytes of headroom, which with the receive skb's own headroom puts
skb->data 65540 bytes past skb->head and leaves network_header and
mac_header at 4.

__netif_receive_skb_core() rejects such an skb, but AP bridging in
ieee80211_deliver_skb() forwards it with dev_queue_xmit() after
re-running both skb_reset_*_header(), and that leg has no equivalent
check.  An AF_PACKET SOCK_RAW tap on the AP netdev then pushes
skb->data - skb_mac_header(skb), 65536 instead of 0, and reads 65536
bytes of skb headroom the packet path never wrote - stale heap
contents, including kernel pointers:

  protocol 0001 is buggy, dev wlan0
    [big]     len=114   proto=0001
    [big/RAW] len=65650 proto=0001
      0000: 80 88 ff ff 0f 00 00 00 c8 00 bc 02 00 00 00 00
      0020: 00 00 00 00 40 c0 24 22 80 88 ff ff 00 00 00 00
      KERNEL POINTER at window offset 36: 0xffff88802224c040

Only reuse the skb while the pull keeps skb->data within
SKB_MAX_RX_HEADROOM of skb->head, and fall back to the existing copy
path otherwise.  Bounding it here also covers the open-coded forward in
ieee80211_rx_8023(), and restores local delivery of these subframes,
which __netif_receive_skb_core() drops today.

Cc: stable@vger.kernel.org
Fixes: 230fd28a9154 ("cfg80211: add support for non-linear skbs in ieee80211_amsdu_to_8023s")
Reported-by: co+8d67dfe36ed9d0bf@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/wireless/util.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/wireless/util.c b/net/wireless/util.c
index 0a0823d1d517..13a5c110362f 100644
--- a/net/wireless/util.c
+++ b/net/wireless/util.c
@@ -1016,7 +1016,8 @@ void ieee80211_amsdu_to_8023s(struct sk_buff *skb, struct sk_buff_head *list,
 		}
 
 		/* reuse skb for the last subframe */
-		if (!skb_is_nonlinear(skb) && !reuse_frag && last) {
+		if (!skb_is_nonlinear(skb) && !reuse_frag && last &&
+		    skb_headroom(skb) + offset <= SKB_MAX_RX_HEADROOM) {
 			skb_pull(skb, offset);
 			frame = skb;
 			reuse_skb = true;
-- 
2.43.0

