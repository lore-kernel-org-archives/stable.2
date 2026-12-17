Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520749;
	b=E/mvvY+ZXnNpU7+tKXbWA8CLuXYL/f/Khs7BG4RIPy4AJROT3BdQjZPgi/ybcveXUVd4
	 IKeB+yJz0KTKvvL802p/cMAhJl1SyHo3QRks3QjLahWY9ixOddQml1lxcGtAtdD8tP1Xz
	 nd2dkCW+Is7s6ycoKWiMZf5lUzRHJz4x7rP9jyBu7REw97IPL0bCfnDPu/na95CiDRndI
	 xVlEkGIfUZ9zRy39xPIPS1jsmLMeGMD4U5bw4g/go/H0RI0XZ46DSkWuXt6Mo2+p/DTDq
	 C0O3W2AoicjsvnfKakDsnmn2rcawXEoeGNSZH68HQSS7cdEAp7jeo3CibO/naQE3O6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mZe15ZAxp5KdVxuA84Q72rOtk5xDac3u6U9LSLsCgwI=;
	b=NZkxvyF2FGCTYGjpzNs8STxTHq/N16Er55O3Q0GdAK9pPCpgyP9PHQQFBE/8BifBIUi9
	 nE/RW6RphPD1/jcWUedQEYR/LhcX5AGGvr1yt6HwrXoFjOn0E62ydFWCNticC6G43g1Z6
	 V5XY47alxn7Rnlx5Yh97UnG3OWOx201uSpBOxrGY6285LBwWUvYD4vZDaOVjSx0Qc6Noc
	 P48B4S4k4+DBzUvIyyBL4q8CSKEpah36cueXSsTqQEXjlbCtedkP5Ls89uu95Mzn3Clzn
	 GWSnQwh5RtdU7DbVSVKHyq3YJ5Dd6fxFCmaw+LW3rujcBvK5KEx642jPUXBK0Lz7rrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1zambtb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C19A606A32F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1zambtb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4281F000D9;
	Thu, 17 Dec 2026 15:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520749;
	bh=mZe15ZAxp5KdVxuA84Q72rOtk5xDac3u6U9LSLsCgwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h1zambtbX2bqOxzqYdNVj1N5sr0XDUPdpAqt60A5T7EDP4ebz/Wtu5vyC81jHF/WW
	 efsicG+bLp2pgD5l8N5kHTLpiulv41s6jeivzxS+9/c05Qx+DGT1ZIVFXXfzyds8Xv
	 OE3MxDhEwoOy6TMDaUNW+PG/8KkEy4ghlt5+rbkdjLV46N+yeZKxBAO5ZyZGXVuJ17
	 Irp3D0pn9QT/220CUZQiN2hrfvmsJQ8FvIyYTiSdXA4cA/c4IDENYI/LojypjpIkcL
	 5nOEEW+1j6deWR0uC3qx1/BVJXtq3XDXGcCREkFL8h3GuBTwVAE7IRIOQ7hudnPCUu
	 sv1xGGZvuBlfA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] nvmem: retain the provider node until device release
Date: Thu, 17 Dec 2026 10:19:07 -0500
Message-ID: <20261217151838.3103064-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121656-poncho-cradle-bc47@gregkh>
References: <2026121656-poncho-cradle-bc47@gregkh>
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

From: James Hilliard <james.hilliard1@gmail.com>

[ Upstream commit 9ac1ad9f9554c88ddfddb29f268387a4314575f9 ]

An NVMEM device can outlive its provider after unregister. Take a
reference to the configured OF node, or reuse the provider device's node
when none is specified. Drop the reference in the device release path
so the node remains valid for the lifetime of the NVMEM device.

Fixes: 1333a6779501 ("nvmem: core: allow specifying of_node")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-4-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Adjusted context for the original location of nvmem_release() without SRCU or NVMEM cell cleanup. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 5e2e56e7258ed..51e6c323c8e84 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -537,6 +537,7 @@ static void nvmem_release(struct device *dev)
 
 	ida_free(&nvmem_ida, nvmem->id);
 	gpiod_put(nvmem->wp_gpio);
+	of_node_put(nvmem->dev.of_node);
 	kfree(nvmem);
 }
 
@@ -943,9 +944,9 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	nvmem->keepout = config->keepout;
 	nvmem->nkeepout = config->nkeepout;
 	if (config->of_node)
-		nvmem->dev.of_node = config->of_node;
+		nvmem->dev.of_node = of_node_get(config->of_node);
 	else
-		nvmem->dev.of_node = config->dev->of_node;
+		device_set_of_node_from_dev(&nvmem->dev, config->dev);
 
 	switch (config->id) {
 	case NVMEM_DEVID_NONE:
-- 
2.53.0

