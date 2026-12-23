Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996803;
	b=26Ig5O6w/evfT1ESCCHknAWQJ30mgpNxKbRnIklTAQHsFu5xDybWhTJbtdxjeQp/+YBi
	 EQ6vsn0p+pP0h8xhfubZN1l7zf90BV0b8Ni6wwvTg7zLaIkLWECRL+wXAGGw9DPN+SHiI
	 GLZVro4Xym+yE/UMTVCL8wS3icF2jv32LqFrfgOt8i5cul0c7JE5l9oslPxPAoh4oiRKo
	 vSmmjXaC7cxq6wpPyC4aq/ZyWlvH0juX6L2vkVJuV1IinqmsoJ1VQ06azZDP1cMvW2oZ0
	 +Lr0VxJDRGNwBTpe1djdp32WgaS1CcM/XrOwlfOLgyou2uCIIIZUH4HNY47s3r0GvQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996803;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wDnoZE6qWvFzRGg1yamQ4sjlocnhgRRVYmTu2YwmOb8=;
	b=zdbF6gR4TL8MZBPmZmyXyPYGlUP8izoXsmo1Pqtea7WOC8qQR6BFUc/6QTXOwUGd4LsX
	 hX9PcR8Usq3yu2mCouQ7rLvibZ8Yrq0xy+o82U22JT3eV037FLeIizHY73q8MRACapulH
	 5SLyVfJbXtWfGXYDcuU3KgK7Nq/LBS28sSS7s4fBdPW0Y/87+ha05R8K+FJj4ske0nOoV
	 PGNWdSMRrHPQ0h4PLRPNNirNmcTZ1PIDVYmldJSwXMTLomyCO2odDGdTXM6ENlPai44xk
	 lfuJe6vRUegEWQHPx+dNf4FRefXTb4D9982rtlUYVLQskPQWr6G1+a0PTT6ydpZH8PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=seanlyon.dev;
	spf=pass smtp.mailfrom=seanlyon.dev;
	dkim=pass header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=YBadCdbC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hpiy6kMj;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D88606A6B1
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D88606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=YBadCdbC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hpiy6kMj
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 88013140022C
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 22:33:21 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 22:33:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seanlyon.dev; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1797996801; x=1798083201; bh=wDnoZE6qWv
	FzRGg1yamQ4sjlocnhgRRVYmTu2YwmOb8=; b=YBadCdbCOjui08oTmy0x2ak1Wb
	u1xsUnyPeP3wIU50lame0QVUrU7+E2NwmzG3HB2hwrdMkT8fnm2W0SvJW/pru1N1
	Q2vdikvm+SGba2bRG6IY/cFs9gxaijg7z/X6/j0+leVsvIlhAy11ECPslTPYkKuR
	zUxmPhtw2Qw4QH/iDbIm9x6KuA3KOaTtW5u5TN1FuM1KwGf0vg/ZIgykjNVZbsIB
	fY5PWna5JmhU5AVb2jNvOUb3+miv6vKD7/SeWgZWt2xwpykzKupyeCCBIfAMVIh7
	MYWksOjiN5yr4mx9j5m2cHySBKjYesG4ZNI969YLqup6dMHqnnmjmHDh9GFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797996801; x=1798083201; bh=wDnoZE6qWvFzRGg1yamQ4sjlocnhgRRVYmT
	u2YwmOb8=; b=Hpiy6kMjlsfMTF9S3+C0kZ92ykz3br7zsTs51veJs0rq85NivVE
	FDWkPttUiYXdSYeHf+yspcazQV8g6azdc42goUFdlm7vbj7fQzxcIHsG7mnqvxPa
	1G+qDRp7B7eOz2NnRmj2G0zJnvZFgcPEZ9d5Tbsy6ziSxYmZcTcZyxQIFC+ix/bZ
	Tu6s3UopKXbTwjo2AgtGzTpL6db6izMrvnDgPNEr5E0oqFBsGBlPQr8nDD6fnTnV
	/EwsQei9kpU6xL3IkB8ym5A8H9Z2JpEawOUpjoeXmEzYZd3GjC0njqgn4j2att6C
	yGJt13eOWIH46K7p4KyTDqRxLYFYKPEV1Fw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=seanlyon.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797996801; d=seanlyon.dev;
	mf=PHNlYW5Ac2Vhbmx5b24uZGV2Pg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:DSXsykWQsL5YFyRW7m4/eClTA8DWeHfakpjxwulhSdD2Y8T
	56k6vBajTpYN/Dg7HG7ovJFibXevEeROEqs6HOAMJ5fnfqYlfek2hlN6fCWAuI7b
	XfpFaN4edmrQleRvjiNYsu12N/H7z5T/SGxaxPMZHnBR5v4XZSWZdxoAoE9MMvxG
	aKRhKzyp/aUQQD7misPTSx05SdWnn7Kob8e3aJ3WdXQFJZ8pYaCC2EoCf1oR2JcW
	LCZIf5aZEkTjscgsgf8qblXoa0Uaec2mcrZIvhkbpaE3R7PKrF1fl/t22UhbR61Y
	QjNr9p6X4M8anVzcBQzayuwx8XIuiiH80MJouXg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xBHbSvfVNEEON6PUZ/GUxK+FDdVcAb+ZQu9mGZIOj0Q=:p1bTDv3a94aO7ETGhYov1j/K4uhAPztIZZGBTg6qGLo=;
X-ME-Sender: <xms:AEEra3rbuJG38n51l_8d1tzQaSliQTo5H8uvPf4YsCj7OLRuVcN_nA>
    <xme:AEEra9hdYB1qA7gi9O7PWBqZgwVnoq-P0k5s9WWJreIBLBknc8ZrGWoRz82cjc0Hx
    HTuabXUVeiehOO09MRNPuHQVRYVTbVWD0MpekcQ4RQmG_nyRT82RJMY>
X-ME-Received: <xmr:AEEra_vri_IY7W7LxFqYYhLEIDQeHSbPuvSCAQeUuDtTywlzNnl4wN40T9uRtL_IpLQp6g1b1KktxtPiRqGkipUKVr25zQOhbKgS43vgpk89gV0O>
X-ME-Proxy-Cause: dmFkZTF+OOkXQDtun63dqmfHJaSm5CFboAZnayJTn00exeBhlWngBGeEUUsDZF+emsj0yv
    necN9I9ClNnqoqvjp2PtU0+WH60dDjf5cOEECQDOzRrL8RLu9GU7v6r/TEdqftwT0k2rgu
    oIKzoLgiepkYKGoZqEY+iVnNTg9t3rt+/pxhCXRTDWjN5bY0NHE1kAa4Qe45i4tT/8JET8
    ur8TIsKkrT93Ppm/ZcCxyJayDz2WUbHUjt5sj8lYRZY/gY09wG9pNCtuGi1jn0X60bRvDp
    71m4gbG+76DvraDU50m9QrVI1SqMwoLBn9eSOxSZGZE+3jjFfnAUsV3b2DxoVzTQmcERti
    ZBSbHm/8fkacLTFQs1zggAOCk091wbZex1V2jDZY3h+mcHTO1w6UixeeDn0PpGq5j9zdCw
    4pZMOtCc/sNwHkRa4+h/YBVes/S6V3NGcHj7ZgLCSVFhbrSOe43RT5PwmVw2/EklYW0Lz6
    zmJuxDD40xHB6g01aNaUTpK03qjaswLap412D53WYqQqF5CuZaGUGowVEu4nyewkHQm/uR
    729Xg8msTjdU+5fowDnpTqTrcUwl8jtcpBSOi1+pTVF2k6vaMIwSnKCw+sZAHQA33Mkdqw
    qWSzgpnRI9ewxiVDRAWLaFE9a6szb0Gpev3utCsuKo7m3UvkIHGZQ9TbTuCg
X-ME-Proxy: <xmx:AEEra-3lbYR0lKB2KrHGGoFjwT2d9CPozfj4L0A4mS8f0aQ6TrKteA>
    <xmx:AEEra-yMRRdvZCmF8S3fOSAw3IWw4ExSDBEY9Ar2kFGIvBe2Hq4h3A>
    <xmx:AEEraxWfJLergFj9xGo3UjdshWFDtNN82_rDYetTzWd0x0iN1BJ5FA>
    <xmx:AEEra4C7qsilcawOqMdJJ46DqDE_NKxur3qLI8V4BMM699gurWxouQ>
    <xmx:AUEra4-4j6xlXGNPqX96MWMaM2eWShxh_gnHQldptjhS00PTYb7OAX9V>
Feedback-ID: i07c64b5b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 22:33:20 -0500 (EST)
Date: Tue, 22 Dec 2026 22:33:19 -0500
From: Sean Lyon <sean@seanlyon.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
Message-ID: <aytA_2lKUre5B4zy@ncase>
References: <20261221155103.306125005@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>

On Mon, Dec 21, 2026 at 04:49:01PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Built, booted, and tested on hardware for x86_64:

- Intel N100

No regressions found.

Tested-by: Sean Lyon <sean@seanlyon.dev>

Thanks!
Sean
