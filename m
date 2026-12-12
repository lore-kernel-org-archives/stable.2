Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043436;
	b=fe3LW6I1SSCLeVL2rB6szXsYQVJzr7iq0z6/Wk8P5DDgwj6jG6bqgZZKkZ0isRgQhMm7
	 B4uTVAx+I/PH8SaIruq16EW7MHb5m2GlD/71JW3ONfiIEo1RkMfqTRMchGguCRVeiG6ZU
	 i0D8BqnDNlIhydGghzj7Wf7tHNWXM8N/D4EgRjzQRrt3OYvF8wFW6wJXZ1pbwYjKVQrV7
	 LodvtdDfmkM4RmgwEpJNetmoALD0JCzgQ9sAQKAkU95fweoWZJdqz0f2mA/z2XMtYFl+0
	 WNtp0CBXJvH2/tiGBIVWxqkiJ+sgN/ICowymBwa+yuwKUVYkjXRI61XKfWm7Z31lMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043436;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bwH8kUd1gL8YmujmfuZUcuomni4bid9XGriceZg0Rsk=;
	b=uocCLYl5G6oygNnR36pkjrPahsqfNVx5Kk/VzSxdBLO3ZrAn3/GO7B900VI2OH/OPJgI
	 X3De5HHBglk6c96fx/cP608osY/l05ZFLWUqEAI3FSi89P0jIjt2Z0dwzF/8FUXZVMTq2
	 Vvd4lrYvyd16a8p8wpHB5a5rLPqM6iarHAk8Sow09wwFhtwAHuF52lqdcC+uYA1QkPOdg
	 wc19RMaGOFnhJfQ93dZ9J426ffolBPmJYsEeAEs84g05i6Pv4BoaoutQ1DGFDPaNNXcNw
	 S3SmNzLQrUiblwQn3F8hayPOrX5NRdiDTY757syNUDf/Ba7Rt2XeIrN3wsR49IqiHmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bg5JbeZU;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA2C606A31A;
	Sat, 12 Dec 2026 02:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bg5JbeZU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=bw
	H8kUd1gL8YmujmfuZUcuomni4bid9XGriceZg0Rsk=; b=bg5JbeZU56UqQBdYCv
	FlTYhr+bsi40bhj+rIixfd+6aRny8N7rOFlvUKQnk1qb9bGKiGO7QEsgFgPmSVG0
	/+N6ftDFkPQihx1L2qi29jtALuH9VYrw7B/e5i/ZuAPJkMqorlgKjTAAWzoE7eNV
	oUJzkfztRWzh4tnPdoQTmggS8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnr467tBxrsVGKOQ--.29024S2;
	Sat, 12 Dec 2026 10:43:08 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: slip: require CAP_NET_ADMIN for SIOCSKEEPALIVE and SIOCSOUTFILL
Date: Sat, 12 Dec 2026 10:43:06 +0800
Message-ID: <20261212024306.8691-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDnr467tBxrsVGKOQ--.29024S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww18Xw4UtF1fAFW7XryfXrb_yoW8Cry5pF
	ykCFWayrZ7Jr1xK3s3Can7GFy5Z3WUCFZruFy5u34Fvas8Cr4Y9a40kFWq9FsFyF1rAFsx
	t3W5Xws8ZFyUZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jBg4fUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hw+jmsctLyo1QAA3A

dev_siocdevprivate() dispatches SIOCDEVPRIVATE ioctls without checking
CAP_NET_ADMIN, leaving permission checks to the driver.
sl_siocdevprivate() allows any unprivileged local user with a socket to
modify or delete the keepalive and outfill timers on an active SLIP
interface via SIOCSKEEPALIVE and SIOCSOUTFILL.

Check ns_capable(dev_net(dev)->user_ns, CAP_NET_ADMIN) before updating
these parameters.

Verified in QEMU (x86_64, KASAN + PROVE_LOCKING) with an N_SLIP pty
interface: before this patch an unprivileged user (uid 65534) succeeded
in setting SIOCSKEEPALIVE and SIOCSOUTFILL on sl0; with this patch both
return -EPERM for unprivileged users while still succeeding for root.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/slip/slip.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/slip/slip.c b/drivers/net/slip/slip.c
index fdd6f63fb..baa205a50 100644
--- a/drivers/net/slip/slip.c
+++ b/drivers/net/slip/slip.c
@@ -1206,6 +1206,10 @@ static int sl_siocdevprivate(struct net_device *dev, struct ifreq *rq,
 
 	switch (cmd) {
 	case SIOCSKEEPALIVE:
+		if (!ns_capable(dev_net(dev)->user_ns, CAP_NET_ADMIN)) {
+			spin_unlock_bh(&sl->lock);
+			return -EPERM;
+		}
 		/* max for unchar */
 		if ((unsigned)*p > 255) {
 			spin_unlock_bh(&sl->lock);
@@ -1227,6 +1231,10 @@ static int sl_siocdevprivate(struct net_device *dev, struct ifreq *rq,
 		break;
 
 	case SIOCSOUTFILL:
+		if (!ns_capable(dev_net(dev)->user_ns, CAP_NET_ADMIN)) {
+			spin_unlock_bh(&sl->lock);
+			return -EPERM;
+		}
 		if ((unsigned)*p > 255) { /* max for unchar */
 			spin_unlock_bh(&sl->lock);
 			return -EINVAL;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

