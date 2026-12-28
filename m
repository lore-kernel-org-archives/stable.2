Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478127;
	b=GR1Ti5shY9GGY3/LlhvnLgN/GttnXLAk3hPEvVtuZbVfJMV2r7wkZ2yzicLLiEx+APMs
	 9W8pj2maOq8TanArGUL5JVxbca1uAumt7nx5d4WOvIrzIc9dpoZhPFb2A7TW2DMpjHWsU
	 YuyX2hktI/+6jk2uo8m0fIYPdnPLwr1ClmuK5NgwCVBIHK9AAVuGWHmbndoggV9OYNnZ7
	 PPLqrUKKErQp73m9c9f2yYtV0J192FNwXVhOvIeK4jje8nr4fE02BldlmVUuv0zoSlIjz
	 AVNIn/9Hni8kniSp9mmweg8D9wMte/DOp3MUC/l2P2kbRm5eUw+T+Rcu764+hwcpQEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iMV3jq3+QgipPRc6QQ4Pps5+X7MWUkIKVVcmLMti1OU=;
	b=fBgccGH8MLZunnzvj7Zeu7l4JLW5IwBhIyIFERWT3d5JVdC/Vr30FoD0v7VUH175dadV
	 sdMhHO476dCtDZOYsoq6dSqzWsM5DX2riNKLICS4Ra6//oyCqeUR4fXDPuB8058tFD9yW
	 pQsLWWRJrYPUwogQ+VsSbJE97XYuu8B1jXHYGa/3MFuovt+dn5MrKNXoU20+yNdzN2jhu
	 R3Gu6GVJiTnC2NIR9rIop+iF0a1On6yeEheaFaiOIvfZ7MSEABlgvF1+Qdd+Az8ZhF+5D
	 tmmKCjGAaVxTzLgWJaw1/mJ/OmYgPmJc+tB7n1Qooi9F2lvOpfIjU4gCLq+BKK4zPKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdMQwV9+;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4618606A684
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4618606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdMQwV9+
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so45710465e9.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478125; x=1799082925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iMV3jq3+QgipPRc6QQ4Pps5+X7MWUkIKVVcmLMti1OU=;
        b=PdMQwV9+16L8FCVVQGC2thnr5TIhLqU5YmNyIFh5LfaijexmhM0VK25P8I3mki6tsX
         VNuKUGee9NmcFj+xRu9BWMf69w7hZtu/sIJey6C2r70zPkjGITvlrxPI6gZHVvF27RL/
         gMobptljx5n+/Sb5eOEIukXtsIXhiTy4Gjj0HWCcd4j16DJVFopyTBaRekmcmu0I2J3L
         Sp/J6kcB0VJaarasQ4w3MOG/aLk8WG0wW5cNQwF7xQA8oV39x8YCwR2ZI+9YOOUaeK0F
         MghOGqMCHm8W4Ehy4JL4WqkNkuxM++2uQdsI3KNfZ5XhKGMuUinv5kjLUO9noilWg+eB
         dQTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478125; x=1799082925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iMV3jq3+QgipPRc6QQ4Pps5+X7MWUkIKVVcmLMti1OU=;
        b=HGcSxGdCfe06HbFeeDjyL8GLAuRNWsWckH+jxGeJ0/nedPJAtxAbbOySLlIbYtZwGt
         A/lmB5mavvWVryc8LdE5L0Wgbnd0e61sL3kHvUM2hsvAOQ9qGxAGPHYsQtlyag0SN0U+
         28AIegBXOCBLdnc9+H5CPUMzFrv8BYFMMmZF+DPG3bVxTqm6ROqmVLmOWxXzKUk13Ys5
         M6SISIv043rfcX7g0Sv9bSyQ6ziVlsVXGkv8BJhi46cBTdbgsD7SWl4Hr+wYlLeEdGpd
         s4nu3ID0KNzzZYSxaDkU1dUys7E3HYdiPniaHCcCaSZktFLnaGdMAFK2oQsozNB05+6m
         /eqg==
X-Gm-Message-State: AB4q+uFTUpnZ67FX6wk8xm2F5z4mKIzrKl50401rBkhzCYFAFeicxyDf
	Db2LAfRZcFK8+kGVQmiN0xmeESp9UkV18/zCho8JgHMQbVGNYzdljiUQx2R2vdD9bPs=
X-Gm-Gg: AZFdTZeySy9dRjY9EM6XdMLWLRvfc20oN0ofMg/2ZfZS/CmAVNUGrTJ9p8X5ZefWXnO
	k4WS7xpp+GwXpgzLYzKoh06B0opcweJJ06zIFZkVhAN8NGakvczYhdpkPf+enYBi2UiFIUsb7De
	TABL6AKeDmChE+vAeuUKqsppifTbRM5otR7dWwq4gxKLxP5SxPqev56S9uaqEfZCgUOBIauOf6O
	QF0MUWysZ9pjw0eBeILP1wWWf2e8U6NYAgOSrcjwv5Yso5pp/rxvFMHvZJz8wHMBxnhHKdYf+OF
	nqN4lTgHjYBnBX2J3sbNkgREcB/BcNI8yV4LCel8EMdqDQApRRfld5TkTJVvxXuKNVx+7MIw9Ox
	BTNBwO6TtU62ySHT344XZ4jvFGZ/eQsOu9yk9bcTeMKBkAs6moSgN/X2ejaVwDMkYLmxXyWZM31
	jJsgy+Wn7DF7UFKC0MOmyDqPnnBFwg+yNZcoHTfhifTM4DHJwW7NxEAYOB+SojvzGVW0ll3elSS
	KRSTOWciv2fPdJZgvOIkjlYn9UeduRc/ZFM+ML7xoGxyf9IZcX0IfjITPclXdjg/Tu/VV5PvrE6
	TWr1QeRy7RSQm/nKGJdPm1at2eISd2hRBcsUqjOwNhF/MUBlXJH4vM7CMbT2s4bMno19bF1H3DB
	muDJsNTfKOT8fig==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:c227:dead with SMTP id 5b1f17b1804b1-4bdcf8c6e60mr354943655e9.15.1798478124870;
        Mon, 28 Dec 2026 09:15:24 -0800 (PST)
Received: from localhost.localdomain ([2a02:810d:80b:7000:4753:7daf:a65e:5355])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm734351735e9.6.2026.12.28.09.15.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:15:24 -0800 (PST)
From: Arold Ngoumkoue <raskteg.dev@gmail.com>
To: stable@vger.kernel.org
Cc: Minase Ray <nemu1.2500.o.o@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: [PATCH 6.6.y] hwmon: (max6639) Fix NULL pointer dereference in suspend/resume
Date: Mon, 28 Dec 2026 18:15:17 +0100
Message-ID: <20261228171517.195217-1-raskteg.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121956-line-quill-db09@gregkh>
References: <2026121956-line-quill-db09@gregkh>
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

Backport note: 6.6.y returns dev_err() where mainline uses dev_err_probe(), so the
context differs; the added i2c_set_clientdata() call is unchanged.

Signed-off-by: Arold Ngoumkoue <raskteg.dev@gmail.com>
---
 drivers/hwmon/max6639.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/max6639.c b/drivers/hwmon/max6639.c
index aa7f21ab2..c3f2254b9 100644
--- a/drivers/hwmon/max6639.c
+++ b/drivers/hwmon/max6639.c
@@ -536,6 +536,7 @@ static int max6639_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data->client = client;
+	i2c_set_clientdata(client, data);
 
 	data->reg = devm_regulator_get_optional(dev, "fan");
 	if (IS_ERR(data->reg)) {
-- 
2.43.0

