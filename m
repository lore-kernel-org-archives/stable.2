Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655328;
	b=w0Jxs3xI+1qwtOdjmxXjg7YLzKd57zqfmX3Jmnxo0F0Lg6cnoD4XGFvC1BJXADIyIfSy
	 NaMMhBHqjUSFU0Pj9XiQoYu9dni/ouhDYpTvyMps6wZ80+J4CzU+Vxmn4euwQAEPRtADp
	 NhUKKirwMN1bXWOcdQIt+Mg06Ne0k2AU2kbrhg3WPQlCwEgS5NPuma3j82dCxoDyDJuhD
	 IHPc9qAmcak54jJWWKy4N5IWnrVK94HnDmVwEJa5kShSWGBR6glIIdxsS+GxaBgzpNkUf
	 TQn7UZmx9eEWgQ1WXZeXmf9WIX6EtGBx+ZIXJvxAkNsEXOvgXLnIZw9SxDBSn3dtgtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655328;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c3SWbU2ZenIPefMKAdEfTCah7HPAtxqcasmM1euDS4g=;
	b=B5o0PTMieKPS4CtJf+LgGdqeukrwIoVTuv9XXguoVPyuXYEqqh9+VcI9xln4MvaUvjVH
	 CyBv2rCtBpYxaVRGrmur78w9sf/HA9nydIt1ARslTORGAQViPiZPQTBI3lB+KFYh8Bytj
	 8mM+fNXmK1aohUU23UBpfyz+vjguC8iQYC6otwcq0lAhzJqJ0FDLBZ3WngdCt9CoeDXls
	 Q62LyO5gfZWcCzBo7sqsBkAuco+IVtcbX8C1dMxLej5RCq2YgdSm9xWHthPVTZ+MabPSL
	 xw3NO4kTSd31Ur2NsPJsR5VPvqa1Mhwfy4mIH/+kjAlwQw+Ws+X8kiCnxyb7+B1ty7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkJpmH50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DAF606A681;
	Mon,  7 Dec 2026 14:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkJpmH50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392741F00A11;
	Mon,  7 Dec 2026 14:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655327;
	bh=c3SWbU2ZenIPefMKAdEfTCah7HPAtxqcasmM1euDS4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kkJpmH50VbHKsk67ckKCKQHkinoFonCByPcm9kiyIZalZfe5jjKkGk/GujC3I/FnZ
	 BTlon+pnv2eQvMBKTA5Y9XVLEEg77S82UqmSmPmvtvXgeAwrLJ1tRWkrRahrnLRwqx
	 7Kj78k3Rflkl/Ci8D2Co90z2pV2NCo0+TUIwO9qA1eW7G/DVNaq8xUBXW/Bg3sN/lj
	 2L+NcGK0R/nPxziMx+uxHXb0p9h6s/yo32dwAwRpaCmHJ/mV5zZ7O1kgTyQB6t7oph
	 gbG6d6OZf/srfpPtz5/k7XLFlzvRMYUqYQuyRBvGtirxxB85Nv771m1Iv32ln7nVuo
	 G08vh5n3lWXnA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Shai Malin <smalin@marvell.com>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] nvme-tcp: Use RCU-safe netdevice lookup in nvme_tcp_alloc_ctrl()
Date: Mon,  7 Dec 2026 14:53:30 +0000
Message-ID: <20261207145416.3697979-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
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

nvme_tcp_alloc_ctrl() calls __dev_get_by_name() without holding
rtnl_lock(), racing with concurrent netdevice registration and removal
and risking list corruption or use-after-free.

Use dev_get_by_name_rcu() under rcu_read_lock() instead.

Fixes: 8b43ced64d2b ("nvme-tcp: use __dev_get_by_name instead dev_get_by_name for OPT_HOST_IFACE")
Closes: https://sashiko.dev/#/bug/linux-8edcdd49-7446-4c9f-86a0-f1b1561c3867
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/host/tcp.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index cf3c98b188bd..5102ca33fdfc 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3374,8 +3374,13 @@ static struct nvme_tcp_ctrl *nvme_tcp_alloc_ctrl(struct device *dev,
 	}
 
 	if (opts->mask & NVMF_OPT_HOST_IFACE) {
-		if (!__dev_get_by_name(current->nsproxy->net_ns,
-				       opts->host_iface)) {
+		bool found;
+
+		rcu_read_lock();
+		found = dev_get_by_name_rcu(current->nsproxy->net_ns,
+					    opts->host_iface) != NULL;
+		rcu_read_unlock();
+		if (!found) {
 			pr_err("invalid interface passed: %s\n",
 			       opts->host_iface);
 			ret = -ENODEV;
-- 
2.56.1.915.g69d5ec7298-goog

