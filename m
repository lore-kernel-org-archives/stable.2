Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030779;
	b=jXNTFMT5qUjsRgCEMZfdyQ/3J2msufFvDfRkZ3Siyc5KUQOdZ5J7L4evRvZb2SRScFuz
	 3BpL4j0r/lNyqKjeooY7zAVwkPaQpor93Hg1vrwgB+PDkD+vHNlsm7hwGzuLHhFsgS19o
	 DUMqj8Q4Sef484JL/EZ+lgfKxikDymBij+Vq7bj7T2ina9KMISqSduIlaqHzkkjn9yt7b
	 0cyA4S+a9FrNKAGMy9fxfe8Ll+Eb5ElYNU7ZJZH20fUAavUx4kIO4V/e845u3mZw4pha8
	 r/sySYy93vJDAeNAMukHCzfdvF2I85cix08GvxvpW9oWdf+EhubY0xG1IWAicESpEqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GhSYMSnbmwfdV8WtY8RK3XGxc6k3FObENPFH6Z5osSY=;
	b=AejwChLcBiuRC3j7SkrJco4fkXLSK99ghFZJVSd/Vv7Up9alizWmWbHuNMI8uSDdeHC7
	 QRYF2vbmoguR0l2Ls7jumujiIA86B/hqq6OS+q3f89OeenrNQ6ro+i9m42PBJsD+NGZYa
	 4eeGWJbaUcYId8zTcn9bS5X4ju49WVxFylu9ubpneQVlPk2rbFtSIJnX88wnGMrqV7Z76
	 wL4qBXv47OrROqR7N4Mwz5PnZ6Dvp2Whq72nO5GaiPz9hpkKzzGb0bB8CVlqpsRCrqQw8
	 V+cpe5ZZpUMiBNnaBc7zFilhdIs4U1DTPnHh8ABc/Pj++wRnmO8vy91PfKziJTYLSDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NLD3E+26;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A9B606A331
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A9B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NLD3E+26
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so82909745e9.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 01:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796030777; x=1796635577; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GhSYMSnbmwfdV8WtY8RK3XGxc6k3FObENPFH6Z5osSY=;
        b=NLD3E+266GSaebJCoX5CaIHfeRADlm6Dmznfsft/NUt3i1cF4t+RorTRHwlpULyNHZ
         5oDeVLPq6WtI6IAFhJfKkKjxlHaQLe5sDRatVg3ZKlEyoK18F8i7f8aVvg0rnVwfS0Bc
         S7JLsvylgGOoy9SCVTdz90Tv5zL2dv7nG7cv3gHqyHdZN6ocb0XJOPNVPi/zhNDV5ijQ
         Pk94y4O1byq4ltQAYf6Gs+rPk2zTkt34Hx+ta3TuclwEuc35wY1qz/WzWpTPL97DsfsD
         J+CeBQdnLMw6Uc4icn1RfQwkHwXKGrTcr8DSozt2ZP1TDUtEvzg31Can+G+F3t8iQmgg
         hXhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030777; x=1796635577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GhSYMSnbmwfdV8WtY8RK3XGxc6k3FObENPFH6Z5osSY=;
        b=vBkjFFFypdcRBcc2yjAgPZFBaO81lZ/be/J7HR6M52NTAAvEDOq1InAHNyD7GQ6LCU
         gkrM1JnJ/JgHOg7RvlLh26nEeONaLRvVRdCu/lr/AcwhAaIjVkzqi9zyHZLlcdxDdo5J
         lN/AxjhrrwqwPcUBHGU83gocuuP/cuj/cRfpL9Bi9vWq/a7LDZKQD2afgZRVxnZ7Iobx
         kaz6J6U2pA6u2Zf1u0f4bZxje1bPZR6bC87bnHL28TCpzOBea5Twt/O0HmxcnaiCpiLK
         YNwvEFwZS+jLHMcokdJ5d3I2jI88UU6+RvfyZZ7eOOKk8Z/ZphQuXqvzq9PIPzfotiJo
         ikWQ==
X-Forwarded-Encrypted: i=1; AL+hErH05YNL6CKR2fdrqrJvktb7WnzNT2b0HVAgSQpijihRP5RzSUIbbE7ReEd/1D//ez6I8wuyO3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vsvkySYoLoyNwKV6xTgDoK+LG6D8/T1nRdGhEmTmitU9gBbeB
	9SOMaCdv5NmCKwtiQGyQ4YVoQf8kCMZ03smXXzVekkSmPPxQd2ws6OkUgwMYQ8/PRg==
X-Gm-Gg: AZFdTZcEbK/jAaRtjpTue4BWfOF+y+9hpUZHR/s7NwPlQ16+zocytWuqjo3v6a/7imd
	eaRBkOq7vCq/8C/ko7X6oq/rnN8RrFcjODzJ0j3W4gsUMk7tAc4V66cMHyLAgwUzxt4LD6AN8DE
	B6bi57wJD5XxLHE79nWhfxDuCN+eoFRYti56UgCD/K6Lov5U0h1TflJlxyxyQB+YF27bhs97OCa
	V5l5q0xmbsVmiMS83MajvlQJHbp9qgqYtIzjDNOwXRe72mUdjTrLliG+Ix/uKiPaoKhrSwobgw/
	Ge9JYkL1WXSZ1Fgp8ayceKiyQMjGxT2iUI6ILoAGKPig069Kc1578oXpDR5rZw3C1ALabH/yqQY
	bsRXTX8LrrlPCZfSsazFpDFpaFI7/1s24F3w8r4Fd84bSGd9PZ5GESq6Z5SJNKJwbB7lRXmNf0C
	8rtG1x7SS3KJTjBjqjR3gC3X4Y/Ek6nKmLxFaLxxpB/gWuEGbeyrEYvcoEr8FuEqKXQUzJa+9jy
	HGbV6KcYyNz6UE/P2Rk+oJ5tuzhz1HlbfAbPc8gArfa0oIgyjT+JeABXyb2MWCYjmoPr12ORjdr
	86WnfFE/vvtoQzWhhr0W2wexRZ5hz6Mbf47snt/wFQYcv3XUxBFAkr/lCPDmWH/1NAGRIXUqXIw
	9j87LWmopBI09f03oiqdMlg==
X-Received: by 2002:a05:600c:530e:b0:4ba:eb:eb9b with SMTP id 5b1f17b1804b1-4bb8880aba2mr642776165e9.8.1796030776773;
        Mon, 30 Nov 2026 01:26:16 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm58955878f8f.25.2026.11.30.01.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:26:15 -0800 (PST)
Date: Mon, 30 Nov 2026 09:26:12 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: oupton@kernel.org, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com,
	fuad.tabba@linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v1] KVM: arm64: Use CNTPCT_EL0 for hyp trace clock
Message-ID: <aw1BNG-g5fAkN4l0@google.com>
References: <20261127212743.1139739-1-vdonnefort@google.com>
 <86se0lxpti.wl-maz@kernel.org>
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
In-Reply-To: <86se0lxpti.wl-maz@kernel.org>

On Sat, Nov 28, 2026 at 09:34:01AM +0000, Marc Zyngier wrote:
> On Fri, 27 Nov 2026 21:27:43 +0000,
> Vincent Donnefort <vdonnefort@google.com> wrote:
> > 
> > trace_hyp_clock() reads the virtual counter (CNTVCT_EL0). Under nVHE
> > (and pKVM without hVHE), loading a guest with a non-zero offset applies
> > that offset to CNTVCT_EL0, corrupting the trace timestamps. Use
> > CNTPCT_EL0 instead.
> 
> pKVM mandates CNTVOFF_EL2 being 0. Has that changed?
> 
> > 
> > Cc: stable@vger.kernel.org
> > Fixes: b22888917fa4 ("KVM: arm64: Sync boot clock with the nVHE/pKVM hyp")
> > Reported-by: Fuad Tabba <fuad.tabba@linux.dev>
> > Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> > ---
> >  arch/arm64/kvm/hyp/nvhe/clock.c | 2 +-
> >  arch/arm64/kvm/hyp_trace.c      | 4 ++--
> >  2 files changed, 3 insertions(+), 3 deletions(-)
> > 
> > diff --git a/arch/arm64/kvm/hyp/nvhe/clock.c b/arch/arm64/kvm/hyp/nvhe/clock.c
> > index f3e2619db4e4..ea4412e6737c 100644
> > --- a/arch/arm64/kvm/hyp/nvhe/clock.c
> > +++ b/arch/arm64/kvm/hyp/nvhe/clock.c
> > @@ -54,7 +54,7 @@ u64 trace_hyp_clock(void)
> >  	u64 bank = smp_load_acquire(&clock->cur);
> >  	u64 cyc, ns;
> >  
> > -	cyc = __arch_counter_get_cntvct() - clock->data[bank].epoch_cyc;
> > +	cyc = __arch_counter_get_cntpct() - clock->data[bank].epoch_cyc;
> >  
> >  	if (likely(cyc < clock->data[bank].cyc_overflow64)) {
> >  		ns = cyc * clock->data[bank].mult;
> > diff --git a/arch/arm64/kvm/hyp_trace.c b/arch/arm64/kvm/hyp_trace.c
> > index b9404496f977..06d6bd7aeac7 100644
> > --- a/arch/arm64/kvm/hyp_trace.c
> > +++ b/arch/arm64/kvm/hyp_trace.c
> > @@ -510,8 +510,8 @@ int __init kvm_hyp_trace_init(void)
> >  			per_cpu(timer_unstable_counter_workaround, cpu);
> >  
> >  		if (IS_ENABLED(CONFIG_ARM_ARCH_TIMER_OOL_WORKAROUND) &&
> > -		    wa && wa->read_cntvct_el0) {
> > -			pr_warn("hyp trace can't handle CNTVCT workaround '%s'\n", wa->desc);
> > +		    wa && wa->read_cntpct_el0) {
> > +			pr_warn("hyp trace can't handle CNTPCT workaround '%s'\n", wa->desc);
> >  			return -EOPNOTSUPP;
> >  		}
> >  	}
> > 
> 
> This is a bad idea. Virtualising the physical counter is extremely
> expensive, while the virtual counter is basically free. On top of
> that, nVHE is a dried up turd we shouldn't invest any effort into.
> 
> I can see two options: disabling trace on nVHE altogether (my
> favourite one, because let's face it, *nobody* is using pKVM on that),
> or reset CNTVOFF_EL2 to 0 across the read of the counter when on nVHE.
> 
> 	M.
> 
> -- 
> Without deviation from the norm, progress is not possible.

I am more than happy with nuking the nVHE support, getting rid of it should
simplify a lot hyp_trace.c. 

-- 
Vincent
