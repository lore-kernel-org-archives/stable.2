Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412097;
	b=y8WudnVcYiswBzgzQhKHlNM+AD3exqysDuiOoyMp9xxi7DLDSwjXxAO/ZF3poWytyDLB
	 7HcdGXSKTz1gqp2GjJ9LH7NK5rFGDM+mV/YeJyEhkjNmDPZ/rqxDJA0do7aiHawABx4JK
	 8VKmmdebsl7HkNeT/YQkjqqajzCnT3pbDB4TrGx4b8rl2YCAtmMuC5z7VBcDDgdAPSpL9
	 d8TmkzgNK6COWk//ohDByh4zE9K7p72bKfms8aDKHEddNpbzAVeEMmVXmb48kTqEVa1Or
	 3fLNS3Sb/Y8ZqPomETielFykTOdP9H365YN/kVq5H1J9UN6ZzLgQPc0ucNnkJFJl+og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Je9oU/uw4pGqyoOhCZw2Ijq0xv0z6GNppcJuU0DrjNo=;
	b=GoOkN9oZ0A2oblbzFjjFARubbLTvXXH6uUzG+Hts07iAG6Ddik8uTwiKpCnTgi8e1SiB
	 UQXGzCcsLt7mV/IwSlUJ4cn5AltI3TjCfIZMbTOWbw8NEdIM7ZPE2XTqWJMObssqRbTjS
	 H+9ifuG5TjUpraQwDUyG/lGfYaxm70keHwWjKh9yKDQYog36zPEpAADehAFsBib9pvkRV
	 BFUEtJcy9FmL1CD8171Qrtyct4dsInwzIZpRC+Eg86fVnCTJwiPW9WKeZKFFo4NDNrvrm
	 kifA1EZBt9Gjd7bGKqjj9cfLJDpus4+CQxvLOVCBzsUVsh2tOosnr67Ce/W43zbxH7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EUU/gMsn";
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58958606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58958606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EUU/gMsn
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71be335b7b9so1367425eaf.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 11:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412096; x=1797016896; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Je9oU/uw4pGqyoOhCZw2Ijq0xv0z6GNppcJuU0DrjNo=;
        b=EUU/gMsnD1hIsCfPgyt4jXyZgKhbTP/BrGrdilyQfZOe2J42Bow3aGAr+H/6ODSTCm
         1ESocz5cuINxdO5X5Dsuw02eGBIbsvMsnRLOgR1nryaoCtMULcn2X/ZPaAapAu+5EQ7+
         FW6vaeK9a0yoZdenNMj2dsuizVdPFzuoWN6EoFFUsHFgjf1n2ZrVdZeZ5TDQpaa/frqN
         gRT4BBbcUtLkeuO2RzCRWiENE6b3Z+4R/yVUYfVZ4HtTapLSXQrweMqWA8DDGsqsVYPY
         6q9mEMrLLfZ69wigUMYVMmP6X12KvumcNn+cBeheBXQvKKjY3FXWOzK+BPx6jUvIxdvF
         Ipvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412096; x=1797016896;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Je9oU/uw4pGqyoOhCZw2Ijq0xv0z6GNppcJuU0DrjNo=;
        b=RRzo3gAYd8o52BxaQk11HD6c844h48/AQ90GLEZ17s9PvSKYxfYilh4SCvRnoDGso/
         TCXtUKq4pfyvzdEHsKFXt9kONf1KbZI7gzY8j9jR2QJw5LwfpGMFuyYFQrYDxYeeZ+4I
         +gyluZFU0VYznlkEuuoxYxk2RSaVT7XT+SSTNwrQ7KkchwX5hPz+xjzQEAyBQC+dQZDX
         XOVWXijKBozuxIEBYHXasGPwet8BBWcfnP34YU5oV0cUayJiELYMftuq1YCobVzOHfEx
         w3wJjI8XB3wS9IJltW0rXPmvIXD5qCgDTguwQz3LXfd8dNbdzn2qfcIaW1WHX12X8QQA
         yo/w==
X-Forwarded-Encrypted: i=1; AL+hErE/dWuEyD3eupquvVCcc/Z+TosEhXP/7qzcV7tVjC1+HINMA0PLk6A4utKJqJ6rYGm/Z3xq974=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QYYqUZ/YpWyoSRyzs1+Yt7yIp0gAy3V743bX849lawUKD005k
	VBcHw1HmZMLn0tdr17xQpISU5s4EPHvxI3TrxaUzaBPvw62PoRkxxV3qk2J30A8R4Ur+Kecm4wH
	VgE+WdmRMWwlH0oenHqZ2QcC8iw==
X-Received: from ioi21-n2.prod.google.com ([2002:a05:6602:c655:20b0:9ea:45c1:e7a2])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a288:20b0:71b:7bb4:bb70 with SMTP id 006d021491bc7-71bf21b04b3mr1949610eaf.68.1796412095992;
 Fri, 04 Dec 2026 11:21:35 -0800 (PST)
Date: Fri, 4 Dec 2026 11:21:35 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-2-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-2-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMSso1I_5TrXvpe@google.com>
Subject: Re: [PATCH 02/11] clk: lmk04832: Assign .num before accessing .hws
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

On Thu, Dec 03, 2026 at 04:15:40PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but
> lmk04832_register_clkout() fills it before lmk04832_probe() sets num.
> The count is still zero with Clang 20 and 21, where devm_kzalloc_flex()
> does not set it, and on v6.6 to v7.3, which use devm_kzalloc(). With
> __counted_by enabled, CONFIG_UBSAN_BOUNDS reports the accesses and
> CONFIG_UBSAN_TRAP makes the first one trap during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/clk-lmk04832.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/clk-lmk04832.c b/drivers/clk/clk-lmk04832.c
> index e6e771e8eb145..ad66cf097b9ba 100644
> --- a/drivers/clk/clk-lmk04832.c
> +++ b/drivers/clk/clk-lmk04832.c
> @@ -1435,6 +1435,8 @@ static int lmk04832_probe(struct spi_device *spi)
>  		return ret;
>  	}
>  
> +	lmk->clk_data->num = info->num_channels;
> +
>  	device_property_read_u32(lmk->dev, "ti,vco-hz", &lmk->vco_rate);
>  
>  	lmk->sysref_ddly = 8;
> @@ -1530,7 +1532,6 @@ static int lmk04832_probe(struct spi_device *spi)
>  		}
>  	}
>  
> -	lmk->clk_data->num = info->num_channels;
>  	ret = devm_of_clk_add_hw_provider(lmk->dev, of_clk_hw_onecell_get,
>  					  lmk->clk_data);
>  	if (ret) {
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
