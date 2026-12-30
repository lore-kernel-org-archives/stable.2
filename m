Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624163;
	b=ZgqhPTjGPEQefZvZw6JAJkPymqpX+C+6Paqk9uQXG3VzxSaxNlfIrytf6W6X9rrF2d0k
	 AgOmW9IE54wE8EmxSF2VCjT4PGDa83YGB30SBBzjPWEB7Z07j59LGkhuQdQmVi3ER71JQ
	 F5PVK87312OteRvzOJrzWB6rQCFeKR346waA2YT7oEH3tsgpQaQ1szcHaiDOz09aS1jhi
	 TE7E/PNpFFGU1ZyydqS2grzPdv5kA9PQ3gk5NsXFCEE2KJ1emUh5CZce+F/u7dwTrXHui
	 Rez3tq+9DcJxF/B0R625cxvQaBLMJJtsLqmIzBpEHZw1YK7SoHsT0fMqRUsMGoaK+3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rUFbvIN/csKTWJXGn8qNg540ie4VMhRkSBCUAzxBg/U=;
	b=VPx5M2yosAok5DMzXYaUXxjFlR/bVV+sJJPqr/IVmwMA4B+wTCVqsTYUf9qhSIh009ml
	 2OzvmV3K95bJnjF7fwUSy1CS7tivChEGo+B6R/cAdIeMt857LZNPKhLRHa6fJGpXFAEAi
	 A+HMtTx84kGxHH5mT+BVG7/gq/RCm2s7llARh03BuIoIb/MU/aBJZwnZV1gKepg+ckJwP
	 t/Am9lc4V5R1HljcawCiGy/x4EU/qxSl/Cz2sEArsMAAB8+j5WGdB91USfQC1yNYm0WWg
	 NHa5Yb/23IBevghmtFmr3ITvNbr8ulsPEAiVvm3UOXWJYklZzx55GgJTfarKBcTQo9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I4Ub58yU;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3FE606A685
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3FE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I4Ub58yU
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d03109f4cso2754862eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624162; x=1799228962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUFbvIN/csKTWJXGn8qNg540ie4VMhRkSBCUAzxBg/U=;
        b=I4Ub58yUN1znXUtlmFvZc+lTKqsyk3x2bwjgVptfNtXU8OBExMwsiEi31wR30/Rteq
         dmltlfiRQ5nA8/WEU0YCdrTzK3osPqQJi99xr6OLLXXb2yvOLeOlVG0WH/EDXbbY24pk
         +OV4ev+sTpAiMnUQoonZO5o78H2xqRm4RFZ2D7jycoYrVj2do6kQ6+QrwIiRYSOmw0h/
         GdK9hvt6z8HlWzw6t1duKHZeP4GRgJ4vqBHX//jBnAEVCQTW3TA4jAhPTan/T6tqCmST
         TrWrGxQztDfdMGCXKfAQq0gKei2pDkNASrqqQKrXdUKRIYZsufphcZoVQXFQO42y0UhI
         QBtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624162; x=1799228962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rUFbvIN/csKTWJXGn8qNg540ie4VMhRkSBCUAzxBg/U=;
        b=xrVhDI2w2Yg9J6o24r3ajdxxG3jYZSkNLYwsZLM8RKrTJdoCWMfP4wlmxz3ja8uPpf
         LLhAkkvWPxhHnUVm7jYVCClR50OhX3NxhSyF4dlG2g6N3QVJSyuUXJM6qrccvyPDDkLe
         /IkD9jTuh/tTlemPXSQ2Llu/Dp67U2op7oKgq2dco2lYJgxH8+w31yNLpUvl09bkMJww
         q4VZnIZKEfAq6Y/I0Kk4upgVpT+q8ruIGYsrQlQZf/HEhnwTMvd3009az2of5gUVXANl
         w4NW6HhUbB9IkHGZvluwyt7YB5ceRYBN5w4mVklJq/pBnJEsOPbLRBd+2WbBZb0svXQL
         tIdw==
X-Forwarded-Encrypted: i=1; AL+hErFUKNvHHbfKMhsNj1uDx7jFI7V3DF25A8BEhDBnxCU3/yOag9DhloRJ5adC2gL9JSRONLXg3y4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkrTJCVGTdyfUo4zltIvnjbgJWgfP2klL67X6AzRScoPBwEg3w
	odYx6lTynH/K45g9p6KWL7lPjVetWk6eLw6xxMyvBuN+l+fruCX5rDmG
X-Gm-Gg: AZFdTZc9GlJuTcCqAHLtLcuUa0DFMkPMpkfrggWchYjhVWXSmQaa+A++RjfBfMceYRD
	qDur3V+YzSDnir1i9HZvGLECf7nYeftVoBWUworl9Oj5F2rC8e+lFxQxflPaPiQnw8njmedewvb
	PuPcvLT1GqqcuZIX/72/Fp73xoMOmZ+uxd/DgBkMKdvc12ZcgFyyE5rI0wlYGKWJnPp+CL9dQsW
	FPh4P1atjOTKhqYlH7e1MZ9SAPunHqfYBHpNObszxvlAg7E7MMCmu3HSSTSydsGWwsbG2Guw/JB
	Jf5AOwKEbDBuc0NEH1CngzUkqPZKpq86HH84pj9XRBRI1tmdCo4ZM9OxLnLjLycVFVE7+9q3aTS
	4k7ozz0VyYdJnjudyrPK53iv/pmlsbfJ0yaZ1W2I3GTNR9U4Eqd48cEzSFYlweMhw99Lv/X5qif
	g+DljHm0HvC9x0WMCPysajLsILLj8QRLmTJr2Jfyj6Wgp0IT6Rf8ttR07fel/NINNHuvYU609lt
	nv9W6I8ne7JaDWFS8ofWJRiGBYPGhwfCIQwLf6Xs27R9hkdl37zY4/YLaHPVwnpDuz/rydY5Gyi
	33WjS3ueK3aHeV8Y6kIDpIfD1r1V1aK8tqOwEGXCl+2kSDhKrJxNoF8lqKPSezqOa2orcW19hkZ
	TWpfXiRPR7op9wdu4pIRIbYyGwu2EyQPCdzJzYFveUsPn5W9vVHlPaVbXZVk+aWKj9CfTR0vK8i
	txcvfKtzajv8aFeR+GGxg=
X-Received: by 2002:a05:693c:87d4:10b0:38d:32e6:865e with SMTP id 5a478bee46e88-38d32e68c68mr15631481eec.24.1798624162026;
        Wed, 30 Dec 2026 01:49:22 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60263673eec.27.2026.12.30.01.49.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:49:21 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/3] iio: imu: kmx61: fix runtime PM leak when event and trigger overlap
Date: Wed, 30 Dec 2026 06:48:56 -0300
Message-ID: <20261230094856.66025-4-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230094856.66025-1-grondon@gmail.com>
References: <20261230094856.66025-1-grondon@gmail.com>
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

The motion event and the any-motion trigger share an interrupt, and each
takes its own runtime PM reference when enabled. When one of them is
disabled while the other is still on, the interrupt has to stay enabled,
so the function returns early, but it does so without dropping the
reference. The usage count never goes back to 0 and the device no longer
suspends.

Drop the reference in both early return paths. This also clears acc_ps
while the accelerometer is still in use, as a raw read already does. That
is fine, because acc_ps only decides what to power up on a resume or when
another user comes in, and the remaining reference keeps the device from
suspending until then.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index 591881f..1326397 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -941,6 +941,7 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
+		kmx61_set_power_state(data, false, KMX61_ACC);
 		return ret;
 	}
 
@@ -1013,6 +1014,7 @@ static int kmx61_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trig_on) {
 		data->motion_trig_on = false;
+		kmx61_set_power_state(data, false, KMX61_ACC);
 		return ret;
 	}
 
-- 
2.56.1

