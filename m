Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254516;
	b=GhIpLj3/VPSsKjDMv+Ue4KZa7gFMgYDMuRXPxHJ2lRmkKvyySVYi1OWv1wAH914XvbNN
	 dA0iETURzdXxVwftJPpve2sCBE84W+jgwvy12TgbycgZnxz/RaYIEOR+W71Egc+6WO0in
	 QivG/WSCEdcvTzqNaWxAJQTLh9dZlsvsaMDpE1JdSKHvtx6FGapIp42iR2eKgOducJqcj
	 NvOwrskUfJ7DKUE8YSZE8M1yPr/lLBZFmbNMmoRqYIGG26joTzgsWARGd/GoOdbRofZvx
	 Xz7nqwxx2VlKTclE87Pwta5GxNDGS1N6p24zgmnIbCTqCFnrDPZR4chqtMCVY9oFGiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=oHJjxmcDNRP7eQ70husVR6wRXuUq6PiwJtPhR/gYpfU=;
	b=edPtMTn7nFw15PQ1IwUKuYeQda9MlcYJ7BlRaNEUcMTrFCUWTlYN46PneJvgzJoQCKKC
	 rqI07QuxKMxUJLwZZoZ3aa/3QN7jo9oQFBhOvmdKJo158IsW+l/yGaVfeUzq/UWoUAOpU
	 ihc+lI867ZXU+o9uaYEbcMJ8hVt6neqskJJ+oIqWt88fyKCEVbl+VNRm3KeXDOTL9/HFq
	 H8P150N9jClzMlY85i09YYGeleEfu5FSeSagRRCgLuEwzfS3fmo1BJARHEK6moaSjfii6
	 YdGN8HrgfhFeYQU1AMjBQjCW75gi6vj5yLpUTew4KIxLM/hFRcO52cwSd2IA2UOs4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b="jrTl/ds0";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A10E606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A10E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=jrTl/ds0
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so34203445e9.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797254514; x=1797859314; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oHJjxmcDNRP7eQ70husVR6wRXuUq6PiwJtPhR/gYpfU=;
        b=jrTl/ds0UnijxcrXbzDFHfnZppYOwZ4wZG4osjlTt0UpouTVU/l+JsQQInsRydEloE
         GX6Xi2/SC212B6LJ47j895A9+0MrsNwx6qhkNImVaxZE9nl4iOnXSIWZNZjIb93Frp+X
         g3BdQi+uIga3UNpqXR6j6XR8ECM60edbNc5CCxAm52/oSUbLe5MoGmMEfByxfnMEeKkj
         9SKw+1shHz9WFAy1t9qhja9mLRO+fXJXU8Erk1jjDwqb+pLhJffcWPjJ0KGfo1CXaR9y
         AtJUCsr+6L0m9rt1ePd5Nax9KCZ9Sb9fClBxtyxmR5M4ryNrCKQEYg8RWxe2OpHuXrwW
         2BHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254514; x=1797859314;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oHJjxmcDNRP7eQ70husVR6wRXuUq6PiwJtPhR/gYpfU=;
        b=IzJ5FiLsnHXo3iFBLhlGktscdM0V3lbn1LnWqe88uIt1n0/SbixCsEQONAmNlQp52a
         FFEKPWGkikXrupKDNzWINomUx65TkEFLvMx5517z2EFW5cWzv+Yf0qCw5tjC/NJUNbmQ
         KHFob5mt6LwrkNf6HjwyHYZLf3R0mCeattFoa2QtjXODP5P1wJ7HvuDQ0WYVJ9dm6hIY
         KnsP1qJb/eeyGh/aqAzvs9Cx7AAaXbtqgyU03V7Qi6SHLX234hlO7W7ZRCq7WwNiD+x6
         xUHfZE11g8M1WuftxiiM61F0Ev5/rvvZAbHEmV96G1D8lki8NAzohNxHv5L0cQ7qcnuD
         o+QA==
X-Forwarded-Encrypted: i=1; AL+hErGH3Cy6729TsZikH9HUrqK/ll0YuFhFFn60VbnFL9riPhw33VmfLQbAsIHPWE6/JDZmuGeSeiM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vg/xTylm3qqoonb/veX9j7c7PLBk8cf1l3xmJf6o2lobUPJkd
	NydqEa9+8ryKgMdE+BN4S3vU8nD0Ngg38/1lPh9TDLiF8rDIzyDhuhblxDB/BUJriGk=
X-Gm-Gg: AZFdTZc8+g6ynQmDOCUVB1ku9fe1bEWMYc/V7q1C9IPg6ULNEfeKxlpP+WrDBXLiZB1
	Qnv1LeWK3/IaFMLHKEDvS0Gp/vHZrgUnA1HTh+OAgOgMLvN4jWHCErcEZzeoEiGYt0EPBdfNtgf
	6+rbYUUzuI2yIzwXBtSM5k2SbF/FoBI1jmSGEEih/PWIMpnuHrxe04zrzqtM+wmP15wgwx8yFOx
	o8RrHO498L0GFh6Mtrps80k/4KQ/gsEOuNk+uheFAETf/fENrwLfeG+j9w9h+ubV4gzf+fK2th/
	E0grZq+tI95OGK6OQ1CvgmEzmALbyE7Bouwjy89j0t9qlNcrmEfcVul+ONL3VKpSwePW3JJb786
	nol9enUP23cKzF3mWuCfkj1RqAWdRE2k8lsiJEbf+3Jd227pJfWmtzSYlGmUka0bSISpUa2J0Mc
	AElqHFrzYoU/+w9YGAlMv7BLnnZm8cHyBDwPnvHeMs1u7ZJiplmK2Tlq+5lhL0o3aCEf7JmIHfw
	DwS/j8bbKfUVcdfa2sLQKwMa7un+m/vWFYAW4SxLnPJunPgIndlZX/of0agT3OAmaIL62hgH37G
	uINwR/9kwCe8VYiz1yBgm7Fl
X-Received: by 2002:a05:600c:4513:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bc368c02acmr120186235e9.31.1797254514449;
        Mon, 14 Dec 2026 05:21:54 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd858058cesm48179315e9.12.2026.12.14.05.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:21:54 -0800 (PST)
Date: Mon, 14 Dec 2026 14:21:51 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
	linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: retry inline data conversion on -EAGAIN
Message-ID: <20261214132110-ax_tRiL2rtNNvpti-petr.vanek@e2b.dev>
References: <20261130094048.1869586-1-petr.vanek@e2b.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130094048.1869586-1-petr.vanek@e2b.dev>

On Mon, Nov 30, 2026 at 10:40:48AM +0100, Petr Vaněk wrote:
> Commit e2c4c49dee64 ("ext4: restart handle if credits are insufficient
> during allocating blocks") made ext4_block_write_begin() return -EAGAIN
> when it cannot extend the handle, and taught its callers in inode.c to
> retry.  ext4_convert_inline_data_to_extent() was missed and passes the
> error to write(2).  It always needs the extension, because its handle is
> sized before the inode has an extent tree, so with nodelalloc a write
> that converts inline data fails with EAGAIN when a commit starts.

This is now patch 4/8 of the v2 series, with the same diff, after a
patch that restores the inline data when mapping block 0 fails, which
addresses Sashiko's finding:
https://lore.kernel.org/linux-ext4/20261214130526.1892040-1-petr.vanek@e2b.dev/

Please take it from there.

Petr
