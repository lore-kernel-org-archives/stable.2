Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709835;
	b=e9YeSwwdw/Ko5tl6djx8gpRQ/mnOp+HkN46Ar8n6HkgIXAdgASJRUsrPpXX9MW0vXyZP
	 JbPDk2sXhNKz4OeELFnHBGR0AlZ5mFh+JW59O/rqTBsmh4HKnFFC40NLemj94cWQXZMLK
	 UbbJHY8EvcSLM1mmOCSdFPuAk+/TJHqz8K9EjUCOXAzdWMVl9o2LFwIoCJkHxiGOWyD4o
	 3O7mqXIgjvqS/HniTV4F4Fr1KzdAs693DqtxS47llYtw228sexF0MFkID/DpY2WJniCpi
	 RfRuqjc0QGOrwO+RUHiN5SfiCspjN3SRSaVY05u60dVEw5qmi9IoBUG8uSwFq+Qf6rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
	b=bVsXX8DgxFI8ZbvbnvXBnOQnlCwbjs736Q7gqhXtrBioPcP1uBkkn8qHhhiCscsGynwR
	 yXi+t4WU+nr21DRYPFA3Pl0FMXiDfrjSal3VppX5m56VWIIuU0YzFWipviKf2hJObNNDd
	 ydqw9bALQEMu8IZlKIytDpe4n88mPfHUeEmFT57kpBE10TTE44JbYezps8mZ54s4c4bgv
	 UaIMUhWrYTvM6nTgm/loPznrOpdr3BvhyyMvf1EcHlm2ydaL9Mks9PCVpTJbhXHb1kwga
	 VSv1cv9t/Zk5+2Tt9TUgCtq1u+UhR4d9mDmXRSLIPwToqFe/csOoRSubQN3S1k43f6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eYO0vxKD;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B669606A334
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B669606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eYO0vxKD
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386d1859e1cso1529046eec.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 11:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797709833; x=1798314633; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
        b=eYO0vxKDCAITci52l/vMa7ImvnzPua7OfJSoVERrgw+blMgpvm/ky53mWUzPV3cXXm
         ZbnRsXE9id9IF9cOwE/9s05DOknnQuovqzK2X5osYwKG+a9g4uUBv8L+rLi8t1UkbMGS
         qli/MnPv6ghI1OZKe0isIB7zKizCznqGzQ3yo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709833; x=1798314633;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
        b=PcJrcnN3jtttcBccgTvEee82+uNL/DrZEc4a8VrQRJHltFGj8+yYBV/uZ5WmvfqNNM
         NhhSmEpl58ZxR7mwJTZh0FzmrcpWVeWT9sv9h4g51ZL7SWltNTk/V8QzEDWjJSRQcmlV
         qpjWXnca2bNfag5eEHCSI8tzBqVQLY9NAsLI0TG8a7YMXu0JF7sDv9vV0Mpo7jqFA7dh
         jmBVM8QA7l9msa23yNiN5DVGfydoy94bcU6xb2TERFXZm0e2WHPhVoWDxC9E7O1EzLEl
         axeJOb0jvQRLcgx/kSvee0kTEIxYQ/ySDEmyfAJ7PdIQBPGIqwoiZo32fDmUHbmckIfC
         tQFw==
X-Forwarded-Encrypted: i=1; AL+hErGQma0IXkSCKQ8FaZfpP/KhMH8+Cw+RKuDUavFGPYAHMqxomBZP1M43+Q1vKnI3tIbUFa4LkpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1oOuLPF3vv9UvtD0nG+HWgan59KGyOUC3wmHLW+EgBohi8y+Q
	WEsdSlHwRH2Q90edlzPWcloFSLSIXhg2mnL0r9gCm1I9j8KBFR//f+dNYADZ/TOKLQ==
X-Gm-Gg: AZFdTZe71zDJ75yRvQXM/39t8kjmanQYmWdjl6tMa80atCQRWh1hz/64DeFBqqhuyzf
	xc7z5QBqGZD/JMpd8D+DkgC/sqWjdH82jFCI6MonCn+lR3powdmE9oh6eKAW8j88mUYf4nXGMn2
	4LNZvv1tltckk50riU7cRORz+ePROpLBAUOJWNM8FrTBOL9CWJ6XDakyXvN1RTCtFTGZXIq/Mn8
	Enq272QcCsrROqRc1FTrkXSXTjXREAhH/ZYeNMZRPTfRTPbGKgoVtNcOleobyWK1qQKf8lwKEy+
	UWvRw7PPS/fRZAZi7T1azvP9d/F86ON+ARBRw7GUB7sMa/dSW0iRMLFqQNJPGkxsXtlBCuf3BEH
	EUaoUGnMZbTi6B+KHuGZPUu6qfbe8oBR7V80S1V6aDIjf+TgjpyX0mS/K3gUClnmSBFK1TjOEcI
	zpKcwxv/vrqSwdkoAJmUMkSJj+342CKtdI/8fKfmOfgIRBykeca4R6SQlilKtUl4k475FXFMoNq
	2LNVGJu+alaauBPnnlPnrKYe9b/j2AVPdDErOjIWl37KLWLHWXHdFY9dkOxJF7rrelLRsl0NKSV
	o8m4LcB/mIQlNstGa0shcPNTnV1hslT03bVMrwoyr4gG/gaAObiKS+EDlaX4y8SVNQKvfpXyb3N
	B4xXi77LDAd9hKA==
X-Received: by 2002:a05:7301:1630:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38aa7b2627bmr968060eec.6.1797709833321;
        Sat, 19 Dec 2026 11:50:33 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:16ba:6dd6:508d:3e02])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a9a3375b8sm8619671eec.11.2026.12.19.11.50.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 11:50:32 -0800 (PST)
Date: Sat, 19 Dec 2026 11:50:30 -0800
From: Brian Norris <briannorris@chromium.org>
To: Quan Sun <m202672221@hust.edu.cn>
Cc: srini@kernel.org, lgirdwood@gmail.com, broonie@kernel.org,
	perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
	rafael@kernel.org, ulfh@kernel.org, dianders@chromium.org,
	stable@vger.kernel.org, Lei Guo <M202572300@hust.edu.cn>
Subject: Re: [PATCH v2] ASoC: codecs: wsa884x: Avoid dev_get_regmap() in
 runtime PM callbacks
Message-ID: <aybgBs8rC_Ipd5I4@google.com>
References: <20261219045602.2833991-1-m202672221@hust.edu.cn>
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
In-Reply-To: <20261219045602.2833991-1-m202672221@hust.edu.cn>

On Sat, Dec 19, 2026 at 12:56:02PM +0800, Quan Sun wrote:
> From: Brian Norris <briannorris@chromium.org>
> 
> Unbinding an idle WSA884x can cause a NULL pointer dereference in
> regcache_cache_only(). The devm action registered by
> devm_pm_runtime_enable() can trigger runtime suspend when it turns
> off autosuspend. By then devres_release_all() has detached the devres
> entries, so dev_get_regmap() returns NULL even though the regmap is
> still alive.
> 
> A pending autosuspend can also run after the entries are detached
> but before the action disables runtime PM.
> 
> Use the regmap saved in the driver data in both runtime PM callbacks.
> Probe creates the managed regmap before enabling runtime PM, so devres
> disables runtime PM before freeing the regmap. The driver core clears
> the driver data only after devres_release_all() returns.
> 
> Fixes: 54c121eaeed8 ("ASoC: codecs: wsa884x: disable runtime PM on unbind")
> Cc: stable@vger.kernel.org
> Reported-by: Lei Guo <M202572300@hust.edu.cn>
> Link: https://lore.kernel.org/r/ayQuizILj9b0Az7j@google.com
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> Signed-off-by: Quan Sun <m202672221@hust.edu.cn>

Seems good to me.

> ---
> Changes in v2:
> - Fix the WSA884x driver using Brian Norris's patch. Reordering the
>   PM core calls in v1 left a window for a pending autosuspend.
> - Update the Fixes tag to identify the managed PM conversion.
> 
> v1: https://lore.kernel.org/r/20261217144228.3203975-1-m202672221@hust.edu.cn
> 
>  sound/soc/codecs/wsa884x.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Perhaps I wasn't clear, but there are many other drivers with this same
problematic pattern. I think it would make sense to patch them all while
we notice the problem.

My searches show:

sound/soc/codecs/rt9123.c
sound/soc/codecs/rtq9124.c
sound/soc/codecs/rtq9128.c
sound/soc/codecs/wsa881x.c
sound/soc/codecs/wsa883x.c
sound/soc/codecs/wsa884x.c (current patch)

I also think many other dev_get_regmap() users outside of probe() may
have similar problems in non-runtime-PM contexts, as the use of devm_*
may hide the fact that such code runs in the wrong (post-.remove())
context. But I'm not planning on auditing all of those for you.

Brian
