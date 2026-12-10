Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895652;
	b=Y0F2eISNRCBAjFo0rcp2j0ZP2dgkwrd75a6D6ci/W9AsbjtaGdouPA+A4vvKlMyHP6pT
	 NLyPWIAhEWy2+fcG8QYlF6KqX6ChSGmDXCdFoYOy+DIVVOQ5fw6Av/Kk81XZqZk/P9xee
	 nsVPuyo7XdcgcDm2kcW1L278NnEgW7GKkm0ipQi7BlxtuEzn1jQZRApjReXhLzN8l0ULk
	 w6U81d2CS53U4gOq/0Y6Dc6e4e5WnM5FrG1zy/TZUYm36+JuDz1XdcIIOpClwFCEgAZXX
	 6s0iEvrG2YG1ROMBE50WoNB5a7Ic/TrCo4h0w13FmfI15KSPNO/+b8Z+EwOF2J7sNyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895652;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S/0G69RA9Xr3s+FlA63r1B1xj6bqSjE2LzNeT/M7K7A=;
	b=bCYTHb2MloC+rJBu6sYY1XhozdwqHz6Tz61D/vLoizcZnY7jvKJ18Jc08aEBsDf5yMIP
	 w/uranFYhNniHTfiJa9nfixW8eFl55rJ02Frg2eTJUnKx9vjelusJ9Re/1Ew0IyDx/lcn
	 z38mwg+/HeaUkNc4NoeJPn5FGCSoEX0G1lsUCj5yn5MBGy2Fb4z1klMUS8UkYr207RCGG
	 mpxJ8ZyTNkVeTwYV27v+o6HRrtqkHLDYe/nRHjsFvr5V+GmHvfpfEZE0EdkkpZWLFQfT2
	 RwnXCDrqQRbmutBATIwxiKUfVfbOI1ngxW69h2MTWU9KDne8c4Jo3Gkj6kaGcGpSigQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzuS6bxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E7825606A31A;
	Thu, 10 Dec 2026 09:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzuS6bxc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8E4201F0092B;
	Thu, 10 Dec 2026 09:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895651;
	bh=S/0G69RA9Xr3s+FlA63r1B1xj6bqSjE2LzNeT/M7K7A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XzuS6bxcXitnwe7Ch/gIoZUCJLxoR6yMY7YwyRr4vhCStnHGyv9fMnsZb4QI0AVhr
	 /fOU+SBsAqTVIRmuA0ND2KaLh3HdxfMFd5eIHg5TP8stcnO2eGrz7eaMTNLfjo0iFU
	 4uQBhG74TzVmQAWNd1Mh8xpp/9dySq/LluLOKLeGHKcS2Ci7VvgxWZZY8AeKAF8Z2b
	 DbGbLsUJF9ziEPtFY1cQ9j+Z4doOGq381IEY3uxtZNARgfgpF2NjLEwXFUgn6ct0To
	 kZ6cNemBceRfHDClShlNA/TygF3ggn3cwnoC6GOb5smUXt0XD3dSItOkNRWParl4XE
	 eIr36xppiFTTg==
Date: Thu, 10 Dec 2026 10:40:47 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>, 
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH] gpio: viperboard: implement .get_direction()
Message-ID: <vh3pxpunsafa5ohn5ehfxcroh7pkykonpca5kwqaluumyz76j3@o5t6luplzgsc>
References: <20261205165253.4264-1-25031212351@stu.xidian.edu.cn>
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
In-Reply-To: <20261205165253.4264-1-25031212351@stu.xidian.edu.cn>

On Sun, Dec 06, 2026 at 12:52:53AM +0800, YuanZhe Liu wrote:
> The GPIO core warns in gpiochip_get_direction() when a user reads the
> direction of an exported line and the chip does not provide the
> .get_direction() callback:
> 
>   WARNING: CPU: 0 PID: 3996 at drivers/gpio/gpiolib.c:431
>   gpiochip_get_direction
>   gpiod_get_direction
>   direction_show
>   dev_attr_show
>   sysfs_kf_seq_show
> 
> Reading the direction of an exported line is a normal operation, so it
> must not emit a warning.
> 
> The viperboard driver already tracks the direction of every line in the
> gpioa_out and gpiob_out bitmaps and its get() callbacks use them to tell
> input from output lines. Report the tracked direction through
> .get_direction() for both chips.
> 

Please see https://lore.kernel.org/all/20261210-gpio-get-dir-no-warn-v1-1-82d74988ee1f@oss.qualcomm.com/

I think we should revert the offending commit instead after all.

Bart
