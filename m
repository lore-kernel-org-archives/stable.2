Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915233;
	b=h8HJtkM5pPxdGQ43j6QPLt49+VDo5U3LRy7PY97Uw9j+DO7tRfS96hP/XQye1zPHAGlf
	 OZUZkoiFwg0MssvDV/p7i/dyukZ6IC+okQRJjEmb6u+jKqP4+vYCRiV5xdDHNwthgaO2t
	 z9ONWstNQI8L4S0CpUAMiVJP6weGROa0p56JzCofU1K7XECPU/N/E+bT5TH/dD2kUS3r0
	 H86LLPETltiP+vBOsNiFtYvzQ9V9vLZ4THADhJofvl7b/aymPCina3XNuXMQBhwrhUfOv
	 NshPlhB/McW2OI4JPHu1mDPqplEeE07jBcGJwxbKVrAjULOa1EWnNbbtz3yCFMzpvNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
	b=rex7sbcixHpnt2iXAMn3As2Nai6hqxNfaK1j7mfiPMrWcm9mdrxOC+ImD+ftGoED00ty
	 NJ7mzhF6bhiK8Ptrx79gevD2hfKpkTFwzPuU1e2b3KRUiAY3jtvGhq83wMhRodpusKIoL
	 PPv74HunmpsbJsBCgAv4XXboGjqvKHgQSntC9A00YX+NlmNU6PctQMHjIs6ikIBM+PNDq
	 qpZ0w3MOrWnbCOpb5XHLxF0s3bKKvJYUFB8kxsN9m0ms5ApeUidvW4yjt94mWaawADc0r
	 scm6MKR44/4boDdhGUMU1N3iGBOaKQU3EqHTnMZnbDfi0LfJy3Ja7Fdm/UyHuXuXhOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=NqDZaSAr;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E7A606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=NqDZaSAr
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso19166275e9.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796915231; x=1797520031; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
        b=NqDZaSArBJBLML2vwN0XAySHwodBmoAt1t4eirmN/XlIlJQSkEimt+SYb/CW1EzSR+
         daagA/H1kDgVfHWEPHIDy69VZ+6KpNNDfQIt8Y9eaO4NgAP8XgyMkp34eQy4GS7qXcHQ
         VT6/SMRNbp5MuGicj50eJLeSUvFjcn29WHVclAmPvJnjIMiv1uLgnMIlV7r1kfLypcNX
         QJGLsUQM1jtaOtzqx3OkOJMkqV3v5CuydPUwYIyYdMAmZCfbLT+eDSSmvNcBtfhU20Xq
         k9updY00c8O4hlQE0W6PzGXekNgAkmqZoyGQQM+OfLJjfIv5xZ9eY3VgJQM07gYfdGT+
         S8Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915232; x=1797520032;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
        b=WnZxudYV+hDtg7SOjbb2SS9SZhaWqmYwSzD2d4HE4H4aB/Ewl/Iwk2zeE4ifzedzi3
         pJCxJCXX+fzNg9GQyCdYQBM+xK8XLvnYVVam8WcUcHackzOa1Kpy2XKE8l1Cne8SYlr9
         TRk2cvAwhc5GZbjLb0kfjTQFaM15iz6quUlIcUln9x0qyO1zz7vM0OS2cdPx9gELlnam
         WkKH5nnxBvgNAGEfFM6FfQbRWXoVki5sGBO6run1Cq26qPJNm9X/b5gsOGYj40eEf9Jn
         gbqpMDvKqJuL/bQAMVkG8gOqgNkuKpXwQN3RuTSrdqk9sJY9vF4oppQya9+OXJmVQz7W
         YU+w==
X-Gm-Message-State: AB4q+uGNx8k8ujJs/r2WzJbnIHhcZaMcc7Ebc5d/dZjWjrBY7WKGvBWy
	+/vU2B/meKDP7PTCSor+uJRjdKMiSVhLGxxk5r6qaOFs3ZefOlzn7MkQa2ecITxy/6U=
X-Gm-Gg: AZFdTZclaR9HCGPa60CbBiwIeI7fwez9G5jyDo165YR4lDeO3BZqm2Nj+0KSioY8rD0
	FRbNH5P8MuvzHyqmAVxRVKwM8sWuTERwFrgcE9lSQd4In6+SwcewWmDG+ad8ds/PjwWDr+7j/E8
	FOvg52eEI0RuW2GoTdno0pe+V7AgnWfenYKGMAOFt5LmKXk2HDubwhdvJpxYLCc+VD2/B8z7kk3
	2xbaYhTI6HFqpQtykyhjLduKpPyG8D4Is02LdSPVzGbRhFo2d9k4rFVpsCnnJROonL3hQXtR9M6
	l+Jgp1TemCi4QLXJj1EpWDJXZdI5zsTApBCU5PKzz4pKMYf+sEX3MkqvbdwdJgs7bOfnmJcnOLr
	tE5ts7RvoMcAepKLKC/7eFD6TZVjZ3RHHA7HBZZx9lEZNopsJ/4v2+mrXnf9KEsLhfIAgzzk2l1
	Nihe/qDkN0tvY+u9wSv9ECQEr/q8t7TD1hDzrymJC9/nWrxjG9xnga5fy/zPFiEBYoFA9L45HOQ
	uF8SsD8mviLLEiu3FOZXQvdPXXCa2wdhcDv7HgKrwh7O1HyZPOcG1Xc124lI9fKzxp4AqZ3FK1X
	JQzT4oU6qsaSyQTLxMAT6igaPKhenSPVVaViF6JvRX5XnbefKORMYyhIVtP600NJpaI9K8ts
X-Received: by 2002:a5d:5d10:0:b0:4d3:7dc9:c2f with SMTP id ffacd0b85a97d-4e04c3f587fmr10394801f8f.42.1796915226497;
        Thu, 10 Dec 2026 07:07:06 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e2b27704a2sm2233440f8f.47.2026.12.10.07.07.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:07:05 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:07:04 +0100
Message-Id: <DNH5AA7PV7KN.2SMIU4H9UJ314@linbit.com>
Cc: <stable@vger.kernel.org>
Subject: Re: [PATCH v2] drbd: reject an out-of-range offset when decoding a
 compressed bitmap
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>, "Philipp Reisner"
 <philipp.reisner@linbit.com>, "Lars Ellenberg" <lars.ellenberg@linbit.com>,
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 "Jens Axboe" <axboe@kernel.dk>, <drbd-dev@lists.linux.dev>,
 <linux-block@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261006141509.521128-1-yhlee@isslab.korea.ac.kr>
In-Reply-To: <20261006141509.521128-1-yhlee@isslab.korea.ac.kr>

On Tue Oct 6, 2026 at 4:15 PM CEST, Yehyeong Lee wrote:
> recv_bm_rle_bits() decodes a run-length-encoded bitmap from the peer and
> accumulates the bit position s across the runs.  The bound was only
> applied where bits are actually set: a clear run advanced s with no check
> at all, so a peer could leave c->bit_offset past the end of the bitmap
> once the bitstream ran out mid-sequence.  receive_bitmap() then carries
> that offset into the next packet, where the plain-bitmap path computes
> c->bm_words - c->word_offset, underflows it, and hands the result to
> drbd_bm_merge_lel(), which only WARN_ON()s an out-of-range word offset
> before reaching bm_word_to_page_idx() and its BUG_ON().
>
> Check each run against the remaining bitmap before advancing s.  A single
> VLI code decodes to a run length of up to about 2^56, so checking after
> the loop would leave s free to move far out of range (and in principle to
> wrap) in the middle of the sequence; bounding every run instead keeps
> s <=3D c->bm_bits as an invariant, which also means c->bm_bits - s cannot
> underflow.  The set-run bound becomes redundant once that holds --
> e >=3D c->bm_bits is exactly rl > c->bm_bits - s -- so drop it rather tha=
n
> leave a check that can no longer fire.
>
> Fixes: b411b3637fa7 ("The DRBD driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Philipp Reisner <philipp.reisner@linbit.com>
> Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

Looks good.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
