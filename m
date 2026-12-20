Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769366;
	b=j97nFJTBxC/i/T4A2Tz1NHT/Mf94C5IFic0FrqtAf60dYU2Kt6QmqUVJ3ztF/Pgw//Nb
	 FBkDl/mbJ6QdNHFzjuPrKWcZdkCZgIgmxRzPnsmXGh5MjIL8O+nQyXft7yNDACXI9nHM7
	 smjPt8dLpz2BBIvwxg8wxjdzsSvXwLtT/Q+yfVQYZQnC4YRiE9F0DHTONG25YeOz32sl0
	 DkksTnyekk26uhqzDhX04NmSghJQcuNCDPpCcZjTW2UzbxVjeMhhv/GLQHYqLQUc7at+q
	 9jiNPWkw5s0Jlv533X7ks6+4A6up2Fox+Kp7K0tlGjYmLWnv7WQT57tcFJ6BjTQof8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Cptf74hsCzLX7E8NJI9HFE9iCR60oTm1IPy4QUg4yr0=;
	b=LwiihqluIoXZz4wPco9SwnWhbHDNWXDmfbZyP7cN9deRNzQP8iMujufP8DsJgEiZ9Yze
	 FMlf56MA2yGB8dhXW7ty1sr6kqyBq5bN8EshVrbyKRcX4YqNA86n6qbpLaL1EL/1r4T70
	 WUYzwGu7eyPQGGn0ueIlEVmE4YWwrhs1X+99f6QMHxS9LfWMWkvbfG3bRp7+Ty0UsWZR/
	 XQjZUqO2ZtgAbNjo1QpzA7ky4junHLQegIxM73hybaVtMUyvNQTFxZFfzcXjVwuNRuNRn
	 eEE9ox2e5YoqgvrJzgVaYTHI6X0cRJfOEV9JKQ3LWaT8f7ih0eTfdcL2cRWhZVD8Q/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM2R9okW;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E78606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 12:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM2R9okW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso148421f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 04:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769365; x=1798374165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cptf74hsCzLX7E8NJI9HFE9iCR60oTm1IPy4QUg4yr0=;
        b=aM2R9okWgQVvAK6qPQJqXqIwDr99gLlDakDf5qjN+UVvZTOP/c7jMMhDoa9qj+8iQk
         1MrvAR28z+5F3eGSZ5GJmMeajqYhtByTknp9bN/n9u35On7MkCat8IibkqTOtwKsEnzN
         NxuR96UsvIBjS06luOKV5p0At/CmDJMR9e6agzFIwNg+L75qJymkIq68J4aMOSXZioY0
         5udLzguk0yPmj7bLg14x2cn0OMkmK72cJ9lJVG88CWvbnwP8EA3Bm65Rwp58u0Tonaqq
         OqrlY7yI046Ob5LNweWFDqqhR+w297Gklj8PFGvlRvgkN4P5fQk1vfCh6L/P8nm92EXR
         k42w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769365; x=1798374165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cptf74hsCzLX7E8NJI9HFE9iCR60oTm1IPy4QUg4yr0=;
        b=HaV9KvnEsmFNMdlxRq1BOa8xYdvOD+S0c3RGSEFAH0oH3vv7jM+c+WtFLLXyf383EA
         kvW8ccKqY4n6b/xlOXBWrPHBjlCsLmWhhmuH34lTHfOtKM6QHsiShJP0xEZ3PmbSjRa2
         AJpf5Jmf9MRiZcPpYXkdm1rY5FXP4laQfnVWeFkDhbbbvuwpQpVtowaknGtt4vqNgaJo
         XdrIVqEmCZPB/rz5c/dhcupF4uIoS2Qc5OWRothLV8kBBGsD7MMTtg0bTZ81XpSXzx2P
         aQKvM8ZiJPiyKvhrLrUoA0E0NofyB4dPcI/MdDV5q1EmaOVXWMh+cAyYqUDbOf2wExNx
         NOzQ==
X-Forwarded-Encrypted: i=1; AL+hErFyX/G8784H0Dxe+2Mn4FDM0wNdQ/MLHmHoHiXn8TeQbIjOUnEXQDd4GB4EvUJw6Sabz3BUr18=@vger.kernel.org
X-Gm-Message-State: AB4q+uELvcvt5veoTroARomVgSgnhC2gf9RMDVfNP9C3Km2ybEr9H9B0
	wGKrOAjJB1TbPU66n7zKbjBn48PbUbiKSX0NnM1+v5NNM971JrEd1oK0
X-Gm-Gg: AZFdTZfkJmkTtzQv5aYpr5eWVxENtuwtiTW1GsvlHYx4EnNG9LuOzIfZXVC5F/SCVwb
	I5Dj9lHjfCCoLxftz9lJDjzo9xqHBFeZsgePe04Sbg5NDfCHfh06cRRdU5aBt3E7YD5YdmBaGPR
	qz4JIGbFz/BmnJ94gjJVbNONQhpvGjlkG2zHOIpB+7pejomfPmB9pEWdlBg2bJOBcrZBUd3BZv9
	k+K7WyjyEMrDiUIaxKnoTBI7Ubb+qYzM77BTW6ozMXtg6f9XNHhFslzaNRe9Yh2Hnn6NRen9UST
	NknrGMamfA/hw51BmXJKr9o2Omj9IMhkpls+56A60v8U28ksTPLznvunKIa8uDC6acomLOJfug2
	9aI6aYBPxMF5CWAMT4Cfit6k5h7FVPBQUD70sqISw02yt82rDJUZoNoc+6U8CIvsj5id1GE5mRg
	VxSHkuwDF9oQ5phD0ITdeft8sH4NddpItkAFJe0ouJHcewvI2vE9qiTDD3Jjaw5OzD/wqlROn2H
	UerMxlVmzsRijmMYbeZj0vOhqErdj7RxTd5kbjz7AYvQS2uRKo70xUcsdQ0ywOrbQH6cEynH9ZO
	H+nK8aZo3vd+bZDbQrAbplalsDaOXRKxVIXKLL+uWtutiSTrZmrMY2bJVMReST0Y9HoWNUtviJh
	E6l5tuEe/xei5YrMPkDw=
X-Received: by 2002:a05:600c:692:b0:4bc:38fc:8140 with SMTP id 5b1f17b1804b1-4bdaddce8fcmr77675975e9.2.1797769364803;
        Sun, 20 Dec 2026 04:22:44 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:44 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:15 +0200
Subject: [PATCH v7 01/10] iio: adc: at91_adc: skip unpopulated triggers on
 teardown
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-1-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
In-Reply-To: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Joshua Crofts <crofts@kernel.org>, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1561;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=Nb81AOL7NSJXv6lqp1t0+o2TkpGCdYcJeZI+PP4db/w=;
 b=x9qF2RTVNxDOWvmWjNGFY69cCNSgg88EsJz3yErgtCUXL4Q6yk/Km9giv6KWeFpQAQBRRUHa9
 oenrlan1dd4CqVB1m8hrIhaoQcMgqd6JpWZV32ddeNpC4PO/kTOzcbr
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

The driver keeps an array of triggers and leaves the slots for external
triggers unpopulated (NULL) when the "atmel,adc-use-external-triggers"
property is not set. Both the error rollback path in
at91_adc_trigger_init() and at91_adc_trigger_remove() walk the whole
array and call iio_trigger_unregister() and iio_trigger_free() on every
entry, including the empty ones, which dereferences NULL.

Skip unpopulated trigger slots in both loops.

Make a minimal fix to simplify backporting. Moving over to device managed
cleanup will shortly remove this code.

Fixes: 0e589d5fb317 ("ARM: AT91: IIO: Add AT91 ADC driver.")
Cc: stable@vger.kernel.org
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 59d6ee25c30e..ad9b1c4796ba 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -661,6 +661,9 @@ static int at91_adc_trigger_init(struct iio_dev *idev)
 
 error_trigger:
 	for (i--; i >= 0; i--) {
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}
@@ -674,6 +677,9 @@ static void at91_adc_trigger_remove(struct iio_dev *idev)
 	int i;
 
 	for (i = 0; i < st->caps->trigger_number; i++) {
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}

-- 
2.56.1

