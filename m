Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448216;
	b=uy+tWBxO4MWTCYGdiJyuwVl+FxfHWyMNb9a1vAeLyKwUkexm2wJLQnZ3muUp57eCCWup
	 vvK8JD47ZuWjbQ0FgajVNXQRnineXXeOURYsF4rZzA0YgQxaBNdrzk12GkW/ShaXI6uTj
	 Ql7U00fspePnsRkUEdva262xp9hNNWaIdWmfodsJviA0DfPgRHEa8BdAyc6/TL+3TL1gT
	 5xvElTSiaJBfVdWfTCXUPP9yD3k8Vki5dnuml0M5CejOok/t8jQPuUgAJIpVSdOzjZqcN
	 VuXqFRH9B5H3VSkrMuqUm82a2fZmVILNucFj6S2wyiNKlQoUBzMIWlQLhlcHI20JiHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NFgLGsN7QJmRvzRsM/8Qc8G/LMq59nUro8qboI7j8Wo=;
	b=jhgy86jjKcwmdnHkKV0yJk+Nv7KDLnNwERx9fsbIiDzAdsCuQj4p/jheKCNXLOm/+Tdb
	 ujbnmRLkZ0LrOVmibdaezL9Mi6K078w6GgqSDb5JiUvswir+HTdP4Ctu7TigFuK2M7e/4
	 0ob1SP+6PR1s1zQA+Z/38L1CEYFWbHSkriDadvj868suO6gV0BSPBtMkl2LG/6IT5IH0n
	 3Zbzr8Qryu0fJyMVc8LiV8VYfyyFIyseFzOes7Lf1YXhA0ZJG0ZHEr8V9U6Kox0aEL8so
	 TxA8H2S/RcxOABHpzF/WoXS4gNxuHfSO7giEqqTS4YZsn7f8Sk76Q4a4MG3xQwUmj3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="osOEsOH/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B72606A31D;
	Wed, 16 Dec 2026 19:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osOEsOH/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38D11F01562;
	Wed, 16 Dec 2026 19:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448216;
	bh=NFgLGsN7QJmRvzRsM/8Qc8G/LMq59nUro8qboI7j8Wo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=osOEsOH/jZxlElwDuwz0ty0+wmoqNsu7nLTXtV2KxgarNmSIwKcQssoltRePuY6Uv
	 5CcCoqOox7ViVkvLn4mZPyYSe57Z3v3TJ1sspvl/NDbuE945+XasM6IUv/j5igE1El
	 1RrDs0N0SU+MKy9F6i5bvIg19FyCTV+Wtp6OUFpkJ4TRYzg74rJUK6c2zchfbBh7fU
	 YHvIZ2XPPWcwb8l3oAv+DH3VyWX3cznK3tCLBU2a6ftuMdB7G820teAfO720Qvw/Ze
	 Vqv3Ug43rYsOLkOme14H9tdr568mM0xYJIe8KUx/RGMo4TilYixEpbiyWle4QARfvG
	 S6ie/U3d2jzeQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Peter Pearse <peter.pearse@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Joachim Eastwood <manabian@gmail.com>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v4 1/8] dmaengine: pl08x: Defer OF DMA controller registration until slave setup
Date: Wed, 16 Dec 2026 19:09:04 +0000
Message-ID: <20261216191002.2963792-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216191002.2963792-1-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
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

pl08x_of_probe() registers the controller with
of_dma_controller_register() before pl08x_dma_init_virtual_channels()
initialises the slave channels list and before
dma_async_device_register() registers the slave DMA device, and
pl08x_probe() does not unregister the OF DMA controller if subsequent
initialisation fails.

Move of_dma_controller_register() after dma_async_device_register() for
the slave device and unwind slave device registration if OF controller
registration fails.

Fixes: aa4734da6674 ("dmaengine: pl08x: support dt channel assignment")
Closes: https://sashiko.dev/#/bug/linux-4e233fb9-3b0c-4442-b601-c6706c9f5aba
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Fold Reviewed-by from Frank Li
 - Keep Linus Walleij's v2 Reviewed-by dropped following the v3 guard change
 - Rebase onto latest linux-next (no functional change)

v2 => v3:
 - Guard pl08x_of_register() with !dev_get_platdata(&adev->dev) && np so
   DT platforms using OF_DEV_AUXDATA platform data are unaffected

v1 => v2:
 - No changes

 drivers/dma/amba-pl08x.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/dma/amba-pl08x.c b/drivers/dma/amba-pl08x.c
index e2bc7d5b2f31..3ba5ec5dada3 100644
--- a/drivers/dma/amba-pl08x.c
+++ b/drivers/dma/amba-pl08x.c
@@ -2676,6 +2676,12 @@ static int pl08x_of_probe(struct amba_device *adev,
 
 	pl08x->pd = pd;
 
+	return 0;
+}
+
+static int pl08x_of_register(struct amba_device *adev,
+			     struct pl08x_driver_data *pl08x)
+{
 	return of_dma_controller_register(adev->dev.of_node, pl08x_of_xlate,
 					  pl08x);
 }
@@ -2686,6 +2692,12 @@ static inline int pl08x_of_probe(struct amba_device *adev,
 {
 	return -EINVAL;
 }
+
+static inline int pl08x_of_register(struct amba_device *adev,
+				    struct pl08x_driver_data *pl08x)
+{
+	return 0;
+}
 #endif
 
 static int pl08x_probe(struct amba_device *adev, const struct amba_id *id)
@@ -2942,6 +2954,15 @@ static int pl08x_probe(struct amba_device *adev, const struct amba_id *id)
 			__func__, ret);
 			goto out_no_slave_reg;
 		}
+		if (!dev_get_platdata(&adev->dev) && np) {
+			ret = pl08x_of_register(adev, pl08x);
+			if (ret) {
+				dev_warn(&pl08x->adev->dev,
+					 "%s failed to register OF DMA controller - %d\n",
+					 __func__, ret);
+				goto out_no_of_dma;
+			}
+		}
 	}
 
 	amba_set_drvdata(adev, pl08x);
@@ -2952,6 +2973,8 @@ static int pl08x_probe(struct amba_device *adev, const struct amba_id *id)
 
 	return 0;
 
+out_no_of_dma:
+	dma_async_device_unregister(&pl08x->slave);
 out_no_slave_reg:
 	dma_async_device_unregister(&pl08x->memcpy);
 out_no_memcpy_reg:
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

