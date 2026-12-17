Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534602;
	b=yKUKSjRvv+dZwkZdUu7z0+OVghaXEYcq6uHG34m5s/80JR7cb+5W4CCuW6hWLWJfJmEe
	 umcdlOhVge/9WRAJocLiSlNlcifffx4/pPVHZ3zQx1s6utJhhmBI/WKxGxJxVgL23TFV6
	 YO6223bLtwPxoTX1G1qeAURunqEtBaZVxYRWUaeoYnjjNDhH+jNm18fIOpItMA8BGaSPS
	 JYO2VY8V7nuqDTRw8q/jYS0SQe3IYyCKoRjcvGq6vpxA+kpvgexLm2RWV4DIN0D8np+SF
	 7oOnnG5IGmjpF5xXhpB8tljW9d3ZyUhHjvyQ1vLG3VxsrUgQ/zCx9B6qLbmaFJhs9aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vbhYVFyq+CiSJlI2EaTDVVPQ/Bff7PkZFljeapO+x/U=;
	b=5jzSSaXmF+UN9HfChWWOMHYorzGuYspllfQ+B4w4x3Z8CJTNjX7JvlMQ9Ntnn6phT+w+
	 rnj5poSn+Xtvg42g5uy3uQ9VFU85rPdhUxxVPOHtiQcq7jzmVb5rArpTH0KTeRYblmGce
	 JECEIp+ngVq16KzIC55dXt5u3oyCyD5cTCXzrOuTHlXPLD6X3xXUKM0rEQOgkezSDhMoy
	 KC10uTh+ta2qV6xAsRE+WsVvrVysJDbCNCXtC+vTUdtTxMZUre97E+AE4HOduzJniHTzJ
	 GwSBwCPdD7R4eSXypeGxDybpjQasWj0T6UP+sOMNT/YyBFI9HVACqKeG8xN9QiBZFLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8SYiBCI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9148F606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8SYiBCI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34BA41F000D9;
	Thu, 17 Dec 2026 19:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534601;
	bh=vbhYVFyq+CiSJlI2EaTDVVPQ/Bff7PkZFljeapO+x/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O8SYiBCIwgILiPSna6dBb2K3+SHL+D1aHhq+FsNr9Obsvhyl85MaHBkx+ngeEEIaL
	 WsZHDBc8rJAvw1UPDSQdnJmt3KJU4FaOuacvELh3KLEiQ8XyAY2o4/W7uif1Hi5jEM
	 PAu3KF6qsMe8B2ySeXb03UsLMcrWszZEorf6NbGw9c4aszi6h8u7TmCjP8CoyYF5J9
	 OIWLY9Awx3HbSa8ZRWMbePuNwUzBQR6wIU5BYeeXrMGKyjqRuIcNRa3u8mNVirQzTR
	 SUpOgO+zYHHNO0s8c0pnUsvDNb12g9zBFbKIRUE9w9x2gytz0Bl2EZIGIjm2PJ7QVC
	 CisgsDiLN965g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yuho Choi <oss.patchbox@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak
Date: Thu, 17 Dec 2026 14:10:00 -0500
Message-ID: <20261217190948.3709317-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121650-patriarch-rival-06d5@gregkh>
References: <2026121650-patriarch-rival-06d5@gregkh>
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

From: Yuho Choi <oss.patchbox@gmail.com>

[ Upstream commit 81b7efb1926f9a21cac85d906481830b9bb072db ]

rcar_sysc_pd_init() checks whether the device tree has a
"renesas,cpg-mstp-clocks" node by storing the result of
of_find_compatible_node() in the bool has_cpg_mstp. The returned node
has its reference count raised, and the reference is lost when the
pointer is converted to a bool. rcar_sysc_pd_init() runs once as an
early initcall, so this leaks a single reference at boot.

Keep the node in a local variable and put it after the check.

Fixes: 1c8c77f52d10 ("soc: renesas: rcar-sysc: Enable Clock Domain for I/O devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/renesas/rcar-sysc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/renesas/rcar-sysc.c b/drivers/soc/renesas/rcar-sysc.c
index b0a80de34c988..900523186b3f3 100644
--- a/drivers/soc/renesas/rcar-sysc.c
+++ b/drivers/soc/renesas/rcar-sysc.c
@@ -350,7 +350,7 @@ static int __init rcar_sysc_pd_init(void)
 	const struct rcar_sysc_info *info;
 	const struct of_device_id *match;
 	struct rcar_pm_domains *domains;
-	struct device_node *np;
+	struct device_node *np, *cpg_np;
 	void __iomem *base;
 	unsigned int i;
 	int error;
@@ -367,8 +367,9 @@ static int __init rcar_sysc_pd_init(void)
 			goto out_put;
 	}
 
-	has_cpg_mstp = of_find_compatible_node(NULL, NULL,
-					       "renesas,cpg-mstp-clocks");
+	cpg_np = of_find_compatible_node(NULL, NULL, "renesas,cpg-mstp-clocks");
+	has_cpg_mstp = cpg_np;
+	of_node_put(cpg_np);
 
 	base = of_iomap(np, 0);
 	if (!base) {
-- 
2.53.0

