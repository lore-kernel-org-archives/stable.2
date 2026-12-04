Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412589;
	b=mE8FLOnY0TZOrvegB+y2IH4Dyy7BsQPghpt6UjZusRLuVOGrwtuazAzKVXMCAhmZjFdV
	 nUp3HujhwOMaIv4PMX2YjPnODlePeMfXYyJuSAMqagiLWVktP/UxlOz74Ia+jsDJBI7CR
	 mbhtnLXN2MgMMFDzLEn+2VedAJ2m0WDg1oSmrrNOBqmKDiZ40hlsCCNvJZ5OfQHU+D1ML
	 ryHn5RrTSleEopbBIks0G9zJVvbaYj40Y61RKK2MKib53f9L37p42Cl5CFZFS+XbcMZux
	 xqiBi2ufg4F9keIE+E5Egroa1gJfagzwhXyC/zka+wQTQKtUkfVCYtnVVF0uzz7AWhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=M8REf+L1LmtLVoGbDnRKWfw/LSiyhCp271Nqb5eTRuo=;
	b=Z0GF0Or8ILkTHRwKGpNzSXbRWsclU37isoAUye8rvxoYt41qrUEYQR3QvqAxpAU9rXZ9
	 5QI5V5lrc2dc6x885bEhjmEumzG182Xb1PFu0O3m6Uv72xr++VvkqNwbqOYxNhlgkQO7U
	 60tsz+r65/fLSQKyMLUL/x+pxrupU+hk33t2iTKEMbLtT71+UW+5VSiumgXciwH60FHUf
	 53798Wj018774J2wEkFNINsw/ZeMemELIFcQnkNaOXJ/sF2XUgxSQzTL+fDOegIHoyUZj
	 BcoJeOl401nJWgXAeySfqcelRLpVI8kKZngKgLQrY5gDQU+bIrwUS9IfjxdjucUcjeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VbHVEuNz;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C96E606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C96E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VbHVEuNz
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4a41f46d629so1762836b6e.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 11:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412588; x=1797017388; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M8REf+L1LmtLVoGbDnRKWfw/LSiyhCp271Nqb5eTRuo=;
        b=VbHVEuNzJ6hAcpYvcCFNw4KpkPaw+FntiqVVW5SbXorUkNj2NN9qT9ekYZB0rqTJEo
         N6ccQwqVH5qZvLqyTpg4ZrwK0nSe6OHGmpcBk3j0z44r5VvxJcXYQxTIpvgnQvF3LxK6
         7sAytlFD8CEp+lzXb/m4ZUhg7fHoxaa6NbRwsTKQK2a63+x7DZUe0sOELIlXji/blzbQ
         /fvxT7WvDcUtcyO4jHV+EeD2gdCsvsjAOiwNYnwmJPxFU5vP8M/db9XHjBbXX2Gm2NGV
         Xz9cIV1jchbSsrDL/rwXDZcb8GsFCQ8voGeWvuZnqPGKopqc7txUINWdskxZjo9DMrxb
         ppPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412588; x=1797017388;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M8REf+L1LmtLVoGbDnRKWfw/LSiyhCp271Nqb5eTRuo=;
        b=E3rtRL3HigARUWbaG6MBbKNUnd19JnGt3xQK13wOfe/Le1pFCEj4JmSPzwNMqPCwI/
         DRpem99RkvlqKLljzpQozfihHAeLdoSbteoyaiFy1ntUBYGr8oDeICkx4XtQl/f9fE4h
         T2Vm4jCdNSGo7DWNR4hW8+vHByZRNKUea8oRhPaLITMNitsJYCRsJWvXnHsvlgvmh5nE
         qr6tLRjVtKYud4Iei+AZOvCqcyjs2VXpKsGm2VtpzE5If1IHfhJtjeYLWPqHj9S5CSUX
         jFTWqANlFtW7rUclX7D+aZKcVZdfG2fqOW7tqk1mBNNQRLokVCs49BsGB254BmPfshpA
         vrKw==
X-Forwarded-Encrypted: i=1; AL+hErEISf8DGoBCDhU4YHwK5gjKil9TQr4MAM2gptCiTF/u7DwVwTqG9N72SacM7c53rjbXzi/UuD0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Xs/EApUwKbkynthtcLWZqdqwacqdWVMQfOcsGvzCLao53sRa2
	jwsFSdQ7ii4ylM3YDSyA59o+52F4jZC37fi5TU4wNWh0vCN+KU0ihYIeOFroHFCWndZhstwwaGb
	CtODWiYJw3ipEDzpQ9aYfJ3etaw==
X-Received: from oatk25-n1.prod.google.com ([2002:a05:687c:4399:10b0:4ad:6687:8fcc])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14c6:b0:4d6:9153:2965 with SMTP id 5614622812f47-57f208b1526mr3399730b6e.54.1796412587956;
 Fri, 04 Dec 2026 11:29:47 -0800 (PST)
Date: Fri, 4 Dec 2026 11:29:47 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-6-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-6-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMUomiW0otC7uga@google.com>
Subject: Re: [PATCH 06/11] clk: clocking-wizard: Assign .num before accessing .hws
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

On Thu, Dec 03, 2026 at 04:15:44PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but
> clk_wzrd_register_output_clocks() fills it before clk_wzrd_probe() sets
> num. The count is still zero with Clang 20 and 21, where
> devm_kzalloc_flex() does not set it, and on v6.13 to v7.3, which use
> devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
> the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
> probe. Nodes with xlnx,static-config do not reach this code.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: bb487924b161 ("clk: clocking-wizard: use newer clk_hw API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/xilinx/clk-xlnx-clock-wizard.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
> index 9f8830b40122a..d1e9b11da2011 100644
> --- a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
> +++ b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
> @@ -1302,6 +1302,7 @@ static int clk_wzrd_probe(struct platform_device *pdev)
>  				     nr_outputs);
>  	if (!clk_wzrd)
>  		return -ENOMEM;
> +	clk_wzrd->clk_data.num = nr_outputs;
>  	platform_set_drvdata(pdev, clk_wzrd);
>  
>  	clk_wzrd->base = devm_platform_ioremap_resource(pdev, 0);
> @@ -1337,7 +1338,6 @@ static int clk_wzrd_probe(struct platform_device *pdev)
>  		if (ret)
>  			return ret;
>  
> -		clk_wzrd->clk_data.num = nr_outputs;
>  		ret = devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_onecell_get,
>  						  &clk_wzrd->clk_data);
>  		if (ret) {
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
