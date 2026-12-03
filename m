Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305688;
	b=L42wUlmzX5eIfox7k0EKBtXsL2Hw/DoEl8/ZlHOzJ2aPZdp5Cz0crc1PWQIGKJ6pEyk4
	 JKzCZv4T60s/RbXXTijB6IGMd2JAXqASkES4Kbt6Q28mTvzPreeHqZDxA4Ga0ahGnQwUC
	 J5iTBWi0Hsni4a8JxiicrECbsehR7IX2rf4uBgJtxW0SRt1PQ+RSDilSVh7MsLowR+ovK
	 KA11DOA/u+NTiFEy6n+okKEDR9dfRZxh/rmllBz4jgFDG3yPcw9yuoKfQw9/r6iwLBWQ3
	 PEteA7TFariQHp8ROH2indAlClZ3qUJ7htytIfKcmbS+mVjo/gZDnXeXtvyoac0pEAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nItcy/R7UMDKigYfpP/MprQYVa5d4JfSvJ9KFWbr8rQ=;
	b=Mwt3zmt4eVQ6eKpI4RFsHs3hWjJYwYRZIsXL2Cgy0GbCYC4LWFg/775du5UCkPwipvIA
	 go+u16TRz8m56iyrR9Ab/vr8fyxGVFfTHYrHz834ujPKvNYsmtuqeov7UqDxAOC+UZMYs
	 YzOlvxay0iMY6je2oAoCz7yONxQ6wjk48NYcxvra6Q4eiYxw2oScCko8r9/uAPp2fz2n4
	 QId3QbQd0zlguoP4m7TRzVQ7/vwSwqTRStxctAAerC0s+l6tlS8NHwXtyRqZGjCaPR38/
	 WZRBS5WGeuZGdgF3ayQAINQcovLqbmVYGK5irTrCT9umSNInP/RyeFgMt6wXMq9SQaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQqXvGfY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27DB606A338
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQqXvGfY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58B21F0089A;
	Thu,  3 Dec 2026 13:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305688;
	bh=nItcy/R7UMDKigYfpP/MprQYVa5d4JfSvJ9KFWbr8rQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mQqXvGfY3H3Fh0iTMRJqeQaSBlDJ4dHywFYlnXn7e41YtGKB9jDVNY2Zfgk8WZinc
	 Z4KlWCXVxBjYW/aTWp/dQGQp5PUSDbgATAMcLjyleGUqDgblqRVuXW2S0cN6gjpmp5
	 Tay1G6ISz4BRgjtBhtQ9sSJNDbkGI+q/ejCXMu6cq+ePsrVI1Q7wl090RwBpI5dT1x
	 GSt550YxC3QwLSyhqYoE3TXkSgGyKTJSd+58lAXMLlyxTR0ID6PdVjgJ+MzYObQonJ
	 z+eeaIkPJNja4Kye/iFkvu5U7cqDeB7E5aFk85z2mOqMnGFl4Pv65sFaqaVMzlOEtX
	 nQoHqYhRMBFZQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Kent Gibson <warthog618@gmail.com>
Subject: Re: [PATCH 7.3.y] gpiolib: don't overwrite the entire flags field in gpiod_free_commit()
Date: Thu,  3 Dec 2026 08:47:40 -0500
Message-ID: <2026-12-03-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202154502.212029-1-warthog618@gmail.com>
References: <20261202154502.212029-1-warthog618@gmail.com>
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

> Use set_mask_bits() to clear all request-related flags in one go
> instead of risking racing with concurrent users and overwriting any
> changes they could have done between READ_ONCE() and WRITE_ONCE().

For 7.3 and 6.18 I took 8509d643ffb7 ("gpiolib: clear debounce period
before the "requested" flag") and then the mainline version of this
patch, which applies as is once that one is in. So this and your 6.18
backport aren't needed. Your 6.12 backport is queued for 6.12, thanks.

-- 
Thanks,
Sasha
