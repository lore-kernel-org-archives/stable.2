Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514701;
	b=gkRYoLYRjg1fVm2kgCBniVpB6OewD/kZ800XYkW3EWh1fpjJ0yA2YH8STCjhO5+fWNI/
	 clO39TVTm6kwDj/W3hKjtV7cvMgPA7cC2DrYU6ut5iON9aL72bcIUHztkyqBMia1BBzwK
	 ByCxsgqFcqw7BEWxGiQNiAiZeUtlUk9nlCK4WypbGm84p2mhgaiAO/Wxbxt3tP4WCkLBX
	 hweIVHpBDXuywqyIt/CYr6jkbNLc9EsZ78EkQ9oivMYF9BgcvJB/D1W3IG+O4+ORGt1WB
	 j9H3WkKbnjLPivUEPnQlNHlTauOv4TYAIgbYiSmnsS6VoqnyPlXO4kW6xcwTu7YaSkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ddEGT1n4bk+7iMIrCKTn6Cqz4MxvoZmkdfbC5NXsY60=;
	b=ptem9KmKRnjVkosb54JPeXQYzYoROHVhqlGFyb5rCSyMIlUMkPe2eO9/ySUHtk0UEosv
	 wxu2jXmygnvXfi5HCO2z8hSsOfjHVLiv2DyLdwmoki4NgkOqgjobgc7a2HbbsnvMxuwKv
	 vPzAQliI2MDQsY8wlBKhX0Zkvd8oiggLUdm+MJ2PZBZ8uXcQYBQucrztFeC/pT4qIp3lN
	 9wMCSwOJjf21ayRQ91vuELcvzQRE+U6CTYbUIXlMsTW3zrokkbaKF0+c6/7MR0OyaVJWb
	 RuPgEU+Hjn9VQ/tFItTxKt5JgwkAB/VqZwIJKWT6kNpqsLxgc9UY1ycEz7lQqOhsNYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erXbwxel;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90AA606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erXbwxel
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85A71F01566;
	Thu, 17 Dec 2026 13:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514701;
	bh=ddEGT1n4bk+7iMIrCKTn6Cqz4MxvoZmkdfbC5NXsY60=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=erXbwxelHifayZyJhwMxsv4xdcsoBFGwHwXOZjUu+wVg2k+9tEVLL7mMNB472mq40
	 sYZbdIorXFkN9ZMf2V2keordZHlZyjCbxv0Bo6zZWSXpHdrOUA/1+cqMBkiZo5ta3N
	 BcwAjMrLrDOOWDda2Rkw2KqNLs0EmODXc1z5UOq7iORa5htQaiInU0I4aOICq6+DFn
	 cduiqOFynxgL+NqrBiwWZT9s5sry34LxnuA6OPg4+EzlZ9MuT2B0ApD5a1WQ93Haac
	 p89tDNP9p9z9XQerRF0n9DCJ5vyZaoL6TYfFuh1zGMlOo9V3aWiG1yKCMVvgyy4Asr
	 nXvveAJ6ckJeg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wentao Liang <vulab@iscas.ac.cn>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] Input: pinephone-keyboard - fix firmware node reference leak
Date: Thu, 17 Dec 2026 08:38:19 -0500
Message-ID: <20261217133757.2814593-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217133757.2814593-1-sashal@kernel.org>
References: <2026121651-snitch-pulverize-15b0@gregkh>
 <20261217133757.2814593-1-sashal@kernel.org>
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

From: Wentao Liang <vulab@iscas.ac.cn>

[ Upstream commit 7b4177c6edc89f3626798007704cb730d225fd94 ]

of_get_child_by_name() returns a reference which is stored in the
adapter's device but never released, leaking one reference on every
probe.

The adapter device needs its firmware node while it is registered, so keep
the reference for as long as the adapter lives: register the release as a
devres action before the adapter is added, so that it runs after the
adapter has been removed.

While here, use device_set_node() so that dev.fwnode and dev.of_node point
to the same node.

Fixes: 63c5eb157cfd ("Input: pinephone-keyboard - support the proxied I2C bus")
Reported-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Closes: https://lore.kernel.org/all/aqwBtYAcIiwSSMmK@google.com/
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20261106110332.422167-1-vulab@iscas.ac.cn
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/keyboard/pinephone-keyboard.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/input/keyboard/pinephone-keyboard.c b/drivers/input/keyboard/pinephone-keyboard.c
index 3054f34c3c4cb..e2e11ee209d05 100644
--- a/drivers/input/keyboard/pinephone-keyboard.c
+++ b/drivers/input/keyboard/pinephone-keyboard.c
@@ -318,13 +318,18 @@ static void ppkb_close(struct input_dev *input)
 	ppkb_set_scan(client, false);
 }
 
+static void ppkb_put_fwnode(void *data)
+{
+	fwnode_handle_put(data);
+}
+
 static int ppkb_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
 	unsigned int phys_rows, phys_cols;
 	struct pinephone_keyboard *ppkb;
 	u8 info[PPKB_MATRIX_SIZE + 1];
-	struct device_node *i2c_bus;
+	struct fwnode_handle *fwnode;
 	int ret;
 	int error;
 
@@ -372,15 +377,20 @@ static int ppkb_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, ppkb);
 
-	i2c_bus = of_get_child_by_name(dev->of_node, "i2c");
-	if (i2c_bus) {
+	fwnode = device_get_named_child_node(dev, "i2c");
+	if (fwnode) {
 		ppkb->adapter.owner = THIS_MODULE;
 		ppkb->adapter.algo = &ppkb_adap_algo;
 		ppkb->adapter.algo_data = client;
 		ppkb->adapter.dev.parent = dev;
-		ppkb->adapter.dev.of_node = i2c_bus;
 		strscpy(ppkb->adapter.name, DRV_NAME, sizeof(ppkb->adapter.name));
 
+		error = devm_add_action_or_reset(dev, ppkb_put_fwnode, fwnode);
+		if (error)
+			return error;
+
+		device_set_node(&ppkb->adapter.dev, fwnode);
+
 		error = devm_i2c_add_adapter(dev, &ppkb->adapter);
 		if (error) {
 			dev_err(dev, "Failed to add I2C adapter: %d\n", error);
-- 
2.53.0

