Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223530;
	b=LMNGm57T9K8yyPOy90oohn9QqEhE54HJdLAIMhrTHmih/Q/q95q80l9ncjdgmQBDKOkW
	 GQYeaCh321P4vTk0iVdkQ661oXISTL+U5TxoIyf81FxTRFxRvVtgxVwFqNlnj7NLgL4Pw
	 bxdkb5XR+gYb0nVQZYXCutoS9KfYAH4LpIIetQ/P8SfCmsJUYl+lBvrlsDNXRJDHAzhH9
	 wca1HADuD5dsPiEDtdI9m8kdOY50RoDUcLbjPBzWJEIVpm8sjXsT26CjkiKTtfdCDCM+F
	 BqrsGdz9QELm5X+6/Nw1UoP3xUnkpynYEH5208vNDWl1+cdFixQD9oueNEjD7PYgBeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223530;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fOzKb/UyIrLXSVpq7JS/52a/Jp0HaUHCQbM4Ud9VTDY=;
	b=WuEy4IhfdzNVUl0+hdhfhZiq/qaqDdi7vybSyXCL9Yulx50BNPVd0zjO8Ny3YcWIuCeV
	 RyY7NQAvxHi2x64QiUNlauRGZryeBPvB+jYqhz8wmSZOIW3/fiGIaQWCfhYOkugIXC2oZ
	 dLGI1ILag0zLxx2fB1cMNqHjqZnxdWqAHkd/7pvFvqcAEehT75CfZPhIU6S1/9hOuIQew
	 Jcg1mAxzg5BWXMRycMiZrnk6y1pKpjYVnZkQ8iHhq75udnfjo8wTTH7DGWXuUdm1b6y1x
	 5ffmyFxYL2iyfBLzKu/trO0FCUneNZjAk769P2mqBLMH0akIsw3Ejw61AxUihvYXsiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUrFbyp8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A32B606A31A;
	Wed,  2 Dec 2026 14:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUrFbyp8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E4C61F00893;
	Wed,  2 Dec 2026 14:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223529;
	bh=fOzKb/UyIrLXSVpq7JS/52a/Jp0HaUHCQbM4Ud9VTDY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iUrFbyp8L0NcChzPrHVEE/pWnTFsgetmbj3CuEZcrPT72CyNsNPCepfjdIQjmhG9I
	 55bdNtPLbDr6bQ2Eie8zGnUx7YlV++Xf9d/dokRZrCrq7q2ySI6sfINClXbvr6QNlT
	 lEyEZPD9nHOZZikPi5HtHzBYsk47d2It+jDF2uB3KHcl3389VUA+xnPYo02ZnkB/wQ
	 rwohyfXJurEuWaFf3V1z5ula47puVcZnmZJHctBGPXOr0JGkdDELQhXwSdkJt5XMCM
	 b2L3CBp9sqcz+38oCucjFiizFwaswn/vjN79ZZ4yoSxp7ixncfCt08R83giUGBHCMW
	 0XOjT21BlqUpA==
Date: Wed, 2 Dec 2026 14:58:46 +0000
From: Lee Jones <lee@kernel.org>
To: markus.haberlander@rosenberger.com
Cc: Thomas Richard <thomas.richard@bootlin.com>, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] mfd: cgbc-core: Add support for conga-PA7
Message-ID: <20261202145846.GD43081@kernel.org>
References: <20261124-cgbc-conga-pa7-v2-1-18a114b1801c@rosenberger.com>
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
In-Reply-To: <20261124-cgbc-conga-pa7-v2-1-18a114b1801c@rosenberger.com>

On Tue, 24 Nov 2026, Markus Haberlander via B4 Relay wrote:

> From: Markus Haberlander <markus.haberlander@rosenberger.com>
> 
> The conga-PA7 is a Pico-ITX board with an Intel Elkhart Lake SoC, like
> the conga-SA7 SMARC module. Its board controller is of the same
> generation and is accessed through the same I/O ports, so the existing
> driver works with it once the board is matched.
> 
> Match the board vendor and name.
> 
> Tested on a conga-PA7 (board revision A.2, BIOS PA70R026): the core
> driver loads through its DMI alias and adds its GPIO, I2C and hwmon
> cells.
> 
> The patch and this changelog were drafted with the help of Claude
> Opus 5.5 and reviewed and tested by me.

This does not belong in the commit message.

> Cc: stable@vger.kernel.org # 6.13.x

What?  Why are we specifying the version?

Also, this looks like enablement, rather than a fix?

/me is confused!

> Signed-off-by: Markus Haberlander <markus.haberlander@rosenberger.com>
> ---
> Changes in v2:
> - Drop the remark on the empty system vendor and product name from the
>   commit message (as requested by Thomas Richard)
> - Link to v1: https://patch.msgid.link/20261123-cgbc-conga-pa7-v1-1-f3d17fb02e43@rosenberger.com
> ---
>  drivers/mfd/cgbc-core.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/mfd/cgbc-core.c b/drivers/mfd/cgbc-core.c
> index 8a63923d1..cd68d396d 100644
> --- a/drivers/mfd/cgbc-core.c
> +++ b/drivers/mfd/cgbc-core.c
> @@ -379,6 +379,13 @@ static struct platform_driver cgbc_driver = {
>  };
>  
>  static const struct dmi_system_id cgbc_dmi_table[] __initconst = {
> +	{
> +		.ident = "PA7",
> +		.matches = {
> +			DMI_MATCH(DMI_BOARD_VENDOR, "congatec"),
> +			DMI_MATCH(DMI_BOARD_NAME, "conga-PA7"),
> +		},
> +	},
>  	{
>  		.ident = "SA7",
>  		.matches = {
> 
> ---
> base-commit: 1cb7268b6638c411fc32f373e965eb8ba9e9b2b4
> change-id: 20261123-cgbc-conga-pa7-dc67d3e2ed36
> 
> Best regards,
> --  
> Markus Haberlander <markus.haberlander@rosenberger.com>
> 
> 

-- 
Lee Jones
