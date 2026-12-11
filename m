Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947740;
	b=q6yOA6PGtyGRIlSWl6FhGwnG8iNy+gfU8ABwg85Yy1U/X6s1rcILTP5EViIKwCe/1T/K
	 r/athGI57OHeQ9DKlYwZJ+fw5s5eznFoN7yTNMpmz5jeU23HNt/pHpYWoGcVyNz6Q+lv0
	 etbBG009lquGEalvE+OT0mQht6yMWydOeoZ84OXMp+mkTQqlUoqj1IXOOfnzcwLIdQSNm
	 3FRxKzNq3z8TAHw3YLqHGW16YOp5l38ZYw269BVCmiw4QajpQ8zzr4DmHuD1HlV/Et8HF
	 w6yRX6ZqGERyuP64nvVDZqdRJOuybW7dP0StEm0F8xCj29rfcCEd9kv2FPpvqH/l0fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sr09AYubpzFYL7kTTiutmt8mBOGrYc4yuW1JGTnwqPA=;
	b=EZ0kuFYg0pegsu6pxMY2kaqd2MSKtzIKWPh8bqYlU0xtlciNfX3S/Y6mjuE6zzU16H/J
	 bQsWr8aFnll0QCTRn4eetxNSsQA0Jjk8w4eZB7+3q9et2MoPCFEVaTnOmQ6dJc+Mlvc/6
	 PG9XG0qR8TMpW8uO6cfUwjc2v0UDytSv1BLk/0X4u/drlgMzoEv8MxcnBsyz8blLUgWZd
	 Rm49oKDCnhEbD9+ta1yuTDFtRxo786DcURevFZ84epqAr7Q7W4NlFTvhds4RjcFsvGteN
	 8vAEtVTAltIi0o1lUHMGiD4sHj1EQVffmJZWkwoe1p+dPnQEThNJM+Wn44SvqXpxb3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pexA6wRc;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43AA606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43AA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pexA6wRc
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0426a65e0so471185ad.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796947739; x=1797552539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sr09AYubpzFYL7kTTiutmt8mBOGrYc4yuW1JGTnwqPA=;
        b=pexA6wRcpuLO4z9MzhgO6dad5LO8m3wFQxWCX1/sZD9h/Q3q7M1C0FsTy0w7ycCcYX
         cDXDMxQXtJ3K77WlEMMIfu+LQc7EkIY7w1b7KknuHvfKwTn6rh7ul/Ysc9g+9qzie9Vf
         FR4f3iJRN5BA0p76aNdK+zB5FzN9TbHB69iDnbF1GizDsm3wUhi1lwwv+8oKaZhDzCY+
         /p1HJYkkvapl3shBWH/QQTZExs3EHDQeCVHVqme6Q9cEMGTIXMztpJUIEXrSNwbZZL+j
         hBMVPlhF5QQGnnxj6YNJwkH895XuJvvH67p/PQcZDAljcbkuFP5ZV/Sn+rbXG+qSZnej
         hz3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947739; x=1797552539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sr09AYubpzFYL7kTTiutmt8mBOGrYc4yuW1JGTnwqPA=;
        b=mN225ryDYDro4ItWTytLjawmfI4ndJaOthKEQqt24IZfnUH6tOC9KLmxt0BcAvtdk2
         Pr9NWgyrXk3vRELuuFUwcpYtENvtN+hyG2pnMW1dEHr/4Y4K1VZ+Km++zgUB0eorIsGQ
         U2OJWiSNm+pPjCf0AlW+L7ZGpgK29HD905QP543L4cfmI9lILKZzHVms/nx2nL/xs3cV
         yloYRGkwfGtfjC44aEbYXT808i89pfURNe72jN+cVBRvqeYAq5T+Tz4I+fYuzJrRBLS8
         MUW+Fac+dsjuHx91AKJww3lBsV5J2LuMq492PAQW2AUH36Ybk19nEgFw8lcHKdma2fKX
         1Itw==
X-Forwarded-Encrypted: i=1; AL+hErGTf6U/v3LL9dLzfGaftwWNpScUfto6q0OhAWH6X/rNFrpqpHZRKb03j3NKAaGO/o/BcPkLg0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4Ko4Gqatpzbrja1ohxWFDRthhOoPYklE/EYbeExclDsgpZHPA
	zxRk7kL9qrlEB1E53bH7dV5/Vsex/itYGOjtd6e1KMzFTn2StQ4SNt+A
X-Gm-Gg: AZFdTZdQpwuSRllezC5ilJJ3H5F8DOtvJONV0beMKXML9FvYVaPA50aWrJgzJZl8HKv
	MK8khLTmttA8NIVrhLJsYdjwlW4WjsT2sEwWEWQJjK2AzTdK8AjKKBaiC/+6/CfhoWrNU8kng/e
	oaW2rfuptmR7gvpIMXIQ5TsriUzkjDGZ/DLnH+PlMoG4lAxFZV2fQneMGq3nSyqIONi4SoS80gR
	BkUUIU3ML15/F+uc+t7tW62QywARA6bfMd4PRZBAT3kRVFEY3g6Rm01UrJXy2I/dPApi6dKL4J0
	TSoFzXp2dOOqRSqlLZTcEfiWrHe/bXCVDHXpeu7nzxBZqgmrDQDe5EZNtCMnrCNS1pZ5Ah6/m0L
	zN+0KJQajzje2gjg1qGLoFx7CB6xRGiJwdBf/KTbI8v+hdI3Li5IHiPgfESC43s6ix92+I7Vvpj
	mCzHDfq8e4JVJDx7oN/nwBytO2n8f25skSmReM6VCy5TVw9ujM6OeDkGl60Kpl68GF8pu08PwcW
	d++c4RDgaFGWGZwSiPAlk80cRMhj6YfFjQWhaBOT6HnNUGtyqIPXIdq+ECSl6UzZyQtsH9vF3mC
	XS5puxRT4pq2XmxSe2FeQfEPChw7rAdTZmk6dQEVXXXIA6zD6bMl3Q1sjPaPZBC9kuaEldys88I
	E7U0A+3gvjyyg+7w=
X-Received: by 2002:a17:903:1cc:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f47b8fb99fmr8843235ad.31.1796947739058;
        Thu, 10 Dec 2026 16:08:59 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990b4dsm3169305ad.30.2026.12.10.16.08.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:08:58 -0800 (PST)
From: Chi-Wen Weng <cwweng.linux@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	benato.denis96@gmail.com,
	linux-iio@vger.kernel.org,
	cwweng@nuvoton.com,
	cwweng.linux@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2] iio: trigger: Initialize pollfunc IRQ to zero
Date: Fri, 11 Dec 2026 08:08:16 +0800
Message-Id: <20261211000816.2455201-1-cwweng.linux@gmail.com>
X-Mailer: git-send-email 2.25.1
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

From: Chi-Wen Weng <cwweng@nuvoton.com>

The suspend and resume triggering helpers check whether pf->irq
is positive before operating on the associated IRQ.

However, iio_alloc_pollfunc() leaves pf->irq uninitialized until
the pollfunc is first attached to a trigger. Calling these helpers
before the first attachment may therefore operate on an invalid
or unrelated IRQ.

Initialize pf->irq to zero when allocating the pollfunc,
consistent with the normal detach path.

Fixes: 2837efdc7cef ("iio: trigger: allow devices to suspend/resume theirs associated trigger")
Link: https://lore.kernel.org/all/20261129001728.41b338e1@jic23-hlaptop/
Cc: stable@vger.kernel.org
Signed-off-by: Chi-Wen Weng <cwweng@nuvoton.com>
---
Changes in v2:
- Remove the blank line before Signed-off-by (Andy).

 drivers/iio/industrialio-trigger.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
index 1078ffa8e06a..f4bfcf470713 100644
--- a/drivers/iio/industrialio-trigger.c
+++ b/drivers/iio/industrialio-trigger.c
@@ -386,6 +386,7 @@ struct iio_poll_func
 	pf->thread = thread;
 	pf->type = type;
 	pf->indio_dev = indio_dev;
+	pf->irq = 0;
 
 	return pf;
 }
-- 
2.25.1

