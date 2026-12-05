Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464807;
	b=CgAyawwA507bitugnhOLpM4vpv65GCqlmkfh1CrsTo9mg1YaSDp7xt/t+svvd6ax1GQa
	 uVFfnInOfgGKUBvXttF2ZIi4UD6iGgv6cPUfzkuGFFO81TtH7Gbo+2U9Kq67vHucdbLc9
	 +Fu9yjYjoOTpEHnLheuhBOsJ/M3C2uhscCk5IOty/dotbPCmHpNnQWLZQM+HZUVMc3oP/
	 z3Ljmtw0D6YI6YPPgFsNEoBeuHR3gpWzVOuUfnAV9LXXWTeZtRs0WdoxxnvgFIfNvazDW
	 jEFF/FDnw0TBM6vd/ZW8uxDnW2sUvAhfqcBRqx4LyKv7wPLm1ASw7ocY1kQOKqWcr8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3eTpA7z0KgTNd95Da/o4CN/bEFaCEEHkMafjdm133JU=;
	b=2AZ5N9guT7xzCNxF0MfjLtMlxx1KzEkRP+NCuxDmnalOhLYMFNDK3ijpuz0QTnr5svGr
	 JmbJ2AD0Flv8+8h7iyODQtiUYnHbk5SDbvaOBhnz2z/J68iaLSuAN569xN7QmSo15/8rj
	 3OsaPBv2z8xXvxnNEvMw44/DNSfx5tf+mPJYqhvpR0aLzYvTb27yXOy8TO+9Wt+l3adHX
	 i8b04dpQsL7bzHH4gNe/ylMBAOjx2gWG9kR5YrWHML1T64CtH6s79ZDUV1qVteuFhFVvE
	 hlxenn46tvIbi1k1MDS+AZ5UehNYPR0HQBt13KDe1NbuuFE2ZU4Za1Y0t14G8nRNCwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2R+NDOn;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40217606A333
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 10:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40217606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2R+NDOn
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2036372c88.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 02:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464806; x=1797069606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3eTpA7z0KgTNd95Da/o4CN/bEFaCEEHkMafjdm133JU=;
        b=S2R+NDOnZ+CIumakzXlNk5a4ijpRHoax+y4cHyC1DhE6Tg5e5NcyVuIjRK83XEOd1S
         fNYWSEUT0CvgtPjoyH0a31Krlp4jf3sT0C/KABbEyITo35U8fFKSGP7p+mBCdiMRcE+P
         beJMfsfscywFU0DVlpYXhdPfH9IiFvykoSZJsc2gMBFvGAa/dgJmpV3G5I6gxiF/5fMJ
         6GAxK7dQS83BxFPCyscGUXK5Y+GkK5HeeOX17XtlrwMtqs7pMoFRP08jise/KIumG/QP
         AtA/8KhJt8AJQLiVxA9vA9QZr9FNU4OfaRu00G10G9OoGVbE5o77XTJQxW9NK5AVg7gS
         L3Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464806; x=1797069606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3eTpA7z0KgTNd95Da/o4CN/bEFaCEEHkMafjdm133JU=;
        b=sAWtHnP1qGUc8LDBvC14mUFQZQh+k4TmjjyV0YowxLb8d4DSmrukskzh8zh0KrjXSb
         s5Y4G93oF3G/z7F7m/Z3d2py3/ITQKpJWMQVq3ruqbu/0MA5jjrYPDOM8cP7LLWmIrKn
         xUjHW9/CklZJOHSXdmCA2GyZwFb8ATRfgC8bgir7K1MXkmSS+eNYaM/edx3Yni07rKlK
         HSp0DBrAmiM1CVUZUSzdsD5BFxCvkLFKczhOZ/MNnbyJumF9ydA1r+C8AqWwsUr2l7x5
         zcEWL0oy5YnBOVHgTJldFVaReQWIFnlvvGBRDQYxs4e9+9WmEzagskK+6xDZ3Mjfl8Wi
         eg5Q==
X-Forwarded-Encrypted: i=1; AL+hErHBCxOAO423Nw/+vkJDkN7yM5LZClgWCrAp1BUUHdHfD7UMHxsrC3Gm+3zmJP6c30eL8fU91bA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/etCaFuxek7Y5hglS0XynrFbQeRxbPJp+NCIIi4ySuRd0I6ak3
	No+u503MjZmy0t7c/ENf11vx/mNF1wEUKkY+Op+zRRa8RaNtwV1mUfRo
X-Gm-Gg: AZFdTZeh8o5rtHxMyldzaQWc4a0hbNYCcSETw2K6dTBoQktuBBfk8XsG+dwjzlaKi4E
	z8q5OesCw6dkX/zyn5WtQQNZt/gdEJi1UvU+ZdGR78SJy8zV0MxH+cyZJDWVONlBlbm7iD4S1Id
	Oj30RA9JARfrp4AQqEyLP+PxdSbnZTpRvPDuCNLhEYBO/hYoZpeLXKesZ8zAv/PvE7yZYEcvskD
	e9qNiPWsaeGrikYk9NobXtU2c0G2jUIf2KnI14K/V/v/sIqoxanTlgA+k8/AMebLDJZxRC/JPoB
	2N8kOI/dTRe2dN19AfG3VF5cXkUWzLvVcaBAmJ+3e5pzdT0JfPtsS2c5a4I88CdyK25iLKjQXkr
	15YBebsYvhX9NSKZF0t8CJXy5eL7kvEM+hWELaU/JUeYEKzlVINicaqo/xoJRTtRcfKinLbNEfa
	UYMVm1SuqSQFxmcP37XFtQjf4MuX2nL0g1WcSJH+zpi94YP+BpkvaBZy+86d3uXvmKt4Sx7GLLp
	r8CDj3cm4/bMJoZRrMM7O8ZAMam7nxFAwuTYhLJzkZQMdH4RG2figsIU4X2q0CiyHPTP7L1fbE7
	OWHUKIdWylD44IfAzuCTJ7ZBWcOpnI9N36dRqWMD
X-Received: by 2002:a05:7023:a4b:10b0:1b5:c8be:5dd8 with SMTP id a92af1059eb24-1b5d7248525mr4248416c88.38.1796464806128;
        Sat, 05 Dec 2026 02:00:06 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm16860064eec.15.2026.12.05.01.59.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:00:05 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] iio: light: cm3232: reject invalid calibscale values
Date: Sat,  5 Dec 2026 09:59:09 +0000
Message-ID: <20261205095909.47225-4-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205095909.47225-1-vineet789thakran@gmail.com>
References: <20261205095909.47225-1-vineet789thakran@gmail.com>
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

cm3232_write_raw() stores any value written to in_illuminance_calibscale
and ignores the fractional part. A value of zero makes every lux reading
zero. A negative value is converted to a large u64 when cm3232_get_lux()
multiplies by it, so every non-zero reading is clamped to 0xffff. A
fractional value such as 1.5 is silently truncated.

Accept only positive integers and return -ERANGE for anything else. No
upper bound is needed: the largest product in cm3232_get_lux(), with the
shortest integration time, a full-scale ALS count and INT_MAX as
calibscale, still fits in a u64.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 6f0ec4ce6207..0b07c9522131 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -270,6 +270,8 @@ static int cm3232_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
+		if (val < 0 || val == 0 || val2 > 0)
+			return -ERANGE;
 		chip->calibscale = val;
 		return 0;
 	case IIO_CHAN_INFO_INT_TIME:
-- 
2.43.0

