Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715705;
	b=VcISJwHcxB+8iSiO3n4zMux9paPG9IcAnzuCZE+pGgu6zqDczsbxDc19VjavogqvYShs
	 X5KcjL0Dgsp9GxBnbCP4XboCgMnvI4g9OFzx4kGFLhLaDUKjbPqqKMuMWZw/OYLeM4oaC
	 Ackz6LLFXm4GRw93oYTUxYarKXYrmbGJWCZWWKYkkyY+akDYrF2QKxkBJJJPbZ2OcAvq0
	 zpxLt/y+DNq3vrll39oXac1WW1XFwH3MWnS34gVy9MPc6H/WymwSJpJCUiaGvHmJZSO28
	 eK/D7qZVY70BUosSCJX3pLi/KzBD92JowA6XUKFsABlSe6Mu3UmchBcSS4bDxfhBGJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dQGnNZjUnhvugIA8+ReR2XBwspTENKE/i+KWSVnoBOE=;
	b=0fI5CQL+TBDDP//lawaCjdceyi+RrIpzDJPRh3jefxaJJc05hLiLvi8B+52It1dJL0HU
	 ouiA/h2zqVRbPpYv9qui5vau7kTR5STpLTV3Ip0JWzb4qUYrFm5XqwxkJPgETlyWLo55R
	 QDFHHcr2Yol71IvInXQH5TA3Gfx/HDP4ONQr8c9EwfKSaSVc5G0J7rBxAY4AyFA496x7c
	 LRL5141+WC0kxIPcfaaE1gKp7VJkyDoppjMU3+G12H6rR5bmQo7HyOmqRbHlWnHeyaCSB
	 eO5clp8g3PsLKu7gl8oca5eaHuj30DAZRcI8pivhfymmWlWKnxdC2PaOtzuq5HPQFoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewcrHTTi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C02606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewcrHTTi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10E31F000D9;
	Sat, 19 Dec 2026 21:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797715705;
	bh=dQGnNZjUnhvugIA8+ReR2XBwspTENKE/i+KWSVnoBOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ewcrHTTiIdUtTOk5HM8A9K5mqeEOm8EhTjFgWHK9Os0ejDdeyIKNQbKiGqiJ/4dzE
	 FwjbLaF4EHJIR3sMAKIcOigNG83OX55qu36dfUXJCeZVCnQvyZsChfCi+Nm5BN3VEk
	 Y2ArPiu82RQ0qZUNS/5IMkPPs155teDwhkTMaU8Fpyk7fn/bLyxuyVpTaVNYKvA4x6
	 UL3IvqmkVIo8PQUtLC0Bw8ZoE5CNcJNRuyfCQQPJMP+1cLSPBIh3sdGwdJd2mU1CgR
	 QYVuu2AWnuoMDefcQJYfSfynhvmpA+wL4aG9lZatDSPtSrUxsT6rDq36iYxZHcrUjP
	 6F1fMrIGhEggg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Minase Ray <nemu1.2500.o.o@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] hwmon: (max6639) Fix NULL pointer dereference in suspend/resume
Date: Sat, 19 Dec 2026 16:28:23 -0500
Message-ID: <20261219212800.2312886-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121958-payphone-nappy-08e1@gregkh>
References: <2026121958-payphone-nappy-08e1@gregkh>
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

From: Minase Ray <nemu1.2500.o.o@gmail.com>

[ Upstream commit 4ed2256743af12f2f2912ab38e633c01078889ac ]

The suspend and resume callbacks get their data from the driver data of
the I2C client, but the driver never sets it. Registering the hwmon
device only sets the driver data of the hwmon class device. Both
callbacks therefore dereference a NULL pointer.

Set the client data in probe.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.
The Sashiko AI review had reported the same problem before.

Fixes: 4e2271ea2751 ("hwmon: (max6639) Add regulator support")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20260905134840.424E51F00A3D@smtp.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
Link: https://patch.msgid.link/20261215-hwmon-max6639-suspend-v1-1-a5c282e3a844@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Adjusted context for data->client assignment instead of regmap initialization. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/max6639.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hwmon/max6639.c b/drivers/hwmon/max6639.c
index 9b895402c80d3..a0a6e4b50e421 100644
--- a/drivers/hwmon/max6639.c
+++ b/drivers/hwmon/max6639.c
@@ -535,6 +535,8 @@ static int max6639_probe(struct i2c_client *client)
 	if (!data)
 		return -ENOMEM;
 
+	i2c_set_clientdata(client, data);
+
 	data->client = client;
 
 	data->reg = devm_regulator_get_optional(dev, "fan");
-- 
2.53.0

