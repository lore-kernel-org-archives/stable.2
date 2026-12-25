Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798233229;
	b=VxQSmgMUE/WwQ8nPorjPFqsapaeVntW0sSWMBxH1bLzBm24KDbXbQj4Ft9Rx0s3Vnwqg
	 4W/koIwOCLFXmz6xjFEi9GlbqIi3Zt2nTsQjefeD0avVLyA4RJBr0KaJW/GJXjPvhofre
	 wziXjdyvVAqrVNbDs6MLN3DT7klEoYGM49f4f9dJzwO+37qO3pdAX58eSyVnq+ISJ4IyW
	 6igW1lRmh8P13lplAfiW7UzPw/eZCOY4S1Z2zFom21GA7ga6oNLIqKvHhSfany/6aVIWv
	 O+5INQ2pHqcSNR3B1y+UM/VTNdK/3Csl10s46pdfsDcbhvy4hxn6JI5DeYqwJrp1uyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=44WogQwELt/iBfvE+jdHXEkcVXBUmcUrzOZKRQTOGvY=;
	b=Ipj0Va/YZqyaN5jo+O4PH7nJc7KgBAXWXxR19e7xH6DVSh5tecVkG4pQhlJiGu28CbGs
	 fvkUEY0HQgiLDw6jzu0+vNw8OI2Oy2LiC/y9VfJ8c/+lirahhrOdeaSiYuHEvHVwYxiFl
	 JQXZXUsUhv7fTNRtQGInwzHwO7yJQby9LM7xXxglMPK6gGSfvIU4msc/u8Gy0rS0E8m7N
	 KARDn6oUEZurIJSerHV/F4rO8A7RSDIdfu6cSDn7x2dq1+fU6+3PAHMqHnktTEeR/JTEr
	 8wvylPCVZJV0buuuaz0C5WK5gFoozb87FtjVN6n9MnRjlkA4l1Xf2KWHuMLFxLi17BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J8I55rYq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C993606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 21:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C993606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J8I55rYq
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-68093fbb824so2539672d50.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:13:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798233228; cv=none;
        d=google.com; s=arc-20260327;
        b=iXwZPmPQqTgKK51zB6admRBIUJs8oYsfdIqo4B/B+u990K4JK9LxahT56OXw6CAstk
         Tm89vBhLnHp8NA+FRmIGAaQaXo5O+bOQ9eBtL090aD94v7IY6qDl21NBXcOh7wTXZOF5
         Y2h7c4YmUFrKlDayy4Gan49RJGEp7/sT5CRW41CfBEoYp/buaaKAcpwp4ilL1SKmM4sX
         TNhzeB2YggQUEEBDF5mtJBF8dGFKClCDH8jX2rTm0j44IMsR/LKzljp/WzN5tZKk0Bbq
         X0ePweAlzLmW6FyYuB/7aO7yeJNYtkG9g2kuh/vQ9XaotlPLt6kAk6ekxvMPshcJMIs4
         8qHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=44WogQwELt/iBfvE+jdHXEkcVXBUmcUrzOZKRQTOGvY=;
        fh=RvEWwL4CdzthXqFPrJY1v5EhszSUJtREhzms1oh7XMQ=;
        b=BBSBE2OtJzGK16ljhBpl5inKh2dkD7UOy604Fj3x/znqZ9M+6RRW3RBpBy35xj71Y6
         I/uxCmYKYU4X2p5J7cqd/kkUNvE3pmMnwCF/5mSnAp38r5YBAv/CdSsWmsCCFtfHl/6w
         UXgTTLJLRJUv6BMHTyKr6yfSbe8r0I6oZybTfzE5E5jwbQI+Q2KarqvZPp/8gigA+1x7
         LbBhvNZa8PXFknTE7bT9aozODQauxmy7NqENATqw2FidRLte1il3aL3jNWpsLpeUVIiU
         CDRqZ4UtO9oaiU62MeUM5VOl3fHlE0i4mEiRg8BTYMKJFDh9ACGn8F3RIkMnDXe6DS2v
         V+Zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233228; x=1798838028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44WogQwELt/iBfvE+jdHXEkcVXBUmcUrzOZKRQTOGvY=;
        b=J8I55rYqhikzt01GIjk6Njul7gC+eiBwx1eMeyH19rNS7Lm8ZItRBiZbVIncAEEvZF
         XzHZbkVGb6RN6npUpKogCKhFBczl9AZMayRYk5hrgYlzVGW74OSmHbbBshtf65n03myW
         TwBcgfeGisUkj+uNLL8xWGUuxwBjYG+HATRX//JO2/nc2U3GYmLPQdJLCEwAOMm+bDZc
         p3iwW9R4113e5gH4TfzY0jNRvXk1YccbWm34DeqzxJLYSaYKkleT+fJiL84nGJEmWELp
         AaF80Aj/nnAXvy325NflzNrXvP/Ldo3oYPWiUtCHb6DOjYQNdVpg+zGWAIitcwkb1Xzk
         dZiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233228; x=1798838028;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=44WogQwELt/iBfvE+jdHXEkcVXBUmcUrzOZKRQTOGvY=;
        b=lRO4hXyWZCWkEDkzTl7XDLlTLDzK3e1q0TibAtPYRmQMaaTk0h3t5uMwDDB4pnjNLs
         /JhS2t/cOKhTXmQiBGDvCDKTHrFlsWLxgynrJFwFbHKCsN1AzfE1DSeM0Nx/RzNSqAaL
         C0tgA8Vy7taIif7HxDXPnIuZmjeonR+lJg/E7viMPbr47DOz/Bbwvp3BgUr1rvt9HQmm
         LiWsLB/lD0hVES+hc2+lUVl5UJTUfSxw2eMdx6K0GHeSoXI1PISYXAS9CWbVwvl1PxI+
         CbuSqV2lT4ciJowOMmRBi8SMhykUQ1KdurExpM9pHZzFTn0+triehmtH6ZRb1LwcXg/8
         BK6A==
X-Gm-Message-State: AB4q+uGsDLRDzZrsIkuz3fbVVF79CpXFAZZ7hpZvvujoxN/J5cK86SsI
	7iHoFm0y6RvKOs+MmkCkksAiT8HEwq7agUnnCl5sSoeUaca2ul+wCZaXNJXjsX7dXFOYGF899fh
	Po5Ok8fA0Xucuy7xOknwj8WJqv0hXb90erdZY
X-Gm-Gg: AZFdTZfm+bYcpCxdXBjN6VE/wbhDwu6uhLf3fPvyExqCetEIyT5+RxYSdLprjnqc8LP
	cMApRmWayygM2bQ1JYNZ878lRCBzti5ynDiUbHbSgYFLQ5LcpXQCfgWsQUrcCz/uMWDBx9nvOEh
	fHQgzrYX5j0XleMu7634bqbHOsTNblqdKM7A/wi9tehyqNCm9aCN9P65WnEwBOSrpb3d8UYZo7T
	3hODVAlFBjukL51oiJTFrhZWnCdB2O/gWw2RHzizLghJVMq+qhQDZeMiYUbpoOVaTR4Klnb/hDg
	d9v8ctjnXl1adXYUDAksvMk+H/TONg05JDXHJglie5w86l8qqbNdQXCPKVjNrYUHWNoiw6c+A7j
	KLckGR0tNrrpuWbwmQTbL8NiRbpFAjj73ABfOYqjnY2d/tUzMg/Nei1CvQ8+C/WsBh1qkbbINTs
	JuNKRUD7738rx62GwM5eanHsGOWWme0QGQAw==
X-Received: by 2002:a05:690e:b85:b0:681:f445:9a7f with SMTP id
 956f58d0204a3-6820eb98d57mr3471736d50.98.1798233227907; Fri, 25 Dec 2026
 13:13:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Rodrigo_Mart=C3=ADnez?= <rear097@gmail.com>
Date: Fri, 25 Dec 2026 15:13:37 -0600
X-Gm-Features: Aa3M54qJXNgS71BpnkzVYhAZHapt6um0bnTFJKwohq-29w9O8Ucbz1Jav2Z5tNY
Message-ID: <CAF1-=KdqkjCPuxL3+Sc02iuxom_+4Nwj1_roqaWn_8QPoKHE7Q@mail.gmail.com>
Subject: [BACKPORT REQUEST] efed63bc78ede446f8bdc3b7b1730882016d332d
To: stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg and Sasha,

Could you please consider backporting the following commit to the
active LTS branches (e.g., 6.12.x, 6.18.x and 7.3.x)?

Commit: efed63bc78ede446f8bdc3b7b1730882016d332d
Subject: ACPI: video: add backlight=3Dnative DMI quirk on Acer Nitro AN515-=
58

This is a small 8-line DMI quirk entry in drivers/acpi/video_detect.c
that restores brightness control on the Acer Nitro AN515-58 with
hybrid graphics, where nvidia_wmi_ec_backlight fails to probe.

Thanks in advance,
Andr=C3=A9
