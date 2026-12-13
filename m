Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166049;
	b=21JPudTVCQk/ybqDFjzRE2nOzX/RqgjJcT1BxNwL6YVCO55pBFkFlRvJ0j0SkPa1dfmm
	 +wwRRndvZWbsT7V7IaVfEUyNYdqPdlwt7DUuAgbWviDT/tMBIHiM2a13oybr/LQxoMmON
	 v8+byqg+x9b8s14abwPCrPq0km3auFl6xmcp7aVRyOQT57oBYnIviohecwWtyh/K6FFPp
	 zbQIpoeWw+oJectSrUvfIL+EfIBw+evSPPECQMtulLLOuTWKpd6OSFT7aXy1JNEtIun3D
	 11Mdcs+NMEpLl/vrs7alqK+vhsq4V3SSmbq4x18PzPiZYYax1pQXK8xZPIAfyg3zDkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
	b=ApSnszaA/C4Gg5I5klbj9xFBlwfV0i9uIbrJGDmUYN96pUtcCWHvKpbPNmHPK9iAaEY9
	 +nSzf+bD7qFqQ/z0fxmKXwvfn1ogYq4wpW21/akFPNOV26It881kN4i92VeKsvQDdYU5E
	 cfbgeaEVCgM6Le4Kn8q4vRQp4oLL80ONDy4WTdCvP3H6AaR2STQJp+vluulghEl6K4DLg
	 rK8N9i6Wb0GTfPvaNuBRkBgyzC1mVjxN/JwZbrZ3VlMKmm6W7Xbp/OBlvs+Pq54pwVkwR
	 8bLtFyr/NHN+KgJx52UAt4wYT1qAwOuiyZ6d+fisDTH1ZUP8KehDbceUg9gUIHOJFkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtwVacdL;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B682B606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B682B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtwVacdL
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so3854624eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166048; x=1797770848; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
        b=FtwVacdLBvi9E0pOSGZxGrPXI8wBQKq4xgKaOFUcrcMgJLaB15E546kDRz4w+uxbUT
         J2YqSQ/qPX6jYEbDPuvHWexODCJSx1y8Y1dD4zkkLZv4FBFg4TAusGfwzxwlHxKX3HiG
         pAcwfeeWtybBL5lVwXfEl8rylyZHDcGk5vJxDuzBrqjVwD5NIA54pRyUq+jH73yRdU1K
         oZoyLNHEtVNN3oin7xOalmZ3Y/6XE63FMbaKR++HFgxd8GigPvk+qceYYoov19sucopH
         RIrvP4cHwQLohOE0YaAEld2TN5JcobboydYxWrajgoqKl6vofp4CM6Xi4sgwH99aA8FQ
         SlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166048; x=1797770848;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
        b=Z4e2FfksSMbTCZI2CLiBwhw8Ksb0Xpa9wjk77oDxihl4IrQr/1CTNZ267yBjR2CrhO
         UMOPK0FYqRWQSVE7aRgA7IZOJ3j0lEF6Y/RT5w1g2FL/zo+kfvqZgyA2GNzbEwQDphUC
         A1Ho3PBXzwldyGg9yje2711pPG4qiWXclACoOPf17LTiqrC7m+dkKLWJfR0zpfOP2GZ/
         zlO2XLPk+rHBWAh+s5agDwWyWd7RkgCENq9l73dz5bwvHWlBXeTCXYbw6ZXxQfe6TRum
         jHW/6h15O6cFi45l9e/t19PyUijpSUPai3+6uMw80a7l2uK1KYEZewn8j6rTgWvSjTUk
         uiXA==
X-Forwarded-Encrypted: i=1; AL+hErGltZJT8wo1P1mUpWwzlQJ1dVd1uDvJlKI5LGto6TO75m6lA0ZN2SsM8qrFgUqvT+d6lPgCHJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfaXR1ceyquaLww8XCv19z7u3V1dSFrr56T0KjoOvDw/4D40N6
	qtIEYniHTZhI6rqst07autm2V00TynuM+8yr+6sU9uz9W0hsTwYEIpDk
X-Gm-Gg: AZFdTZfzqsZmehCMcrklYJvDYLgc3i4mKFPfUYaUe8VDkSG4NbzRIeZr1RdVlQFB9bv
	LX7HUJEiSeB5NKgl4Droj3DpvuXX/9lGQaIe/TPUgHlLFC5+zm69r60funnwmAAUnYi2vGDaoI+
	RDPls1c34umpaKzUN75Iv02rlEoN4j5evkYzeccesdnEn2NChhTtKV9l+9BBqZsS5nuvUYftpNk
	uRNZRnPdOR66gebzkyNs8NR05Mcg+6iadWAjAEmCYjPAEuwwXUZY2f5VN17710VEbEEpONGK+pb
	RbBLrS6TWW8cBV7t5W8BTfrmbX7eTLktUJSAlKvusU4UhUWbJR0SwXw+yNpIM/uXEo/ExcD+jWe
	rM+doaLbNu9Zh5DZgIqMTIlLE1dnR4jvO47XQ/IIF7/WCygOIhxEQM85lMzo656GD37GRX+q5Nz
	Pl9qiicNDCXhusum0IryXU8VKFqSe7IA+fWv5ICKfV7ldYv/w2OZK1Zy2XANZFiAAtWevqYWloN
	kn/hHXg3w0LemgzfOYVNMliojcz45vDhu2GsMU9XpS4yp+G/x9rDCQWts2masJ6rfPRGli/v2nc
	zUmkJLWEdZ5i/JI7D0rwX0b86eXu16TbeTXYkzfHWmqlN6bSIbPcrLLeavw876A67DuO9WL66lw
	9wNM+093frQE56ibadXMAjoam7xKAfnC1XpYF
X-Received: by 2002:a05:7300:7313:b0:367:185e:867a with SMTP id 5a478bee46e88-389fc9a0d99mr4763651eec.38.1797166047758;
        Sun, 13 Dec 2026 04:47:27 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:27 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5 1/3] usb: typec: ucsi: gaokun: Return connector numbers from refresh
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602066.49732.534304374389854273@gmail.com>
In-Reply-To: <179708174099.96393.9216386841992281434.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-2-getfeus@gmail.com>
 <179708174099.96393.9216386841992281434.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Pengyu,

I agree. port_num makes it clear that this is the one-based connector
number. I'll use port_idx for the zero-based array index.

Greg picked up v5 in usb-testing on December 11 and it's now in
usb-next. Would a small follow-up on top of usb-next covering the
naming here and in 2/3, along with the fallback comment you suggested
in 3/3, work for you?

Thanks for reviewing the series.

Best regards,
Lee Youngjoon
