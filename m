Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933254;
	b=yUW+5WnB8NSJUezxeukvvcbeQK6McqSNG5dgyIv0OcI63Xa7V2tEbT2QX9QMYBKqQOHa
	 KRn6yKES+pt065QoVqctQuqe0YrY9gp7J6zSZi2DHsSLfre4hNNtf/TcE/1fllf6bigNY
	 9sS/GixnoRJlx8KBfqj7iy5gF6GO0sAAqRpmoOsocC50SnIW8XolMXWBsciSnAtd5/S65
	 cc8qmVPwdga6vDm31IrLYBOj6LTQZEPFmtt8FakfNTEfD98ZyiPzqMiNBIDRdzM4Os90v
	 sBwGSEZ1EX3zICV3j3aO9lqjJeIW7EMH/AzdrbodYWDyuzeLWlddzN4GHmyPCC7ZmJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0iJ+cr5pOb4grl4XPKKbIwCtILXC2g5e4f7tSkzLzh0=;
	b=zeGgfrS3jjgxSOt701eLte+ISdullma7YHxFSjzRo0oOTWJ52IYj8H8WSar7ol7y+YIl
	 1F8ISH91SCTXcOoGTlvfQWwNqAp2WInLO6aZxgYYlzoheRBSUqXhBZwW5beywLZ1qmLI4
	 eRGkbhj6cYXZUOA1ApzRZzUH399HPM0L2TAesDLIf6njyCBHkK6E28DGmnuL2l2K7s+d7
	 ABjsQ3IK9UsZOGtioVt8pUME+dzLeoGWgDB7vkzmrx1ckieu7OeNCkUfpDZ2dwH6n0inY
	 jOWCW9su9azgUhQdQ7zof8rent9g/nkBfv5WjJ+v1rqkl6niQClq91P7FiGp8RmvxYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEs2w39A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76801606A682;
	Thu, 10 Dec 2026 20:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEs2w39A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968261F00A04;
	Thu, 10 Dec 2026 20:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933254;
	bh=0iJ+cr5pOb4grl4XPKKbIwCtILXC2g5e4f7tSkzLzh0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bEs2w39ApqE6NN5KHNNZMAjl/X06B43kix8HHq6bei9+nG9maSQfISObClzU6SNus
	 7btC0Q//Fe5Prbi/dMYhJz+EgZvc4PYrLbUAAiIeac6FA6UUtbnUZP+307KC81/vRu
	 6r+VMzDD2Nh6J8RhEe5m8uJF/ZdaDN0QCllY/rEgqkk3KdorlDbqHco9QVyZcKXvH0
	 +jPDVIP04HLNqePBhYThA9FbX1W/xIixaDBeubuSn9fLQIfMoBOI1sVF6qz8/4wGyi
	 z6w3gaS6Vpp5xPB7OaHN/bd4a4sPi0N7SRFJMGQu9D/F8Jt17SOlTtkIuwDRPadURD
	 M9m2wVN+1a9lA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Peter Pearse <peter.pearse@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Joachim Eastwood <manabian@gmail.com>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 01/11] dmaengine: pl08x: Defer OF DMA controller registration until slave setup
Date: Thu, 10 Dec 2026 20:06:03 +0000
Message-ID: <20261210200719.3541000-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200719.3541000-1-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/dma/amba-pl08x.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/dma/amba-pl08x.c b/drivers/dma/amba-pl08x.c
index e2bc7d5b2f31..060b457366cc 100644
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
+		if (np) {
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
2.56.1.987.g2ec0ab4260-goog

