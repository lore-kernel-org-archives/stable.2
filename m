Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651905;
	b=zJ2RdZuGYdFv8q3TOVCMOOrL/tvvDp/RqD5UDDoeyum2mwLEABCsKb8wxLSsfeH1Eyb7
	 9ZpbzAUaa1mqfSLo/WUPgrSNj8EOBbqeJMFcBVYOoYONMZqhNEc/x2pQ6SAdK+TwPiZ+l
	 6Pc5fpFBh+fuJ31xA70Gs4ggJJdzLvpDYXtUZwY3miFVVWetkcK3CLuSKOjqafR81Kd7o
	 NoztlB5P5Yvm8iOlIhma5Ifsak3uQOS045YiIJpOa1yHjCYalHaCpS6dZJe+h4XqADHf6
	 BlfqXPvUfr8Lasr85hgaUDoRa4nBhZzpXVCX7PATiSpJz+HCSg4x2LkCBuZ6KVjUXOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RJ7nz5Y2JUf+wRCh1PjOgvQKi3ui2IthPT7OJL5Ce5Y=;
	b=4enhfiKZuz/2O+YlYhGcP1n8H74I78WR+T1w05L0v6OgRV2IsFEa0CMtSNd1OxgI9VzX
	 rAnceNJ/vfgHgswEy7MSs+x1qqGT9727FuxkhXOz7tmkDc+o5QUd7T3ygcGenCOJax07r
	 6bCz1qtmdLWLHv+xGdnxz6Nn8ghUUZbUrFVhaZRKm/rqx+lBnUY7q8+QYmdCp0IjQoi7h
	 Y2u7sVgqQewWHYL3Ffge2h4FOgcb9SfW55lLMMXSQv7WVLbY0/7wOhweOX4EppAhT9uRr
	 UhyCHFfDqrGjefj/JKT352JH0bykQkhyAFw5rMm8pt4CKq8rizILQOcqnWSqojXiceQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MPjVHfEi;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F81D606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F81D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MPjVHfEi
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so2511903f8f.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 05:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796651902; x=1797256702; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RJ7nz5Y2JUf+wRCh1PjOgvQKi3ui2IthPT7OJL5Ce5Y=;
        b=MPjVHfEigSpPMBQ91dcF3W2bRyMZnGLjY4TEm71Qf6TNEQBtzKW1kMrK0VigmE583W
         tAc2eIGa9U5TksS19XYYi99FCM9XQUogwDN1wGrX6BZEVm0z+WnVp+xQyvNfnkhbvmPI
         TA7FBspJqScr/pl9huG40NTGdjTzcgN5Cy2J93KT7YJ77VcWwo4b4Drz49knOvoT3xzN
         LAAWLCaP9JphM+o+OXXQsMLSvgKawCR1mTOFINaVERmVb2aDDDT3ExEmnr0s4pDVzXPm
         TkscSgR4ocyXUlbptvSu0gUZYFNz1oyZ9f1afH8goT1nI4xKj3Y7gw2NKxuLVCyCtUWL
         463A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651902; x=1797256702;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJ7nz5Y2JUf+wRCh1PjOgvQKi3ui2IthPT7OJL5Ce5Y=;
        b=lEmPkwdqpWtWXlIJmiUaXnNZPiWP5e+pp8oxc4de+cX/gVZK5eNT1gxuIajz4/X7uk
         fhljUCo/TVFjz8giRpjwNwYyiLuVh+vm26M1qE6RBnv1TitawGZO7Q4IRbxrAsoTSaJh
         Y1Ak8xJAhCAhaeCzPFE3oekac5iZRW8+46RvqPO7c9OG5ACn/IxPFk6ayQzzoMDeggYp
         jnVVDiSZrtB5X6wogs8kAgYqk++GV4vEBA3RCKSuJJelQ78CEuB3LyqxUOAzc7JhhomY
         bJRAqBpBBNQ4SeHIfCyCXaRst3P21SEmhRuOypn9yLgzyYHx4V/EZfS5dRSKMnHQqBfX
         WHSg==
X-Forwarded-Encrypted: i=1; AL+hErE2jP7cGR/GaxUdxNUJGOfZjiyoqMAHrv4blmIBwOZ04rhaqO66n2to0+NlyM8/eozgAPstD2Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2l5z6U50Y4U8Uq0L7O6OlRwe3IkFlhVMUkmfSgbxI9e0bQ6We
	XVpFQz9sldaAKUMtRjvbiiu69uD7/tWoPSlitA6qZDdjocyWJ2uqY3pRRXv2fgK0Js4=
X-Gm-Gg: AZFdTZe+I8W3vig56ZshxOXoFPxOuOmw/Py+hDXGgnq7lB/tsRgVd3OAYwO4ucuDxOb
	nRyr2VU5O07Sxo8m2collAx5W1ER35hCyx2Dhekye3+QAR91ryD+4ljD+eo1YDEW8ZnlM43my/i
	hghmmAS5vh06Kgw1iV1WeUvJJYqOdA5hOSHcQTcADpaeYxPtrIFqwPgTEalIvOvh4xXzddNgaFa
	neP04URVHEY/VFm1iGHyaPs63N7NG50Wl33/y4OUW+/nDsiAJ/0Zk3BU7ViZSwcZj1/7Xz9QcBP
	CUbAX9nvph6im4KO6826nMAC//ucYlUtduKu5ZBVkqXwt+5ghjigQVuPlS6YgUW72p1LEuFdyj+
	4hZcSxxdDaYl9NuXgZLIxwHSl0Kgw7RT37utGoSXjquKvdX/fNtCfojZGZUErsfJaivRp/SlLI+
	AeRFp0CuVEdPRIreTuXxOsgvPJOjsd0uYck+3q5Jdq7nwCG45KHAopEcw5y9oqBwKCmG4NDwvMK
	TSq/QoYKuA+LgtrA5IPekJwd4yZWeRTffYGyPT4Z8ksTxjrQa8FDqiRQ48nrSI97BKqvtGSTjbx
	4nQhtJuDU0wKYWEsyx7P8xawm6hq9bjEJAgnWGNm2nX35wYk
X-Received: by 2002:a05:600d:8644:10b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bbeb8ac51emr172472035e9.11.1796651902553;
        Mon, 07 Dec 2026 05:58:22 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f9fesm289057235e9.10.2026.12.07.05.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:58:22 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 15:02:25 +0100
To: Lee Jones <lee@kernel.org>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 08/10] clk: rp1: Reference secondary PLL divider clk_hw
 in parent tables
Message-ID: <axa8cTcaluNVsdlH@apocalypse>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-9-lee@kernel.org>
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
In-Reply-To: <20261127192620.3443537-9-lee@kernel.org>

Hi Lee,

On 19:25 Fri 27 Nov     , Lee Jones wrote:
> rp1_register_pll_divider() registers &desc->div.hw rather than
> &desc->hw, leaving desc->hw.core NULL for the secondary PLL dividers
> pll_sys_sec_desc, pll_video_sec_desc, and pll_audio_sec_desc.  Fourteen
> clock parent table entries still reference &pll_*_sec_desc.hw instead of
> &pll_*_sec_desc.div.hw, causing parent resolution to fail for those
> clocks.
> 
> Point all fourteen parent entries at .div.hw, matching clk_eth_parents.
> 
> Fixes: a7713a7dd159 ("clk: rp1: Implement remaining clock tree")
> Closes: https://sashiko.dev/#/bug/linux-4497e5e9-4f3a-4398-8f6a-f2d72a2b61eb
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/clk/clk-rp1.c | 28 ++++++++++++++--------------
>  1 file changed, 14 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/clk/clk-rp1.c b/drivers/clk/clk-rp1.c
> index cfa7cbefad2e..d5d94d699829 100644
> --- a/drivers/clk/clk-rp1.c
> +++ b/drivers/clk/clk-rp1.c
> @@ -1419,7 +1419,7 @@ static struct rp1_clk_desc pll_video_sec_desc = REGISTER_PLL_DIV(
>  
>  static const struct clk_parent_data clk_eth_tsu_parents[] = {
>  	{ .index = 0 },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  	{ .index = -1 },
>  	{ .index = -1 },
>  	{ .index = -1 },
> @@ -1450,7 +1450,7 @@ static struct rp1_clk_desc clk_eth_tsu_desc = REGISTER_CLK(
>  static const struct clk_parent_data clk_eth_parents[] = {
>  	{ .hw = &pll_sys_sec_desc.div.hw },
>  	{ .hw = &pll_sys_desc.hw },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  };
>  
>  static struct rp1_clk_desc clk_eth_desc = REGISTER_CLK(
> @@ -1651,7 +1651,7 @@ static struct rp1_clk_desc clk_uart_desc = REGISTER_CLK(
>  
>  static const struct clk_parent_data clk_pwm0_parents[] = {
>  	{ .index = -1 },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  	{ .index = 0 },
>  };
>  
> @@ -1677,7 +1677,7 @@ static struct rp1_clk_desc clk_pwm0_desc = REGISTER_CLK(
>  
>  static const struct clk_parent_data clk_pwm1_parents[] = {
>  	{ .index = -1 },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  	{ .index = 0 },
>  };
>  
> @@ -1705,7 +1705,7 @@ static const struct clk_parent_data clk_audio_in_parents[] = {
>  	{ .index = -1 },
>  	{ .index = -1 },
>  	{ .index = -1 },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  	{ .index = 0 },
>  };
>  
> @@ -1731,7 +1731,7 @@ static struct rp1_clk_desc clk_audio_in_desc = REGISTER_CLK(
>  static const struct clk_parent_data clk_audio_out_parents[] = {
>  	{ .index = -1 },
>  	{ .index = -1 },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  	{ .index = 0 },
>  };
>  
> @@ -1757,7 +1757,7 @@ static struct rp1_clk_desc clk_audio_out_desc = REGISTER_CLK(
>  static const struct clk_parent_data clk_i2s_parents[] = {
>  	{ .index = 0 },
>  	{ .hw = &pll_audio_desc.hw },
> -	{ .hw = &pll_audio_sec_desc.hw },
> +	{ .hw = &pll_audio_sec_desc.div.hw },
>  };
>  
>  static struct rp1_clk_desc clk_i2s_desc = REGISTER_CLK(
> @@ -1879,7 +1879,7 @@ static struct rp1_clk_desc clk_sdio_alt_src_desc = REGISTER_CLK(
>  
>  static const struct clk_parent_data clk_dpi_parents[] = {
>  	{ .hw = &pll_sys_desc.hw },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  	{ .hw = &pll_video_desc.hw },
>  	{ .index = -1 },
>  	{ .index = -1 },
> @@ -2015,7 +2015,7 @@ static struct rp1_clk_desc clksrc_mipi1_dsi_byteclk_desc = REGISTER_CLK(
>  
>  static const struct clk_parent_data clk_mipi0_dpi_parents[] = {
>  	{ .hw = &pll_sys_desc.hw },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  	{ .hw = &pll_video_desc.hw },
>  	{ .hw = &clksrc_mipi0_dsi_byteclk_desc.hw },
>  	{ .index = -1 },
> @@ -2046,7 +2046,7 @@ static struct rp1_clk_desc clk_mipi0_dpi_desc = REGISTER_CLK(
>  
>  static const struct clk_parent_data clk_mipi1_dpi_parents[] = {
>  	{ .hw = &pll_sys_desc.hw },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  	{ .hw = &pll_video_desc.hw },
>  	{ .hw = &clksrc_mipi1_dsi_byteclk_desc.hw },
>  	{ .index = -1 },
> @@ -2082,7 +2082,7 @@ static const struct clk_parent_data clk_gp2_parents[] = {
>  	{ .index = -1 },
>  	{ .index = -1 },
>  	{ .index = -1 },
> -	{ .hw = &pll_sys_sec_desc.hw },
> +	{ .hw = &pll_sys_sec_desc.div.hw },
>  	{ .index = -1 },
>  	{ .hw = &pll_video_desc.hw },
>  	{ .hw = &clk_audio_in_desc.hw },
> @@ -2163,7 +2163,7 @@ static const struct clk_parent_data clk_gp4_parents[] = {
>  	{ .index = -1 },
>  	{ .index = -1 },
>  	{ .index = -1 },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  	{ .index = -1 },
>  	{ .index = -1 },
>  	{ .index = -1 },
> @@ -2197,7 +2197,7 @@ static struct rp1_clk_desc clk_gp4_desc = REGISTER_CLK(
>  
>  static const struct clk_parent_data clk_vec_parents[] = {
>  	{ .hw = &pll_sys_pri_ph_desc.hw },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  	{ .hw = &pll_video_desc.hw },
>  	{ .index = -1 },
>  	{ .index = -1 },
> @@ -2233,7 +2233,7 @@ static const struct clk_parent_data clk_gp5_parents[] = {
>  	{ .index = -1 },
>  	{ .index = -1 },
>  	{ .index = -1 },
> -	{ .hw = &pll_video_sec_desc.hw },
> +	{ .hw = &pll_video_sec_desc.div.hw },
>  	{ .hw = &clk_eth_tsu_desc.hw },
>  	{ .index = -1 },
>  	{ .hw = &clk_vec_desc.hw },

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Thanks!
Andrea

> -- 
> 2.56.1.839.g22a8290db9-goog
> 
