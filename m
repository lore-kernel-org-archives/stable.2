Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516733;
	b=2NfPsngP12HugKwCWEI5TVXzobFCl5yfjpqFPFgMEq02MAuyh5Mjp82rp6238LrZpj3o
	 vo6nDALJkrdPP2KuJgPrQqTKnBCcfno6awTEWnWag39eoBfKBuJQaxtdXHxoqcNQlKDax
	 TcUKlRZLRyq63rvuXQPhV8347jQHF5ObZCA1rd2rS0R7cT8obHw8VZ9pAZi4SWLF8A5HQ
	 E67tyMqdzTE7XZf9WykC0Co3M7q4gf9JLcARUxMDezMT6byeBmfhqRSS9pjsF32jRxA1b
	 xFLybTOBwu5TbUjlPrho+cw1gRNgoGN4eHg9hgKGCevRvyodWQ0ANjzWo28Okn2LHAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R2HbRPqf2PkJ9GEjwOycsxb+qhbIVFC65s0hC+rbHgs=;
	b=DHau0ULQR00ZbeK6rDiK2iYin4LImnU8FDgp6i1YNLi85fyEHRaNltRlycTpt0QjDDI1
	 ddRQJuWXws+YKTJplq8clP6w9Ig5SVt++ERrtO2FWYXd/rUtc+xz6qRgew9aFe2bPZtdR
	 U0iVDSUyChvCZeXSdI7UY5pqgQ2eoLHjRUmIiOleC7ZHWTHQg9I1z0Fm8b+xruYwMhra1
	 +CblyIOn/Dl4DqHfkIAF9OlfD6SAZZPGA2IcL/6me7q5Rj0ptZCWq/2BVSKb1t3r5Zy+n
	 7U/IWA05qYOWQ4a1DoZ4RYHYQZy2nukZt9MiOzYvkVK40d7NYDho4Bowj0abZQxxg2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4ZkV7qS;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7074606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7074606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4ZkV7qS
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04e3bf46dso5489865ad.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516732; x=1798121532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R2HbRPqf2PkJ9GEjwOycsxb+qhbIVFC65s0hC+rbHgs=;
        b=i4ZkV7qSr+jBhfURp2OTOusgl/jPRDl792UdnQHOTX6RjDkNGKqwba+TDtrM63XhTN
         VdGTSo1LvA8H9sbln0+zgDdnUXt2woae4D4zjdOuQi9yzsOFrVfxvdecr81dvv2TJsvv
         UObPqIhqfiVXVGhw98SIsxfuczytlXe8LVxleLmjIqb8PkyaUx5sdQS7KShzjtob1UYA
         aacuFGzOuOz/u2xMLfdkSZFU+2R2EAx0yIvOcfFN1HynQxC2WrKF/PQqy6AKyqzp2rAz
         luxmgW9PdgCII5e8xhhpmNDB8shhPoAoKg4c/GG0XyE46MppYST048n+LXU2K4jjRZxb
         0ahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516732; x=1798121532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R2HbRPqf2PkJ9GEjwOycsxb+qhbIVFC65s0hC+rbHgs=;
        b=ZDn/Keqkx3VCndMiVf3kYrwMmHUxdV3SW2ViTGk8c9Fra1IJMt8YK+Bg6q8dhB8Dcq
         AGyyfduNYSV9AylIuJprLw0yUIcCi1f6HTmF92zWI5WI9oadAoINohCynWCKI255q29f
         fC4TvlNeppSGHYNMua4P1CmsVomzbxht1dO68bFTGMqnHK4cI3eEqUVwqm6J2GICmC79
         tvaUagkWyOYOKbqs/rernApTZfBNIDruzRmxiWawzgGYPYR5ldsQ/dEJch5BPAWbcTDI
         9cK40AVI6eGPG2iqUNnOR4SWZj3D2y+krn7Y8zx17SH0LJzvA2mgIid3yyvmPM/DGs6m
         6leg==
X-Forwarded-Encrypted: i=1; AL+hErGrjKfYIVTcNZb1JXFb1/092x//xGpP+xeS+9cJPZeBjn+6y+ZRjx/r0/vSlEVtM8Nvz4PLeds=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8lhAW8ry8eOrznQ/l3YkjzOzGauNYEQQOAN7uzfjZfqUuJU9V
	QKf248TRTEU+jRAHc3gylFeFEEh99bpsh0oPG5sbXNYXNxt5/bf6OG9z
X-Gm-Gg: AZFdTZdkB8HtvgoaajWbTh3RBoCq8ny2i6iNiuLyPE9VXCu8J2wEGNZ2/rX3XGE3OUH
	CRpd7b1a9mP7eqn+9dLcNpmvy4F6/0nv8s+luP3dgUfRA+wD0Lop37dUu3Up8YzUFJxmjgCu6Zr
	wgqt7tfB5RPVgaUu3/wqKjWYxvG+fuV5VEVnogLBd54sPN++HWwosFEqOhFlUogRA0Mn+WbDnjM
	W+jtSSlT/I7mIZUilGme+Gipv8fJp6bBGL7uZkbvYekUhTNK05XxZdiWepb9AHxNcQs+jhYwxqB
	L13QH3ybkjYNyaD63KMzBic6UWJKlQgrZ1FMImtASces9NqaoYsOIlCoA6fieanAFbNSBreHq6f
	fSpdHRotpp4plVyOFYsldF09EwPL7acYXuJRKzQzy3nbjCuNKx11awTGJAAP2Bqc4M2MssoBPKz
	K7OryxaRISiVLfanjfGbW4Fk3CYMeOVDhDiX2w+j1zViYfZuXanLczMAI3xy2J9LcrTurTdcGze
	+O186LjU6dfRibdYxv5KE+g7NiNIkfZrrWTasZDpk9yZCulBNIC/3W4lqKYaPCqNUVQGwvWRD/q
	7RRevsFoLH/pAer3WB//A3KpukmcczzPbXooCB2YvCF68ccM3mEp4Y57LV76Qw==
X-Received: by 2002:a17:902:f687:b0:2ed:2856:6442 with SMTP id d9443c01a7336-2f548c78370mr18694875ad.28.1797516732148;
        Thu, 17 Dec 2026 06:12:12 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm75739195ad.26.2026.12.17.06.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:12:11 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] iio: light: gp2ap020a00f: shut the sensor down after unregistering
Date: Thu, 17 Dec 2026 14:11:16 +0000
Message-ID: <20261217141116.191004-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217141116.191004-1-vineet789thakran@gmail.com>
References: <20261217141116.191004-1-vineet789thakran@gmail.com>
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

gp2ap020a00f_remove() shuts the sensor down before calling
iio_device_unregister(), so the sysfs attributes stay live for a window
after shutdown. Enabling a threshold event in that window turns the
sensor back on, and nothing shuts it down again, because
iio_device_unregister() does not disable events. The shutdown in
remove() also updates the cached operation mode without holding
data->lock, which the event and buffer callbacks take before changing
it.

Shut the sensor down after iio_device_unregister(), when no sysfs access
or buffer is left that can change the operation mode. The interrupt is
still requested at that point, and the rest of the teardown order is
unchanged.

Fixes: bf29fbeaa13d ("iio: gp2ap020a00f: Add a driver for the device")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    GP2AP020A00F hardware.
    
    v2: no changes.

 drivers/iio/light/gp2ap020a00f.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/light/gp2ap020a00f.c b/drivers/iio/light/gp2ap020a00f.c
index 170356f800b49..cd2e6f9075d4d 100644
--- a/drivers/iio/light/gp2ap020a00f.c
+++ b/drivers/iio/light/gp2ap020a00f.c
@@ -1613,11 +1613,12 @@ static void gp2ap020a00f_remove(struct i2c_client *client)
 	struct device *dev = &client->dev;
 	int err;
 
+	iio_device_unregister(indio_dev);
+
 	err = gp2ap020a00f_set_operation_mode(data, GP2AP020A00F_OPMODE_SHUTDOWN);
 	if (err < 0)
 		dev_err(dev, "Failed to power off the device.\n");
 
-	iio_device_unregister(indio_dev);
 	iio_trigger_unregister(data->trig);
 	free_irq(client->irq, indio_dev);
 	iio_triggered_buffer_cleanup(indio_dev);
-- 
2.43.0

