Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113946;
	b=e5VX3gmL0iFsaPM773XpxTOuSkLw36j5B5y5us6K5RhirRQAUHr9w+gpNyJwlb5tXyfr
	 iurdYvrVbBJcajDbVsx+OP6sX1ZkmGTRl7wqZWOUdqDRj2X/IsTTDY9Xe5UBT7P62DQJe
	 3iIV+bXZjFtlwHJ/eSueBWXBT6wyU18jYHnJAxIsiCH/Dqr2Jc/l1P4QY5n8sRYU+OZob
	 O8FWUxilKLirjvDeqEEljr9BZPxtekd9O21CR31JNjX/BhZmwC0FK3nMNaj0JJhJM/Dn8
	 Luf4tx04SKb7c0SchzIRJJ08r3QGO8Sw90oAJJ0PNgqDop8rWxtXcPYZeCREbLx0Z2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113946;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=;
	b=LLdUsMmsOw/4Kn271NUJR3FskvEHMoI09YyJbBAJ/h4Su49i2SEkS5DvK24bDc6hQJhb
	 vZbrpr5bSS6ORT8oBUY7qqm/a2YoYeJi58c5HWwuxxGtXHoYPrd3eQpbZFfqjRqgdECdj
	 OBSRjfH4Cx3KatAuXgS7Gswz1AqTMqy0Yt42/E3r99blZuf4vHBkw126sCuuFoWxXKcTq
	 HWzK5AaqzVBYEHemfPK+NDdXLvonFywdPR4bZOG/9kQgx7pGApxVoCufXfd1CbTOGa0dr
	 oQtpNDC4xe4XW6rGBVkFLORw2n7M6fzSgxDMNr09OK/LiptiYZRuwk3dF9NLUa7qvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b="h/9K0ar/";
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=hFW1b7c8;
	arc=none smtp.remote-ip=104.30.16.91
Received: from bg-jb.cloudflare-smtp.net (bg-jb.cloudflare-smtp.net [104.30.16.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1412606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1412606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=h/9K0ar/;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=hFW1b7c8
DKIM2-Signature: i=1; m=1; t=1798113945; d=exposition.systems; mf=PGIxYXVr
	bHFna2xzamozcG93aHJjbGRsNmpmdHVlNXRhYTc0N3JmN3N4a3h0ZHV3Y3NsbWFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:ZmRH7pnYRNQBxvLydTnDpGiUJ4nnObpG8jMZ0RYSZsgtmzC8ASyi
	sf1lxZ9WLlB5W+ZN4qt/bahM/j9dxSXxEjTtEPRSS0i5cujqAWdMA0kB+VVD3OWCYT3cFI1x
	X3O1fpCfXYJDhFQSdMJbojm7ZjVXz3MsYeACDrH8raWxEDxzbq+/zklTu7DosS2/3l9AoPyk
	0fbBHplXh9piyslet+nH9nbaJjg/GbfJEHPN9ehrYH9Ujw/dIDZGrYTPHFGw8vY7iy1JSRiK
	zS6Nrbg6EMaWDKXGQNVKOPipchEh4Jw05XI9Xt/NQhF4ch2Sp3Lt/MokeBqEUDzx53JZysAQ
	Og==;
Message-Instance: m=1; h=sha256:f916X79xJnSBnm7ayU8R2J0Zw3dOQ92pOcqtzFSl
	if4=:YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113945; x=1798718745; bh=
	YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=; b=h/9K0ar/OUoYrHb3dSgsIPH6q44
	fCY3Nkkb7WQ1XwCgG05xgyPKiNAh+6iV57oaCm1sblqkCr/waZBQWR0bPdDhco57BxNwjkkgP3R
	KkWXq+piGjINCpl2c+NSm7tECJ5oo1pvmNQ9xWuXfsIwYCIfBbpKPQe7F0S0zzIwCYQaP+FpEJO
	c9oFYbMDXAK3xpPatTYDZPPZrOaTED40jB6wzBaouO60CtJokp1e0m8p7O4QWG8Jrhs+K2A+JP5
	A9JydwYR6MHHnKUEGXgbQ8qKMa5Y+TS01RoCkiCjasYk+LI3lQK8LH/rc2ZVgopziHDU83QSulS
	wLnBQtNVrbobm/Q==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113945; x=1798718745; bh=
	YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=; b=hFW1b7c8Xc6Jh8cMcS6ADzQS9z1
	2SVZ1pU0xpDVoMeUAa2r0Um/ct0nhcgQPUjzktDglmhL6G6SKnZ+CeTODs2JgVEIJ2q2V+Uf8r1
	J00ucVr4yvJHxathBguByr4uuhMslS77hFaVyql0TNeJ/PO1a37D71Kb3LC+Tu3HupoVzsBtAXD
	L29V7wDhdOrZW0++P++eUXa7xGzm7mk15bCJqioWOzy4Z6i/9IgipIES6TtDZkDaeB92h7/UdtB
	T9+z+A8yOXjJKfZ2q8au3MC9DqzfV7hFJBzHnwjcaZK6sZ43o/gRhDX05kAVKpu5NzEpJ3YqErM
	19JZ4bZb//gFpwQ==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <i1tPqTeKr7O7uykl46EZ9IkfI7truRDd2msk@exposition.systems>
Date: Thu, 24 Dec 2026 12:05:43 +0000
Subject: Re: [PATCH 1/3] md/raid5-ppl: fix recovery when the newest PPL ends
 the log
To: sashiko-reviews@lists.linux.dev
Cc: yukuai@fygo.io, song@kernel.org, magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <sashiko-outbox-287170@kernel.org>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
 <QvQPEQoQrHhQqnvYDtqlWwxPVWyVZ3a037iT@exposition.systems>
 <sashiko-outbox-287170@kernel.org>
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
Content-Transfer-Encoding: quoted-printable

On Thu, 24 Dec 2026 at 09:59:46 +0000, sashiko-bot@kernel.org wrote:
> Can this replay a stale preceding PPL when the newest entry at the end of
> the log is a full-stripe PPL?
[...]
> Changing the while condition to <=3D
> would let the loop read a full-stripe PPL in the final slot before exitin=
g.

Yes, this is right, and it is worse than before the patch. I reproduced
it on md-7.5: with a full stripe PPL in the last 4 KiB, v1 replays the
older PPL, mismatch_cnt is 8 and the array is marked clean. Without the
patch the array resyncs.

Please don't apply this version. v2 will also check the last header.

This reply was drafted with help from an LLM.

Thanks,
Scott

