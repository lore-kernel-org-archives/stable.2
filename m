Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440858;
	b=cex3lpB8Q+g8G7YpycUDT9k3v/kl0+CAhhwETR4Fq+hhYJRc0/yxGH76KabJSc++9Rxj
	 bFlspbDg9CjOcg6r1KiH13HxPbdHmoUwy5R6E5NcUnPm9vg8MVLYArH7LHMtGhAWxj2cS
	 TQTS+Y9VIb7Ve/SH3N2F+XFkvrl+9EALHNGAam1RcjyUz2wxzLAXTpWvFsdTvUwu2+vb/
	 YHbx6gDof956U+ya0WOYtCFN9uSzMRj+HHBZS0Eg0Zslzz1KoZUf5c5Koxx/AMbg3kiQ4
	 JPzAndM5Fc+fLpV5Q3TpIOmag6v93cOf34OXApG6NdOEpI8DBCNbgPN8LPiHVk05UrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440858;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=n8aym9Ccfiwfb8+Q3bITyYKfPG8kSx0AQTQxhqmdaQk=;
	b=0oOn548erw1xeIskrSUlOwGS1f50Ub86Nqt+NRzT3qxpPCNoYvgXqlSC3nuEdICdoAiY
	 J43YcijWty8djAWS3u9x/YsAyd8EMI9+F8fB7p+B6DwFpHyb6BRxEyF8yyaLLIxp/RNk7
	 wppFroOwnZZvxvbJWLKHjKVhfh8WfcSb5fF4CDTZ4PfpKAdpZkrDll1j+WWbh9RKzzS+C
	 O13Zvc9jda5xDdZ95wK0W6RbLlDLXvmn09VelIIGuq/kjRum4ZUh1zngneDkQFwWgYmJZ
	 ieK39WsJm5F1DWBdOExbr3lDqfk5j2hlqC/biFuPWb2xB+dtaB7vjCaJJLDSkhHtdWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Bg+aA1FM;
	arc=none smtp.remote-ip=188.68.63.170
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55348606A682;
	Mon, 28 Dec 2026 06:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55348606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Bg+aA1FM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1798440014;
	bh=PrpR2OF4IWFlv6cd4A6/d3nk81QTfWrW1d52T9Pd+p8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Bg+aA1FMVgLcO/CbW2Ax+rmm4JuG6sNuRyp806Nnt1/t02uVVpamjyLd+C+ZAJ2QU
	 oJylcch8ldhQbaExGZw5RDIMdGlh8WTI/J1wOw9vl6M0JGwG/oKx6wKx/xZ/wHtvDv
	 xqF2OI8mz+VtxTl0CsUeSpDB99HL2ZoedGDuaqI62OLOIWr7dOgQmbgJ0y1TNIa2WC
	 D8w6lNRt1PLHO8Mkg9LShNoJ3YY8GvGQefBNX4JUp5pjCcWgbxAtUaQKQvs8rZ1acD
	 6RZqvcCEPqoDNDbUwwtiAIilgDhP4nyBqIlQiEkH8A9Q6b8vefAr8Imp+si5OZ5dyu
	 6L52aVePOKmRQ==
Received: from mors-relay8203.netcup.net (localhost [127.0.0.1])
	by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jyRXt2xhpz8Yrp;
	Mon, 28 Dec 2026 06:40:14 +0000 (UTC)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jxrLV2xw8zCc9y;
	Sun, 27 Dec 2026 07:14:10 +0000 (UTC)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jxrLS4XKSz8sq4;
	Sun, 27 Dec 2026 08:14:08 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id D19305F791;
	Sun, 27 Dec 2026 08:14:02 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <f89f9ecc-bc60-4b5f-8c2e-d246bc64951b@leemhuis.info>
Date: Sun, 27 Dec 2026 08:14:02 +0100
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
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
To: Greg KH <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Liviu Nicoara <lnicoara@thinkoid.org>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev, Burke Cates <burke.cates@gmail.com>
References: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
 <20261225122724.9187-1-lnicoara@thinkoid.org>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261225122724.9187-1-lnicoara@thinkoid.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179835564380.1873872.7007362697177969192@mxe9fb.netcup.net>
X-Rspamd-Queue-Id: D19305F791
X-Rspamd-Server: rspamd-worker-8403
X-Rspamd-Action: no action
X-NC-CID: WMdGuOypJSl98+2CKXQZY5/OCNsEgw7CQ7SvXFFJ6IVGclhj9CA=

On 25.12.26 13:27, Liviu Nicoara wrote:
> On Fri, 25 Dec 2026, Thorsten Leemhuis wrote:
>> Sadly this missed 7.4 final. Wondering how many people will be affected
>> by this -- and if the answer is "likely quite a few or many" I wonder if
>> we should we ask the stable team to pick this up rather sooner that later.
>>
>> Burke, Liviu, what do you think?
> 
> Yes, please -- it is well worth getting into 7.4.y stable sooner rather
> than later.

Greg, Sasha, could you please pick up the following commit for 7.4.y:

190629f1cdcd98 ("drm/msm/dp: skip the link teardown after a failed enable")

For the reasoning see the quote below or earlier messages in this thread.

> Without it, an otherwise recoverable DisplayPort hotplug hiccup turns
> into an immediate EL1 synchronous external abort and often leads to an
> unlogged hard reset. That is supremely annoying when it happens in the
> middle of work, and on X1E laptops running stock 7.4 external monitor
> hotplug triggers it easily.
> 
> The fix is small, low-risk, and has been tested day in and day out on my
> daily driver across normal use and 12+ organic -16 hits.
Ciao, Thorsten
