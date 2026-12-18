Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598224;
	b=QJ27NjzMvOpKz9h9tIJfOZXNqKELIwamHl6ORc/SJjeP7n4D0g2voiHKgVtiVW6IJAMb
	 nEz9R+qih6YwI0s1MsP3ueCY0qtmxQ7wYHqw1PE3019V9LoTis92S5drtj+FMTgSXefv5
	 V6joBfAZDbENNHS3qjlbaSaKt8Qoo7lyyx6XNNOsN3+v6yd9e46UHsww4lVwOLfSnlATD
	 8M6ZpbEVRGlZL9kKNVGgDFe/gOZ0aMlMSFc/8QN7fj6/I7H3utcl/YzCCx5Dxwxt9VQZe
	 /bX6I9rG6BOZy7u4ggvWD49hJnJ2xUAhiTKHs+g6jZqGP8m+YpuurY25/Q7gmCdqacg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=;
	b=3tw9cEjQlHXJjUiysDOQffqOFvCvD2ViRjQiXIKLscFpsvwh/ggXv4FQWfoacQYVtQHR
	 nHO32fJzfA53gCNKfS5ndt5/iNBh4dFUKKaoYI000K0fGLF1Svi2GYiMgQpLqPrnVGcLA
	 uvW4aPOCo4/l1JYuSIFwVBrpJ/JCYotgoVuLzwL3O/zg0XfWooSpaeRsdkKc2NLC+BHK7
	 ytNLxmRerh3iHxuS8cS2nfH8WjNfqidE1P/MF4b73ITfyxpTE+xO8+XaPJPvvBgYtKFLB
	 +KzkALUvpP/l2pwlUs2ZCdBs+BRY2wymWCDZ0oFVf80e34o0NQcDlxM0AIJCFKJvY6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QNppvGlQ;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5D7606A69F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5D7606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QNppvGlQ
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1198925a91.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797598222; x=1798203022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=;
        b=QNppvGlQhPs4M7LEWohqBaD/DFSeCKAO0FZXxSqeBwonOcjySbP0B249Yx+eOeMSr1
         HV5yubCgm4U8syf1vq1DIRPSYjrj7xvzOsgR91H8bV6JgqyWLAnbFgE6dJ368A7XMbnX
         VxKAskrHIPXbO9ZulD1cvbu/wqVuloz28yMERml2vTpockSh/ro7zaqkY5fDD84fKwC8
         eTn48leypmLYVOe3cEj2ZgBJLZyThQb+VqsD+Ed8Tt1MFCJ0NU8b4w2j0Ha7LYUQGdjw
         8bd/if9rj+bLch6jYwFp5Cm2PEdv43F5qbl450RrtHFuTu2bQfiHBUNeEDwgx0SDN+kN
         PPFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598222; x=1798203022;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=;
        b=H53QxaAorS/7KBqV9T77Mp6U7KZiUfxazrEJm7GJcCdzIyxX4Nf3otTJsZbO1On/RG
         eldu3PORDrLfsIMSyYrhLzES2skEJ9P96eJ8aBaJ/92WvU0EFuMfEFrjUv95WjBk1+Ud
         dqYkUYFRdBkSI/jUsGyuWGlSWiCvtaBKQmSjPr2luvmBLaBbDEkChQazJqeRRlwD9UbD
         g9M6cIGbIY3jzgqjOtfenCLHWSasA5i/vCZIk/wXszBrrUFAAtHE8DckYuMcKR9/MqN4
         ypdZdqH8NRrdF7ZMAFoFczELUQU6rtD4rkjBNPkhqABjp+Jy5gaU4oRRTFK8p8TGY/PN
         293w==
X-Forwarded-Encrypted: i=1; AL+hErGgaBuDy79SHbB9qzKcPpWmPmdArD4MbIOjPSNofwzEJ/6D0RhcLjBThkOj3FGvQFzfwhfVh7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU9BL7D3+rdJVznqdJHrwnV1kpTsun96yWjcBwEfUwcFzu/Gkf
	cnktwpI0/X7yTxX20Si5pl5DUaE4ZDlCDBdqiDNSdlTe5ijCufLtbKQHuAonkKWwwg==
X-Gm-Gg: AZFdTZeBRQ7ONy2PVrzpbtlInjnm8yMzOOdOint+tQfmnTgfKDlOfrGA0uN64IAAAgD
	IT1YbLTgLAuJJHIQkCe49amy215stCoAJssmaErH74W/bLrAIkMD/7kqBFNO/mRZSwXGBqVaP/f
	8hZhVpHtVJGdzR2997gfwYyPvoyRxOmaeQzBaUqnSIYVC8XEny8+O2AJMv83kCY+g06pul5Bq60
	JK2IDpPYUT0PMPL0vOiKwLx2vSdro69eIcNpJdYNd9bjdyJng00drktFEcTR10Ja9XV8+lijkzC
	ETcJrGMZqeNb2qya37PdwhYpOwR0vZGLRet092SqJ14nRA9GzTITchbI4o4Y4+ZSvdgyVfHjL/N
	tXFNxf65nRF7+uBKKKu83OiF3sFV/3QkizA5HfdiFTZWYIwHejc0OVc3l7m8yzQ04uc4fGnlWV4
	v1GJnrEuJCGNPZkmnNrIXnJScawMk24HycGMBUtGB7as8ccwQYFbFO5pD9Dh6opr4vzvxsCkvWq
	mB2CxdKfhmy6uPXAUYwmw4IIwTxz3M2iuLngyKiodHK+VwS30b9cZlQgYWlfDPbs5Co405EltgL
	UNgPodaG2qpbhcFb5f0xqURIiJdmjaMiAsq4PI8Uw/mu5yHopGtbRuMPljXrkYy6jYqMuWy+gNH
	weRvvI4C74LgSJX7dxIGnfJOPV+ShgnkR/Zhgk4Dz
X-Received: by 2002:a17:90b:254d:b0:3b9:31c9:2505 with SMTP id 98e67ed59e1d1-3b98f476e00mr1880366a91.0.1797598222146;
        Fri, 18 Dec 2026 04:50:22 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2ff0sm10998290b3a.30.2026.12.18.04.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:50:21 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] gpio: shared-proxy: make the module built-in if building the onboard USB hub
Date: Fri, 18 Dec 2026 19:50:17 +0700
Message-ID: <20261218125017.1683808-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
References: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 11:11:12 +0100, Bartosz Golaszewski wrote:
> Configure gpio-shared-proxy built-in if the onboard USB hub is enabled.

Hi Bart,

This deals with the problem when USB_ONBOARD_DEV=y. It doesn't change
what happens when USB_ONBOARD_DEV=m. I tested that configuration on a
BeagleY-AI and it turns out that it boots fine. This is because udev
loads modules in sysfs path order, and on this board the sysfs path of
the gpio-shared-proxy device comes before that of the onboard_usb_dev
device.

James
