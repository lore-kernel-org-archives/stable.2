Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049203;
	b=iI5qg6lpR3bXivwJ4wuCTyonuymD9ByXEtD7gBG+LsV7lJGONk4mEZacyeCjOnvQS/LA
	 9RFTtNFuvI0Lsj1QssvH+h1odrsw8rk81EHpfAb2gorTxXzLCn/klVXjn56JXm3QhewSZ
	 J/ur0wm1qwUCb4iZNPB3j8xSenKWfeEfcMJ+5+B/x5cDJDRZpfp4E2X0kvIQ3CJ1H8qAM
	 5CQLaHa+CxfiwSslOxiZP6PmiqKw8od2z/f803V5Fx7wCX+54OAh6j+gmvjLIYgA9Pdza
	 U/IKUcdr+Fcd2v3gxJunbADrSyFRp+oKDMx+ls0mu0h5xi3SN29DBB0pP2Y8pe08a5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jUuCNL0rvgtk5zxma4xiUNNjSGY3EWLqxsr5+RjpZks=;
	b=EACCcfcTYKffdQ0Ovd9B1ZYwhmTJkVZKa6CX4o2JWflBBMYER72ULfsUGzeSgHBwWzTu
	 hhWQetZtkEx1Yqjd3AsTqqgowD/Lwo8Damd9xdpvPbvXZsBZ2NHr6wzG+qgtclhlDmNit
	 djGV9zvaxWkz7ciIBuwxP+F8wOMLU+oBg+zdhajFFVIyu4UqHwlsngfHnk1fYp+IjpnRw
	 1nGMiyBkUgrHTqgqzvMgqA62oRZQGmgfelPkLilUk/tCARSuWeT78Tyw+2qU3uL3rUWef
	 PcS4wLV+t44tW2+6i4HYA71Alnim5uTFe8umKdrW946gkH8nJa8p+r9reSxqdcfgirA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FccOwppe;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD714606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD714606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FccOwppe
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so111681575e9.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796049201; x=1796654001; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jUuCNL0rvgtk5zxma4xiUNNjSGY3EWLqxsr5+RjpZks=;
        b=FccOwppeLTp2iA+5MUYGjckNg6hXEUAKW70edR9gvJnCrC9gi+j23d71XkOBp9En3r
         8vBf+k3aWGoQydx2zVz6n48D3NhaQLRpwQh5ChWW9TabkR+6ZVmgj/1gUETr+Vt9Ntqq
         0ltPAxMRxZuy00REWBBFL0NN4a73QDnH4kmGwPfAldc6pPyIXlWGf7DKxZsqF07k2rSL
         WADq9wkztg6NQAwDII7AP6By4SENPS6TpMXMaMqp3TN5FjJhaFUBHshrHQlZHOH9gP3H
         hQ9vvfidfX+BPWHPr4Fvl7ES/XPFNxbUId2jyWcVgTS2epFlkYaUqG0Tzxstrp/T46+v
         i46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049201; x=1796654001;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jUuCNL0rvgtk5zxma4xiUNNjSGY3EWLqxsr5+RjpZks=;
        b=ZlocvzTk0TiZGpDFHmsCdivgLe4VzQgqam5+EqRZ5colmPpRzNq686tQGMclbBC7DL
         yzS7vNDzWdamflwNSHZ9eYe85kZjBUZRrH99rWKwknwrBrPaHZQM3nEEFn+py1hruP6j
         Hs0x6gytMMVojStiqo303S6NFDZtZQ/5ZMMPTRdgU7QkIGBuGhoqbq91xXhoCQ6LJnIe
         kRH4Std45LhVq1sSkcX5k6nd0uGd4aLifFjGWVhiGU0XpO7x+kMFaZ/FRic5Qhc/JjmD
         KFl2anJWsAZ5lBadqOHYniwTJiJDlGA9EU6zaeXODPJQQwIV65zR8bsvEiY1SlmUtGh3
         h0Zg==
X-Forwarded-Encrypted: i=1; AL+hErGPYV+xgSsY4ydxQnJ7QYEa0RWnj3Jp9+LL1NySuNt7DXZ4HBr/jQf/JRrK6joXw6LomWl8AXs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MGvP3EwoeevaJZ8mAnsobhzx/TjdwDHco/FISEZ6n/FiLs0c9
	GGuqM1yydxVEITZR5bkpFjCh6PfO7PZbdP8Y+xsvQQNUEif1v6y4G/CVttj14adhig==
X-Gm-Gg: AZFdTZcDgLufZBqmZSMbuzbUf06ClMzlhkWp1SvNFw2LB5Whn9cInGioTs2My34Wm2Z
	JJDBHpLkYcjyiVhIGZRr1Pem6Sw1cJKuqhrU5ko8AyLX3QHCXh0fYN+FTPes/0xY72qbrtfkId1
	m7k0QTIEiQyoRXIVZVNF9+f2enqPSBjQ63SuC4oHQlQmij/psoLV1hPvHEbm/deNtSS2MeRkYCS
	N3VYFAGMVgvEySl5CdNjHQt6k726xHz1Ft3kr4I9+SSUgBS4HLPLW33mhbp8MyKHATh/dIzpbHm
	AKfvf4nbJkD06qnQrgzsQfv0DHyND43TtBvOGrb4WLdyse8nR4X2g3EFP58YIq7F9T5TyT8BNUf
	P/ZKe57qr3gcIZdk+n/gki+mjkSTDdC65qeDTclKmPknSWjV6+4EV8JQgswLhi9/pzoK2lGHEKN
	7INNx4gED95WL6KDUhPB8r/HjNLG4VcUc51AvhfRbxcocDPv4FqSb+jVGfEupE4ytsg7Dj0wxwU
	JpOtd405c82ydFHzCNyFyaE7JQeTpRdWD5UYg8zg4r2DCifuZ5A/JIiMTGa5jJ/FK5FMzHB71BV
	VPfYWcfWO5tnlUPqqO5V7xBiMBUm+5PW6IwXo1NPUb1hEbmkduV6kdgfSj0AevKyM4CEzfjBnHd
	SjLiM21sElc/xGeU35/cOSQ==
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr677384115e9.14.1796049200581;
        Mon, 30 Nov 2026 06:33:20 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm868100595e9.12.2026.11.30.06.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:33:19 -0800 (PST)
Date: Mon, 30 Nov 2026 14:33:16 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: oupton@kernel.org, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com,
	fuad.tabba@linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v1] KVM: arm64: Use CNTPCT_EL0 for hyp trace clock
Message-ID: <aw2JLMdh447j4sB4@google.com>
References: <20261127212743.1139739-1-vdonnefort@google.com>
 <86se0lxpti.wl-maz@kernel.org>
 <aw1BNG-g5fAkN4l0@google.com>
 <86jyluy3i2.wl-maz@kernel.org>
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
In-Reply-To: <86jyluy3i2.wl-maz@kernel.org>

On Mon, Nov 30, 2026 at 11:15:17AM +0000, Marc Zyngier wrote:
> On Mon, 30 Nov 2026 09:26:12 +0000,
> Vincent Donnefort <vdonnefort@google.com> wrote:
> > 
> > On Sat, Nov 28, 2026 at 09:34:01AM +0000, Marc Zyngier wrote:
> > > On Fri, 27 Nov 2026 21:27:43 +0000,
> > > Vincent Donnefort <vdonnefort@google.com> wrote:
> > > > 
> > > > trace_hyp_clock() reads the virtual counter (CNTVCT_EL0). Under nVHE
> > > > (and pKVM without hVHE), loading a guest with a non-zero offset applies
> > > > that offset to CNTVCT_EL0, corrupting the trace timestamps. Use
> > > > CNTPCT_EL0 instead.
> > > 
> > > pKVM mandates CNTVOFF_EL2 being 0. Has that changed?
> > > 
> > > > 
> > > > Cc: stable@vger.kernel.org
> > > > Fixes: b22888917fa4 ("KVM: arm64: Sync boot clock with the nVHE/pKVM hyp")
> > > > Reported-by: Fuad Tabba <fuad.tabba@linux.dev>
> > > > Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> > > > ---
> > > >  arch/arm64/kvm/hyp/nvhe/clock.c | 2 +-
> > > >  arch/arm64/kvm/hyp_trace.c      | 4 ++--
> > > >  2 files changed, 3 insertions(+), 3 deletions(-)
> > > > 
> > > > diff --git a/arch/arm64/kvm/hyp/nvhe/clock.c b/arch/arm64/kvm/hyp/nvhe/clock.c
> > > > index f3e2619db4e4..ea4412e6737c 100644
> > > > --- a/arch/arm64/kvm/hyp/nvhe/clock.c
> > > > +++ b/arch/arm64/kvm/hyp/nvhe/clock.c
> > > > @@ -54,7 +54,7 @@ u64 trace_hyp_clock(void)
> > > >  	u64 bank = smp_load_acquire(&clock->cur);
> > > >  	u64 cyc, ns;
> > > >  
> > > > -	cyc = __arch_counter_get_cntvct() - clock->data[bank].epoch_cyc;
> > > > +	cyc = __arch_counter_get_cntpct() - clock->data[bank].epoch_cyc;
> > > >  
> > > >  	if (likely(cyc < clock->data[bank].cyc_overflow64)) {
> > > >  		ns = cyc * clock->data[bank].mult;
> > > > diff --git a/arch/arm64/kvm/hyp_trace.c b/arch/arm64/kvm/hyp_trace.c
> > > > index b9404496f977..06d6bd7aeac7 100644
> > > > --- a/arch/arm64/kvm/hyp_trace.c
> > > > +++ b/arch/arm64/kvm/hyp_trace.c
> > > > @@ -510,8 +510,8 @@ int __init kvm_hyp_trace_init(void)
> > > >  			per_cpu(timer_unstable_counter_workaround, cpu);
> > > >  
> > > >  		if (IS_ENABLED(CONFIG_ARM_ARCH_TIMER_OOL_WORKAROUND) &&
> > > > -		    wa && wa->read_cntvct_el0) {
> > > > -			pr_warn("hyp trace can't handle CNTVCT workaround '%s'\n", wa->desc);
> > > > +		    wa && wa->read_cntpct_el0) {
> > > > +			pr_warn("hyp trace can't handle CNTPCT workaround '%s'\n", wa->desc);
> > > >  			return -EOPNOTSUPP;
> > > >  		}
> > > >  	}
> > > > 
> > > 
> > > This is a bad idea. Virtualising the physical counter is extremely
> > > expensive, while the virtual counter is basically free. On top of
> > > that, nVHE is a dried up turd we shouldn't invest any effort into.
> > > 
> > > I can see two options: disabling trace on nVHE altogether (my
> > > favourite one, because let's face it, *nobody* is using pKVM on that),
> > > or reset CNTVOFF_EL2 to 0 across the read of the counter when on nVHE.
> > > 
> > > 	M.
> > > 
> > > -- 
> > > Without deviation from the norm, progress is not possible.
> > 
> > I am more than happy with nuking the nVHE support, getting rid of it should
> > simplify a lot hyp_trace.c. 
> 
> Can we nuke nVHE support from pKVM entirely? ARMv8.1 was released in
> 2014, and it is high time we start moving forward. ARMv8.0 HW can
> still use KVM as initially intended (without paying the cost of S2 on
> the host).
> 
> 	M.
> 
> -- 
> Without deviation from the norm, progress is not possible.

We need a bit of time to verify we wouldn't break any existing pKVM user, if we
can't find any issue, we'll send a broader series.

-- 
Vincent
