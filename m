Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417831;
	b=DDQBQ1xm1hF9+z8/optOVPujYcVkaFo9o433MOoxMsTG87K44S5AWuewBD0UUDUR5h70
	 wMKMwFHE0V+TQKOLHJ857P8n/8dQlSgEAtvB3kjJrnRKGJiNm84njjccwMaWVRUV9T3lx
	 paEIIviOof6HHEPvNfYARZRtUM2JekYBuwiJAPdVT+CjZwfS2WmTAPQnsY84iqgLv/Btm
	 pIR1bn2WJW9o5iE6zcnyx/XMPUAfJgjIDlte3evSbWTdiIJm45WBjE8qwWQfxYipIYBR3
	 Wy3G3WrGydgZ8nRWZDV5Q8C8PjMYJShIIuZm5GkV3oeCHey4iBcmh3amP23LJr1AuDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H8deQ1SXeIrfthTw7QC97YwqZxN2aGjrQL2VTEdmPeM=;
	b=rPj9H6nJfSK6wavRmoyEzEryeeZNdKGuZc3OoIp7By09pUyyD9vOtODgIOKDmPYNTxx4
	 R7GQPlod075fIezqMs9J43F/7Cqe4SvgYOhoT8hAy/Fmti26JqbBx38ndNuCxjL/4F0tu
	 v/3eXXDtSu4TRTOUeHwthmyzD+4UhDOaDacyaq8s79RpKaCoFVcNG0Vmfj23sqOocbHCr
	 3SVqfXgADASffmTQQSQ/VaHomOKyn5fIpXU1tzwG7VrGnZw052FSr40s2YWhLGG2w5pCj
	 LGBTouL6qsH0srD7YrcHsAhwBvOQOJvouSHIBu7NXxrxa1160PErS+QZBjmqY0j4kCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPyajVU0;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73624606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73624606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPyajVU0
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f07a960666so12923975ad.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417831; x=1798022631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8deQ1SXeIrfthTw7QC97YwqZxN2aGjrQL2VTEdmPeM=;
        b=mPyajVU0mKMUE4PY0qI3DK57n4VLXDCn41dMiLTozrljQVjUBMJLzbQNyNdmspKixu
         3fWZBQLCyrnho0zAnLfmPAqVoe0Lutar1WG3Cv/3yg+7f7ClDjZLtSpVVyo2JT4e7LxK
         ozWT8BGN8VBojVutKmnJcNKFMPI0x9Jdwg2t9Nj3hqUM/1it4ySSdKQBbsXY8SKO+x9R
         ErTA7VRzRGLC14znqdg166VAQre3bbhBoji8zT7Xe6o2tcVTk3oD5B11qWy51BCQXvTg
         T6vo7eq8/Xs1qjsSW6Xgj4hZ6Y6N4orMZrfNFV63tDiqIdt3S501DopNJoUwySAlC3CV
         uUWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417831; x=1798022631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8deQ1SXeIrfthTw7QC97YwqZxN2aGjrQL2VTEdmPeM=;
        b=xDnhQvqmursDqjax9x5KfjCch0kczIIRYDck2IuisErxrfkoWUueQNGLu8T6i3dVIJ
         cYGBE2uVe3vz9dVfWMHbVDtSKr12EH6V+IA0qSZbwqN8xlV5GZbrYU3k8HTuUw42JbBl
         EO99Xq0MzZIk8AHks6dYlMuZCfTITxwAJMD6lXwa72CZLWQGecYaT3EDlUSJHC40OLio
         ejxGrLbtLsplLRE/f17LPMENh5GCZpvAk0rd9wva3DgH9otvX9iG7H0DEKLNEk5zpJ0Y
         WZUk/b+zcqqiBlcU5DqT0RchZ9mfAlx/71cp9cXIBCQ+zL5wlvsdCRUrUuHBaLcIIpCN
         fAdw==
X-Forwarded-Encrypted: i=1; AL+hErF8oCiARnMVe7n9qK6QQmTrgKAQMAj4yEA2xiZKk/cbmQE7rLJWahTx0qkVq5HZP+VoNZI4ino=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV0vi5Y4uIslgywZz48mMq7dzrbvONclOaG0wGpNWLGWUFBcUs
	MGIaW/KsIRTV6iCzlWrNzCWeIC1Tx4+zMzjeoq+SPIBm10TkNWxFEi1Q
X-Gm-Gg: AZFdTZdZ62S6rjWITPsxO8RHrF6N5DBeUEQGKQ4Isq7QnZT03H/UzCnSXwrUYTbbYRS
	xr+Mb6zJgt/2g8pxjykEglK2FMj9zM+72anSBD0aL/VUh/CRTTB1CIkST0aaXYhwFOvneJII1pI
	RBKlodfHbn069a4EQ9Sx8fmkIhPnk/F04hakJ06ZhSFX7LNPfAbgT3mHY+GqnkAUOROrWRokOm8
	urnbZ95tp5H78eZcMwbR4VOp3/240IgTUK22fyeXQUai+fOv6tFFoW+kdonma4qi8ykHNiomuf3
	ptwrPPGV3x7sxHXprnJ1G9EoegUzUoLsC89AalWilBj+darQ81dfv+nep4jaA2w8/j3gaI1nsOa
	nk+JBVxfO1EaR5q7T4sFyevnbWrRQ/QPAq6MYCSSPykhgZVIZuOb8xnw3Uzta9zU5/MKrzN1PTA
	I/rbJPx1e/Qq0LcmsgEJrCq75YFvBhDVtvhRMsMoaiqcpD5TvwqNTT8cbD8gRec4sbtE7JsRSTl
	YrmJVfNC6Xh6DKGCnHlFELBcfIZdHcner3pC7UqyxXfhbybG0cBSakhUCM+khzDOzNebUm7uKaq
	ogwgw4zhae84dXZC5zbn78TQCofKLnMnokVGyLit
X-Received: by 2002:a17:903:190:b0:2f5:317:1619 with SMTP id d9443c01a7336-2f52126a2b1mr16981995ad.44.1797417830275;
        Wed, 16 Dec 2026 02:43:50 -0800 (PST)
Received: from iris.. ([39.183.161.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e5bsm44058245ad.15.2026.12.16.02.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:43:49 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol.vincent@wanadoo.fr>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH can] can: slcan: use spin_lock_bh() in slcan_transmit_cmd()
Date: Wed, 16 Dec 2026 18:43:22 +0800
Message-Id: <20261216104322.3325478-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179734360494.3133.6938330863832771018@kernel.org>
References: <179734360494.3133.6938330863832771018@kernel.org>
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

Agreed, thank you for the review.

__dev_open() runs ndo_open() before dev_activate() and __dev_close_many()
deactivates qdiscs before ndo_stop(), so this fixes the lockdep IRQ lock
inversion warning rather than a reachable same-CPU deadlock during
open/close. I will update the commit message, remove the inaccurate
"before netif_stop_queue()" wording, drop Cc: stable, and send v2.

pw-bot: cr
