Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201634;
	b=hrUBvLVd3ZDiUqphRRFydLfQVItmos2iOLmXbqUtUVTLmTch/eCLjflBLQKUSTe9ZDm9
	 jcZuFQsWh1TD8iOV6Dr6XilMCrSA2qz14HtM9VS5UZ45213Rt8O+fZhKofXYeqxJ5BziO
	 z/7+AYbaDDU4j9oIv8eAOQClqyb1TUjbD7rmtLS24Pd2jZl7uGO4mkrqRcYY8LZV83Vlm
	 eRFsHnT51HyF7vV7H9mVRqDa00Wen7Dl2t9Lz3yCtl7LpHQqzKTkTFr1l27ipZ4MrQd3L
	 8iuC/ZFBjAD+ZBfYbPnxzD/kmQYMfWERtTHzFyl/kEpVBIaDoeKAW+SkebtoquROOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
	b=ebXlz5MEV9LxD9F8pgZEZXZcjzPdkpO2YnCDSB5qoC+GH0YEsIIEktmUdgbJsu4642tO
	 IAbHITtrRMO5eoFkHwQbtQBHVWJSu7/C9QhOSOShpfmWwbc2x2Qpw8Zgq9zGshobZ2zmu
	 BHCig1AMN8Ut9d0hEAcGq0l/62wHPNeNJ7qGO2cfJeMpxiCwfkr8JrTHRiusV0Ax92cSa
	 5VyDG0UZHUuZlsDqFWKtyBafyWHZ+vjCqoi7HyONTzgF7Q0XA/1yFLIABDyI0yilwAWTr
	 BU8EYAsMzbzml9P58IlNoyiBjJudezrFbqwQF1RmaqL4fSlI0J6P9NUb7Y8zJqveKVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgfwyC2I;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0365C606A329
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 12:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0365C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgfwyC2I
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso2537569f8f.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 04:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201632; x=1798806432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
        b=UgfwyC2IpXOcZY1EiOwUAP9tlPBELoP+UVfXPARwQR8cxkRMVdRRGzWwfyV6KEiANT
         kFKh+/0hw6tBxKhybhMdH14trbU4Qh3nNCTuQfX1nncW2T56Hormx1MkmiDC8bhR/tvR
         Qu43JpRIxNIWyKDKJPOdmCOypypMoUfF/Rczgk3CpmZWt2gNjHlKohkSa87gxbl+Aq38
         d/IZceAL+fEKJODr6ZkmVFaElOE8JoLkGEV2SDT5+DQupgrd6D/HbHzdoZwNFuFGJ2DK
         0urdXCVzKWm6Y0uf88TNBrtWw804O71xBdxvehJVeh5/k09xLAMiPELraGynDh2bGfQb
         lnMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201632; x=1798806432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
        b=QKiMY0YQ7HTKkngsQfI6ncCnuKlGCXBTHhiD2NEn8XUo4JN4Ub/0SEtxzbK16g/27H
         wY7sOv4my5qqzW9LSlxEAEwk5OP0TW8RHRH6VGrccOd2F8iwqcJ4nwH+ayCKrkK7nKqE
         suu+FloyHpMOsrrglVgWpMcOoFch816Oj7Qlz4bRaJzAHxCtXRPa4bKw/cYSbOq2+D0Q
         8u0G+R27mZUZCY9LetJ9aebKCJ5qxssXaKFD274hJCheDKB/jW9LpFe+poDTK9vJfvjz
         Psu/iFRRW/bKSnWjehlaS+8gd1jEuHxChw6BZ5Khtuft6Lm1eLqIuryFK99VzfeuIvkG
         pmbw==
X-Forwarded-Encrypted: i=1; AL+hErFdPmwxle7Zf+P8a/yrktekrY4doNRcJNWtf/7VL1pT7bfeghESNppIt6nE6lSoXx82a7mbcPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEl113yI/m9gHi24HhOK+gHvdRngL5SDIoxfYx8GnO0wlKgX0at
	sG7Nuq3QDLC0+y5IgnSBJ69IVIomO0rY03K8A/tXQ6+GXQVKTY1+hwzl
X-Gm-Gg: AZFdTZceYv7yEQ/x2w16Ksbna6ZTq+LfChn3A5VNXOiDUfRUE+Rb295z8CFiH6X6UVo
	igi1B4kI7j4r6zGHEBZh//ALowTVmyXo/mE4S7lM21sGtv9m7B/xzCuvbzbA8pPdjBW4urGHZxq
	PmEjm5GsKUCw9C7kvdWD/3p7ZXKsBdsHioCudSek3AnTYU9MGnuEGB2/DekDqittXB2/n4uW5fd
	xhXuqpMQg833Ao0HbG7DW5B+mroyutp6rahOmkVUtD867SdEPrY2+eTQfAhsewYaJqP7eiyLYLg
	gKOm4Z2ZitYCZUpVqNHfxAs4sOtcFMDEY+/eDGGV26qRWRLkSAoXNZ8qrnN6HjyeK+TbXhweONI
	koss3e07/58mRUOEEU2mhQDwjZbI6mYFsGKpECzXaDktW7hnRGWwF3Uv9TTHwAo6agq8U3FfPty
	Rq3xWXQJhkJN2FEQ/vDrVNZV0DiqpnRfpFnfwRYhwWn78hppkiRrmr5IQNL5G/FRCCqwJs8K+h5
	Wxks36zvYPP+Tsb0Acz5Emh37/EhFC5IqiB9DMSc/vUF1AnZa5YQdKSM7mLOREdKRM+63vsEUxr
	ImZa7hf5rlkLm/fYAPdcBanCf5vix9D3tnMMVCpTKRzpmoK6qQG07rAN
X-Received: by 2002:a05:6000:2c05:b0:4ec:ba9e:bce4 with SMTP id ffacd0b85a97d-4f005e129b4mr20404934f8f.14.1798201632145;
        Fri, 25 Dec 2026 04:27:12 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm16115543f8f.29.2026.12.25.04.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:27:11 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v7 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Fri, 25 Dec 2026 13:27:10 +0100
Message-ID: <20261225122710.1360276-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-288174@kernel.org>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com> <20261225104133.1249134-2-mehmet.fide@gmail.com> <sashiko-outbox-288174@kernel.org>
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

> Does this Fixes: tag point to the commit that introduced the race?

No. v8 names aa11e38ce6fe ("i2c: iMX/MXC support").

> Does leaving I2CR_IIEN enabled in i2c_imx_end_xfer() race with disabling
> the controller at the end of i2c_imx_stop()?

Yes, the controller is disabled there anyway. v8 clears I2CR_IIEN in
i2c_imx_end_xfer() and corrects the comment.

Mehmet
