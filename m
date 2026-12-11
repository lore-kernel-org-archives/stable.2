Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000416;
	b=vHmbEvgpPNQwQRvM+4filLlzuYDswm1koEFrUeXMpKAnu8casaklx2hFT2dKQSnnHc9H
	 ho8BLk7w/sgzdd43Y9l1XaJsrucC89rqtbdSHv77X2vuoCpDJfk1ixjLzBNh5XHoZjgGS
	 0kp31G0zbRVGusmNi1PO5OrCQAXToJMlO3bGR3hUotrA9pPkG6N+xnkmLpRRsj4fzKpN2
	 s4TgFpXWAu5qTWjvPU1FP9TTyJ/SkNTttvEwEsGqyMDRYZIU6Re2pAnMBVm433T/7GDsa
	 qg5w2N7If7RSS9nZYNJJ5lVlPVUjwJZIXVXaTKxhJ7AfxsxRQ5B94ButDA6Ak04vcRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
	b=RLjkKFVgb8C+8e7Bmg1ilbDCc+MBZoCxbG+YJcM/z2lcabCkkM+w7ymdxieHTI+Ju/HV
	 3oQJ1090mTz2DH7uce5qz5Bg0xgq2G+iI/ur+/cPO9k2AN9k9B361pCgSh0uMgOGIHzZt
	 Mbg+evx1xq2ywrgCRtf0mI7jSklrX3oM1fBhGXR8eDWcRDt0ix1MCRg5o1QNzsnUHClqk
	 ysP7KNcHtLVuRsLaG11Is81v1jNSOMzVLBUoToBhrKJTiPET8A+lXmZb1fof8hxUNLU4A
	 VLUJg8TC4bk+vAz2My4jzb4YCcMXGSe2lnF8YM2cUECZmW7Iwwv3u4icZL1PiLXPLnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=inpLnLgR;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACF3606A331
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ACF3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=inpLnLgR
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so9455085e9.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000414; x=1797605214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
        b=inpLnLgR82+6GeD1mj94I1N8EUSqEBiZ55cvvDTbCfFgemQanieChhYO96tmia8aNW
         73b+uhLdEciDb3WdAabkrPjXGBf32ddSH2KmESnl3sW61a88nhTDCsJep0YYTp6Gge+J
         d8Fdyb3QbEviRRkv/sl0x58/9sE9btXmPfnh4sSDvBt/cN98mvNrlnJKx4WUiKg+RwlP
         5Bn4UI26LUZk/C4IraP15zm6Dp8TlQuPvTOLCw4d1TcYjbeier9ovt57lVvA4LUa0msd
         iyzIOA+BWzsQQ9pfXeAHpyEV/qL+RKArOhd18FphyywrkIB0ztltzE+MoJBrRQUW+vlD
         NsmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000414; x=1797605214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
        b=KTkarWYqmfM2aROHqt2DJ8WEXQaPB4MWU60awrZCKX+guTr+WXpYMwKj/v9u3XdQ7X
         i7YlDTJRkylRcUS3DKeAkHNPd3djMZ2pw3gSY935RpG2jzeBfJPhHVc9ZJkfg539ZPby
         YhQP4PEcxcBdA+LASH7YEdNe5JeNcjSoEc8p0m9tAFlGVGm1pv348fgWoITejTb3K8ua
         lPHcXXFK0ffwm7ai+ZpRsWQUijm7XdDO1c8VqC7vNTGKLU78wdV+PSRPbL2eoNZSC6lg
         Sv+rg25IzF3TI5/ewkwQXcMZlj6/PDTB9DvF1dVncmgMnnwSvZ8R2qcCnkcXzIl8oO+X
         WlbA==
X-Forwarded-Encrypted: i=1; AL+hErELn2pMfeljKrW9n3KAgAlbck+Sk6X40Xmm/BkyaHXkIaVMctZmKlLJT3wKCqj8kqscWZD9w6I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8ldHQN6e5I+4Otfjbh9/xJkiTqMC+bi8+CMY50Q2YWEw5mfo2
	YY8bA7/4A1GuHcxUp+gIJ1KdQzdPRzlMJx6k/hjy4pERQkei+heMOddu2KZE3mpCvI8=
X-Gm-Gg: AZFdTZf70enLNH5Pu0EQayQJFK8SJRp219Jm/NftD0CHi6WuMyRCu1YygMgJWFziOra
	5Q/qT/Ze/bnNcHuRkHzQY7Jn4owyzpLTR5kutzsNezVu8K3Bghn/UknO+gzCdmByQXk6gYuZzzO
	OQiJrF1A6qhwihyj6FYqGTmtFwXUmPhqIyl8c8ZucR1G3sShjJBEeSVxJVD1fEiiUhhj7mTt+wy
	eVIfIEyesngfmQMsiCUcCNIuVAvJhEF5Q7intVwyxnw788wCihbPl9QLz5UdkYsQMjUkSiVy11P
	0V91h8dVM+teHF/WRWOpR++QWs2DloEUBEp0N/DCG3C5kTH2j2ctW6pIu/eHExjSArfiLlifrz5
	Dd85dQjRTTCjWYXiPED0zEH9Jz2z57gArp1L+HsxvvLP/VUUZ5+ge+d2ZEWouoiE7ZL1N1hub7k
	fZrrOW9hj+/0k18j+JgXxdmPKDrMd/Z8N/nozslqNMvzmMRKASP4A6AaBu1WRhPLbwPBFt2hZ1m
	6e7hGgQceLIrLYTURkxAif8dVH8QLdN/c8SpfOvzDJcEKKEZG6VkA14JzSHBM/Xug75b+nDn/65
	ik4v3ZIR3P8lcVsC/xiXMcjAYSgxTNBU6oAHLdcrs03wffW/dt9N2V/1BF7g9Jlg7KD0pKkpo+K
	Q8rhOXxMURHPQ
X-Received: by 2002:a05:600c:5486:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bc27a33e47mr57378045e9.23.1797000413644;
        Fri, 11 Dec 2026 06:46:53 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:52 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:51 +0100
Subject: [PATCH 1/5] drbd: keep discarded packet size unsigned
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-1-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh
X-Mailer: b4 0.14.3

From: Weiming Shi <bestswngs@gmail.com>

Packet lengths are decoded into an unsigned int, but
ignore_remaining_packet() stores pi->size in an int.  Values above
INT_MAX therefore become negative; min_t(int, ...) preserves the negative
value and drbd_recv() converts it to size_t, allowing the receive to
overrun the 4 KiB rbuf.

Keep the remaining size unsigned and clamp it as an unsigned value so that
each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.

A KASAN reproducer reported:

  BUG: KASAN: slab-out-of-bounds in _copy_to_iter
  Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
  Call Trace:
   _copy_to_iter lib/iov_iter.c:197
   simple_copy_to_iter net/core/datagram.c:521
   __skb_datagram_iter net/core/datagram.c:435
   skb_copy_datagram_iter net/core/datagram.c:537
   tcp_recvmsg_locked net/ipv4/tcp.c:2846
   tcp_recvmsg net/ipv4/tcp.c:2949
   inet_recvmsg net/ipv4/af_inet.c:896
   sock_recvmsg net/socket.c:1159
   drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
   drbd_recv drivers/block/drbd/drbd_receiver.c:331
   config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
   receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
   drbd_receiver drivers/block/drbd/drbd_receiver.c:5366

Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to device in the receive handlers")
Cc: stable@vger.kernel.org
Reported-by: co+4618907cccdeffa@bugs.sh
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 9cc41bc07ae5..37ede990e714 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -3623,10 +3623,10 @@ static struct crypto_shash *drbd_crypto_alloc_digest_safe(
 static int ignore_remaining_packet(struct drbd_connection *connection, struct packet_info *pi)
 {
 	void *buffer = connection->data.rbuf;
-	int size = pi->size;
+	unsigned int size = pi->size;
 
 	while (size) {
-		int s = min_t(int, size, DRBD_SOCKET_BUFFER_SIZE);
+		int s = min_t(unsigned int, size, DRBD_SOCKET_BUFFER_SIZE);
 		s = drbd_recv(connection, buffer, s);
 		if (s <= 0) {
 			if (s < 0)

-- 
2.56.0

