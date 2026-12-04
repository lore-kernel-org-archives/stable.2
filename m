Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409557;
	b=2JWFslPDzaorH8YSc7bo6Tuwr3QH139d53weWsPTQSA7mJA/4vXxfXollqUG4JhJINGE
	 PgNXVvPjZm866I/cdy581fUJfWJpcJYuFRpoUce0LVjmnEV8NyiDqHSdJecMR/jZVnwQb
	 FyrJ8CqbA74nqxhaG9CScMjBBfaOfpEAdnupLsJVaKNZjNDR75Eszu6+PQZhJZ9sE+/1E
	 pPe67eVGEbKtwqKGYNTFz7E2FoIPqT57aOqzTLV3nGpfGhlT+liGyfbriZnHzWU+x0axF
	 HvwIrwRh5WjmYLixFUE9n+rB0+5uwTVMGZe570Av0vU+hgm5sbr1RbNM9pWUsgEDUgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409557;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization:x-ms-reactions:
	 X-purgate-ID:X-purgate-type:X-purgate-size:X-purgate:X-purgate:
	 X-pfmilter;
	bh=OYUeabwkqvpEUJZJeUttdikhPUyKoT0SsZ6xpytaiJI=;
	b=IUCpuoXdq8V0U+IDH+J4JZLY6KZICuae7sxHiSD01p+IpT1cVThMLADQDFyeUBVYvLM+
	 6zZwA5Ji3SLVE/RBezzYnvtCJSvs7IJWcKXunFr/fUF6uQSylT3790EBsaulposjZyx0v
	 +eos17njaiUZiNEGzUBJnUaqynSGWmjbiJw2YQvgKn274UQ+7KeExM/QlstUJCPQ52ODb
	 URIgveObonGSCCBZgQVGFlCo3h8giNg4OugM145f6uTrPFh+o1QzqK3A3fNE8pV4OWOui
	 mByY2lJE69rPjIsZWijbFtcJcpTiymXkVbEzSPm0HwCa36Y6onc8bXCrdMivvuKY8+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fritz.com;
	spf=pass smtp.mailfrom=fritz.com;
	dkim=pass header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=H0GYKLYi;
	arc=none smtp.remote-ip=212.42.244.94
Received: from mail.avm.de (mail.avm.de [212.42.244.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9ED3606A322;
	Fri,  4 Dec 2026 18:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9ED3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fritz.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fritz.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=H0GYKLYi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fritz.com; s=mail;
	t=1796409554; bh=VnI9dnnSthi23ktuJqip0Ar69Pd9DMr79RSqwRIjRXc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H0GYKLYi/rtCX+1BAkb9T4TKdvLcAoTupcu6puWk27kCXy7reGu3P+MW9i0Qn09a/
	 nw4b8+Ir7YOu4nAmbxTgc96GC03CVvwI0BcX8NS45fogXIts4elwPYLY8yF38fbrbg
	 az9DLLOhc4A+UvD4yEDIFV84fOi0G4hDXlc8TbgY5SzOkmHpLjAGnUC3KwlJ2VYbQO
	 QI6j+tVs9ilXodAcbLrWmDI0SdarMGyWLxnHBV3wm1XdebfkLaPClgFD7uMSOINRDN
	 7Cd6+D2UCHIfVxLnRpq5a+iftiYfOCc2qE/pgIMWYLGvzHZbQc2aDo73B4i7wi+AKo
	 4VCBJzeCplIpg==
Received: from [2001:bf0:244:244::78] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <n.schier@fritz.com>)
	id 6b1308d2-072e-7f0000032729-7f000001c8c8-1
	for <multiple-recipients>; Fri, 04 Dec 2026 19:39:14 +0100
Received: from mail-auth.fritz.com (unknown [IPv6:2001:bf0:244:244::78])
	by mail.avm.de (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 19:39:14 +0100 (CET)
Date: Fri, 4 Dec 2026 19:39:12 +0100
From: Nicolas Schier <n.schier@fritz.com>
To: HONG Yifan <elsk@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Masahiro Yamada <masahiroy@kernel.org>,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@android.com, stable@vger.kernel.org
Subject: Re: [PATCH] kbuild: serialize scripts after scripts_unifdef
Message-ID: <20261204-enigmatic-puffin-of-downpour-fa03c6@l-nschier-aarch64>
References: <20261203191820.2576904-1-elsk@google.com>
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
In-Reply-To: <20261203191820.2576904-1-elsk@google.com>
Organization: FRITZ! Technology GmbH
x-ms-reactions: disallow
X-purgate-ID: 149429::1796409554-5C5AEA2B-54A72C8F/0/0
X-purgate-type: clean
X-purgate-size: 1594
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-03  mail-id: 62E13A01B3  external: no

On Thu, Dec 03, 2026 at 07:18:20PM +0000, HONG Yifan wrote:
> When CONFIG_HEADERS_INSTALL is enabled, the prepare target depends on
> both prepare0 -> archprepare -> scripts and headers -> scripts_unifdef
> with no ordering between scripts and scripts_unifdef. Both targets
> invoke $(MAKE) $(build)=scripts concurrently:
> 
>   scripts:         $(MAKE) $(build)=scripts
>   scripts_unifdef: $(MAKE) $(build)=scripts scripts/unifdef
> 
> Because scripts/Makefile lists unifdef in hostprogs,
> scripts/Makefile.host adds scripts/unifdef to targets, causing
> scripts/Makefile.build to include scripts/.unifdef.cmd as soon as
> scripts/unifdef exists. If scripts reads scripts/.unifdef.cmd while
> scripts_unifdef is still writing it via fixdep, make aborts with:
> 
>   scripts/.unifdef.cmd:1: *** missing separator.  Stop.
>   make[2]: *** [Makefile:1400: scripts] Error 2
> 
> Make scripts depend on scripts_unifdef under CONFIG_HEADERS_INSTALL so
> scripts_unifdef finishes before scripts enters scripts/. Keeping the
> dependency under CONFIG_HEADERS_INSTALL avoids building scripts/unifdef
> when it is not needed and preserves "make headers" without a .config.
> 
> Bug triage, instrumented reproduction, and patch drafting were assisted
> by Gemini.
> 
> Fixes: e949f4c2d6a3 ("kbuild: add CONFIG_HEADERS_INSTALL and loosen the dependency of samples")
> Cc: stable@vger.kernel.org
> Signed-off-by: HONG Yifan <elsk@google.com>
> ---
>  Makefile | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Nicolas Schier <n.schier@fritz.com>

-- 
Nicolas
