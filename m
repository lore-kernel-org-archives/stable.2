Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798307344;
	b=YxqGJKPkrQlmo+7rvPB/Bv4hbpKJxtATnIjYrkMH5G3lTn2f8OzJ1Q014dq1A8eO5FKv
	 GpH7XhPPEtu5trJFWfeIhwPxqOXtvAUwPro8ZxRLevNYqIp4T7KDnHtNzh03KyGXJBPyR
	 JhFZzQjEb7wsV+ErmVO+1wU+sUurp0VjaBqEJGQfVjfsuKSW6GO76vKJ5fWP0GS77bI47
	 l4vJI3p0oF0aar52GqXAwDAFkXQUWK6q6YIUUKDKQkcPWywuFc3JNJB8n7clpDshKZ3Mj
	 jJn+1ciMOTHWIGva0+BvRta/+hGfLpz67zCVIZCZKxcfmmoJlRc9nc1cbo7QzwznaGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UH77zAiAv0MW3jrpU1DsXtq/fyISi25AtDvqn8aHiMQ=;
	b=nmlnkapu5A1ZtxYjsT++xSklmVAlpHU73x11fhCMT9vl65NJpM4VfXqi9E/XAkqCCHQy
	 9rKz5aatxn/EE74hMfhzsjuB11jpHr01mIpy+aFUoPfHe2lzfGqB1wJQ26LyeRGYQT6Gd
	 dlZUz0WGDjBo3Lv9oCLS6sErSy2valkBl587yW9MwNfzEsPE0HK7Z0tR9apJ0E9nIWBqb
	 YASOcIPXak4B7n9SZszT8JlsozhtwQnpAUD7wMIReCJ/6i9sBGV01hOkud/xy2j/8RceS
	 iXDewsHJfkR3sGW6sqV6Vc2eSMNacICxHDhXEWyx8MBUvKvuyNYcm8UYNHboEYMwpEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Cn4hKYkM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D1F606A31A;
	Sat, 26 Dec 2026 17:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Cn4hKYkM
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 57418201EB2;
	Sat, 26 Dec 2026 18:48:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798307334;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UH77zAiAv0MW3jrpU1DsXtq/fyISi25AtDvqn8aHiMQ=;
	b=Cn4hKYkMhVT3XM1L9eGRDkhlwDX0bVBTHYtQaujNrWB8OSLxZbpWo1Xewb5/1YnDbJDH2/
	IDuUNEu9kwdtPY4xiX5PAdAgkux1UC7A6Z0rmyFdD715m1V/BhXG+g/anQA3v2e9JqbU3e
	yZ5U4bGbH6xgZm6Az+YS9jZEGCcQtLCTJnKVcI1rSRPJhq+f4dK3XdGxWq948fpsTTP9GV
	2ndY4wyJxHMH1r/u2lziblDWV2xhLbVeT8LtDWtIUzws6RVpqwG3fo5RLhillE2F1Ui6V6
	GQ4Z8U2IH/czr772+rYghnyeZV5s1cSyVxuR+De6ec+89+HPf35QI/log3fOyQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798307334; a=rsa-sha256;
	cv=none;
	b=eXj3PrVgV/tGFD3VHoAMnmL3a0yCg61BL3in0kfKlmBKKqL5D8ehj0ab925XnJnnNQUjUq
	ZNWDWWpxrJWAefW20WPFMNGvd0xgQr96pbKCIFwjVJrh8dtbV/GewU/RUHRoGDRogSr1bK
	XZN3GHZpspdYLhQDOx8D75jzIRzQfhSZNYSa7uJgpqAJrHFq01b/onBiN/TRJLn8I+KAv6
	cMCKYuX4v8+3LOzHjqluIA3EmKjVBTuAUMWZRKPK8BrHTPZBIo3rNi4UZqO+Xx6r1Sgf1W
	lWC09SswmrtXJ0xDeGH8cH+383uerTebgztHsZiaeqUD2fR2JGsbt4vhMZEO5Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798307334;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UH77zAiAv0MW3jrpU1DsXtq/fyISi25AtDvqn8aHiMQ=;
	b=GyWQjCLbfasg6hN1zBxzNHldJ3UaVkQN1vPTBrNopuyQEEOL84tFimJRGzmAxRxkieTL2u
	LBSqdmkPyA21EgTKESosd/hx1b2BHRwmw7iScmTI3BDGCQDkyZIcJyDQdT5/z6itLIXNsZ
	OYQA+hWCbBHiwzKI+THyTfXs/4BmG4alIr4U+C+DN/zTLMSmsVOs5kZrJBn2fjf+Nzr+zg
	qzDVJN5s68w6MkRnrviGKPAlIiq8vilVsVhKMr0hR1K6J8Oxin816D6K16NDpbcioCztfl
	qAsChnWfkBLtKMEO0Czxs+vcbeok2jflRFYRwm07vOW4Pl0Pkrvaii6zG7iGng==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 3ED831BF9A4; Sat, 26 Dec 2026 18:48:54 +0100 (CET)
Date: Sat, 26 Dec 2026 18:48:54 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Cc: Tristan Madani <tristmd@gmail.com>, robin@protonic.nl,
	kernel@pengutronix.de, socketcan@hartkopp.net, mkl@pengutronix.de,
	Tristan Madani <tristan@talencesecurity.com>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	linux-can@vger.kernel.org
Subject: Re: [PATCH v3] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Message-ID: <ay_-BucE5dIwTkVt@pengutronix.de>
References: <20261224164315.1910684-1-tristmd@gmail.com>
 <a75c520a-97b0-4bfb-80db-239a50a4cf56@I-love.SAKURA.ne.jp>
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
In-Reply-To: <a75c520a-97b0-4bfb-80db-239a50a4cf56@I-love.SAKURA.ne.jp>

On Fri, Dec 25, 2026 at 07:50:11AM +0900, Tetsuo Handa wrote:
> On 2026/12/25 1:43, Tristan Madani wrote:
> > Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
>
> I think the Fixes: should be 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
> if we want to apply this patch. Actually, I don't think we need to apply this patch,
> for I am planning to submit a patch that waits for completion of destruction of
> all struct j1939_* objects before module unload.

Tetsuo - agreed.

Tristan - please wait. We have here queue of patches addressing some of
this issues.

Best Regards,
Oleskij
