Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412365;
	b=S2Bz8AAXGNGA14QnrPboDlbjm1LaoSWw1kxtzX6m6kL5xpE5WZjazd7u4+H7oOixhtOB
	 x4LU7lFaP3jhpfmRNFwicS12FVvBAsQliFtTLWEUyMwa5kr/DwbirCTn9K39NgnMHzj5B
	 9JTMwM9kyxeCDu9An6ky8k26Oo2iIBUjf0fSBDe3pxr3FttB1orTiRsceCDZIGGR99oWr
	 d94fyRkeKoXtP/CypNK7x2iTxcJWJoAFjAu86sXFg9vDOOpF+zh52NJW0GWQVL8a06DSJ
	 r/mrqaNghRQjBm+SMo7NYi+ENSsDcvYGQghBtqpczBc8jHB3Gr6Ki0boOU8kjhTiCuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=HPPGpH/5fw6fnkXxGqM02iFTobIJXO9Xf4bRphmCi/8=;
	b=lvwHOYHw8lcKzOjhUcO23UE54JouT2/TZP/ITizlHFGEslIv/1Y1ycnXTOKkvVNpkf6f
	 LcAe6y3KygbZoVYZk+Pe4vLjpu9HeGsW9CLmrkEb5tUAdBetUwEzR0KBzOqKumeZ+2OHJ
	 P5UUgTUi/i0j4uyWNlMUX/i/gTvP8C0G7rHaCjyHNugYjrC3gJDInA0jl3W0+w78vCHnD
	 DEiDKfEz2tiEfS76UlST/vhWcICUA/IrZDd2P6f6cMkeIBXvsL90nvhoW9c5m7fG6pdsR
	 WaFPo+dYDFTLD5K4O+ckKsJARHb2wcnkjqgK6S0tc2YV5Yj9j3Xcp8peybWTSrHP8XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qmlxvacy;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73BA606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73BA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qmlxvacy
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-6dd1142710fso1216377eaf.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 11:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412364; x=1797017164; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPPGpH/5fw6fnkXxGqM02iFTobIJXO9Xf4bRphmCi/8=;
        b=QmlxvacysgX9OvsZdG6CnfOv36yu1/gqeYAOJKps5tdCrcdyUQE37YDOF1HGJrUdNK
         V93DJ1TJyrGVhmhIHuR77z0U/27X998yUi8+KI5mcfwC6g58ErpGjFGgB4iLePxRWXcM
         pDvK6f33BNkLqU49D+rZ1U0bAcMx1Y2qqPDdbH3e9lbWOQ+Z4IDD09WuK/lJQhPFlHtA
         90u3eq7mEp+fGVpCixlg3Efk73MZBephh+jzwUn87bmeFdlr9H3Yl5aONM+n9ciE429Z
         qHrOlTpTmUcZVQmDcuj3icXomVT3N7warDr9doc6zQ1l9+2l1vjlvTPHfLBR+zWSn8dK
         W8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412364; x=1797017164;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPPGpH/5fw6fnkXxGqM02iFTobIJXO9Xf4bRphmCi/8=;
        b=26PxaB4CHgpcN8RhmfyNiCX3q8ZihhmFo+7zcAN2VcVh/2Zvd9R0RyU4k8vofLR/jE
         bETo54+nTEXBXjRf9UAmC2OQk0K/X9xrcIYile8w2nfRekigVx7IIF3MHbMyj+bgdr/u
         6EuCRaz3k2jPDO4VK18r+ECG/4vXmgIpDzRSKKvEK3Z6PbwlyBMOM7afrvsr19c5zZMK
         bIdO9TQUgfRaKJjZS/LhJDk2gJu62MTJHMh+43+m57MvUQcesrGQny6Wc9d3zqBogMfV
         QWpJ+Dn8jfaQXT1+W9YtkxtooNikzELm/4K4nk/Y51de6OL7gGNhKvRCO5KCbgebr8hU
         HnZA==
X-Forwarded-Encrypted: i=1; AL+hErFY7So7lpEnMxtJHUdqMmKx6C4lqb21JnJpOHlGLxyZAIRRgYTWXP5weQcXFx0amzk4xhJta90=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qPu7Vyasz7Eq9/lHhHhgTDO8ooRBG2jDGbDzkhsVZ8NgWR2xf
	X2kKL2a70wroJzlThrBY3+zXQTgAAA8+mdj/z2OkvePjVKM7f+mZNJwDW0HaSjFkd2cI8OHY6pY
	97/ZJTT4U53WGhSX0ehCThgewpg==
X-Received: from iobhd10.prod.google.com ([2002:a05:6602:680a:b0:9ea:3fb0:262])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c446:10b0:71a:e74b:f97e with SMTP id 006d021491bc7-71bf203aa78mr1896235eaf.23.1796412363659;
 Fri, 04 Dec 2026 11:26:03 -0800 (PST)
Date: Fri, 4 Dec 2026 11:26:03 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-4-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-4-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMTwh59WGgZs4wo@google.com>
Subject: Re: [PATCH 04/11] clk: sifive: prci: Assign .num before accessing .hws
From: Justin Stitt <justinstitt@google.com>
To: Ben Cressey <ben@cressey.dev>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Michal Simek <michal.simek@amd.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
	Samuel Holland <samuel.holland@sifive.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
	Kees Cook <kees@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
	Changhuang Liang <changhuang.liang@starfivetech.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

Hi,

On Thu, Dec 03, 2026 at 04:15:42PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but __prci_register_clocks()
> fills it before it sets num. The count is still zero with Clang 20 and
> 21, where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3,
> which use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
> reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
> during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/sifive/sifive-prci.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/sifive/sifive-prci.c b/drivers/clk/sifive/sifive-prci.c
> index 402b905d010ed..b4544d024dd88 100644
> --- a/drivers/clk/sifive/sifive-prci.c
> +++ b/drivers/clk/sifive/sifive-prci.c
> @@ -540,8 +540,6 @@ static int __prci_register_clocks(struct device *dev, struct __prci_data *pd,
>  		pd->hw_clks.hws[i] = &pic->hw;
>  	}
>  
> -	pd->hw_clks.num = i;
> -
>  	r = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
>  					&pd->hw_clks);
>  	if (r) {
> @@ -571,6 +569,8 @@ static int sifive_prci_probe(struct platform_device *pdev)
>  	if (!pd)
>  		return -ENOMEM;
>  
> +	pd->hw_clks.num = desc->num_clks;
> +
>  	pd->va = devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(pd->va))
>  		return PTR_ERR(pd->va);
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
