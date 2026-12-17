Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520972;
	b=LWVtpcrDduZVKg/8hyoGdmmmp874fQY+zZZxCVZrN7LGonsrsuVfyqWgRroWTf5ATllC
	 e/iVgPcDZOxjF/B+MAJN6kIXzwmj+BDsFfQh+oJxiAGBNGWhjytaED1YTmL+pSNrMP0mz
	 FooXOItAOleCAOhr+hq9DRUJxh0VamWoOWSmFc71sMSikBSIUfNr270e8jGWclaI2da/F
	 yq2yRwcxjoUdKUEBfENbF/subS/piyxA+HoUuzmMdkH0Th/Pk1Ht8pVoeDzY012XiDwO2
	 PUcBu3bEFKBG5Bnba/4EucENsncgfYmbL3Bw3A1W+K6B+wCcBDgjkQrZN/m3vbaXqFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pP4bCGyYFyROh/vfIh0Cs1ftLbt5ttyBv7RrvtOqb90=;
	b=Cpev7WwkU+6AcUMs/C+ApcvK4Ll7ntDASDjSP5N8tKA6cQVltxcAF5yWzMOzyJmqc/3X
	 sd2QIiY/VleOMwYkUT2EYHTVRcBTlvSp1NLMyLUxGDheKdHVK4hwlyyVz3cHXNT8MkUF9
	 C9xNeZy3Lw6ON6WEeoe7/t/ckmGUge9Rf2ESTeReTKpLP1AJmgbmFzRZ+RoJ1cUK76NIP
	 ZDzq3o1JutPXrh/0UUixWc8LZ2LGlxCQIMq56eq+YGwJXAhATY5eDaUKLRpsE434iDrOK
	 tiWrpvsAoKhts8FuI7HhIXj0ZZLzCTDe3dx+NFPZfWWdS5xUbCPXjoLdGAZ+PSBmWBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCmeZJ4M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B72606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCmeZJ4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 232201F000D9;
	Thu, 17 Dec 2026 15:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520971;
	bh=pP4bCGyYFyROh/vfIh0Cs1ftLbt5ttyBv7RrvtOqb90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZCmeZJ4Ms9Dpf6hEML0TBAwQM1A2LEBafXVtEUrBnsIB9ycXnI5az92coILqqleRu
	 vVFy9o/0DvsepuB23cHheX9DjTmX/DUa1dJT50d4UpRbApIjS9ilODR83OBLxx7WkM
	 D/zNb7012sCaavHgURXgRyPAVMNXtx/lucIXkRczhIOO98k6w3o6D6iZjh9H6U/2xa
	 HE7cwiUcOXD6kKgVrdBgXRe0aFu+WXSwXIHcLDa1Mb6vkNuH/JEhrThu9Rn19z/Jtd
	 iyutE3cyTqsB9e9BuZN9Kekn/JeNcTsjIontauLBtDdyFogRA5tVkuZxIR/Cead8kc
	 Ciat/I+ZRk+vg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] nvmem: retain the provider node until device release
Date: Thu, 17 Dec 2026 10:22:50 -0500
Message-ID: <20261217152206.3130868-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121657-brewery-kosher-92f0@gregkh>
References: <2026121657-brewery-kosher-92f0@gregkh>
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
[ sashal: placed of_node_put() immediately after gpiod_put() instead of ida_free() in nvmem_release() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index c2c404c47d2c7..0e2d70b57b1ff 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -527,6 +527,7 @@ static void nvmem_release(struct device *dev)
 
 	ida_free(&nvmem_ida, nvmem->id);
 	gpiod_put(nvmem->wp_gpio);
+	of_node_put(nvmem->dev.of_node);
 	kfree(nvmem);
 }
 
@@ -968,9 +969,9 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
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

