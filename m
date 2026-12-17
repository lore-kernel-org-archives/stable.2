Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521248;
	b=MwTfdh2ob564o1j40RA1cktd1lpMolvhAvo+rL1qZ3VA/Y+EAIPNoswZFLAmMh/xL6DG
	 8Nn0LXAaS4SlXW/DBgdinaKrKnflLKjdnEbwHEXVqK4TGJ+mz5ohziFMUzsiKZ6c2bcDn
	 FmPzjbeu8jFzD/vUrVLfxw9vE9StbzLAb4dZEFKudKjeI+gf4DrCnxJEMn/Tr92Zn5CKm
	 ewpKue/A0defYpCL/5o5kBake/wRxxrDlQhzTpt8ogXeMIuvsXhGiYOOx7Rqe0r8gdHMP
	 kSEmCf2qmZQvJ8HDweWtrnbZN5tDFWp/nyv63bsPbswx+spb3TwDoqz6djgVrLaRNNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521248;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BPzwF35e3dBuQmoJVZejB3YpzKkgYyMDShkyilNeR04=;
	b=QGaEKHJdO1WjAlIaY2KMi3B6lEAt3pL7BwjVUX0JCDFXtAHdExn9dOJaVPhchc4/ghtb
	 AD10p68iU6efPdC5TsoQVJ0aTgxOD3ejm5PW1jeMjyXo1rmDVHDvKGC3D7A/L0vwbeNzK
	 UV8uvkswX/qwL01COB5lcoNf09dLJdX6NQKZ7CeGio8PeGXgEWeYX8bwHM5FbfTJu+T8J
	 vdcAZxkszqLgc26liU84YGW5HqBdIaLiJainODrNXrb5wpMXbiEp2VZ49dVOYb0Xcxu3+
	 ktJc8L9PcpybLPs4Fz+kUIPK/X5Jpvdwz9fP7YwJe77eKx5Y8QgIqU9wmKLIWvV5ctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LP/ABCNb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE1B606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LP/ABCNb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4425A1F000D9;
	Thu, 17 Dec 2026 15:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521247;
	bh=BPzwF35e3dBuQmoJVZejB3YpzKkgYyMDShkyilNeR04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LP/ABCNbb4sMCv/SO9jB9m9qjRqJWVVT5cwqfpxMhXHw2XbVz5HqWNycrA6JamRmB
	 igITcPSIRVt/2ZkNo4bodug2P1DsTIqLJyylP5GlMpee6A4AHyN7jQqYreL5xDRXA2
	 +axBMgc7aJPk86R2oPlUcafXYjSL4uzWwiHswTDAwdW6NEBAK608GRxoFO/2OVbDTk
	 Du+MsjPm4ehv4XaRkVmTnWhrLu+QXsB0xMoOQGZkcAL2R1vFC+nPEV1I0PwSKBhIaj
	 C4DeK6H0+iYt9uDY+uRj3qDi2ZR7KiGXC5XwooXswOBODpCLJw02mtn1GEfqa3dSUm
	 5dKpARiBX2C4g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] nvmem: retain the provider node until device release
Date: Thu, 17 Dec 2026 10:27:26 -0500
Message-ID: <20261217152649.3136727-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121657-curse-parasitic-3663@gregkh>
References: <2026121657-curse-parasitic-3663@gregkh>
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
[ sashal: Adjusted context for the existing nvmem_release() layout and config->no_of_node check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 788111fb3495e..60e9854482400 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -399,6 +399,7 @@ static void nvmem_release(struct device *dev)
 
 	ida_free(&nvmem_ida, nvmem->id);
 	gpiod_put(nvmem->wp_gpio);
+	of_node_put(nvmem->dev.of_node);
 	kfree(nvmem);
 }
 
@@ -846,9 +847,9 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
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

