Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209498;
	b=MYGWnxUvN4lpbDN17aq3a0fraL/HrTAWkykZEpcnd7u+ylBOicW1RpM3vCVWDPlLbvH7
	 EXxpoaLEm/qGp0JZyTgF6Jeed13YVFp2MqBpJJXE1VPU3nHDHJiiyRbJF5QzeimRQrY01
	 PI5JfUnV0p8BlQKNEmJfNgh2uTHj2rj3vfm94zAMGUFuL8qpeGJmEkkeMYc9puhbl/hEk
	 q+d5H4cMv43z/EMVfCNsfytt+Hk/3IyvnwEAKUdhJYOPIpE8IwZD5/Ij4QgDE+ErMZgh/
	 Nf4RS2dkakaKiwlN+YXvruKn++9CD1aa0V81DK0+NLi3APvgESonIq9//YBwZT3OHIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x3gkeSnEVnbPr8X6crnxxuc0wXnjQlpl1m46IbWuH2Y=;
	b=Eanix2/wwPNJJ11t4y7n6pvdGAKg9psMA6Zv7NrMMLZ7kC+acueGStFHPtDLXkOXdrx2
	 4z1WS3OEHaPVubSr9ncGHb3PlHt/YP6bLjS3AmdVoVV6aQ5KskDR2W12g6xnKC4OWOWUh
	 qlzKMSrgPZe9+VnqCVMPMcHjnSlbu9mtuH1i3AYaz0Pgim0VD18Kp+jjTy4uqIPZ+IadG
	 DQqo6rS8311GikMIW+UkJgigzSo+BxaET48+X3kyFoYu8V/Eql1eicVf2hcvJta2vFz0G
	 n5D6hG10bJbw2+u3aLnzYlKR6yi1q9CjI3pPgJCNZCBo/KgsHsRH5LqoV2BJwOtDz4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUTA+kwd;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB3B606A684
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 14:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB3B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUTA+kwd
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso22286585e9.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 06:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209497; x=1798814297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3gkeSnEVnbPr8X6crnxxuc0wXnjQlpl1m46IbWuH2Y=;
        b=xUTA+kwdvswRxGX5jusRc3Ne3Px3NODfikhHMaMls+sy/b2IcwSz2/sTP1Q8YYp7q1
         vQ7yx+Vp/FSBKhXW5tUSdsSVxVAbJHzER7JgKJBcPhQ/N6h7DDCc6eTfaekmIHfqzdvI
         cqGHN6ACZwN6Z+04wnqqgB2Jd/H9tzabj0NjW1L4OPsPJbedyRvCC/buFatxu08D2q+5
         lW1pZToyiQsBIeNRNkXnVQNh2/yHnSu3sKDQ/Eq3RawWExYPKNkNcqgNnQG/zq6XhA7a
         IBuSnm9hzmWtJJ1aT00R04PpLo+H0aku+g68vlW6JA4eqGR3RtSG+B2xr7jvCf2AAP6W
         ouWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209497; x=1798814297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x3gkeSnEVnbPr8X6crnxxuc0wXnjQlpl1m46IbWuH2Y=;
        b=vzL1lZQifwXMc8rPPp41thS2Me0zhYqsvLn+a+jdLVUioM+RCKX1Y0YwpmLvoMsoI8
         7OXnRCqB9VB1TMwuwtkDSgq4KOdHcFdDhbN0hyNjdgqvzMwfqn94xXv3GpU87ROkVW4n
         XyUP7RiIEJAhRDIRdLDipo0zwImxZXKq7xkKXxua2EFXXIlhFJLpUxwzRNk37RrrEYa9
         2Am2ejfyy82kj1LHqlDR+ATqc+Rr8lbJkL3Sb/GLLgkeL2oeh2oOOfgoEb7LmbzNzqp3
         Dh+T3w2s6nTsYSUGdHf6JUuoxkEFZSZXDQqD4Vsk1LlsHBHsh5+P18smXkD9ew13zB+Z
         KMjw==
X-Gm-Message-State: AB4q+uFxS51w8lP9lyXkxowtN/H8B/1WLBJtQAsRY++gT13ODSSx1gxu
	EobuLMj2uJ/FOY4/iNlJdGNUNdkPF9hBhcd4Ph4y2FtYmsGMdo0JUot/kdJtGK7YR/k=
X-Gm-Gg: AZFdTZeXs+Q7wDgQirxk4yDoOzELOEAIigr+n315XQBljmz+hvEGQk+w1kezly+YQYG
	AEJPclI6FHzbVYTXpRYNm2yI2NNVQi8d7E2SEduxXnRJIDV9zKcGEfAJXo3TTbu53BPXf0yFZVY
	0sEWJ2hO2v8UQVbp8YgjCuoxK7KtfZhZzo+ChbBIuE7GwfDjMFGqIQZJ4D1ur7jmUl4c0OBumv6
	hQ9rnfonEZIS+7sAwUxgMp3dBBE5ZXFKnYUwwa1OA14TyaadHp/YDU3gGmrY4kshMcMBZGaQR0q
	D4Hf2XdRb8ubZ7Rzelo2wym0IPiQoelfou1AWiJd/mHqS/Iqe6pBK1iZgQRyzuXcXNsUylUrPRt
	DDRP6hREsN71DvIimZL+Bl0XRfa7m2xFXekvMqUdK/dRWI+PN+t6ue9iVcZnnpiNJZS0GnC1cBn
	D5TRQxoaWIwChP0pAU2nl3VGARHI7zpaN4/YJkxPkPue03El84aTNJNyOnd2eR8TxE+BFBgAE+v
	4MCvdPn4UtpYam4CiOnyiU7WeE8aMoWr38T8da9yGEJQyn1ey/YCSjnt8lVatJAah6Y7k0T9GbG
	09i8V+njLopl59TgWeYCcv+lQIvnyswEfVDt0C4zk/tna2Mrl4XzPEEnIKtfQZBu+Lo1TEYjk+g
	qMx8IlplN93JlT7uc7lKuxs6aMv8UCT/EJjSmevyr2gjDJVo/ewmeT9B4EUKYVXZcgT3USCHW3H
	8aogtepLa+sYGTkccXCuBn+6AWfRqOou+Rn3es4ixjENG7gCwOi9k8ydsJYn7p9BvsM+Jbcirb3
	cs=
X-Received: by 2002:a05:6000:290a:b0:4ef:eff8:61f with SMTP id ffacd0b85a97d-4effe8b8e33mr21916041f8f.39.1798209496935;
        Fri, 25 Dec 2026 06:38:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-19f7-25d3-f5b2-5961.ipv6.o2.cz. [2a00:1028:8388:a84e:19f7:25d3:f5b2:5961])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm33979241f8f.46.2026.12.25.06.38.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:38:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: linux-wireless@vger.kernel.org,
	pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	mehmet.fide@gmail.com,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH 6.12.y 4/4] wifi: rtw88: usb: reject oversized RX packets
Date: Fri, 25 Dec 2026 15:38:13 +0100
Message-ID: <20261225143813.23176-5-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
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

From: Maoyi Xie <maoyixie.tju@gmail.com>

commit 2ca95fcd555e2c1732b0401204f7ec3220813e87 upstream.

rtw_usb_rx_handler() checks pkt_len + pkt_offset of each aggregated RX
packet only against max_skb_len. If a corrupted descriptor claims more
than the bytes left in the URB, skb_put_data() reads up to about 11 KB
past the received data.

Stop the walk when a packet does not fit in the rest of the URB.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: e9048e2935f7 ("wifi: rtw88: usb: Copy instead of cloning the RX skb")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20261128055454.4121906-1-maoyixie.tju@gmail.com
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/usb.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/usb.c b/drivers/net/wireless/realtek/rtw88/usb.c
index 4ac1dc0..27304d7 100644
--- a/drivers/net/wireless/realtek/rtw88/usb.c
+++ b/drivers/net/wireless/realtek/rtw88/usb.c
@@ -705,6 +705,13 @@ static void rtw_usb_rx_handler(struct work_struct *work)
 				goto skip_packet;
 			}
 
+			if (unlikely(rx_desc + skb_len > rx_skb->data + rx_skb->len)) {
+				rtw_dbg(rtwdev, RTW_DBG_USB,
+					"oversized RX packet: %u, %td bytes left\n",
+					skb_len, rx_skb->data + rx_skb->len - rx_desc);
+				break;
+			}
+
 			skb = alloc_skb(skb_len, GFP_ATOMIC);
 			if (!skb) {
 				rtw_dbg(rtwdev, RTW_DBG_USB,
-- 
2.54.0 (Apple Git-157)

