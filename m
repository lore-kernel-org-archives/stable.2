Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410066;
	b=PPDk8ZoNi/47893kA2Tth2V0UgRNOM0dfCJ/H6CIhor/zOguCkcA8BWhpU0B5E+WdHWN
	 cfuduoSB3UKz3YnIQwvRI1sq/GIxMAZRHRuDuNnkC2ulHZ3t2bnUwfMyMSBHp5JNMm9qj
	 VB97Fo4BGpR1fi+t07C1u/j3AL+qEPSxwc5aFVZ9YkuHcoFfd332cLE9mHei8Kcr8gI6G
	 rf8fDqyTHBSKqNyPkON88nXYNceez9bNKj6vwd5QXnMmirmYVl3+uI1gADG4UliUmwM5f
	 QWZE00ub+wBO0sAPCYp//qkOL6qofTVnJuxnuQEpjIA5iTmA2OeNUKGsWI8sjvneq5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ztdnld67e1dcBh93BUvdXF68127hk0OntJ0VEN8LhIA=;
	b=dCA6QsRppHMW8i6QxWHCHGWBDhnXe7s21SGPoe1cY0TsEYZTgIUR9RmL+fOkfa1KHYNK
	 ZYJijOkM0hdsbtluJFL9+6Y/stDPLDfOPp5IFQi0H5Px0Z0TC/3elYFEt7TyHGULGdbMl
	 kaEhJ1x70SqH1bVPvdfQ65UROVjTDvq/HD/2rCY7QJ8RO/hwTjAA/cFTTEOliW2Qz4S1d
	 JbbLBWlULqNtfx6B/vi4QUwhg2YPFtXh7Dud78Jl4b+LHnBMFd9XQrdsQTnebicbs4cqY
	 +RgQ8EMd7bsex8VRFy95ka0FTtgOtN144KHnM4aXmkqhI4zlqWkn1YXqNjReuq2WAFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F+AXHRX/";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE05606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE05606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+AXHRX/
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b8dbae55dcso114673a91.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410065; x=1798014865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ztdnld67e1dcBh93BUvdXF68127hk0OntJ0VEN8LhIA=;
        b=F+AXHRX/DGIHv6M1iHTeRwO9D8uY9ZJYfzWYZK88k9qMzBV7bQcOtOMS+vfrvH0a+/
         3DPr6MiGIG5wP1aDImXjRzIcn+rh7ceWxC43TmQsupjKEX7cA3JAZed5xl2xC0dLVM67
         b1uwL6U/Bctu1MCKudum279siZMTXX3h56vufxbUHJDA94IlOP4aDVNeaLh4u8jtDu/V
         Jy1EnTKuYg03GLa6NxspOnEBEs5+9D4Kj3wKarL9FiK3NkrWxjc4KstA6QbWpbL1LgMr
         Zxb4Lvb4ossdT2QbgE4CB7/VtqB+P+cUM+L5lCAvFqRDdU67VuttRe+6sN6irMwsJGZL
         IUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410065; x=1798014865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ztdnld67e1dcBh93BUvdXF68127hk0OntJ0VEN8LhIA=;
        b=K2RKNS3/RDl1ZMrpBL3ZBoaWEsaaJsyxyQ8Mgmj+WvGoyAiR0Yw9vr9XnTw9aX5qFL
         27Nk2V9W6qLmKkUP0eHdYlubx80/dKghTAXuSIaIAvH+TRjajL3ZAe4rIuxTCHtGbVVN
         9C9/90A8mPCzparfMK7ScK56fAQANodmQBH0+LxjG9y2QSUZHxaCcfH1uStQkVRo2pr3
         5DT8UbQBF7OZ5AdVLpkJ6JjdAbLNZ9/ow4IIjulX2Y++13A46/hw71SHzoe4d9PpWIQd
         D0t18TJ72baxy2EKvQC7oqqlG9Vqw0F2YaxWkB76kGGddl0L1HZTgn04gO/Fp/DBya7O
         4zmg==
X-Forwarded-Encrypted: i=1; AL+hErE4ubLfeUVFKT47+iAk7TAktmQ2hcIBih6vzyab+6jVHkvYazDuLEGMtM6CkQ6VYz5srXe4wpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsLwdiosuvbmg/vVq7lavh5P4UN5qT47+EqtIQscF3HW21Dk37
	0a3YDJN+YBobRwiIGFlQ2yplbvyrhJZK+AsZY8KPYzulnkqQf4Ax5GHc
X-Gm-Gg: AZFdTZcE1Zf4O7m5lz/KKsmUAD7jcJyLaEq+mRTKOVvHXTX9h+mFliAELp53Xns/eQT
	CZlxJPhdw/Eo5FR+DC1/rMvA8yu5Wio+x5+xEE99iFBWBMqjGT+5dIxndiu7dsSEwHugrFCF631
	YTlRNaWNfBntOeYXFVJ2RWGOXDlwtJgY6wuKeO2JHkcwOx+4pMtDyKqDl6GGe9kI9cRXvYgGONc
	CY7VL5TWn2nwa0VHqT+JvFd5/bLHj4CZP4M4DDlIZLW0aqj6w7Mcb3a27AuJCqvkwyGrLTsqXzX
	ZBHbcVcClppXZmYlfM9FKFW/FARBzK+7kknTWO66k7Pc3iUxXaVd59m4R0k5v0Q3AY2BvtsrzvH
	jmEdo9m47PMFjBUYQ6ifIpbbBhGkwdCq02sNjigISYTEWngnhV3WNGTgQFc6hidEUEaFgmKgm3B
	oiumyb+KJhQrXcTIdXkY7AnFaU7DCkostQEDK9zLpNRJE683JIPtiAe0S8+aujz1q0VD5NNVhEW
	sNh14/+5QSy9f1ZG8zqPrw0lwBRRUeIgnjlvL8lHNj5pn5ooc7N1xfgorqYcztk1kHK5J6g0hMy
	b4erGQ18lD0wCacgOIF6B1UorJXZXdbkwG7Op8TVM9vfv44=
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b946057994mr3402845a91.4.1797410065078;
        Wed, 16 Dec 2026 00:34:25 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef9b5sm8922277a91.11.2026.12.16.00.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:34:24 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: Re: [PATCH] accel/rocket: Fix iommu_map_sgtable() return value handling
Date: Wed, 16 Dec 2026 16:34:20 +0800
Message-ID: <20261216083420.2924920-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216081908.2909797-1-wirsbf@gmail.com>
References: <20261216081908.2909797-1-wirsbf@gmail.com>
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

Please disregard/drop this patch -- I just noticed Sidong Yang already
posted a fix for the same issue on Dec 4:

  https://lore.kernel.org/all/20261204174009.274509-2-sidong.yang@furiosa.ai/

Sorry for the noise!

Best regards,
Li Sheng
