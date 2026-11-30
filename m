Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044554;
	b=fnc6zv9/KyHyFuxauuCEHOXBmS+dezMuW86MizZyDJauD+Dryy47+GPtzrxdvfB0O8Hm
	 pdm02uwTMpyfAEi8DTu43khTHVGzJsFI3dl8Usg6AfyGNUPBfa8Ir1ZwG+101mGgBOh8f
	 WMu7lULuz1FAave6DvB80SP4nvbOZ2NcYpauzAdKUwL1Agpee+L0Zm1zE2pxQIR0Q96O4
	 oDXk13gY+bF14IUDqFEnfdxpgf1u83swp2QBB8JpwsT0FOLlZKf+wAQRaZwHo7BD2r8k6
	 OmhoSxLZ0Ji+LqGadB7VJBaqtL6cNTt/zFWlq6VUXG66pdTF6LiRySz8UTnWZYElOUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044554;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:In-Reply-To:References:Message-ID:X-Sender:
	 User-Agent:X-Spam-Status:X-Spam-Checker-Version:X-purgate:
	 X-purgate-ID:X-purgate-type;
	bh=NTa0sm/pZnr6f7oENFThuR1y4JLWu8Y3taVxE70Bdgc=;
	b=Zzu7gxTDaimacx0uk9m/gk42+m1Jt5og64AWma/1bn1wet1xBhfAVrjcEu20hpT77S1V
	 htqQaLR+XSE54q1pemM1dT8aGozzDNW9BUwyCCKmbdV+OPEnPNn2U0iJ7FM8IGMdMzgSJ
	 jpNGHUdtmdHwWXnPbkp3chtL9X+ZWd+0JPPwGRuO3EhSlynfX3jtqh3r7i8sIyhnGJE4C
	 5tuPG8fgkqhIvh0on6MYup6tEwmYaMUqYvCH5lvoXBRbjwHzG4+QfO7qDvtM3LY2f7O0+
	 eEVcor2LYsWCX4pgofX5YbCEG1rVRPmZM/XKiZEh9llsp6bzztOv7KsqF1R8vgarSJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=GGvBceVM;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEB8606A31C;
	Mon, 30 Nov 2026 13:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FEB8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=GGvBceVM
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6808fbbbb6=fe@dev.tdt.de>)
	id 1xY1ER-00AhN2-8k; Mon, 30 Nov 2026 14:15:47 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <fe@dev.tdt.de>)
	id 1xY1EP-00FfQF-5B; Mon, 30 Nov 2026 14:15:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796044544;
	bh=NTa0sm/pZnr6f7oENFThuR1y4JLWu8Y3taVxE70Bdgc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=GGvBceVMyMjn7PKGDLwqzN7GxdagoFqgr9+YStmFbX0Yq/fnbImhq4WXxR1lKiaXz
	 sk3IYhs/5EswMR+dtEHsMXSy+O9YhyJR5WeloG1BwbNfFj1tIabkeT61sPi8ODoK27
	 NDM57EowM7+KoGHMOcmaIW7q9B9pPYL+SBBIFlOfeQml5LD44+I2FR2d8uTOxWkiCk
	 pG66wBHk/pljnRo0T2QaC+H3ZVyEBn7DxE8XpWNmgjZxV4KnjjIyJonKfeUHDiWSmK
	 aG9uqbowZQ4nQsRlI88uRgMka2Q5KjA2iYsozwdIRB0dbJuIw040irHKF7t/KmIVtx
	 1vrVhn16wkqfg==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 7969C240040;
	Mon, 30 Nov 2026 14:15:44 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 68BA5240036;
	Mon, 30 Nov 2026 14:15:44 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id 180342A88C;
	Mon, 30 Nov 2026 14:15:44 +0100 (CET)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Date: Mon, 30 Nov 2026 14:15:44 +0100 (CET)
From: Florian Eckert <fe@dev.tdt.de>
To: Priyanka Mani <priyankamani2100@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] leds: ledtrig-tty: Fix memory leak in ttyname_store()
 on timeout
In-Reply-To: <ee85f4614c5e030d7636ad60502249478d3c6469.1796024108.git.priyankamani2100@gmail.com>
References: <ee85f4614c5e030d7636ad60502249478d3c6469.1796024108.git.priyankamani2100@gmail.com>
Message-ID: <e211ea988a757788ba073f88c7999464@dev.tdt.de>
X-Sender: fe@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-purgate: clean
X-purgate-ID: 151534::1796044545-534B212C-87C0633B/0/0
X-purgate-type: clean



On 2026-11-30 08:59, Priyanka Mani wrote:
> ttyname_store() duplicates the user supplied name with kmemdup_nul()
> before waiting for the trigger work to complete. If the wait times out,
> the function returns -ETIMEDOUT without freeing the duplicated name, so
> every timed out write to the ttyname attribute leaks that buffer.
> 
> Free the buffer before returning on the error path.
> 
> Fixes: 76675f69bed5 ("leds: ledtrig-tty: Replace mutex with completion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>

Reviewed-by: Florian Eckert <fe@dev.tdt.de>

> ---
>  drivers/leds/trigger/ledtrig-tty.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/leds/trigger/ledtrig-tty.c b/drivers/leds/trigger/ledtrig-tty.c
> index 3725571144d9..dde0d4172301 100644
> --- a/drivers/leds/trigger/ledtrig-tty.c
> +++ b/drivers/leds/trigger/ledtrig-tty.c
> @@ -94,8 +94,10 @@ static ssize_t ttyname_store(struct device *dev,
>  
>  	reinit_completion(&trigger_data->sysfs);
>  	completion = ledtrig_tty_wait_for_completion(dev);
> -	if (completion < 0)
> +	if (completion < 0) {
> +		kfree(ttyname);
>  		return completion;
> +	}
>  
>  	kfree(trigger_data->ttyname);
>  	tty_kref_put(trigger_data->tty);
