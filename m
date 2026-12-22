Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962094;
	b=LXvR34XxGOE003UGKgtpxsk3E+NWVgwZ2DW6dBs36by3y2E5mQV7ct8WmvC+xJbxGTq6
	 oaHBUW0jB8rK/Ccm9BZJsaw5LbOs+Iq0xgY6NCfQ6cnIF/BY9w4YfCp51qKt5wW6nRK/F
	 0CIyToGc0jun82XBFOAfpS4xjCv9PcUXvxZ7TGc3MKplxVR1k0455wurgaMWRYMqQp6IV
	 0p2O483cHlAwptHungpGX2QcLND44Q0E82vR/Ihwhid7rZAJ98iIYAbm5m4omig3t5Cmr
	 D8X9sAmzQDioZo2jtut9JAEHAkLEd5RuR6hs1Uj8rBrBF+nXbD7uT0UERD0jhTuAgzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
	b=ZgXNWi9DnNeIOBxU7YKP28s5DuqJYqgJ+ZVq5tTNLADahJsPB5fUkK6Fu0FhVdyk3zuT
	 G6N2WqB8IiV2T9HwFppLw1W2w++a8YQ8UwaSFE/EyrfhiEBO/3A6lu5onhFHd3hVkxOmv
	 UYFjHFDM8Av8ReSG2LRhfbs5wczh5m+2vlueq1pvAy7PesigvuCmtskNkeS+LiKF1fJMN
	 AHmCEBxyk6zmONwtIbXFIHwjZRqvuCxtEi5RWCeGaR32hVq2VG3XLunem3A0xPbCXqHNo
	 3FnPeCRrPNZmS6QxXjSO+E1qqGlxLYuJ6ImA7y4H5lxlvtDZ1IjJw+bDyEHYnmLZQIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="IU/U5gJw";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B824606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B824606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IU/U5gJw
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so2027077eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797962092; x=1798566892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
        b=IU/U5gJwWKnH4jJhqbjT3td3zPTqBCDBGfcgMcQNnm+4x9pL24E6sjIKXsDK9BUO85
         Jazd3kh5NG1DbZzz1Lcv5JLEH+JhOIPcERadjH9om6SZKDW+WEg6PRdc4osWHDl0lM/p
         nCGqBL3gZrk929KxKBwQpebVaK7N2/Tu4we7zUJWjO8kLEargKCbWZdiEdwHCvsqTbpF
         NjG52S1ymsQ5UD3RXw4xZYO4XjMbrNUGSqpKX+wmAnndyhn89DVKp71ooatDHQ21q4Dd
         WaDihB2A21cn8O6LGA3Hr1DU5/YNQXrRI9F0JHB2K3lPfgQIw4pnXlDhRtCbAlB6TGuh
         +Rvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962092; x=1798566892;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
        b=bKYs4cmKcp9VAeuyny6U96Lb5kCT+OdeVo6zN4Vl3l9vSahBvEM/Ee2jstg7RWbq10
         AFEKDswloFrE12xhN6iYcBzawchsvQj9M9ZGCduU9pi/TFUhuZ30nNpHieRzydN2mQmO
         QdmyGbkPPkspIgeE37ntsB6WHHENxhnjF6mPDZhLaFqUsmC7TLW8UUlTXh4l4enZy1yR
         ejn7JjxWkhEKQrqHRrhAm63bveNY98uj1WnzdrtiWMOObky+pV0otD1HQeJ9JZxXvJTg
         6INZyTcts7mQ9y7HumgVi1vqyHgr536vJImAI2mcdelWw6zQX/wCm1PZVJ/8OdGnFGao
         CD0Q==
X-Forwarded-Encrypted: i=1; AL+hErFawppmWAFSD3vTIltK5ilBZa1cPHEh95JOcAfx7brJ2lK7lVT3yJz0RktvL448atExIBQjNhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4umPIHhL3JVyB/4eV47SQQZMIKG3wy4CmYQeWRRONktVYCbJh
	CxhHfpJePvNfRZQ4rYqwmq2xTK2NdTCG7Q2LZO7ATyCTOEPFWRYAs385X7GdeQGPrVw=
X-Gm-Gg: AZFdTZfvxspvOcTxccTYOqky4YCj6tPtnZnRNEdTdTBc9ju9L6iaCxXZzNyCNfU58nE
	Xola897CZdPRTZRtp/dvW/IjvvuQdhxa/M9aNXYcT0y+zGJcUrHpiJbzIiL4EHuT1s3ikodXtPZ
	gY9YHKF1YxEk5WaHNozyRuF7HXEPCm9+66lDyBS73OLQJbJirkxxSnphdmaWbto4xOrF7kShxRt
	QnUPhuNUuwwXVUpqEacLW+thKX0VSUyTI+afm7Mjwtk71vyMcHdMEan6/UvIw2lcIUqj0SFZ9L8
	5JgFTMlbyOfDzV9WPtxuAyrlaZwc48LmELRBYf/xgcbCxHuSHlY8DziO4Be0Oyk/nkCn86iRgzC
	tczDiEpB1/SsSx8odxXQKWEr2xoIa8KJjrXtI2gax6CCL9f6qmGH3j6oTtO8efVsuHGG+xBW0ms
	baRnwtq7WFBTNy50fniegKidtzpViO2JLa5TE1ArhfaSJbpGkdYKfA6oi0lpf+mt1yGs7HI6F7z
	2QAuJBApAqiXNsrUvezKJTksNWp+l7poeRNyIFZj4I5yT08GUTELe0IXxT622uBX4ucmyagKBAV
	OqQoA2b0kQTPsx/iRYz8LzS4ZKti0AWS4vApUSW7AnVDoUxrkSqKA04X7tuk7b29v0v6KE8tBan
	AudFcAA7g9nTKKUq68doj646abYfT2WSxPEmUBZnjIfupAVohhkjZEX1xKyq2E6OgcZKj/xTj4P
	rKZIaqQrj3
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38b278cfd7emr3695924eec.21.1797962092436;
        Tue, 22 Dec 2026 09:54:52 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm28867657eec.4.2026.12.22.09.54.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:54:51 -0800 (PST)
Message-ID: <f6de8809-a120-42ca-9859-5fa8557aba3d@kernel.dk>
Date: Tue, 22 Dec 2026 10:54:50 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 00/23] ntfs: delayed allocation accounting and stale
 data fixes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>,
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>,
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Stop spamming with back-to-back revisions, nobody needs to have
multiple versions of this patchset in the same day. Give review
some time, have at least a few days in between.

-- 
Jens Axboe

