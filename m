Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338887;
	b=A+7gDMKwwn3FRpGwP0lb4wLex3jj7O3FYLxvroZ4nP/OAtqlgdXCaL6FB1H7JnzKheMC
	 nSFL2VwOpVHfzog90hq56Qp6YaF8rLw6QgR0l341qygqTwcZISKy+fZDbLG0N80zgiwTf
	 TsYBktEss5tx3HEQb5W0E94zVHpcFi+oOjZ+y431x3V5JzicCebnR0Nom6w2G65tRdrAf
	 CVWe6ZxTbxTY6Dn30d90wbsEpFuf0opH9fSub5Wf6+14HAJSywe03BFRx+KU2sLz/WMCB
	 4Q5AV5FFcXjpJ5HZGY5ieKXuc3+hyBqy/AJIzjeNK/B8LxJtScnUbRrC9lzRbxDfLQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338887;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+zBsTqOnDJqce8mUOwhd/w6CkC8/kkn7LhqHXW2q0Zc=;
	b=bi7ebWfoSS8TC91sv81bGSzvHM2V4W4gt6EzjhvNeUflgtlrSkRAtRMXcA+bcGZOsbsy
	 pRpUs4N2veedqZ/MZintO0E20eL1a3GO1KFmwP1aI/Srj8erswePM2wn1Bl7pA8PvEBNN
	 wmBSheL15ZF9D0RJUuA7nBiYl31g0tSxZLQNSdAoMIX68O+jVUCnKXAkgCMplBwur67S9
	 XFSCizfLHFAYnnqcmqiwwTjiJP0FksAv+rttqUuyEP9MKfVRYzhyHScqnTbO13J7tmyBo
	 yYLAaiPjmwIyKEgkn6d7lbYwQ0vjYZ77L385PpVy9dXb5TeckynGUIhgHGbW0GI6yhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3owzB3W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039CF606A31F;
	Tue, 15 Dec 2026 12:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3owzB3W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797338886;
	b=k/6y6qcbCsEavJCrK9hzFJlOEBVghKxZGv4OnChh6M5hnI+mnS3IFTa9kBh7TZvHljP7
	 doCgdh3fmww3BcdzbJGPo92dqUJ6NcE3mtnTc0JscWI7hsFMUxADhrS/9I4tAS8ZsXUBj
	 LUr8uLQaqNnUBjkbzIazLRkA8Ok4z3nHa4g46YJ9MQWXTlketUD3Gfl8OX8zbtuOItDaf
	 PmvqaaSL7z3h0HxOrkfyJ4PzgxCOZUNH+dmCRguH2rSDenKeXVhk2xzkfdft6Tkx++oL3
	 fWe9lPDzIBMG1fjuoE/Hjz/dJlNdfHLk6rSjmHhguVhDH8XZl5CfiRdG0rxzbh+7x/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797338886;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+zBsTqOnDJqce8mUOwhd/w6CkC8/kkn7LhqHXW2q0Zc=;
	b=Od8WV7xXth3fSIZ8H/j6XFEemrjPb3HuLMqZMri/K6HyZDtLVfiSpWVlsIQrpoklixzb
	 +c1WLI5b9e7QpNrfSm5Nejqq75ZGDi4aSumfIP7KMNAlbsuRGsVNdaa7Xv81I8HjE+aHa
	 5SFhBUB3IIJY6LM9B1PV5Gogd7TYfoMy9ReZlNKTtjd6f3C6ktEj/Kzb0oCORwUwzBKXx
	 lyks2FJDZOIDIVE8lcBfqlnBGOHHuZsNEqh1rvNOUUtar6Vo3da+zSzZ5XUybwRCEIClh
	 JWw+3FkwnHO7qyj3qLMup7430XXjNsz+Tyelp4mBMAHsI5IuBsJ5qPU7OPb/OfEmQIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A0471F01564;
	Tue, 15 Dec 2026 12:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338886;
	bh=+zBsTqOnDJqce8mUOwhd/w6CkC8/kkn7LhqHXW2q0Zc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=f3owzB3WeK8eQG+u4hq7jS6eBFtdcmi+l7AQYY0SVJNw5CLm6QG8exa2jevJoOV35
	 vbC+TEdOwrsqYl6cPbLEQjHOuXKck2CA+lfZVubnY60QeEIdKKrdi/uepUZ22U2MEp
	 yuGoTabHgGuIk/CbuCEtf+K/38LtVwxLR5Hlv0YZiTr9CWnxvK2yV7axlu1LNmNQHa
	 pUv02Q+h75pDaI42awWAv9WP23uS2HEoK7v2irSXKusGDFbHLbR48NyGfr4rx4AVpm
	 gltYQuzozsMgQDuO+jPZceCG88YCoJE0Pbl1Fwz5i+8OrYiHY5YKMHFNvRqOjl98vl
	 VQI9GWosMjZoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B361954127;
	Tue, 15 Dec 2026 12:48:05 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 21:48:06 +0900
Subject: [PATCH] hwmon: (max6639) Fix NULL pointer dereference in
 suspend/resume
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-hwmon-max6639-suspend-v1-1-a5c282e3a844@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDtgxhpsr1K6iGbUEYyS0SqId
 29al2/x/wHKUVjhmR0Q+SMqU0gwtwya3oWOUXwyUE7WkCmx38Yp4Oh2a4sH6qozB49Evsq55Nr
 dW0jtHLmV/f99vS/rWg/cLL8ZnOcXjPJmXnkAAAA=
X-Change-ID: 20261215-hwmon-max6639-suspend-22d80e5eba4f
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, stable@vger.kernel.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797338885; l=1376;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=jdObE/Alln+k8fmEE+RR8YT+LTV3z7dSV5T65e73Z/o=;
 b=6G6XiWSZ+AhSWX7xB0h/Dl5mH1Ac9p5eMVQ/C231k4FT6A0jj9rwr78DZK6MjcUAfiqPrQK45
 4MJ+5pU5XAjDfnZE+NwRJhqYTp20QBxY8MiA0LyR9NgfkaK+J4W/jtr
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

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
---
 drivers/hwmon/max6639.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hwmon/max6639.c b/drivers/hwmon/max6639.c
index 9858ac2d2..a32e0722b 100644
--- a/drivers/hwmon/max6639.c
+++ b/drivers/hwmon/max6639.c
@@ -710,6 +710,8 @@ static int max6639_probe(struct i2c_client *client)
 	if (!data)
 		return -ENOMEM;
 
+	i2c_set_clientdata(client, data);
+
 	data->regmap = devm_regmap_init_i2c(client, &max6639_regmap_config);
 	if (IS_ERR(data->regmap))
 		return dev_err_probe(dev,

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-hwmon-max6639-suspend-22d80e5eba4f

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>


