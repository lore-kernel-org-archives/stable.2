Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521469;
	b=lahJW+F7vORBFSRbYdW/uMpQgJkVcvN3Z0sDy1PHQvk6Xqx70+EU7L4B82pcwfpzU8Ym
	 haymT5u+5oRc4PxwpCQsvKuAzNpk5SbukIcZOdnC0e/smoG5mpeenDL4V4EppngYFa/ws
	 RCoFutVdE3ZpbQ2l40M7/8s26VefMfpS9YDhJxo7xTIiynYBi6tIPnzdJ0VQRTlpYf7Wp
	 PMdjn7VleuEeTOC82oKpMjfAzDMARK7+1RTQSW/INdNoBSWiZzIK/yNu8Gz+VeKyduev/
	 2ozr0S4cfHtTOMoulPL9/TDPVx072siH9kyHr15rKld29gXljDP6+99tiqz3zr2bMzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6HcM/d7lqgybJ27hmuO5mriTaCR2p+fvEzrxtF7rm/E=;
	b=Sq35qtaCfU8pB6ylRKIQHaEwrh2aIJlUGZ/jWlHvlXFf1X0zj238jntGocA6c076Gk8k
	 QRvE2CPum4Uh71HxrHhf9tvqvUUvoQQDtz1gSxEeDxRua1FF4NgeQlwMb8Ajhox68vGo1
	 BdyZp+5PuG6UpbSDXCHmozX+joXldA22Zz1pvBOX6gB0kjtvndfSkQCmKbi95amoCDPDT
	 76otz9y42hDMJlTa6iFB+Lk5zvb09u+T8s9bQGaNjqs+kS9tdhg7hC2oPEmPes9rmUIJU
	 QwiiiEBgCpchur2P3cRvau0v03tgl01IOp5sYLft3hgJgFhZQ5CBec0Vftn8zgOffbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9KDEBtt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78D2606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9KDEBtt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319FC1F000D9;
	Thu, 17 Dec 2026 15:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521468;
	bh=6HcM/d7lqgybJ27hmuO5mriTaCR2p+fvEzrxtF7rm/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P9KDEBttzDusRWz4DwQR/kinYQImJmdmmTQAYzr1Wwxn+10AWcIftlkp2PVIb73PL
	 JwEiLh0oFmWq2cntJRrUQJQQeOg0MugrhG/JeeRVG+EfRw/TNHFYiT+Cab8htB+wlJ
	 16bE56es6W4nnJWf3wx+mQFs1X4Mb0TFKFfN3FBj50voRmQSX8usUoKWXuQ1sbwukC
	 oBs7dHXXGvDJ56LrGHykgQFgE4HuushZC7ZqacLaC0zXm/XvEaWy+qITfgXi1mSots
	 NN+LDgWJBG4HL0Wc+buNjme+qVeQ2HF2flNQ0aiQSM5rJ75/AAitJ+E1IKlYM1/gB+
	 Lj2YGv/8x5ZIw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] nvmem: retain the provider node until device release
Date: Thu, 17 Dec 2026 10:31:07 -0500
Message-ID: <20261217153029.3155194-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121658-gamma-unsalted-6828@gregkh>
References: <2026121658-gamma-unsalted-6828@gregkh>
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
[ sashal: Preserved the existing !config->no_of_node guard around device_set_of_node_from_dev(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index a3ab4829d1867..fb5cdcd9e3a00 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -417,6 +417,7 @@ static void nvmem_release(struct device *dev)
 
 	ida_free(&nvmem_ida, nvmem->id);
 	gpiod_put(nvmem->wp_gpio);
+	of_node_put(nvmem->dev.of_node);
 	kfree(nvmem);
 }
 
@@ -804,9 +805,9 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	nvmem->keepout = config->keepout;
 	nvmem->nkeepout = config->nkeepout;
 	if (config->of_node)
-		nvmem->dev.of_node = config->of_node;
+		nvmem->dev.of_node = of_node_get(config->of_node);
 	else if (!config->no_of_node)
-		nvmem->dev.of_node = config->dev->of_node;
+		device_set_of_node_from_dev(&nvmem->dev, config->dev);
 
 	switch (config->id) {
 	case NVMEM_DEVID_NONE:
-- 
2.53.0

