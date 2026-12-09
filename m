Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820994;
	b=2zRuJSKAX+mhgLmHSsrPlWengs6d9ohVO1WHaarHYjE6ZtSRKHnn2EZRFyzdNjI5emJ7
	 EZTzhJS7txdjn9YObQV7ytx62TUfiGaYAVcVETRFq6WxbonVnvPP9HxXwloP0xXto7SzJ
	 UQ8REoo4Xyyear3bMtnrijjgvT8xpoSNcRfytqUATTZ2Ynofc2k8wQjyE/hcUwIzmZqzW
	 xwwEyfYvwJygCsTSgvSbiEo7mT/n38HTfMVWGMosy+bKVHLTyXGDYg6kJmise0D/mmGua
	 oV5HE/Nr6VRgnoIOYKdPmSl7zTG4dqQO5g7U9bFmh2bd6fy6Y2fIt2fhB+EX815cRGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820994;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
	b=olw0vHi4bHVWy8HFuMvkIw7GmuBNX5QEsn3yXAuAyWWzJAJ58hpo5bdMzhWwVLDgDF+O
	 mdzAEz7Ht9Oc4iSJADLhgEQLDg+usgHKbYRP1zObkgeTQFxcma0vnRBRktlcdC3TS62lR
	 E0Maa1eEMOgx6EovhNDzbC3GKBHZvVro6MWkm1PAjbqSub5rc7KwmjPKJrkY5+o2N9Js8
	 dAFtngpiFf9MIbQ7zUIuaHi8NZMMwgY4dU36tdVTxj+Kgiiz0/gAcT1zLdeaiPJhAl99Q
	 1Cq9JoodH38dE7KVonLwUqIiSwWziQfV7y1nsEZUS1fSJEGpqAZakocObjlEamUh+iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B2B606A339
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B2B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so631712e0c.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:56:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820993; x=1797425793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
        b=gnFQ/HB/H68HrKfrjYSCePwhJeByFai5fq4koQYcxKFH6dGKNVeXaOed2JqpTsVPRN
         fnnZjrmr9ZGKWSIqoDm5zFF6Y7FNwkcMrGaWW82FdZ4DDokgZ1DPGvpg19aXtV/svsn0
         OMIeY5K+k8Xhfh+dKsi/SglvY5pNlw+QiVtxebsmMXJoWRshkobE356g0S8K41Y5V882
         AXKfSj1C4PEqwtURsScM3uNvGhTLdbj7BiXuDITGtLmnmJxGK287+Ws5I9tmRgkHxW+z
         Iw+PRCrF0ioFWFghnwELxtp0a7i+CSI4CxnyylEPxxNm8MtwYpBGMblGyztm8LhI6yX1
         fZzw==
X-Forwarded-Encrypted: i=1; AL+hErFaaWoJIRCvKqJjITMMp1x3+f729e9FUELEVh9JVOde/c+Dk3HEASH6H51kAItZqZIUTQsHhIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uENtFlXrtXlKz63AFTq2sCNyOH5Ol5f5fLxxxmxqAyOKEoANtjE
	p4TdpXZIfpLOVe0gHzN2Y4RhLKs77RHOC1fqV9gFq2jCLsNEmVPIwLF65CMcS6RS
X-Gm-Gg: AZFdTZfzPHryH241c1+AZC3+KusS5SR69QSK4KQEYcZa1XapNigJnPNlUbUpE5JrIqM
	59od+Vo0OVrk0Ef2Xc4I5GUej338ICFe13wWM0zp/Ov2pMKsOHMQIf1ieD2VBU57tOLVhJxAaqo
	BRxdX1+eeViEa8JNAhlp+EPfNyDYDjDs430umQcTymjNOX9dXfjtWQViKJvZKwdBzPcDZUugwoF
	I5hBnQNylTRGDEPzyp9V+I/+HPOMdRxORdy+BE6UuFwE19chHQmkNUql0ApmHGrSJaWJ4t7a3Ou
	BcXJwQdWWZk9pQ4KDEwDve0/nl70HgiiKKHT3ZiXfaSnfsun3ow0eG9y6917k4dmAg6eSXfUoMM
	nsAxrEq1mvam6odt/e2XpliJ3+CooK1qGFrf4+WNjE7yG/o0woQiEcnj2jR04SWbGkQBo9orFpv
	PsChXSQIy6Rn1xUH4vLXD49gXJCulG4UwcBIq0eWajTVanZx21JF3zoJTl639Ahbpo1rNkdtbBg
	zvRnCfmGTzFbPCC4pdXEVrktgiJAvReUt2TTlgziNH6t1ma9r7ocQ4JiAGlu8bUrYtrtutgJV2e
	rFaXsezakbvsbdG14i3VCepj2lBS2rg20pWcqim/Pekicu/FoJSoILuzePA+8QnPEg==
X-Received: by 2002:a05:6122:1354:b0:5f0:1641:3a7b with SMTP id 71dfb90a1353d-5f053314581mr838507e0c.11.1796820993379;
        Wed, 09 Dec 2026 04:56:33 -0800 (PST)
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com. [209.85.217.42])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0530724b7sm801356e0c.12.2026.12.09.04.56.33
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:56:33 -0800 (PST)
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7db1113ab5eso450871137.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:56:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEkZvMbsbCgeT+O/dNUdbPA0rPEjJ2P/uYoeENmcze//Jx+sVTEofl6l8u7tmb7SJn/pVDcubY=@vger.kernel.org
X-Received: by 2002:a05:6102:3f45:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7db48ef7712mr975112137.21.1796820993160; Wed, 09 Dec 2026
 04:56:33 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com> <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 9 Dec 2026 13:56:20 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
X-Gm-Features: Aa3M54qlwGMJjKlpCYmrEHPeh4yGyZSmjW_rYIJafgrsKMH1BaZDdHc4eJKJFrU
Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in of_parse_phandle_with_args_map()
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, Frank Li <Frank.li@oss.nxp.com>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney@redhat.com>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Herve Codina <herve.codina@bootlin.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Leonardo Costa <leonardo.costa@toradex.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 9 Dec 2026 at 11:24, Ernest Van Hoecke
<ernestvanhoecke@gmail.com> wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
> provider referenced by the consumer into list_size. It then copies that
> many cells of the consumer's specifier from out_args->args[] into the
> on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
> but list_size is never checked against that limit. A malformed
> Devicetree with a larger cell count therefore makes the copy read past
> out_args->args[] and write past initial_match_array[].
>
> Reject a cell count larger than initial_match_array[], as is already
> done for each provider selected by a <stem>-map entry.
>
> A plain reference to such a provider, without a map, now also fails.
> Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
> cells by __of_parse_phandle_with_args().
>
> Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through =
a nexus node")
> Suggested-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
> Cc: stable@vger.kernel.org
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert

--=20
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k=
.org

In personal conversations with technical people, I call myself a hacker. Bu=
t
when I'm talking to journalists I just say "programmer" or something like t=
hat.
                                -- Linus Torvalds
