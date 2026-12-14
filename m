Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264848;
	b=y79bmhdynJDi83oiCPwqTGEcXrIvwx2Gw5XXhRhw1yemayo73/KWlBX7vLYv1nf4kqPT
	 gcdCdNiX8/AlajCQk204eGBSsjdxDaiC5wvRFfZZpgJeRmsb0S5/gRAFaH721V+an/QbM
	 u4UCzhvcUshifptd5IfKvpFJrA7oY9aq8t0/vlzttmGuWvkYE8Bnl7YLpsUrDcb+YHHDe
	 7oTW6ETP+kwauB7J/UQh24zD/DAoXPhu9rh1nPIHeBOR3sc9yKP5aVWOaiRsBtMotmoW3
	 SR1xHg5aP5VuqYKye/gsCKQpEzq0uPisPmj1LYIQY9AGH/xaywUVy1yiioPy6SdamDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=FO23MQxCV3KMVQ1uzbRD1uE0h34yV+dwQsx1G3iQcZA=;
	b=KlfySHRkhvPBYCWgOeivAQ/U1OEz1bIFmk0PkyPaJrRtbe3fa+hzyelhEdjR/8953MHO
	 v3yIwMmmvWKKDh+PJ75I3M+5+omJVZmFPeV7WYkzjo5lzPlI7pJhUl3KEZygnubT99hhK
	 6VadVW1a021f9EqchykU2Ne8QjfuBPoKoJlnO1bDLL1zXInYEil9+/LCevFsbRbi0ixxi
	 pvUBBrGV1Oip0qtkDQVa7vxld9C7gM3TzILrrf2hUWuQO7YvXhGJKIvf8d4hY8C0iQnBR
	 xQArWrjj/uZULBrApyYQBVbASiM6t04Bm6wVlqr+IoSYmCQJyNNHIHscnDduJglW+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMD6PbrY;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D427606A32C
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D427606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMD6PbrY
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so879201c88.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264847; x=1797869647; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FO23MQxCV3KMVQ1uzbRD1uE0h34yV+dwQsx1G3iQcZA=;
        b=JMD6PbrYmTicMiYV74GBLoOX2GRDmLfxb7aWjzsLjauQvvPwrmDNau/xMF1wAyHci5
         HhOuCvTmqUMJ3kGbq1bWD9IFpzA7BDyFN0T4G0+IpXJdqm+q7jfmP5nLTMgjAkjxWa43
         Tp7CKW1YzgqjWSfI3q7y2Y8gLji18HIkt/REtizpraTE/+nOVjJ1RlLxDWNvbOKEmVqt
         aMCa6D9ZV189coD0ryzamcXB+ZNIfgAO73OmCggWb87UVA/G7/pJblk1CRuUFBKuwh+j
         ikYV+OgXhlUAKqX24aBaLFklEKk7mEzIyiY1mp1JmxHBm4O2knuSzUxsoDSJuRGAferE
         DLSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264847; x=1797869647;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FO23MQxCV3KMVQ1uzbRD1uE0h34yV+dwQsx1G3iQcZA=;
        b=CETvuhlciNBVFVN42guWxu1DIlJCpurEEN4trpWnbLpL/FfADXHjUV6U5z6YJpSrDZ
         J37mIuPmUGWC2Qax9kKI4IvDYHKi/19V3XTosAthMkEXiI6mtflwXeInyV04OT65jJo2
         e9IMJxEg3zlJocPaG0k9A0QYrTOWarhmuQKrfbMJn3Km/AD5iF8ObWeOF5auZO0m5IBM
         6fmddBx1bLmI0jkeUh3cmgRCZ35zptTTbVIP/61dInGxgqMj2GcvA5F8J6qsDwutrktt
         MoiPunm5z0sSTzo1Utdtzh6yAmNgaSISVO4xO5ia6TkoX7A2Ygh938B3HEST6xpHWfQ8
         /eKA==
X-Forwarded-Encrypted: i=1; AL+hErGgY9avDS/Guu/FZWYGPiaa2QMqDl3NEXn9KKqdyWl5jg0EkHYa6hu98FR3fjc4s90s8o+oCxE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zC2uUBFMUqP7nBJGMtZK3KtVQ2bfDneXIjw0PWC7MgGYmxIEc
	4R6t8/EXy3N7LYz3sa873JXiDLaXOuGSD1y3nhsiN7zp5zKpXovAKUNI
X-Gm-Gg: AZFdTZdRgB4e6gkvsRiqwOWLrImGdkiAq+GA5cxKBhQIpO0mSs5sph1d6nTQjk5B16B
	W8EHgleyRXCTiJIMqbIAQiz0uX/OSZ/naqa0LlMrTfY7kRsKZ7HJgV/yKHWjZEVPmxFLbJTLwjr
	y3XVYFFxTb3M6tjr3rwem5mAwKvP0JinAugvsYzW2IcvDD3C8xT+1bZ+svD8yFcaso4uYAdjrRE
	n5UMeeT01WeF69zdxYZZB/PRhBH8nmR2Gzd1zMEJTgwlQBzf4h5l+d3XzaesGIFP9jxP5zFL+3O
	1dvRmqr86Rj1J34NaaZpJ5CAFeDR0FshFFnZvmF2b5yR56drjVOVUfrFAWDFEbal47Cb38mJTOc
	fIF/40uDBvSvxpf1eRcUz0I0gZOm/70qHbYdZ0WCH4SaL8wMDPL85iOjcvKq99dZRAxPto5M1M9
	Agg4SlPPppt9EE2ZRJ/vM8UbcdHVmft5O9WlFYpihUgzFG9gxWPd7KYjoMQQyoNd/n1JPsIyPyD
	JVrjfOVRV2uqZ6NhwNfbCncErHY8YXOiRRUBpTKieNsUXoy+0/3AjbKNr84gyvQWUDXDAQ=
X-Received: by 2002:a05:7300:80d6:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-389fc9372a7mr9479870eec.17.1797264847306;
        Mon, 14 Dec 2026 08:14:07 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm31885996eec.4.2026.12.14.08.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:14:06 -0800 (PST)
Date: Mon, 14 Dec 2026 08:14:06 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>,
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 NeilBrown <neilb@suse.de>, linux-raid@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] md: serialize SET_DISK_FAULTY with STOP_ARRAY
In-Reply-To: <20261214093309.1219-1-zhaimingbing@cmss.chinamobile.com>
References: <179607220165.564818.9943258872613147725@gmail.com>
 <20261214093309.1219-1-zhaimingbing@cmss.chinamobile.com>
Message-ID: <179726107515.3891226.16496708590243233858@gmail.com>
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

Hi Mingbing,

On Mon, 14 Dec 2026 17:33:08 +0800, Mingbing Zhai wrote:
> Kyuwon, a run of your reproducer with this applied would be a
> welcome Tested-by.

Thanks for the fix. With this patch applied on v7.4-rc7 (commit
0c2bc7e77f8a), our reproducer no longer triggers the NULL pointer
dereference in md_error(), while the unpatched v7.4-rc7 still oopses there.

Tested-by: Kyuwon Cho <kyuwoncho18@gmail.com>

Thanks,
Kyuwon
