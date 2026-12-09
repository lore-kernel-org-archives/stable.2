Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803133;
	b=35elsFT03yUe0GRWORdi5XFyPa82c+1LgRX+qBBvd/DYdc9ruMPCn8bT77KON0xM/XVc
	 az2JSmElCd230P6NkQoyC6b2pjVlrBqi9mfz7v5GJ3i7UBSLLCpNAmlBMzTubL2FC2tQ5
	 aygFHz0Ggd8LQQOK7/PbM/4qG/FJUjcylA5aQEjTZny2CZrouR5025FBgJkt2wZktFdOq
	 wEOPc1/MMrVjdXocFkILnC95dq/XznPaLnkxFJs5Xc/KZWVc20DoftqpW4Q9HahVFc5Et
	 19uaB7rSDtRR0Zn1R7+3pIGjZGHzHTXILSeSPGCuMiqJKGtZYACijPPtDWXsvLWaiQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803133;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=AakPu4gW9NI5e9lbtmUrg7pQrJ0hcloLNDQfrSza3AM=;
	b=dQV/8qfxDAjybWUUVvLPaS0eGLrQnq/1Z0+bV+ByCQ/1cUJnqqrJ7/o+3dS9XTLNY7qZ
	 tgQ1e8nyMIkSQMfVIE3V9Wt8ytmcIvPl3+SpNPUkZAmE624fk1e34sXFapsU2PxakTq30
	 SdSFFzEIgncvdDTXwAkESFtxB2QZdTKjTHz7NxNjaS6UddYRJIHSf2eJEoe2irc7d/UN6
	 lxCxn5cb/SWNZ2/Kgzke2yhjLaHYiQnpCADpczVKrtUKr0lBzKL3XpxtT2lMkQAN2saOl
	 wsPfNmtaVyOQXTMpCNJ4fNngzSHLCHQeDntcBOmK5HevMsVyvbqDyUxqAEgI7oMUkbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJpgqnAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D039F606A31D;
	Wed,  9 Dec 2026 07:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJpgqnAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A561F0092B;
	Wed,  9 Dec 2026 07:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803133;
	bh=AakPu4gW9NI5e9lbtmUrg7pQrJ0hcloLNDQfrSza3AM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=FJpgqnAUOtxupEXfw8JGfJT8KT63Sdyebh7qt2Qv7Vwxu1rNOdRytG3JyB4DO4sK2
	 3etVBVgwu/ly2OLVLLDM28XnJr426Vit0IGwVm7ji8Tc9UODFhZKZFG6uOIj4f4xiv
	 XshcdXaOsl0/GRuAEwUhHa2UdxvYKnSraHvaysd2OdQJDQHD2oP4SbukzGrbj9Bvpf
	 RwtyWFmO/JXr5zES4FOFXIoKKAagNee9OTSNzMh/d261IGxxN+GJoOdepdcbA0ZjBC
	 wV2cFIs+rnX1w8ffLZcY5g3S+HjwsdWmZzeWjHGflSja0zyfW/BFUJV6l49JhSWlnt
	 d6K7DBnxL3bkA==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] w1: therm: restore kstrtoint() parsing in alarms_store
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Andrey Misiurov <amisiurov@cloudlinux.com>
Cc: krzk@kernel.org, thorsten.blum@linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261208034905.894692-1-andrey.misyrov@gmail.com>
References: <20261208034905.894692-1-andrey.misyrov@gmail.com>
Date: Wed, 09 Dec 2026 08:58:47 +0100
Message-Id: <179680312794.44902.17804080284175643619.b4-review@b4>
X-Mailer: b4 0.17-dev

> Commit 761fcf46a1bd ("w1: therm: Fix off-by-one buffer overflow in
> alarms_store") fixed the overflow by dropping the strcpy() copy, but
> it also replaced kstrtoint() with simple_strtoll() on the sysfs
> buffer. That changed which input is accepted:
> 
> - a leading '+' is rejected: "+25 30" and "25 +30" no longer work;
> - a bare '-' is taken as 0: "25 -" sets the alarms to "0 25";
> - junk after the second value is ignored: "25 30abc" sets "25 30";
> - a huge value wraps: "18446744073709551615 30" sets "-1 30".
> 
> alarms_store() returns the full count on a parse error, so the write
> reports success and only the kernel log shows that nothing changed:
> 
>   # cd /sys/bus/w1/devices/28-665544332211
>   # echo "10 20" > alarms
>   # echo "+25 30" > alarms
>   # cat alarms
>   10 20
>   w1_slave_driver 28-665544332211: alarms_store: error parsing args -22
> 
> Copy the buffer with kmemdup_nul(), which leaves room for the NUL
> terminator, and parse it with strsep() and kstrtoint() as before.
> 
> Fixes: 761fcf46a1bd ("w1: therm: Fix off-by-one buffer overflow in alarms_store")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
> ---
> Found while reviewing a backport of 761fcf46a1bd.
> 
> Tested on 6.12 with a small 1-Wire bus master module that emulates
> a DS18B20. Before the patch "+25 30" fails with -EINVAL and
> "25 30abc" is accepted as "25 30". After it "+25 30" sets "25 30",
> "25 30abc" fails with -EINVAL, and "25 30" and "-55 125" work as
> before.
> 
>  drivers/w1/slaves/w1_therm.c | 25 +++++++++----------------
>  1 file changed, 9 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/w1/slaves/w1_therm.c b/drivers/w1/slaves/w1_therm.c
> index 02acf84ffec5..75a02c138603 100644
> --- a/drivers/w1/slaves/w1_therm.c
> +++ b/drivers/w1/slaves/w1_therm.c
> @@ -1835,17 +1835,15 @@ static ssize_t alarms_store(struct device *device,
>  	struct w1_slave *sl = dev_to_w1_slave(device);
>  	struct therm_info info;
>  	u8 new_config_register[3];	/* array of data to be written */
> -	long long temp;
> -	int ret = 0;
> +	int temp, ret;
>  	s8 tl, th;	/* 1 byte per value + temp ring order */
> -	const char *p = buf;
> -	char *endp;
> +	char *args __free(kfree) = kmemdup_nul(buf, size, GFP_KERNEL);
> +	char *p = args;

Don't store cleanup memory under other variables. This does not make
code easier to read.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
