Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859869;
	b=sBtGS7X7cWGDVl5uWXfRcn74cjk20h050P1ZxFhcxTeYJQwr0JsMoWriwBVq8it0MhME
	 /hykZlXgCwDltArYFMXFF1MoXAkwfk0kE1mGqmSwkGd9Ws98z6R9ueKiUEwc6a7b4KzBX
	 X62Y7cq/UwX6d19Hd34czoNZt0QXQmVjqtqbJiwO/fPG+gfwuYhuXmYcU5zZ2f9hEeIYv
	 iOf3GNJwjYyd5wOcZEJ5jLq89esTtfW43Lmefoa45ssqLZLKRNf+LtnYn0D7CRhbv8Lj+
	 NNu+skuZ8uAL6aLdlh/SWTbsuIL7M8HnhoBXn1BRndwNOGKokCj92uW488sipw16Keg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859869;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=DT9v8k8LAAImTYXLyX/MMpYdXMHs8sgZVqTd4yGX2KQ=;
	b=rvQqk2wPpqXrBcbWyC7vrKB4CZMpdTb5gw4IKiN9dVdtpUWDCaLtkcXuO5GA8lxWyA7Q
	 vg2TYgb9jptwLZeDyrDBDRIuZjtJ2kYu/t47HCJtHHxemuOfcjLL5+W4A85YAWDlgzcAP
	 I/wpbuf07IG4tpHxunMyWxlF3yYiFs5dgfawfsUNybarYRUkRgz5TJFvOdDFuIyVYi5T+
	 UVNbxKusfq3EotdNCZEs+nymk4d4jQkcSNeDBk0F1GQTaBZRht5swj7SRqCNCddlhxNSb
	 qT8WPKmb7Q2xY1/NWncw+1EO9OYf1rGgLfV0EdhEM/EP3FlRXxUyZ3t9CfBlUWwm5UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=VjNVybqm;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815B2606A335;
	Mon, 21 Dec 2026 13:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815B2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=VjNVybqm
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b411027;
	Mon, 21 Dec 2026 21:31:03 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: stable@vger.kernel.org,
	gregkh@linuxfoundation.org,
	sashal@kernel.org
Cc: abelvesa@kernel.org,
	peng.fan@nxp.com,
	Frank.Li@nxp.com,
	shengjiu.wang@nxp.com,
	sboyd@kernel.org,
	jbrunet@baylibre.com,
	dan.carpenter@linaro.org,
	johan@kernel.org,
	dakr@kernel.org,
	rafael@kernel.org,
	driver-core@lists.linux.dev,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH 6.12.y 3/4] driver core: auxiliary bus: fix OF node leak
Date: Mon, 21 Dec 2026 21:30:55 +0800
Message-ID: <20261221133056.1013075-4-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
References: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa298cc6bac03a1kunm3f6adaf1fd273
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHh5PVkwaQx1JSx5KT0tOT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0lCTU
	tKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=VjNVybqmnZ62Xnsla+UmzjMoMu7uS6qSW/20MzW5wSJhc+ybFm3eCGVhUMMZJ7uoq15WoXM1lgSNXigPeA2QP9JSXrXd35n7MgAJU0uYVg4I6e2n7xI/YtBNdofhSH6kPupz6mcVcKACb6NiTGvZA0KpNVYNgBgHoOuwms/f1jQ=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=DT9v8k8LAAImTYXLyX/MMpYdXMHs8sgZVqTd4yGX2KQ=;
	h=date:mime-version:subject:message-id:from;

From: Johan Hovold <johan@kernel.org>

commit 6beb4ec0f9fdff4c4c6eb8ed8654fe8396c2b6e0 upstream.

Make sure to drop the OF node reference taken when creating an auxiliary
device using auxiliary_device_create() when the device is later
released.

Fixes: eaa0d30216c1 ("driver core: auxiliary bus: add device creation helpers")
Cc: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Johan Hovold <johan@kernel.org>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Link: https://lore.kernel.org/r/20250708084654.15145-1-johan@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/base/auxiliary.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/base/auxiliary.c b/drivers/base/auxiliary.c
index 9c86b6db30c5..5f2a4d076b11 100644
--- a/drivers/base/auxiliary.c
+++ b/drivers/base/auxiliary.c
@@ -418,6 +418,7 @@ static void auxiliary_device_release(struct device *dev)
 {
 	struct auxiliary_device *auxdev = to_auxiliary_dev(dev);
 
+	of_node_put(dev->of_node);
 	kfree(auxdev);
 }
 
@@ -454,6 +455,7 @@ struct auxiliary_device *auxiliary_device_create(struct device *dev,
 
 	ret = auxiliary_device_init(auxdev);
 	if (ret) {
+		of_node_put(auxdev->dev.of_node);
 		kfree(auxdev);
 		return NULL;
 	}
-- 
2.43.0

