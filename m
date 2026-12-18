Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609823;
	b=roRoTy2sJt/Y/oy0ROFLlZPofI5PQCHsMEmNn8tkSMllOt18KRAOzBZsb0fF2mWwRBpm
	 Z6GNf1bZZbSC/hzl2qSQxiQcQ03Vk24xvReKeguTRg1i2WNr0IkrtdQ6/lbRAIXT7ANmA
	 j2mlxUlvgr8raH6Q1272KTrA60AvJT0thTg1xIktVpLux/0YgvUXYcLmoE5ycW9VmyX+R
	 B2hXVFtMH9Y5qHy1x9l2H9lTxgol2x0ETUaVOqVDYzx0SuEcnzyaLweduiBo1HVxLujmi
	 cJktRLLSQ4fuaw7H3SffL73baBZjd+ss1fmlJWKAIpjxGXXiRq89Ajg0pS3r7MAKqPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
	b=zq3SvDO8rwIzEfQHB7aSp+eR0Bm4TIc7eUM6unr0wzQJUDwFUaCWy1WFvYxEpwac2YX2
	 8fExWW/pEcgUaoQAI2IqDIXu4oru9NNVbp00FA6HAAeUpODzhg45Yy5hSuEm7dEkDuLzQ
	 /isj59d6YGM9D6rB1qfU92w49R0rzW5pQL9prG6khNWfAw3HIGzECGCGuo0Is0ukB4UqB
	 mfTiYBd2v8tvtcUgKX2ktFUWoBtThLrwn8mEhXDEuchKTTxseSOpdL/RuQoW8AepkCuTA
	 qAdiFZRhzROtu6Hz0Y6JNoslf57/dbBYA7BItjquu9/44VI/XSiKFOoPRHaD3TtQH0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWWvxnqv;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FF6606A687
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FF6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWWvxnqv
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3ef833b28so678524a12.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609822; x=1798214622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
        b=uWWvxnqvTozXwZB0vCT7u2EamlwDJDGLjAeXPZ3/JZ6ojHY0LAauoxiqY6lCQbH5R7
         FNXnNiLzejbQO7VlGPCGdBnEMTjOzaVzFOCduOXv6BWsSN4BX1lQe0BeH4Ue79IDIQ9V
         VxFMh7mWSYFRLkVwziRyY2rC7N/T1QaPGqys7qqzyeXz/0itdcF1SECCf+6Ej/mnx6tt
         xgQc51lHdyW/0It7Whx+vNOOW1x/EzlyshbF3e0CmajSEmfMt8I5NNUvfU/b5UVkrQan
         Z3nEvf6RkVYhHmBNDOsL7oG7LokOqM2DrkbTdsuADAYZPbn4IN54XL5+wCXqAPBjGzGB
         FbaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609822; x=1798214622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
        b=KDiA9vwLMOaH4TQu2LZ29XEQOiyQHqhqcFmTmo3SxZr/Z3dmRaygO9qj+Ihw4lSJmS
         F87ko3AW9KPXlPdLVDQB2TZHrX0Dd1QMHodiMLIprqeOY4g+KhXVvE8+DM/5pJPoYa5d
         x4Q4Zno/Y2zqYN2QMdSS9+xNqDV7hqQZcJf8COKZ0JPAh8EGhXnjvCJF4MVs9GzEyK9I
         tfJm45gGePWeeSrUotwCh+yrhK4XbvchU8uzFlTG1+accxUPnZvpke2TZr4BFgnDAWWs
         ibFguWvAshyndmJe7GfhBZKgO7w4ZuPq7kXcsEYuhHq/3U8+2O0iUWGwvNZQ5EKCkVPN
         UsQw==
X-Forwarded-Encrypted: i=1; AL+hErEHOpPfkH+VQZJ+V/4+1UgcfdJKneRurijYSJACWqIunEIOfKcUppxlVlWryJUj5xfdPnmCNBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ0LgCf7SUKXvsRuufE9W1DlH58yxf6CnVRyjvizp6nCMFjVH/
	bU8KUXPKSdKDp0T0XE9tPSzw5OMUViMwE0eVynPg9pH4bxZ748tRYnop
X-Gm-Gg: AZFdTZemmeYbL3Ixov3j/drxgpTSKt4KLVTNqJc1UmYjcLUsOIJsGwFylGzSIMe6Z96
	bq+C7HRUCyF26RAmoGF6IAs5P69KFHLpgwRQ3qR9fLlBRNHGzW4tdnBazAulpZkeX3UrXykoS8g
	eojvRJ577nKnqfwURMuLqii6pCeZ5JgxfIaS7IOxh45rZQvrsSbKLbA+dN5iP3o/ie9kPCHG0rP
	dEngFfWM1tpUmF4i0Fz8mpLbd/bs3ch8VleT7u2cisCW/hKtTcWtLi1qTKqk/dromGQPXjg1Pdd
	wsS3VDALVKKeLxsb3f0KEM0xhOqWmV4Gd15LqH+z7l3gvp5fTuaYNZ8ywwfjSQhnt1H75Ur9LML
	fDqdbu5C8DtBGy/fjM/VK+7nlkvGZYkx8BRaq/THh/Kbf/N+T6KYdQyPeSVAG6g7k3zXs7ybRrf
	OEnCUqjwMXrEpff8x8n1IsmGGpSwDaFcju6WXVih0LIoYdSld0PFXK/+6LJYXUhJyro+ok2NepA
	yKDydpSEJs2NxZDOXliXtW3RE+I9gKqpBzj9i69SGfaf1RcnVlkltDEiMEfO+C9EWXL5uq3Cncj
	lhLNlpKy1pvlOKtQ7Ib7XusJTUgl7mPS3TwbG50rqU1B0EE+ZfSuL5sP1bA=
X-Received: by 2002:a05:6a00:94fb:b0:8e2:37a3:6bcc with SMTP id d2e1a72fcca58-8f210f00aadmr5132939b3a.53.1797609821714;
        Fri, 18 Dec 2026 08:03:41 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f23ae86f76sm1268046b3a.57.2026.12.18.08.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:03:41 -0800 (PST)
From: l1za0.sec@gmail.com
To: davem@davemloft.net,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: yiyang13@huawei.com,
	sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tty: vcc: release machine description on allocation failure
Date: Sat, 19 Dec 2026 00:03:28 +0800
Message-Id: <20261218160328.3859305-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

vcc_probe() holds a machine description reference while looking up the
port's domain name. If kstrdup() fails, the error path unregisters the
TTY but never releases that reference. As a result, the old machine
description can remain allocated after an update.

Release the reference before jumping to the cleanup path, as the other
error paths after mdesc_grab() already do.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: d81ffb87aaa7 ("tty: vcc: Add check for kstrdup() in vcc_probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/tty/vcc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/vcc.c b/drivers/tty/vcc.c
index 9adb533..49c03ae 100644
--- a/drivers/tty/vcc.c
+++ b/drivers/tty/vcc.c
@@ -630,6 +630,7 @@ static int vcc_probe(struct vio_dev *vdev, const struct vio_device_id *id)
 	port->domain = kstrdup(domain, GFP_KERNEL);
 	if (!port->domain) {
 		rv = -ENOMEM;
+		mdesc_release(hp);
 		goto unreg_tty;
 	}
 
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
