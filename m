Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655669;
	b=NWyWzmqtMoIKqzMAV1Y/tj2A1IODU0A7BuJbnFlUZxsfYJFJOMiZ4LYdzWHlEhulzIev
	 oX+0oOWYkgoT+mRn+S3lbHGsMN5Jia1mYK1CXqp20OA39qB8nH4d3V8PFQMlLogMSK+bX
	 CMovla1XbsFZzYBUAVc0Wfpz5JC8rqwOOkIKp4ssVlT3qMxXmMW6xiXQB1DzsJP1CjUUd
	 Nkr+v1NZxKNXV1uSh8ABVevTt3dFZWSWPbYXR0brWorxdOtPAlDLtXZzJhBmFdjF/a5lO
	 r8351R6y7KUnrqDU8vKZdTXHH72Ucrjqv7Wwv6WXob6NBb6xlWhDsJeADUJCuaAJK7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7wVmQJz2WJnFgWgt+hYz09QdLUUoYsqpB8i/bhqH4Qo=;
	b=OfA11JjeDIJuV9KoEWvjHLiGimnmj695Xp2IH+PkrXR2D0re+wDjId/xqxHMzBRz9naY
	 iMjI0TeFhRqS/SoLhneo5aV1noRIgXRkdwugZ4TlYH2s350Ul+Nxehze3KxMfnX84R8d8
	 rW986pzDAetTB09gLsTEa8cbNkKJ3LS3ECAII7AxVp96puEW8Tmbn9VU2+sFTQeCajeTS
	 sJ/eom9Wvp6gDMI2kagvMSZbyOhYp/FZjtzdWuo+HjE4AaNSxRjxzFz5wDUZh1QXGgsum
	 R4oga1KdqK/JVmJ39df65myRJQdWtLktRd7RD41j9PDzXQScVhTObftNvoIsPmJgbiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YjhQ/iak";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20942606A69C
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 15:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20942606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YjhQ/iak
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0458cc9easo34768485ad.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 07:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655668; x=1797260468; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wVmQJz2WJnFgWgt+hYz09QdLUUoYsqpB8i/bhqH4Qo=;
        b=YjhQ/iakXpbbKr0UE7okuO876FeWFWf8aCCXPi/C+1b/Nxp8INzu/8yWbE1lVD/eBL
         sk+W+tCjlHcoU93YvQgKVRACQGIyVBeLCHAznmulACoZ7XD62mtCE33MD3ZayQaNBveM
         45M5qN4PgUSj6ybkx7Y0XQV7stjAmEsWhp/tzCZvzUDeDLZBs2YfFK9XXHQh/fiIiDZa
         AJytNUQdz2mbjwdtWtgXy+Kq7Ewj0VvLBquIOo4qq/SI013vj3wkgXyOPJWKGB+eWFis
         wU3PbCciUtRq175AvWxatfJSJ4YEkENTshLRj0rrcqZCJqBnkB1Be6/MqcIRCwFsCqFD
         qiJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655668; x=1797260468;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7wVmQJz2WJnFgWgt+hYz09QdLUUoYsqpB8i/bhqH4Qo=;
        b=t7aAdycZQrN1zxlCB8Qb3pdPx7hBE5i5mncBfy3FU+28M2siBwzNMHelxxVHeJ/WCW
         We8VK0+2fj3nUe2HusyzqfQDySHyN2mnQi6j+P2tctW1b0c/H7LGWx1u+Pri6d3LzGiV
         ZbR+8pVhc4G622SaBmWv5VQ5R/WtT0I7aOArhIE/YtC97pGz2rl78cuNkbZaDmgk424C
         3FFU/2X0nMjs0emD4/AAZBukcWNDOPY42+Xi1GL2T7pqwhFibYBCzGLctogLw3VveBf8
         pb7y3qw6upMqH1cJDm1ac5cxAOIMorjsTUi1mDEqXzAh4ExdaVrRaNtvZGbSnWbA+M1i
         ygvQ==
X-Forwarded-Encrypted: i=1; AL+hErFIOqZeBAoKTs4a0y5rs2BEGhRhN/TqcI8KcqML/lsqonFXrcMHuYFvML4VcGdqor/B3PfHuUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0iRV/YDaeaY3mUkew/YiAIrpV6rHRmqu/U6nL/loogX9onevl
	goZif6M9obV6fxnE5jAQjUmJIxdVjnNhH2nU/KzLSQHqkycL2oGfW6JC
X-Gm-Gg: AZFdTZcLulbNckYFz3ixb0HJHhdyoOD6/XVyY7Gops+Gh9TTIwWdMtb+suI7pQJ+aQO
	CyMP/h7hvXnUd2evAruynig4PVvdyIdiYo5cQ41MLL8eN3GVdE0UJE7HB4Lmc3d226JrkpaKzU7
	4RYjeCqp1NwoRr8UaOY5w+stctr/poryvxgDfG/1TySrFXoquKzmJbJyt0nz/86wQcdYiGTNtE5
	Zt7PxIjFYGI8cPrzI0ZIF8mwbJC15boXgeVtm8ln8lMTAEk85hd2VAzi3+LDzkZwiYKybp7OGvc
	dobKl7oOx5+UgH38cTErZ2uS+pEcFbGnhwDnBIWVu6Xdd3E9+Gdt+arMkHTcCIGb4qXlN+isa22
	sebDmG01gsOZOPdMzqz6V5c7GGnS5TSt0y/OprHDPK8Gitsh1OgJnEMws+6rR6L61bNPH6lTb0S
	ZI5UmQr7fptCW3XkEb/30rxRl+xI9I2YiQippCnCNczqmI4Y1MseR3R4Wl5BrmTIPX0P5EJ5E+A
	fHLLZN/45vDwwrTS6o8r7lvJ7cUcSuU+PBy39tI0D8HMhYZ0VD8OGdycO8M93EVUuEGT8AP6HOC
	DlE56d4qWco9X8MLU/q7WmCixYnBiQLYC2F7/hUqijRqKPyHSPC055zrjNV73D5wElX02B/elew
	zZvmiikYH/CMUxaw0ItrMvX+d4BmtK6KXgSDlG8Y=
X-Received: by 2002:a17:902:da90:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f1ba17776bmr102290175ad.28.1796655667837;
        Mon, 07 Dec 2026 07:01:07 -0800 (PST)
Received: from [127.0.0.1] ([140.232.64.6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963436sm51591895ad.64.2026.12.07.07.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:01:07 -0800 (PST)
From: yusuhao <ryusoohow@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Bingbu Cao <bingbu.cao@amd.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Tomasz Figa <tfiga@chromium.org>,
 Qingwu Zhang <qingwu.zhang@intel.com>, linux-media@vger.kernel.org,
 stable@vger.kernel.org, yusuhao <2025461029@korea.edu>
Subject: [PATCH v2] media: ov2740: release OTP buffer after NVMEM removal
Date: Mon, 07 Dec 2026 15:01:05 +0000
Message-ID: <179665566584.123156.10892102589945106137@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: yusuhao <2025461029@korea.edu>

The OTP buffer is allocated with kzalloc() the first time the OTP data
is loaded, either from an NVMEM read or when streaming starts, and is
then kept as a cache.  The containing nvm_data structure is managed by
devres, but nothing frees the buffer, so it leaks when the sensor is
removed.

Register a devres action before registering the NVMEM device.  Devres
releases actions in reverse order, so the NVMEM device is unregistered
before the cached buffer is freed.

An AI assistant found this leak and drafted the fix.  I reviewed the
change before sending it.  It is compile-tested only (W=1,
checkpatch --strict); it has not been tested on hardware.

Fixes: 798f1a6b0efc ("media: ov2740: only do OTP data read on demand from user")
Cc: stable@vger.kernel.org
Signed-off-by: yusuhao <2025461029@korea.edu>
---
v2:
- Correct the changelog: the OTP data is also loaded when streaming
  starts, not only on the first NVMEM read.
- State that the patch was reviewed and is compile-tested only.

v1: https://lore.kernel.org/all/179646974929.118577.2587417512317364517@gmail.com/

 drivers/media/i2c/ov2740.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/media/i2c/ov2740.c b/drivers/media/i2c/ov2740.c
index 31513d1524a3..f0e984cfd68a 100644
--- a/drivers/media/i2c/ov2740.c
+++ b/drivers/media/i2c/ov2740.c
@@ -936,6 +936,13 @@ static int ov2740_load_otp_data(struct nvm_data *nvm)
 	return ret;
 }
 
+static void ov2740_free_otp_buffer(void *data)
+{
+	struct nvm_data *nvm = data;
+
+	kfree(nvm->nvm_buffer);
+}
+
 static int ov2740_start_streaming(struct ov2740 *ov2740)
 {
 	const struct ov2740_reg_list *reg_list;
@@ -1254,6 +1261,7 @@ static int ov2740_register_nvmem(struct i2c_client *client,
 	struct nvm_data *nvm;
 	struct regmap *regmap;
 	struct device *dev = ov2740->dev;
+	int ret;
 	struct nvmem_config nvmem_config = {
 		.name = dev_name(dev),
 		.dev = dev,
@@ -1279,6 +1287,10 @@ static int ov2740_register_nvmem(struct i2c_client *client,
 	nvm->regmap = regmap;
 	nvmem_config.priv = nvm;
 
+	ret = devm_add_action_or_reset(dev, ov2740_free_otp_buffer, nvm);
+	if (ret)
+		return ret;
+
 	nvm->nvmem = devm_nvmem_register(dev, &nvmem_config);
 	if (IS_ERR(nvm->nvmem))
 		return PTR_ERR(nvm->nvmem);
