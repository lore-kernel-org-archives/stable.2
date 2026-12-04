Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362975;
	b=I6sZpG8oQ0IIdDSSMLnR8wWc0tEwRUt8+zsMkzPWwjT357WBd72cmcHKZAOqlinC9ZLd
	 rBoWfLVcfvn9ninfCHslVUEOEeAF5fbfoEPT72sy/l+1q1CqB72qhi79IT/jo8AstIi7k
	 AgM0bMdzS9SExGpO8/0vNZg/B/mHzUJuniQctTLOj1lp8YcbzTmLoDpm0NsgtYvWNl2if
	 xsH4VYtSClhVrKfsth1ipvKkUW3yR6XyTxsZdGEY9oDaBOq1B2ISyoyF1RiDy8HoFltio
	 SRPqP3PhVmRRjFR4pG5r80TCUODjAiQ2xPbbPYNx4FHAnmtmApBiiuDvIvocNsQqupg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=iUYxlDzHfnynlV+7CCjBxgXCJWi1C+i026LTkb4sTCo=;
	b=XjANAURcJ3i4SGv4gMq6SN/s0KzdVPpCsJtEr8y7jNg0rZrNC4rJm3c91nKKffVCsmUK
	 4pSq/gH0b99/THuPICPcpSQL8WZx/u8sWw5M0UynpD7MR3Y12mh/nnmfE/HzLOnZ96KGT
	 rDzGu570J/sj4MmRSNSBpQIOYDF/X9AdTVFWRJazp7yi5vanCaYZxAMDOp/ie3f8BSTk6
	 ffFvGiyDTNWXLjQ4Ppq9H4HsxM6DclpDP+esphkvGzTXAiK7DZhkd4AgJQ1PyLf/JK3hW
	 Al0Nv6xyEdNNwZg5LdVc5/qneAtMXyvF7MSc/jtqj5dj6jY4izzVpXbjumALqCKga/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFNHc3C;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221E6606A335
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221E6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFNHc3C
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2efb7c0225bso1819965ad.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 21:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362974; x=1796967774; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iUYxlDzHfnynlV+7CCjBxgXCJWi1C+i026LTkb4sTCo=;
        b=KJFNHc3C9CHpy/3lJGP2RQ76iQJPotN73lheekJmHgIzKR7CS76nqhnGtIDNLp71nL
         ErsgQKCUrJeKKaiSnkX4Vit0d9d3BH5Af45HXXmD0Rbw3EUxsH54oq0LbqyTQvpO7Ybb
         4XUNZ17QrSCZ5QY4wMUnwTSN+kcCH5+/GUQGMgCJpDLWbpq8nCDKVkgmq0R6it7K1VEc
         mOuc8E9Z2ignMqSzABiAYJ03D6KlVatdZLjKyIOCFSgb48Q+IC18Ys1sIRQIhiQSXkRn
         rxFspISdmwhTN1SvLNJQee3ssQYcHMkxL17aF9Js8mXoVDcduQyNg29GtWP7qgfuVzYC
         Mjfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362974; x=1796967774;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUYxlDzHfnynlV+7CCjBxgXCJWi1C+i026LTkb4sTCo=;
        b=JKMdWzTrS1Erbltvpfut9h9fZW0ApieEa8MqYpN+6XPmkgcfEICHv3MGSDYJJWZbUB
         wx9aK/vD/2FUkOXsXqy9nrNhPTEo1XMw1HKothmOYtqKqNrtfOVUC7xo0JJiLUTNZpB8
         ts15e1bQoUyh2iuQv2q0S6Gcen+eHxIrsWoJ55yMOi1hoC+ARa1bJx+3fF3Rzgicn+Sw
         T6FsOZ1LrUkgVYrrfkqWqh1bD0Iv+LNrKCm8HlvuXFDO4buRt4kJ2SUwvuk5Rpu4x5fN
         3jWJIEdV+XWzJJXxpYtnLdQOOzM5Wr6pX/RmDv4ojqe/2tOjf0oI8QARo6vVgEULj/Cw
         wxLA==
X-Forwarded-Encrypted: i=1; AL+hErE92JgW/ym33i9vINqwV+lpK3pTNGqKnzoztU7lZSIqJqB0kiDHQ1qMhJNVEIFbcBmzAD8aKTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zZ6owHoTHuRQrRYzv3iMKTdZ2mQVEclFLmlCOZahuTvXrWW4T
	ANMKe5yc8za2WC761bdSD4o9VxoohY+rDl31AFWPWxrbxkp9JBviPIgG
X-Gm-Gg: AZFdTZc5OXK/nzWUDP0IKk1EK+sbuWx6MqHsE9jEW5P6hqTnaAPuHVLJgILcyGwnaXA
	rms4I+rBYvtnOzq2Sp5b2ES6aDySF/lTwJV/BRMmeVLM/9GuIELNy6LDFXMv3/2iyj95AemDFoO
	TH0XHwOBd/ersJquS1qTUoaPS7pCyqahglVyuCKc/8Xi4ogR/Sj1kzM5PSSNGp1XysgCRFbHFp9
	4SIIzx9vU+4uRTIh1pzGW7UYFYydZ7g2F6VoGE26k+6uEZvgT5WWITx/l88SUT5XlYrgoV2WOgg
	80jkHRKClD3bc+yfPawnkfGeN/RyjOo6cEQeZAZnsEb/akP3GNv5pSJJw3RTyhkTjvpNqZod0ib
	S8uXFgrtuOE/D5dvwJfiCYV1LXPq88CP5YTt4IBRG9Slhgkdo3bHnJWNq+wtEJHhri4Jg9PNRbk
	8wE6dcXtZiDwFJm0Tt8LGSgoxwrfzCh4XlCmCYcH+Vl3y94LueKkqJSIA76l82q8OVQkllan7/S
	7HvuWkcaLqMDEfZoIAHx758fRJUGCwU8kC2RpQxboejrXe7Exk6scvzIY+OgZQyLzvhrcXmYH1I
	ZrNZeYfj1Ys5gBc8mzrMIlLFv0r2TMk2xT0xF8VWhKhbvwuRXkLZbqq3S8sC8nfvEqQLGhJbrPm
	lhk9806JbV7vUJ17oRZ70l3FWHJDrdQT9A47KdaKS1t/koFFzDsOMxoQojRh1Pg==
X-Received: by 2002:a17:902:db06:b0:2f0:d98e:b8cd with SMTP id d9443c01a7336-2f1ba24e707mr6784705ad.7.1796362974269;
        Thu, 03 Dec 2026 21:42:54 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm5103865ad.18.2026.12.03.21.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:42:54 -0800 (PST)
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
Subject: Re: [PATCH 2/3] kunit: fix NULL pointer dereference when filtering
 on module
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 16:22:13 +1100
Message-Id: <179636173387.93735.2443520067818924578.b4-reply@b4>
To: Miao Tianzhong <3514767322@qq.com>
Cc: brendan.higgins@linux.dev, david@davidgow.net, 
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, raemoar63@gmail.com, 
 stable@vger.kernel.org
In-Reply-To: <tencent_20FF1E9282C0868E226A309E50F70F61D908@qq.com>
References: <cover.1796351229.git.3514767322@qq.com>
 <tencent_20FF1E9282C0868E226A309E50F70F61D908@qq.com>
X-Mailer: b4 0.16.0

Hi Tianzhong,

On Fri, 04 Dec 2026 10:57:21 +0800 Miao Tianzhong wrote:

> A test case that has no module_name (or a suite whose first test case
> has none) produces a NULL attribute value, and attr_string_filter()
> passes it to strcmp(), which dereferences NULL and panics the kernel.

The handshake tests and Rust KUnit tests both leave module_name NULL, so
booting with kunit.filter=module=<name> panics when they are built in.
Maybe worth mentioning in the commit message.

Tests passed on UML with both. Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Tested-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
