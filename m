Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747439;
	b=GKyip26euoB/HNhgigwQyNPHeoBxL8thnYqhWv+eB5RpXQJjOpAxLryZtg67ZXf+s4WV
	 xtX3weFaJZMSqKzjPkdNSW3PFxF3l4OC5aLnKaHbI35SpWI/wwtDHOXDnwX9+j9jHRbDt
	 tJNcWckXXdozM16gTxrPKUv4QhUSc3sFsZbj83yCLDAxc4qzYRlfcrvN98Gi0z+GYIHwS
	 2cu1WOmIfzDUmz8tre+YSw2TubGyVnid8Fre28V07aBALEOR7CVbEZptgVXHsihPt+dbR
	 kWQlz/KD2DN1rO1SZB55850BckGAqYCE9drP3A52EY0sFx3YRSE+seqk8iTw0MgnRTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747439;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZIdVrm+bUvIr9r+kB+osRw7t/76s3wmSX3jLB9tdew4=;
	b=rBIqxHGspgjDVb2FGypPGDy5MFS6mv9hiRL34craFMI37JvSkClFVJVZKzoWvsVt81Y+
	 T5hNUEcwVTsAItGIsg7SUIRz8H2OHK71tuEFTi427PJPbnebBnKksVOC/6X9SHaJ41iiH
	 VoLHtVc3Dw4K1i9jeG0wmec+5HZ2cuL9mfeZUMtht/S8hP3N/yjKWfxQZm9hEmZ+t7q6y
	 g3cOF0LY3HVBjzfizCDxuUP6efKmi1wUXS4RV0i2iW1cwI7r77aaBazixVr1hjHm6Lj0o
	 JlnrgfTuMQlaACh5bxczAYUsTZ8apb5fLCMp1L7j92cGIH+dcqdBIaHqVgHWnVAPSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BRr45h/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA56606A31A;
	Sun, 20 Dec 2026 06:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRr45h/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1AEC1F000D9;
	Sun, 20 Dec 2026 06:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747438;
	bh=ZIdVrm+bUvIr9r+kB+osRw7t/76s3wmSX3jLB9tdew4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BRr45h/x7049BIuxeKf3C6P8ZNi5pochmBKYOhpZnKc/5u6f+O6bOPq0+epwlAwJx
	 Sif2DZhfN4raUx0qSrP2ZBrq3os0jTquOAeMB6hH1wmH0CeUhXAY7CXaUEkCibEIQw
	 nqvyPHoVrrG5pNJkR9n5oiHzD0zkbAITIahCp9I9Ppi3KnLgYxZ40zBorS/BuJ56ib
	 PZ59QqhVnD5IrIm2CLvFSot00f6Azfsy++ASlnlxZvNoseUBhhQstn148i2SYLrwGm
	 FFiKEj9ES+jI/EJ8fe7EtJOjF70ryWrLy8Rw3tmaraF6fTO2kgpbormqS40oBT1k+X
	 rz15ZQzE+VSWg==
Subject: Re: [PATCH net-next 5/8] can: isotp: convert to getsockopt_iter
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, 25031212351@stu.xidian.edu.cn, stable@vger.kernel.org,
 byu@xidian.edu.cn, wencheng@xidian.edu.cn
Date: Sun, 20 Dec 2026 06:17:17 +0000
Message-ID: <179774743753.3144.10212929456430284196@kernel.org>
In-Reply-To: <20261218111320.787409-6-mkl@pengutronix.de>
References: <20261218111320.787409-6-mkl@pengutronix.de>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In net/can/isotp.c, isotp_getsockopt() now calls
  `copy_to_iter(val, len, &opt->iter_out)`, but `val` is a local on-…

--

can: isotp: convert to getsockopt_iter

This commit converts the CAN ISO-TP getsockopt implementation to the new
getsockopt_iter callback, which takes a sockopt_t. It reads the buffer
length from opt->optlen, writes the returned size back to it, and copies
the option value with copy_to_iter() instead of put_user()/copy_to_user().

Link: https://patch.msgid.link/20261109-getsock_two_can-v2-2-763f87fb49b2@debian.org

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index 4032f83bf36ad..84c9f0963a3d8 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c

[ ... ]

> @@ -1988,9 +1987,8 @@ static int isotp_getsockopt(struct socket *sock, int level, int optname,
>  	if (err)
>  		return err;
>  
> -	if (put_user(len, optlen))
> -		return -EFAULT;
> -	if (copy_to_user(optval, &val, len))
> +	opt->optlen = len;
> +	if (copy_to_iter(val, len, &opt->iter_out) != len)

[Severity: Medium]
Will this build?  In isotp_getsockopt(), val is a local union on the
stack, not a pointer:

	union {
		struct can_isotp_options opt;
		struct can_isotp_fc_options rxfc;
		struct can_isotp_ll_options ll;
		u32 stmin;
	} val;

copy_to_iter() in include/linux/uio.h is an inline function, not a macro,
and its first parameter is a pointer:

size_t copy_to_iter(const void *addr, size_t bytes, struct iov_iter *i)

A union value is not converted to a pointer, so this looks like an
"incompatible type for argument 1" error. Any config with CONFIG_CAN_ISOTP
set to y or m would fail, including allmodconfig.

The removed code passed &val to copy_to_user(). The matching conversion in
raw_getsockopt() in net/can/raw.c also passes the address:

	if (copy_to_iter(&val, len, &opt->iter_out) != len)

This line may have been copied from the j1939 conversion, where val really
is a pointer. No later patch in the series fixes it; the call is still
copy_to_iter(val, ...) at the end of the series (1022a9f5d244).

Should this be copy_to_iter(&val, len, &opt->iter_out) instead?

>  		return -EFAULT;
>  	return 0;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218111320.787409-2-mkl%40pengutronix.de
