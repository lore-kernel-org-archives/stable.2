Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746884;
	b=TAKoIhWoyTaCpHF2pLzxJpwMlVRYooVqbXwMGY9fitKn61GevwcohqBn18+tCyE2fkD1
	 AJgLN28ZFGuQDk0tR7Xx5dUM6pyhJlTXQtpL5NbQQQXU+F88mnyAf16olxCe2PsnFRMXe
	 SPi6Ndfx4ydhc6Fax2z5iNFIGJ7XaINPNWMIsMRSV+/6qc6j+jHUxTC0/hT3bKnqwuJSt
	 7bPXesgf5idWeLXveWhdPhHu7fwVVEh2C5bYP+BBwB7dIKkrOC+zKFNWo0m9I1E2gtvVc
	 SGWjLE2zjA7VQ/lAofM7hKwnfGlJY68Dk/p6WK/jWB66tY5FKNISVe7t8eCrpopEBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
	b=1LNEsRz/tJ3g0CizseOn/LqtZA1eVvLvogWaTDb0zNpAa6SYO4GnUIhgBgiWFLMJFwmd
	 YA8xTHj/IiFA0kej4y+29CURn02iBZh1Agph/ZVBnyWiDGdC/uBq4HfmvT7sTj83x+BG+
	 3wECnWhUvsLriR7L1uKROnuh9QjPgS/91RvcudFNqpOcp3c14C+FHjzqWXzRYNHaowGl4
	 xqgHwBAO//cB32urS1zNiXVywuDlZttVbFsQXBTPGKjQLJYZWOXyz7crFlW3AaSxHtsFk
	 YulvXMXDhHLsXtImi0QQhcOJckMDZFD54Df/VMqZVEZY23qcD0d5jFMCF+xklaw+nKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSRC7Ukd;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8B5606A686
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 19:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8B5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSRC7Ukd
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so860275e9.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 11:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746882; x=1799351682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
        b=MSRC7UkdW6A0g53lbX/rhH0qS0bcyICFocpd4BuEWE4YDgOtj6+WZL4Q3l2ksjkjG8
         ObSNsmnWx1JI5FHziiuns+0cJQFGMurWRZkZDW+PkIDY9QcTUK3ps/t6o7EloF68nlW5
         +iapdW/CLg7vrHA4yhCCwzyvd1DTpzskOWEtRWKKpHK1eReBcg6o/3w/KiG6MnA6z/9X
         ElX3fHhDvqZ0LcXUEkk5Zef1I/GxGLcHd/nWdHh5cL6N3vAkdQfhDpcuIeq539ADAFwH
         mcH82eQeMQ/RhRc/vFZw/SLuIxIJK1FgKMmVde54rWKTZ5Qc2dllT2nfQ5JfI7ZJN6rU
         IgxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746882; x=1799351682;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
        b=HvUoxoaOK9llLBntrO/sjl8Mm+m5sqaHrIFfrTi9RfnRTBF4lqyImPNjbZhU0TH1Xn
         XcxZIpAfkQX4H70K24DH5b7hzpqwPb/eIIx/DgRNsx4rDeP7j5H7aPlKoUjWbN4kXEW3
         kRpIavpAOpkWhPiQMf55P9KFhqnx61lIsWnxWsQctrfW2yoT1ABuflSoloLEarbekdi2
         RqBCeQjny0vM8/CbgfEv+YuzKQmm+l7fn7KrwFftoVFM9HtzcGCMxzBpt/TUu1AOstHq
         dMONWaJl9eRwkIUOZo+MZ9o1oHdKki5pxDkbZwXImMsh0JynDIFmHdV1lXZqMbgae1nM
         4xAA==
X-Gm-Message-State: AB4q+uEKdd1UiQIwUyfGxZ3NDgm2SBS9lF/Q54f8LWXbtH2Lgmq1+pQ7
	AS3Icurb99gpwJRF2+eSjFVlt4G71FT4mixwNnEyAl7t2Hr+mv1MQPnO
X-Gm-Gg: AZFdTZeuPT0sE4rgmfSWMVAMy3Gtc0xIEZ0JlvdIt22R6tKFz+8wpXtlz+oMlbqdNYG
	8CThFoBOLK8rR1NS0r4cfvNTxAd9/eSnU3U//aOJ0uLZsvO5ah00zBEqctcQIKbWHZHOBex4f1/
	qF+r3X9eWb/y1REhgdqTEMGuTKrYJzFf4oJq4ybSkvcB1bpJYvybDu/+u1xRgguOLzQBLfBuLgQ
	3uA5XNL2Sf/AaCBDJGdChmA5HLuU3F6YWti1vEg2Itrfgqb+2L1ca8TKJfMwq9xhYDXOwZ47XxA
	1+Zmd4IZq3LK79zOpl3Rapb1Fjazw1K3uMWn1MVb/qyEI34SDRYh7DXz0wJD91I3QJAQTafwKIX
	Sjyyw9ovig4r+7QQyZuFtPeMGv5cJF5YnaPb+AHpszbhFiMVkeZ2AUY4LrB9Dr40x5E/JVTZM4s
	MOU6eTf1dy+z4e40FP4fzlH8QxT7OLZZMPXkY/NudAOSX2nOySw0GQegjqnvymjvUcBP2Bul4ZU
	JYMXpyEYM0Pgei3iwZvSp7MCk77GFM5sWT8U9X1Wu2K/QRdAQ3Sbf6HsDxNu41rnBgCwzZ0W3+8
	0+0kO3fvVZsq1DuzAFRvvPMl3C8u6kWd79PIZXgux1aVb1ZL
X-Received: by 2002:a05:600c:34d6:b0:4bf:4898:2f20 with SMTP id 5b1f17b1804b1-4bf4898306fmr46002865e9.0.1798746882169;
        Thu, 31 Dec 2026 11:54:42 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:41 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: stable@vger.kernel.org,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 3/3] virtio_net: fix out-of-bounds send queue index for XDP
Date: Thu, 31 Dec 2026 22:51:54 +0300
Message-ID: <20261231195354.463712-4-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231195354.463712-1-omermetekaya0@gmail.com>
References: <20261231195354.463712-1-omermetekaya0@gmail.com>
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

When there are not enough queues for XDP, xdp_queue_pairs is 0 and XDP
has to share the regular send queues. virtnet_xdp_get_sq() instead
checks curr_queue_pairs > nr_cpu_ids, which can also be true in that
case. It then picks sq[curr_queue_pairs + cpu], past the end of the
array, and does so without the tx lock.

Test xdp_queue_pairs, which says whether dedicated queues exist.

Found by Sashiko. Reproduced in QEMU with 8 queue pairs, 2 CPUs and
XDP_TX: KASAN reports slab-out-of-bounds in __free_old_xmit() without this
patch. With it, XDP_TX works and KASAN is quiet.

Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
No code change in v3 and v2.
v2: https://lore.kernel.org/netdev/20261229175058.577998-1-omermetekaya0@gmail.com/
v1: https://lore.kernel.org/netdev/20261228145343.299794-1-omermetekaya0@gmail.com/

 drivers/net/virtio_net.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 2b58b7e4f059..ac87a87574ef 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1589,7 +1589,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	return 0;
 }
 
-/* when vi->curr_queue_pairs > nr_cpu_ids, the txq/sq is only used for xdp tx on
+/* when vi->xdp_queue_pairs is not zero, the txq/sq is only used for xdp tx on
  * the current cpu, so it does not need to be locked.
  *
  * Here we use marco instead of inline functions because we have to deal with
@@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	typeof(vi) v = (vi);                                            \
 	unsigned int qp;                                                \
 									\
-	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
+	if (v->xdp_queue_pairs) {                                       \
 		qp = v->curr_queue_pairs - v->xdp_queue_pairs;          \
 		qp += cpu;                                              \
 		txq = netdev_get_tx_queue(v->dev, qp);                  \
@@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	typeof(vi) v = (vi);                                            \
 									\
 	txq = netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
-	if (v->curr_queue_pairs > nr_cpu_ids)                           \
+	if (v->xdp_queue_pairs)                                         \
 		__netif_tx_release(txq);                                \
 	else                                                            \
 		__netif_tx_unlock(txq);                                 \
-- 
2.43.0

