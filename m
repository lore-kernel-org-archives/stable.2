Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714166;
	b=Yr6676YMcH06olpDQYkZD0ELJg1k5UeOjVbz/9isqUIVElboGaqyRsGAHYVYMgEDYnuB
	 H+0HE8R1l97VE4m0pYPOtGziGCJz6u3R/dZ+LffKMYbFccbLEFlSVWI7hn8aJ8eWzGXyW
	 zmFKI6geVnbdgboeTJcrSDoOiFkmEKV26qMM0mBTUbdeG1he7j4Uya4Hj4D98LtEg9lkw
	 O/hstEXdK2P3hOwOhTcX3jtsSVqluJPniqbaHjcuA624HYXfUxleOnW6cQyqFQl/p98Dx
	 Utd092/xXKf8aE4s2vllj+ekiQrl+cY6NNU5RJ1xp59j4cLf5zhfQiIGyrQ830XVY7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mgWyTJJf0ZsS4sLvLpDoYQX0ggnC6aX6wX3ujmNbDEY=;
	b=nVhDz3xka9uKTNemf4u4lxgsGAtADGszTQ8PRZjLLG6thLXQlQjq3dU4PA3Nv+aAuJ/a
	 xch8K/YoNCQWUm8oX9zNhUha6E0f5ZrF3PnaE+FHg6h8Ln5J2s7US15gnroo80WuG3DQD
	 xuIsKER19baK3aGrVUkNJN58vw/X8AWOKNAivoYJObJnhw/AB7Ju9F6tvjO9FMEMzkt6o
	 VE8VUWpTcZ2vnwsbiwIoiULJhYUgsxAQbgCOraXhvhhuF5YgFcmYM/fZW90I942CgS4iz
	 J0yqoaEc02Py2Tt+IvsIukum+Dbd4B4FlD20zTM0IWeLWk6jbAw5IiUCaeEbE2Lf9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7obMBwF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7AA606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7obMBwF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAD981F000DA;
	Sat, 19 Dec 2026 21:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797714166;
	bh=mgWyTJJf0ZsS4sLvLpDoYQX0ggnC6aX6wX3ujmNbDEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m7obMBwF3uMvgEV0baij0nbNEm2Ofh8O25VjMptS9CmKNgZWz88TS547Ora6i8CJp
	 JYR/R8w3NwsKHrUloOlmZ5VypAF/EA6b7lE2P7bfZWhGLX1bfwC5cu/DL1eHEVKfLf
	 GoKOlZO/LjW8qDQ9pQoaJq72TqdXFdo/RhJSF7bZ5dSL/FYKYA9mkR6cUqhgyL+vGv
	 DTSpHmNTN/5I3rdkrFzmUtBZS2yQsfKd2tjTQbnmGhlU+tFYK4z2bR2UaZvo8N/vml
	 Dcdzqj1OqqhwL+tNCwIBJh5SYAjsZZ9+sxfRzaOJ615fWqyno8iONGXeiuVBcLhEuS
	 RVi0A6Wjlp4ow==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Minase Ray <nemu1.2500.o.o@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] hwmon: (max6639) Fix NULL pointer dereference in suspend/resume
Date: Sat, 19 Dec 2026 16:02:43 -0500
Message-ID: <20261219210237.2300051-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219210237.2300051-1-sashal@kernel.org>
References: <2026121956-line-quill-db09@gregkh>
 <20261219210237.2300051-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/max6639.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hwmon/max6639.c b/drivers/hwmon/max6639.c
index 9792ea42adbf3..5244c964f8fd4 100644
--- a/drivers/hwmon/max6639.c
+++ b/drivers/hwmon/max6639.c
@@ -502,6 +502,8 @@ static int max6639_probe(struct i2c_client *client)
 	if (!data)
 		return -ENOMEM;
 
+	i2c_set_clientdata(client, data);
+
 	data->regmap = devm_regmap_init_i2c(client, &max6639_regmap_config);
 	if (IS_ERR(data->regmap))
 		return dev_err_probe(dev,
-- 
2.53.0

