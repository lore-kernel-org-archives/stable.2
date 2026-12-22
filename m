Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924295;
	b=cVSBn4ykCdpc4Z6vMlrnwCrP5P3r9HMON6FedQ1reW/Bc3TQf/oY2ldTK+zS3xg3us8g
	 x9vNZ9MidKsXrhpAIcOGRGBqwxivlRbZYBlvuPtXWyS4bcA52U2+1vFbFZHMmbwwerRD8
	 JJYmV+M3a8OsoSB1M6nnb0cDfO6qtmiKoAZFVy7C33/kq2Yj1/CIf6AAsMZToZDQXQVBv
	 8P2+9AGnWRrIh334mF4VwzxIZO/a7d87JgU8sc7rW/JAPeidZZIRjq3XukPYjrjy4Vuma
	 nZ0fxmJytvdI5xeinyh0oA/a1mI5dudpG55o9GuHrasC8N6aCUzSEIT/6CZgUqFiRfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VSicwC4YQs4G9XaHCbMNz6ae2aUHpJra6Hh69Lla7Pg=;
	b=zy7sVz1vQje57xdJH45II0QMiXemGJQPYmBxW6XxItML1tmnkEE9kAh4InYbhTBcKxWk
	 QjUx/4tO33AN+OA7rFSIzok2vU3hTvjxo0jR+wfBfErZh2r6/zHvJ24NvA/vjWG4mErTR
	 LcHkr5/RZFzIWeEIWK3WE8nVZuejcoHplmDIEIgv06xIrDK2Jus2l1uxR4skYnFzRHWUj
	 EHzdcVy7FXVE9CQx0tLZxBHoCt/TU7ASGTdtfZryrjCqfG6sIxTUNB/ChqDwGc55r6zTt
	 iQ0N15j3x9a8xFI4yW4Td+Boxo082SyqYrU9SQJqHICPLx/dA1WQldd1wEkoGdjFXog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQXrSFXX;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBCC606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 07:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBCC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQXrSFXX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so4852755e9.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 23:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797924293; x=1798529093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VSicwC4YQs4G9XaHCbMNz6ae2aUHpJra6Hh69Lla7Pg=;
        b=lQXrSFXX7SDONinnkkuuFTEhSGncd4eE7v2z20l0dkkzNzppd8qiSvhuxR3rhXWgCu
         e2+FqljiPToGG1HvBwGq7nV/nF0C1HALDpyr6NjRU18eGaSLJ4g+lHNJszVvIIc50Hbi
         /rQrsOgvpFd8XOEFTjG3H+uKi8qer1s/Mjz5R2obQ+n4fS8KljgLX/llaePE4oxsVGjP
         XNdapwDrlJXr7MZRVNVH/hBn3z8FFkcn4v2gzs7T7vTtlk+xyyO0LilXXWR0H39gG+og
         bHeYDUrH7coyGz38o675lF9FomKSPc4aLtB76RfpwLGD8HT0ng6YiyWjaobOYaP3ohjl
         t6Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797924293; x=1798529093;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VSicwC4YQs4G9XaHCbMNz6ae2aUHpJra6Hh69Lla7Pg=;
        b=qfa19oory2yK/MdepLGM0LN0QzMHnMQ6QtsZMqKm1+L6rUEZsPMoR8UY5DEefOvc9q
         f318O5y1pBGI+p8+VmlRzFJNWIgNgkqFMhNOHZqjm44J5XV3cfAoe2tWtplWPq3HxV1F
         bv4++h+BJq/s5JPCHr5ctt5IBXU/vY1hQqRl12t6vkDukrjXIzMani97NPaYgEOlUAVt
         VddxS3BFQ8SkC5IejDV2AJ7dzSLHQZEBJJ89/4r+ZmAVOX+y8LZXgExypBFzFKIk4SZ4
         LLcqONHUQWlsgZh3DGNC5m2PMXC6ysyn/TfCmb9gQH++zNvmeAbPbojHbCM6ubtKe7yN
         p8KQ==
X-Forwarded-Encrypted: i=1; AL+hErHhOrEOk1FUiDOBsi4YxAmyrwzjoD0oM2C9+SUTO2P0k2RNRmJrmLmoxvzBB/jPg8MeMsReh3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxtWup0yOE3GEXo3u9nOchh8eSHeQxP0h2axMgIDyAny1JuiLM
	Hi9zMlRbhYOoVfFeMb01R/l7+VzBQ+7JriwCAu2mrN49/hy1I7TH5WU7
X-Gm-Gg: AZFdTZehWL0830hoCCOWHemw/bOG4svrYgK9+NcY7BjBykElkyNBE2cUJQZIDHbwuFX
	QhKn1bBEifOvgGPZAT9i5TJEsr/k2hlAqtiKyPaX48H/YJc2YFLlcHRo3ps/AQYt9j9GdcXRQpL
	HsoodKRL4ZKgtUCjzTWbLefCJycQUqGvgVhyEOq/93s1Hu6jDtwYc6Gs0Qluhu8F4aSxCiYyO5V
	2DPjpYijK1VCMOvO2zKZtPa1ofd5B1BxUHNHmMqQwtnz2oY936trCrKilK5v0ZW2TMCqohYeL0/
	fIkKs2qpl76axq39ApdJXKqcOtEbyxT+h4Psbk6F4ui1yBrwc74GillY2CKvdxPsaA2k3SVPcRq
	XQ3GrnCwUQ4t1JPlFjtggCT45TVyw5DNQavXl3E62LcgXcWKjMn/Gs19d0IpykRzz/elz6tpOZX
	i/C/zS7Tod/YAjPTE71MtUvsnOiZ1xn++KQ2iyMdVAURL4SVWArgUEHFqVd1ZeQ7dvmgI1NfM5t
	Z30wJ0VVKQlyHoD7c8c9D38zGhg7dFqsfe2pg3nme19B1nNF0KDfoDicI9BnDW6nkkbe2glVQDm
	idQvOb+P8yHNh/E2YDiXQeoHlH5bHuL2Eha4b013mTyLjO0sYoXxQvP37fHUYSUV0n93NbdHhHW
	G
X-Received: by 2002:a05:600c:1489:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdccf54b92mr33018665e9.7.1797924293128;
        Mon, 21 Dec 2026 23:24:53 -0800 (PST)
Received: from pumpkin ([213.122.47.161])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm2654281f8f.13.2026.12.21.23.24.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:24:52 -0800 (PST)
Date: Tue, 22 Dec 2026 07:24:51 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>
Subject: Re: [PATCH AUTOSEL 7.3-6.12] soc: fsl: qe: drop
 GPIOD_FLAGS_BIT_NONEXCLUSIVE
Message-ID: <20261222072219.4a8c48f4@pumpkin>
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 11:48:36 -0500
Sasha Levin <sashal@kernel.org> wrote:

This set of nearly 1500 patches got copied to lkml.
That doesn't really help anyone.

David
