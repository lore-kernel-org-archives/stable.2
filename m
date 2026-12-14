Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227271;
	b=hTTaNFh20u69KPf8UdjWUtnAsqTxkAvvCen1djbMriCCxCAeXwxDi7GmGaRwXduTiGXl
	 TR5z4h4A1b8i1oAuxd03OlB22/YSFcvZSRqFTT8AaUmZSAorLDaDYfJbfB8F0gvKLvgu/
	 CA94xt4rwmQ6O5mq1rHrQC7wRXTylcuNL/UW5NDurCnahQ9FxA+djced19jp8lGUyonLs
	 KrGKmwoqqCNyxomLuSRJOLDfeO9ETUYyhjTm5dXLr/BZ9gS812CsloRJ7BeuyRXGYvrO8
	 gkziiyGcbcSpcl/cGBKyQUOLsbkmnvnpghTNZ/yMAq84qHoKPGVomfN1uKbohluL3GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
	b=YqWCq00LQD2+rii7H1Ub1TbugFd92tU7J5fis+pqRCa/PXYyUeiPg6xf5S3alTLa7Uw7
	 PyR5Pe4glXEHsinEBBkkBH/Vz8ZNKK+DeyQ3Wg0ZIfX4dr2P3AdaBXSf5PfbxzUh3VERw
	 zEPl38xy5KO1X70coTfCVzRCHJ1R6py2V+W167+zN0lTUHrM/O2mLo2ZhFGmvPp866Syr
	 96KbqJEDh0beNtcNxxGOuOcZeuiv/JMITJamC/cKUoI0BkxeJmWhyvodFIMvSH6rYtOl3
	 YG97LkK/+jciG8aVkjXgvXj9snLhEvpLY0rGjJi8KddFa/kGbTUcerg6Jh0Zidx8nVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X8DM9faK;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0E2606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0E2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X8DM9faK
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso1411604b3a.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797227270; x=1797832070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
        b=X8DM9faK+2JfR9M7IwYr0I9zkHnsvXedjp9ZyAUHUop6AjxqkphD9H6072i6/GBraQ
         KWTtXPFga6XNh01gSaZ5dSmff5p6zQ8opvp/bxa+DCnzMoQj/1ehMrk0hoZtlVuAa63E
         TMJO25/z65wd6nV0DfpxFeTw9b1S756g4LMgtf/HAOFknEwVM384tJFvWksu7pBjaYY3
         DCT1HFRCA3oZQPlnmde9o0NivK/OrbzeKZWNQxlVX7unmRTfxBshNYGWgQhuwT3kzM2l
         fUd/L+W3cPzEo/zZviN2NyDKqbG9l2MK3PGavbKjbJktlPhVsjqCPt+OAxgVBiMJSLBB
         Jk4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227270; x=1797832070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
        b=ckXsxCCIod3oam61V9ajTjM+oEiUTduA4fMC68zk7gzWuvwvKWCpRaFpBmg3b0bGMp
         nan3njJ26kMaf3WtHOT6k2imtoSPZso836L8P9g6pQl1aDlqLND+Ag4WV/JByJwmQY63
         a7OvbfX/kzN8ZDim1RkXLGoGFeX3dVCr5A+iP5bWku20sCuDWZpCU1aKEXO8sujjCO3s
         jiflgxwHyEz+L5anZarm6n6k3XMGylsaHsz+kpEsRTUqaofxPGSPKWLEg5DkhwwktG7Y
         uafLGw/j8DZtDWDHRITqGOunXcIzeGAL+3TQPUPKrP7xmnxdgccqyxdc9SI66FVIrzWK
         0/uw==
X-Forwarded-Encrypted: i=1; AL+hErHSfhjRH/50qxaJKU9C1hLL9vZHut68ukMfI+9l36uLfzIdk/1Mc3ENrsDJQ+c9ezLS2ovZQ3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOCJ+pLB1k1Nrv6wp97hv1W5dnWvjFvhHxbmFR5YaZFMxZI4nd
	ZYvz2QUx0BiqiB+4NdA9ToMKO3SHYzXwTm36/nPDipYHgXDTQnJhqkIu6R1QytW1+q0=
X-Gm-Gg: AZFdTZc9KhoDLJlcZ0kORa13esEGmmt+f3yWEQ+Ji3lerAp5sNbcM/JUK57VwV687Sc
	qBD8XN9G3BNi/ZEbd7PZDPM5CNVa4vGHrbIjVcscOMNtHjtn/+7wR0F297mJfxueinBsQf9B7jF
	w7Bu51T8VaRRPLUT9BQC+PkPhUJst/NxMAW+v1TPnvHplSGD+oHUCdScXMppILaqxg/kJsMAZlr
	LGom1vXKzDAWow6gaLNpu24YMQ8SrKOueUAZbDWxPx0LCMdkBo0I1CGeN/oTdneP6uO6d8BgNuc
	i0mxGeOWR+PBigYd4K1yjrWSaAHRx9WdSktZn3MS6pz912X0wp4MYHFYE9L3R5TRTcvE36eOxs8
	l+wKZmW490ZqDCMLT0r2MaOhtzfEBDmRdko1pakZewByj2tliywXPPotw8T75uvWPefH5O2gopQ
	TZ1uTOP9LexpGHt4o0HftlOpzxBIFSrmraMA53pDokPolPK//b0koD60UvAZVjAngMjnFUVpxsB
	zUZ3xttL4+2JTpG9yHBL4v3U/CRs3OvIiaqzrT7WKa+MOHjlmX+EjMiiQwtaSGX6dm02Ha/PwTJ
	ENKQe7vltUMcfTvWvykaROiM8cijflEFOE2B9JouCadSDWbWNKU=
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr4493359a91.31.1797227270237;
        Sun, 13 Dec 2026 21:47:50 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm11321152a91.11.2026.12.13.21.47.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:47:49 -0800 (PST)
Date: Mon, 14 Dec 2026 11:17:47 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Junlin Li <junlin_0118@163.com>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	"Rafael J . Wysocki" <rafael@kernel.org>, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
Message-ID: <ax-DA-jZkpQHTfIw@vireshk-B250M-D3H>
References: <20261212105501.82997-1-junlin_0118@163.com>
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
In-Reply-To: <20261212105501.82997-1-junlin_0118@163.com>

On 12-12-26, 18:55, Junlin Li wrote:
> apple_soc_cpufreq_find_cluster() drops its reference to args.np via
> of_node_put() right after of_match_node(), then passes the same node
> pointer to of_iomap(args.np, 0).
> 
> Keep the reference until after of_iomap() returns, releasing it on both
> the !match error path and after mapping.
> 
> LLM assistance was used for code review.
> Runtime testing was not performed due to lack of the required hardware.
> 
> Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>
> ---
>  drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Applied. Thanks.

-- 
viresh
