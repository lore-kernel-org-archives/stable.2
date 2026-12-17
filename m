Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514701;
	b=xd8KM87OuijdWTFSHD89ZiH1C0Ma1dme0MbxXQIlitWRzku8klXIBPb7JxnGDqD8d20i
	 KVD8l/b8/bQ9IZaZyvzjSAWKtu3xjS5j/qpmFB+O6CzVqDk2ntuuwGwr3VgRbFX/u4xb6
	 Kiv65oO9LMI8WfLgvrCNs62E6Zfb2kWOnK17IwI4EH0aCNMey0Olv8CRDYP6GnBy8pLTC
	 kRU9gJKz/n//p9Wrh8b25wtvN3/kFvaddrrWmiG7v7c/PwNvL7Jq5aloAsOHiD2Ebvybg
	 aMF4yzlAGYMTX7rbqJRmMvRk8TgLfpdqGOogBLaj5KkDPoJncF6i5ESdh5wrJWUOTNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uqOwy2uruyX1D9MNmSy+ngcguaAV0V9qrMshNeAMWEA=;
	b=4zMRKDBz4rx9pO59/pFuP6BOa/wO9DQikbNogD8z4rvY8uNWAgGhC91UumZxVbKz30Ee
	 mJxsT7fCZFuFhgyYqvSA0fmMz/XRn/NBuay6RIH6MJ2ZInp2K0OvtP6/e403XyTvRWnPM
	 Wfq89jCzD6SVXcTDrO9dYMyoZabEWp8rOeWFUxbyvvcKhlNT5Ik64PHZl51j2ity1agIG
	 L3GGzphnO7ajB4MOBelaaiPKF06Rdn6qkx3zFE7in+skDeO3ngR3pigThnSgymVtVWB5O
	 w41lgabtCZhd2USQkY7BGpfjCSaqhowLRUOShx8bCIlkbVH6t4iPZer15fSKoC+M6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9nyl4zb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D22606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9nyl4zb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23C2A1F00936;
	Thu, 17 Dec 2026 13:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514700;
	bh=uqOwy2uruyX1D9MNmSy+ngcguaAV0V9qrMshNeAMWEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g9nyl4zb7kOI7tS0B5gas1B8IxvjyL1Tb5BEd0S3tLtm6GFw4+nC38M7Zob/M3gXk
	 UkjZd2I5ldEJmm6jMez5R57MMBU6qRqmRM3HC+pgYw8i3rOJ7mhdyhIZFdI6W2FP7c
	 fMWikHgOuGYslGoMAgzROnB7RbADwUB2UKZJovh9wWmaVCOd661emkSB9TtS52Pyy+
	 qvDK7GYOoTpCd/9VsHC56RLG3CINiw+KrSM1KK5iqRbpymHTXMZU/ZGDFmShHIxOx0
	 lmL6Kc050BXKHAviL3AQFHTDz5L1XPONDfqkcXtTe2QMnR2rvyckFPq+Ey4IFc6UWc
	 cEpxUhc42gOZA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] Input: pinephone-keyboard - use devm_regulator_get_enable()
Date: Thu, 17 Dec 2026 08:38:18 -0500
Message-ID: <20261217133757.2814593-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121651-snitch-pulverize-15b0@gregkh>
References: <2026121651-snitch-pulverize-15b0@gregkh>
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

From: Christophe JAILLET <christophe.jaillet@wanadoo.fr>

[ Upstream commit 3ce6e06202b49802e8e0c4c8858717f534a308d0 ]

Use devm_regulator_get_enable() instead of hand writing it. It saves some
line of code.

Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
Link: https://lore.kernel.org/r/78d7a4719ed7c372a7aa62afb66d4f1561799b5f.1686985515.git.christophe.jaillet@wanadoo.fr
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Stable-dep-of: 7b4177c6edc8 ("Input: pinephone-keyboard - fix firmware node reference leak")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/keyboard/pinephone-keyboard.c | 20 +-------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/drivers/input/keyboard/pinephone-keyboard.c b/drivers/input/keyboard/pinephone-keyboard.c
index 0401c316f39a9..3054f34c3c4cb 100644
--- a/drivers/input/keyboard/pinephone-keyboard.c
+++ b/drivers/input/keyboard/pinephone-keyboard.c
@@ -318,40 +318,22 @@ static void ppkb_close(struct input_dev *input)
 	ppkb_set_scan(client, false);
 }
 
-static void ppkb_regulator_disable(void *regulator)
-{
-	regulator_disable(regulator);
-}
-
 static int ppkb_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
 	unsigned int phys_rows, phys_cols;
 	struct pinephone_keyboard *ppkb;
-	struct regulator *vbat_supply;
 	u8 info[PPKB_MATRIX_SIZE + 1];
 	struct device_node *i2c_bus;
 	int ret;
 	int error;
 
-	vbat_supply = devm_regulator_get(dev, "vbat");
-	error = PTR_ERR_OR_ZERO(vbat_supply);
+	error = devm_regulator_get_enable(dev, "vbat");
 	if (error) {
 		dev_err(dev, "Failed to get VBAT supply: %d\n", error);
 		return error;
 	}
 
-	error = regulator_enable(vbat_supply);
-	if (error) {
-		dev_err(dev, "Failed to enable VBAT: %d\n", error);
-		return error;
-	}
-
-	error = devm_add_action_or_reset(dev, ppkb_regulator_disable,
-					 vbat_supply);
-	if (error)
-		return error;
-
 	ret = i2c_smbus_read_i2c_block_data(client, 0, sizeof(info), info);
 	if (ret != sizeof(info)) {
 		error = ret < 0 ? ret : -EIO;
-- 
2.53.0

