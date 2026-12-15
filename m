Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333859;
	b=g/Sdz6CkBdKFsvznTgaQdZUd4OABXrmZtWqX8Z6m+XP3hejb5bXpyevBS5bf2auut4T8
	 NWnAiDz2APCZvrh38F9pQFxKuVfcCmPbfKM8VRDQrKisewTo8FjInqxVVXD6EXPZsrWoS
	 pAMhgSF8G/iPnW6IlVmk9v4CrQFNLB3xbkdFThRIGUnAVxqVFCHwY+8e1MjrYDcUuDBYK
	 hIp9jg+wDOuUP4cOisbOHbonpCpEkb++npQWlFC6LZu4JCnqh+Q1EJpuhDeshnpSykjHP
	 jLaxW/0YPxo6U+uJRF+K730UcdLTbuF09gYVYrpNmF3Px5OWIxr1+0pkBTddjFtSfKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333859;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=PP9UTQNbV3V77cyIf4qV06aw0shqyLKfv9Wgg8MCUec=;
	b=aQXWTnVdsxEu3ht5Uz1VATzLsa6vmIxFD5rmfCPLM8Z7fLPFnVAbiO+jhgKVe/lKX3AQ
	 s+34m3KPGWyplFzKfFVR+sUTzlI2fwscFWgWmg2NJT33Suby6KgY/EktB9mAQy3pJ/cJw
	 /FBjy5FNlrAIgf/GpE5AVOpmVforBcRUqf+Iab0F9KEIODdJU+ESewx7wg0RkE+uinkEk
	 xIGdsvH3cPatnKm0GN6NbZYZsMxC5kZN3E+qxIIK1PZBL9NCh2/Rhm0Y8TZm8BT25Glwq
	 sBKqCm3uhzQKIBjPvwEIzUALw2EyEQXVhZh9PlKCd9w24YSwxLGTMF1awY7RU52y1Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=beyK7D+y;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="BSD557/V";
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0FD606A326
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0FD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=beyK7D+y;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BSD557/V
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 0FA9B7A02F4
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:24:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Tue, 15 Dec 2026 06:24:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797333855;
	 x=1797420255; bh=PP9UTQNbV3V77cyIf4qV06aw0shqyLKfv9Wgg8MCUec=; b=
	beyK7D+y+r5kpfyvhViGVuIZHHZatqzjlLQVIUVZ1p22xEYcTMwdaFRFQeVzdUHn
	V+WACkFdV0TvtFujHu9DM4HNg+/ajJBVitu0ZVb9tjQLZZ07a6lcCQNH3hhLCAep
	d9ivOU88dSZLORy8uhcBybSvcA2JlvG1X2AFGIYlvwtiPkvlWEozBVFKM2hBoJvI
	NY0+nfKe4gGBxxJq/7boUtVN5GRM1EQG6ystF0fRLilJqXijeUzWbqMSPvFUAb7/
	3wupvyVXmAibAFYcBNRaLJMXNKfqj6roXxh0XggGgHxn+c+wPaCniGflT8aQqoy4
	4TQ6tRtB/NVJYavqzQfkWw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797333855; x=
	1797420255; bh=PP9UTQNbV3V77cyIf4qV06aw0shqyLKfv9Wgg8MCUec=; b=B
	SD557/V7810lW+StKjRAtZy6Ul+7AXvJHjaeN9asU2wV753ZzmDXreLBnCIHLid+
	ZSuwOcXkor4b/94usQYHyed32U2SSjb01DCIG/z/HRS16dkQx+0XrofPSXgD0T1v
	pFMZpBDKRI4stUrBpAiycv8CKVYq3TzaI8f2y0XbdV7VXO6hZLqH7/l35zIBwg/C
	65JI3MLhyoU6ZQhedQgIBrllja8MK2GmO7hc2LFi35cVs+iW/SKOA2MEW/K+ES9n
	809YjEBoM9SgUihZLGLiHtHZihIc9MUogU9F2kidYvOVS6u5wHsBxiwsVOZ3MfIK
	gr9uB9dojsBG+0HmNlL6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797333855; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:rFeuO9rGcRJ5SyCogHkEvTv5B4k0/KltmlEz6SJNz043g9N
	z0XGpXl+4Q2t8Q04wczSu7cweHm9ggrIOygguGbtPDU5Dp/njXjVKDpSXiCVxgjW
	ZkOyBUzowl5q//Z0R2ZRIK/ExeqJJsMGxUGqthlJIxMy7QVfr+WIv0sQ3hqFUFWg
	kpbFIoMQAbdoeBO5ZpmHV9SjM2KN6DsXygsHzDG95CaFljiI+pvUxuiYX89Y3dmz
	ZI3DBrQ2vTsbmO6miAby9OHTWDkby7pBXGUZgFMgyG1ng+Xqr4vc9EvBtyHRGrBT
	xN7kLh2Ng3SLnhivX1bcygh2mI/A2mu3mtP8a9w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5LwR0IJXn3EuHxeW1yGah8Hz+EAcacQ3W5icIGhuR88=:aNjH+ektLFP9OxAuYiujJoi5apdG/YjNMzK0uxwrVp8=;
X-ME-Sender: <xms:XyMha_L0g3G_YZBEpgbZ1YEHjo_YDSkeA06jzox_RRrT-ybeXWQISQ>
    <xme:XyMha6uG6uSl1ygSv6WEgJV5iuep-dexHRwdrC84S_AAQtjOY9e6yf0AqOKrtxVuD
    VJO76hN5kc4TalF0Jmb5yRZGHAea4j8LEglsZ8QowGmnZpB8NV0ZoI>
X-ME-Received: <xmr:XyMha3UDKLdU9JZlaZkA5ZKllraC5_owZ2CCzrJHQGcyW8mvkN9alT8QVOJvvxqrCU7MIHzO1VmvynGwuQwf4cML>
X-ME-Proxy-Cause: dmFkZTF8JfLJ5KpwrrzrtckKprrckEy6+YUOBFZW27A5G7Wc0USInIYCwmxdllwIcyHklN
    aXGDXZKfiPWpLyPRUgX0giQJDxWKLmF7v9S0CWRrk+NLBOu/1s1YzOFkS/i+xB0/nN3TGC
    QZnTGStJcyqtDpMG8kN4ZKK4oSdIA7Ca3C/yEYpL37ort7XUkHVIxnpHJlxsuJWv7gFcXh
    /q5gmTGgP6TGS5YJ7vMvx024z1orhQFFOg598fxO3ba3E6fHCDu6IG8D4y34qDS0GyhYxc
    XQWrkxvn5t8nXzZBneZYw1c5GtiRAIuu64qU0+KLe6q7n/4OMkkUn7/Nvp6aAyndD5i3tZ
    vMcblgQ115HBeGWYKp1UQmCOh6wTbOcP+0uikIhL3QNLIRGBj4YIl3m22vYBcVSKv1JYXS
    r/dKor9XUTRwJ45s7563oHofUtOK6uY5/6jswIRyFvDxCNFT6pFOjn0A3flyEP4t9LDH7A
    vqUon207IuL1KnMV2jYAtJxOkji81wcbGGoJKXYY4MZAzP90zj3w4J+xFsc6upDndUwVq7
    /95uPGnwlxlUgatxmlnJ0sAgFdGZIs7lMMms85jWGVNg9ctG2uiKRiRsTKrRGmIwUy52Tf
    unO3IcptCZ9jQGoJqUdD7a8MCeGR+DPXLfGoWBpq3LbUdJR90Qd2hBTqFFfw
X-ME-Proxy: <xmx:XyMha1L2s0jUwIkMQM9xKZUomFcw7g-fVoW9iwpyQBz7U42-_Xgusg>
    <xmx:XyMha88U1-dKfmiYVZWJleWSk5fNT43V15CaoVhm-wkPFUd85FDSVw>
    <xmx:XyMhazMUoIN1ZMLM0IsRklYOXgxJ9BFAADlfFXP_jIIUHMEEIF4i_Q>
    <xmx:XyMha42HTizG3-ssY2OAd0lh1_hMvQvSYqVTP8CAkOAfHLApj5afqg>
    <xmx:XyMha5d82k0ZYXSOZy-zMEO2Prf9t1GvnGOc6f_gMlvkjUPCgewsvJp_>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 06:24:11 -0500 (EST)
Date: Tue, 15 Dec 2026 20:24:08 +0900 (JST)
Message-Id: <20261215.202408.1979031457124970781.tomo@flapping.org>
To: yusq77@gmail.com
Cc: a.hindborg@kernel.org, lyude@redhat.com, ojeda@kernel.org,
 aliceryhl@google.com, fujita.tomonori@gmail.com, boqun@kernel.org,
 dakr@kernel.org, rust-for-linux@vger.kernel.org, tglx@kernel.org,
 jstultz@google.com, sboyd@kernel.org, frederic@kernel.org,
 anna-maria@linutronix.de, georgeandrout13@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v6 0/2] rust: time: keep Instant invariant when
 adding/subtracting Delta
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <cover.1797301594.git.yusq77@gmail.com>
References: <cover.1797301594.git.yusq77@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 16:48:38 +0800
Shuoqi Yu <yusq77@gmail.com> wrote:

> Shuoqi Yu (2):
>   rust: time: keep Instant invariant when adding/subtracting Delta
>   rust: time: add KUnit tests for Instant Delta clamping

For the series:

Reviewed-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
