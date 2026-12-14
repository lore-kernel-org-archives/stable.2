Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272915;
	b=coYs5RGCgh72k8S8OB5J3bdGKPNlBbSd9srzQHuZ0bl/h7n9m8g/8Et4Su6a9+TOMPP3
	 HuK6HhQbWgaaqDUQ8P6JJ0DuMv1ilmoYdg64PeQJ74iRIAijbxBIe0EFqA28bLmxAxA7D
	 czzobg24iY8BIfV0Z+5jyD7rsKMXJPJq4qUDUHKr7M02cAk33GiYfBe5ZWY39clR1TtqA
	 ui307PZ/zl23hBSXEs0qt9K/ovPY4ATXVNtS7mHxLLsybYm5Ep4D1hyXquw4aMb8wvNGm
	 22z9d9TPEskxtoqNy7mjkQcDyClDDq5zOitdpXPNAdgpRwC3+3dIoQ19DJeZSoNn1+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
	b=UD85ddbpzUL8nyAUFPsfJ4tO0Y3xEcS2QLMS+7t2swIkberHVBsI5pCulK92Sj2suEFM
	 oFdD4xe36qUvDlgPqkZlIvh+nBATqGFZfJR9pt1EN/y2ixtAvgJfoMcPLLg07MXmPLFCA
	 Soloh8S1kd4I5urOkHnGA1FJarshh+vDug7GCzkuUl54YLb+DjXvLf18ycnqHwnhNPtRc
	 lVySmzYQb5y9KnGSH1gxR3t49wGibiymtcJpWzwL4QqqtPMRWXjsE0tR6il5iRjgm4tax
	 eE0Po/uXZ7ZjS1awIZMgxYfaxxhgbxzerowgS/HWiMXXLjzUjziYsKxobrW7ijo6f/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeIDavsD;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFC0606A321
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DFC0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeIDavsD
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1c94c0bdfso626466a12.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272914; x=1797877714; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
        b=qeIDavsDR6WqGslNYR/7Bvokt8SRkbwXcpFjM9ggh+ytUFLzchwzthd2mMQnTSij70
         VUOFYQvIjDOkiWHUWhHgGXjVNIHiJoQri2RfurqDSbRn5UQXdclkwhwY0uUK3T0xRZPg
         cJAmolL/ZvSwb/+dzbQlteHjCrdEuB66HjYmecltNB62kInCjm0PWO5DOfqv5H+iffEL
         Z86078CGR+2HJYgVL4k3L/QlceZ5EbMoc3e6VGw0H52ahznb9oM5ZTK8+MfG0ckqzG2C
         miEqmw+jMnkxy9zmcrMq237W9n7dqmeEUFaN94TGIHxDY50/odQcsVX3IIeg4JfxNmjd
         ieZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272914; x=1797877714;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgBuE0ZNlmHoGRVsm70Tezf4et0lRigdpNlQiNKauDc=;
        b=WHX89qygy5vK7YUfm3nZ/GPWhQoK7weBGcxXjzBjLdK7jD19jEvwc1jqCryAfqEgoI
         /us6zntQP4bOEgBVgGmOYZWrmQ6CRjSAaB2XPQ4mPN1x804TpSX0ObRsrBlPd+QM4yRn
         6r9KxjeVESTn/UMbaGpujNuWX89tVXwRaO8oSVzHcKKkUjajyKKV5eN83lLKdtvXxrlx
         gzelIhdINdZRBlxqW8Tg9DeeLTB1crl9sjbWO3DPR5CFzZTHiUU4aXHelnUUu7SLRZ4B
         aYZBFTp/bBEf451WHEVs9UUprZieaTockkCR5kMIlNsXmLVInkRlNKqwurqdkizsnTXk
         6whA==
X-Forwarded-Encrypted: i=1; AL+hErHKaUrjXBsEzmG/RdGBmJ9/uLrQRuz/F6oIIKuHRrNTRB1hnWMeWq1FWMBpFE5a6EaM8BRztig=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sV7zpHtUInOeRm7bWCRqQQfYS2FaqTzY02oUiRpEfhxXQ8KKw
	+L+SQXRWpbw5SW0xeUiGZ7+z53TgRA7FA6OBLWFKH5Fr+BRHQ/Tr9Ow6
X-Gm-Gg: AZFdTZejs1587mu+99QS0leUddSyKzxBwXrWRRmNj534EFGP4eEANQXgA/ZfVtCgUC1
	bzM+8Hs/w40RW4tnoRKUfRLdHaSfMYUjhvjkfZZ27qf//aRd8wOcEkxyWKa3r6miGyJCqpbItnI
	DsK6yWIRss3HmqJtRssRp/gvV+vCpokBJUL4u1DxVue8FbQXeRRTwJCD7W78l6AHvgajDJjFFV5
	vNdMAYjpvhAYdo6Y4km/bAVpGDpZNKNCaVLTigGxzv4QeNiYQvkEC2ww4JJtBNtH7DipckHgxjv
	EpBSjNqwz5vKMf34zIff+NW0JB/QL3sEp0HERzKl/rVTJ2zNqC1huYU+2rvyBL4XBrta45sP1c8
	KmSWQuLdq50GfQ0KSTSm6A145wZCI1KkOwVXSkStRIDhPDxLrPF+2aQU+urgdR3GKDk6czFjUiU
	8mk2Ec6a02rY6Q+Mee2+/NUXnJtQahQ7wQI167tczbsxg/EtpdDXuXXozSwV59s90PrNoIj8raE
	17JUgPrQV06iXvCLckB7XMKfv5GiiwOPJ4W3941wNy2fpt4hJM+7zk4B8W7s8giM7X2aKXjDbLb
	M9LlPLTSiB6rEAjWZvHDo/cwvGyjjYiwwOekCEfSV2wBKJoZD+itkG0toT8eXXU1jXjwYHPGKG2
	y+QIQzVshU66dZxTEiJiXlIXPoj0gbUFmtqff4jTr8MM3p/Di/VlJEPTrHb9OwQ==
X-Received: by 2002:a05:6a20:eeca:10b0:41c:291a:befb with SMTP id adf61e73a8af0-422f362da16mr3988361637.14.1797272914430;
        Mon, 14 Dec 2026 10:28:34 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:34 -0800 (PST)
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
Subject: Re: [PATCH v4 2/4] mm/damon/paddr: prevent address wrap in LRU
 action walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157082.121.15341682643867397930.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-3-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:46 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
