Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223707;
	b=O7JtwqVvrnJD/l7XpW+KoFHTa0CeyPUd6JXLVWNYqbminITHFfUDab8oO20zflkmUAk/
	 3iHsp2kmojcrNtDayBBwfEBQj2OXWFScDcjRTHwI+bjHOSqhhOIgTGsO+FNFiI7pzHVSq
	 fXXQYQU0Tj3oq+lHtiJvJQ4yW//tiWRXybOXmil7J55B0lwsqkFXPaOjFN2RM22BivIf7
	 K8maqTXaq+fLh/9Q48XhOesyBwdyBEI2iGM5dwDNACst2OM9vAblsP9IwHBIi84tlz6Uo
	 wD6mp2PPbN3eFfns71k+G5fk5XRyWIRImax64z8V3eIxsS6T0YSZ0cjMX6k9JGULh5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nn+LeA/1j7g56VspWkMRJgDpO+QGRAoB0iLzohLptKM=;
	b=B7w1OI1PX7XCdLm8GGEczvR5IG9/sG7L6zE2sUvyYwq48JkO0wCuJuF44xApkDmZES40
	 QIesfmzklUXDD9zNpIDz3Rens0xMYJx5T7jersHQlkkmEg6wokJgEq77iofWApHje689+
	 fUtRn+C/GsBE373OYWHAqx+87/4hQq2JHckPfVmKbEtlNsAI136vyGZC8qJArapEcwwtQ
	 5nOOjycnVlVKKzRESQRk4Y0arFxrGpwBw4Wj5aS3QP400SVN8/PWiA0gj91/B5kHIdBye
	 vAwKIUep+jlUhNvz/KMUK6BrjuW2eaRZD/+9Q+/8YgiS6UL3a5TZ4cwqZByAO3Hc7rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uRviS/vd";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44820606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44820606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRviS/vd
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cddac941ed1so5924322a12.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223706; x=1796828506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nn+LeA/1j7g56VspWkMRJgDpO+QGRAoB0iLzohLptKM=;
        b=uRviS/vdTEVFGbekRhKU/XH9Mzo5sfA3x45g7LrOimc2rEiRBYbwfZSiqhQLkTCuS9
         zuP/zI4gT/nKrZ+9rQ/c1Y91jmVzP2fOnkBlvtDew48euffzSyrDA2DOr+h7VisRLs0m
         wkdxPp5/gbNq7qD9ip7JaE/wc4Sd2Mkly3F9oR4XzLQ+1LAT8lSiH3VzG9hnU+g4QjwA
         H2x+V3e+Otn8aRoFYs8Mg69bOPffMl0jWnxtSwZjVtbOJw7BP1trLSsCLfXsbQq6zmVv
         voasSF87oRDzDoe+mrXKBVLlcYXV68qF4e2g7i1oXvVmUow3p3hsbwTNlYseuvGJUsC+
         3Riw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223706; x=1796828506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nn+LeA/1j7g56VspWkMRJgDpO+QGRAoB0iLzohLptKM=;
        b=nrL8SSFP5QYJQ7aHy6dD/M4YCW96XsQtt8kRXqMd5euyr8hSQsT1+yvh5/Vny/kR4r
         r/4QQq01O80BQjlDCPU81drkkJXEFs1BtgZ6OwMeXz4p/dzhU401aExaK8Gk25KyJvrR
         TDYqX1dFTMKWGxBW0OUE+vbHDmaDMYy2Kq8lE594B4Gi1df19vjle4BkvCq1DkfGTW5o
         TaYk+VbJYTVibzidwma8r4mFL8hW4DE3bUVXHmbLlvGcYPouu7Iwb59I8nLx/Y3+Tomv
         Qgtv3NYX5oVDfLqApyEw/t6kLgfO0sQCySDzHY9gGjEgId06AMDm/RNxHuO4TAzVagft
         g33A==
X-Gm-Message-State: APuU4Z/jpqzwbet9zFQZVET9Ds6kgoFyheOWwmQ1ohLJiB5naQiaqEqZ
	Z1lVFgDCc+F6tNif12qX29AaBSaotxePW5Vv3LLTQUgbFJxu7J/Yrl96bzjvUAOD
X-Gm-Gg: AZFdTZd03AqPrwjdtTuc7xz0GYqsvTEGvVsTRWdkd9e3ab5w228QadrmKO1hps90ttR
	82D1zlknk99lAJ/BP3CxGOI/Y1wD2ObVYgI1YuqiGIErB7ysFhNKhcmidlvDViMQPHN93wdMJGD
	lfCKaeZkdQJ2sO1qkCYx9lAOuStZeaIKCe72yEuYTtK35OekdBxvst9oCj6b8vUZ4vSshmxN+Pn
	mFQ5954UCzn9CTa3zdjG5CVXmMMfkhsZbAi5dFB2dJdYM2L+E7qtOd1nbpH5TmFjFNEcFocSyM3
	KFZkcdyQgq5EBEuknCIrOv6/j7Mqg+U5m59m7C9VnwIUfIKrCEPOzijphXGMbNN2tHFEAvjGoBA
	tdDqr5vg6Ra81ihQzVEI8DhedVG9jr51/UdE7QJj9UtxsPfXlvpw5w3IMQtUSVd0mtJIy0mRs+p
	swwS5wh6jLOCs+m0EdYbIHCTNvYmgtYxrqaacj71uGhm6p6ojy7CO6dVYvjAm0aqpiEpw3qoe25
	3CjPdvhp3uW9Z6zkjXGbDp/8QcK1j4TSziXqQ1vJewwYOWVyHsOixtQAD00fkHq6mfHD5pL1FIB
	Gu37vaAUXV6qWNI069RwPgBCuUyQd8AmvZ7Fog==
X-Received: by 2002:a05:6a20:af1f:b0:3fb:3d85:ef56 with SMTP id adf61e73a8af0-40295495278mr26458562637.66.1796223706247;
        Wed, 02 Dec 2026 07:01:46 -0800 (PST)
Received: from rigel.home.arpa ([203.206.255.89])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce103a1ce7asm2459256a12.0.2026.12.02.07.01.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:01:45 -0800 (PST)
From: Kent Gibson <warthog618@gmail.com>
To: stable@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Kent Gibson <warthog618@gmail.com>
Subject: [PATCH 6.12.y] gpiolib: don't overwrite the entire flags field in gpiod_get_direction()
Date: Wed,  2 Dec 2026 23:01:20 +0800
Message-ID: <20261202150120.94305-1-warthog618@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026120226-attitude-radial-6af0@gregkh>
References: <2026120226-attitude-radial-6af0@gregkh>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

gpiod_get_direction() snapshots desc->flags with READ_ONCE(), updates
FLAG_IS_OUT in the local copy and writes the whole word back with
WRITE_ONCE(). Any bit that a concurrent user sets or clears atomically in
between - for instance: FLAG_USED_AS_IRQ from gpiochip_lock_as_irq() - is
silently lost.

Update FLAG_IS_OUT with a single atomic assign_bit() directly on
desc->flags. The earlier READ_ONCE() snapshot is only used for the
open-drain check and stays.

Cc: stable@vger.kernel.org
Fixes: 2559f2e09211 ("gpio: reinforce desc->flags handling")
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Link: https://patch.msgid.link/20261110-gpio-desc-flags-atomic-v3-1-2f463bce8086@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
(cherry picked from commit 8ed87a9adf48703b5729f9d020eb15fa79ffb099)
Signed-off-by: Kent Gibson <warthog618@gmail.com>
---
 drivers/gpio/gpiolib.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index c9dae5cf4db3..95b1a4824f4d 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -393,8 +393,7 @@ int gpiod_get_direction(struct gpio_desc *desc)
 	if (ret > 0)
 		ret = 1;
 
-	assign_bit(FLAG_IS_OUT, &flags, !ret);
-	WRITE_ONCE(desc->flags, flags);
+	assign_bit(FLAG_IS_OUT, &desc->flags, !ret);
 
 	return ret;
 }
-- 
2.56.1

