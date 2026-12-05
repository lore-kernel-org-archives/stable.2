Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462345;
	b=hJMV737Tv7lRft6IS/RhB51parVcNuG4XTEwqkTQQ4+6MntpXqrc/yGFH8ig7LefHOPP
	 EJQQLUkOSAXMgPgwWgRUVjw9TFAr0CRE395BxsTrLkAFc9KJGydh6zNffBatKbIe/q7NR
	 A9Sxh5ZhRRxd3A8lT3GqKxYaxUIdDnrfYyqi98GkxJxiXi2p3zLI8Def5K3xxpJIsOL6a
	 CDxFpM7qIzQxWuRwBAO1aTja3wXlVv7tMqnfVDTMqh5lf1hGDJu6zIvg0TzV6LocqpprM
	 g87zT+0yaCi0JPYTFRZHlSjY+TgEAm1r8wrvJZAJV+mTfPkRBUa/VeFgIJf6tqP2ABA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zqINnobUiXt7L9NxzUDqUgazzIx1ayzOFahTNwW4MTE=;
	b=o92Ct9WWs3r4QVmMxpCUvJyYT9UHXS28JjwwUEq5ojURu+rumElfFSRGSO0WWLRQnXJD
	 bJ20/0YBGYAHmw8GVxFLWoqpbegkrynjibgwIpygvvCV/oI52x5sZwLA/GEafIQ3EDrdK
	 tZ3EUumo0JR19lJvPOX84kGQPEX1uIsnk9vQGI4hlwws/zoECY3bjOJsfE7PfqrY1HrQy
	 rEDCI7e80au1GcMf1wFnTRLtiSXj8ECfzzTjMYN7cDZwC27v2RUh7tPcTpU8KnWhy+kEM
	 zk8Cv3W2v9wnTEIPP3EJ8RZfTV+oTCjUmzjDkxkP5lzMgMpnvdbgTa/hsAtnG5khAHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXja8KM0;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6615606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 09:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6615606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXja8KM0
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387504e1934so1891423eec.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 01:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462344; x=1797067144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqINnobUiXt7L9NxzUDqUgazzIx1ayzOFahTNwW4MTE=;
        b=bXja8KM0fylr0YWCVa0z2n1Klf6wV+NserNE1Q9070ylWPWGCx0UL8QAoYkqNXosox
         kEx7mANiuNxiNgq3BynNY2o0b49FNEW+22gY4dP0g+p5Kgfw9CktXJpQB4l/EZd82T+/
         W1A5kfQc2EWGhAtMOHreXuM4hms3dJfobLv41UTzTkPgstyzpVHUR8RfLQgw4QZ9vlOD
         tZUem3bP62bg2ifm/bVVcrEn7sVo3s/kcxBbYpslgdB//+NT91rAg4rq8lquYxUi9Nb/
         RbQf2CifEcmFR/Z1WM09jbPVSaT9WnXSTmepYuHVs6J9AaqzmP2eo00QESGVvKW4vtHE
         OpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462344; x=1797067144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zqINnobUiXt7L9NxzUDqUgazzIx1ayzOFahTNwW4MTE=;
        b=e2vhKJIrKRbShcG+M7qwppsFANDZo5h1g2tLJNXJTZYsUSI0/TkNs7szj7MLd7b+gq
         bVvl/yJhn91uU5QVjOCl3oxaamTYBz7t8BH/+1kt/eR7rZaNm7iuRlJPwp+OWboha3io
         W4Wu+HZlGm2K4fDDP44/tNitIwA3cXWL70kbCN9+7tB17hrI3zSNwpteQ2Du7/h4Yycl
         NEH6ZQqQtr+JRAafXWE3bzqapezvKxksjIwysBH8X0IFGUF+bRhiUE/ri43mRYQ0jK2i
         qJX5+0D8IpPbOXg1hDjWFovqerJiOylWq2ygYW9j/bMV1xVDE5obfTA2HNDcNBbIR2z6
         mrQg==
X-Forwarded-Encrypted: i=1; AL+hErG/dgE5VQtzXHMrxTK5i0zFi6KUTNR4Kz4FO8MyI0/GZkpBXdX6tt8JF/yeJtkzKX0phnffKRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgOB8M6lT5pYMPPPU4uaXAfWgf5WmyDHQlFCfZDgIj/Maxv3+/
	dHAcEpNnEyq/oqPFnh+xYV83YAmE6rzy3iuSQNqPsGHkSeZoxllKx/0n
X-Gm-Gg: AZFdTZc9PxjkaVRD4s274UA2Kd0jN3jCd0VBKHIBKJuRivvhgDwF3K1t16smwZgajkW
	AeoJVNXfbj7JChyGSQX2hCKDpvxS+SWBEUpO9qWHy2WHpQRTjRa1XmWHxaJSqhHMuMGvuyY6X0o
	aUD3Fxc9tWsz4O/QKaMs9HIgxvSuQiFPNyaXrsMjFfm4cSrKxoJKNH/JWqBuouMN8GutRzLNe8A
	FzVnXILr6Glfhy5Pmc9wBe1IVG25IagHdc8GnhdYK5wQRau86FmQwKbXXDCtlfqhnPmXLY2Baek
	4StM5v3kfFcz/jjD+1A4/WzxmadW89Mri+fr3MGzp+Fn96yzs0VXtI51SN/r2TiLc9/mx1uLjOS
	zm4N468ggPLQqOLKWljQx7+sJFXGypm+FVrHfu5pQEAPKRmsKq6MYXi7mGk5Jv+zze6LwMGs63A
	CysZCvfMpk78KJC8FdMuoQdZWqNwkgaaNb/+ygizjBVhdPVLu/Ga8guw8E2RADWTec3teEBRZLb
	CTtizO1KGOdXDC37RmKYMOGSX7WEXYu/EcQ6w76cu/AZJwSxrxbNrhppDaPw4PsU48n+K/l1n1v
	cySTwLcIpG3UlYnIe6opaNKZxUwpUFNA4wlmpf9YOVZJxcM8BTyAN8kI2lZSHf2VbWwTr2uydkd
	7Qnt6UrNX0xSa7h1RdBHfnHCaP1Yc9oymcEPwm1TCoW0T5x1fu8DkRCE2GIYrbscJn5PLJuJ0GF
	x/cp8vxl3HJYkqWyz0gqBiYEG6OSor/Vn2fHWsfejfnw==
X-Received: by 2002:a05:7301:26:b0:387:5471:7088 with SMTP id 5a478bee46e88-387547170ffmr3879356eec.34.1796462343634;
        Sat, 05 Dec 2026 01:19:03 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm16795178eec.13.2026.12.05.01.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:19:03 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ad7779: reject sampling frequencies below 1 kHz
Date: Sat,  5 Dec 2026 14:48:55 +0530
Message-ID: <20261205091856.59696-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205010555.77-1-shxzhaosr@163.com>
References: <20261205010555.77-1-shxzhaosr@163.com>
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

On Sat, Dec 05, 2026 at 09:05:55AM +0800, Shirong Zhao wrote:
> iio_write_channel_info() passes the parsed integer straight to
> write_raw(), so an unprivileged writer of the attribute can trigger this.

IIO sysfs attributes are created with mode 0200 for writing, so only
root can trigger it by default. Maybe just say "writing to the
attribute can trigger this".

> The hardware cannot sample below 1 kHz anyway, so reject anything smaller
> than HZ_PER_KHZ up front.

The driver only works in whole kHz (freq_khz), so that is a safer
reason to give than the hardware limit, unless the datasheet says so.

The fix itself looks right to me. Negative values were already
rejected by the existing upper-bound checks, since they become large
unsigned values. It applies to iio/testing, and checkpatch --strict
and a W=1 build are clean.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>

Not for this patch, but while reading the function: when freq_khz
does not divide 2048 (e.g. 3 kHz), the fractional part is written to
AD7779_REG_SRC_N_MSB/LSB, the same registers that were just given the
integer part, so it overwrites them:

	ret = ad7779_spi_write(st, AD7779_REG_SRC_N_MSB,
			       FIELD_GET(AD7779_FREQ_MSB_MSK, decimal));
	...
	ret = ad7779_spi_write(st, AD7779_REG_SRC_N_LSB,
			       FIELD_GET(AD7779_FREQ_LSB_MSK, decimal));

From the register names I would expect this to go to
AD7779_REG_SRC_IF_MSB/LSB (0x62/0x63), which the driver defines but
never uses. I haven't checked it against the datasheet or on hardware,
so Nuno or Michael may know better.
