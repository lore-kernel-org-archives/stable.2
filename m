Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646205;
	b=OdeEq6dRpf+WoI5DgojX83/7VhsC2fPKzx2XhhSM+jIyA4oH2YFOgSK1uIy0v/rNCSuM
	 6ZE8WseCxPh29gtP92dYbaXSzoesM3V8bV4/dAcfd9ay54L1zb1fAg2yY1/uWa3r9C9//
	 g30pjyTw4DtPg1YIYyPf05Xa3qSp17dpOvmR9EZ4wCgQQHp0tqyMEKk+A+W2DYF+WvbS1
	 anR7zPeJuaOl2ek32e+6coqKijLUkS6fA/6/Qgizg+sAd/Pn6YRy3zhIEip9EIc+SgkXe
	 e+NEjCN1LFcmXGct7FRJz2luidVNypaR7SJkNRHiw7109MNgTsgSbbIkWrpckCW8+pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=b1DfDj4By8J4wVBcVPv2KEppk7F4ehv2RMeyNrET28w=;
	b=JX/S48TsoO1u/Cd9boxrSf3tSaTmT5x658cuELjLu6z4XirVTMK8GqiGXGw2lK4DqN6r
	 6VunO9eiesgkPS5aruCN9wX6Tvjw5+GzJUrFBSze+LJV/GCjarSsB2Pu7MeyR3Ef+I2oq
	 yt4UdvCWbIVtqBN+y22HIhZ1NsHAP3GQJTqbpvUq4xoHwD7O/ITtoFZvuPFBd/K0zGSE0
	 Wl7uK6ZfizH26cFaRn8QP1B3rTtJH1POnhovsPt8tLjObGoeUotLG08NF4f7TR3HHXmls
	 rE7nP8SD1iKgN6Rrt8MvDF+vzppq6r0ApmkI+B60dDo97avEi9lUmw6qOqA79cRsTxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=LVXUUOgR;
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89381606A31F;
	Mon,  7 Dec 2026 12:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89381606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=LVXUUOgR
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jjh7w0Lhxz6JKf;
	Mon,  7 Dec 2026 13:22:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796646172;
	bh=AUy5nohrUUYZ0HxLbGD6YC/baUDj7HxX+jkZ7j1rmcI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LVXUUOgRQvwRuJE0kRaEO+waERgROKBA2gf5HmJQintkHoBoQLus6tF5/NynJX9/L
	 w/uC468EJctDg3XIF6eAHDE5LPb/xo/EbZWSms9/aHqtQCAKWNNa4joslVQyayUYky
	 09CiyHvqDffDnAQ3Qskb6wqJaW+cPI/x4jwfnmC/liUJEhhNqjnYhKi3FTmRyJqr3i
	 kbTukMhcfEd+AnUm64xg4CbYmq4vA6Hrm+8P5Ifj/xhBfQvpnd1samBRmPAc78H5L8
	 QD3bDfwvJGLdv/3My22roIMleg6QXOEaNrjZfI+Xgnjjmxt+fFvT8MtgAPiwygNmdy
	 dlUwx6TncjbDQ==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jjh7v6Yy2z4ydb;
	Mon,  7 Dec 2026 13:22:51 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.898
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jjh7v1fbqz8tZM;
	Mon,  7 Dec 2026 13:22:51 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 6CB645FC45;
	Mon,  7 Dec 2026 13:22:25 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <ec10832f-c21d-4e57-a848-af2a625097ac@leemhuis.info>
Date: Mon, 7 Dec 2026 13:22:24 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: em28xx: fix list corruption on disconnect of
 dual-TS devices
To: Leontii Maksimov <leontii.maksimov@tuta.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, stable@vger.kernel.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
References: <20261207-em28xx-fix-v1-1-aa6c332ed31d@tuta.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261207-em28xx-fix-v1-1-aa6c332ed31d@tuta.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179664614577.1917997.7170254930684258761@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 6CB645FC45
X-NC-CID: ipGFc625h+zBoI3++Uwq7RGjOOSDdD1dbcXNKgA4GulQ3Ol5gGs=

On 12/7/26 03:21, Leontii Maksimov wrote:
> em28xx_close_extension() unconditionally removes dev->dev_next->devlist
> from em28xx_devlist, but the secondary device of a dual-TS board is not
> on that list. em28xx_init_extension() links only the primary device,
> and since commit 95f76f51937f ("media: em28xx: defer audio-only
> extension registration") no other path links the secondary either.

Isn't this fixing the same bug that b0bb9a4fe0d3fc ("media: em28xx: fix
NULL pointer dereference on disconnect of dual-TS devices")
[next-20261112] already fixed?

And BTW:

@Mauro: looks like it would be good to mainline b0bb9a4fe0d3fc rather
sooner than later, even is this fixing something else: there were quite
a few reports about the problem that commit fixed, so I assume it should
go into 7.4, unless Linus stance expressed here changed:
https://lore.kernel.org/all/CAHk-=wis_qQy4oDNynNKi5b7Qhosmxtoj1jxo5wmB6SRUwQUBQ@mail.gmail.com/

Ciao, Thorsten

> The secondary is created by em28xx_duplicate_dev() with kmemdup() of
> the primary, at a time when the primary is not linked yet, so its
> devlist node is all zeroes. Disconnecting any dual-TS device therefore
> calls list_del() on a node whose next and prev pointers are NULL.
> 
> With CONFIG_DEBUG_LIST=y this is caught and the kernel hits a BUG:
> 
>   em28xx 1-1:0.13: Identified as Hauppauge WinTV-dualHD DVB (card=99)
>   ...
>   em28xx 1-1:0.13: Disconnecting em28xx #1
>   em28xx 1-1:0.13: Disconnecting em28xx
>   list_del corruption, ff1100003fbf8250->next is NULL
>   kernel BUG at lib/list_debug.c:52!
>   RIP: 0010:__list_del_entry_valid_or_report+0xf2/0x200
>   Call Trace:
>    em28xx_close_extension+0x147/0x460
>    em28xx_usb_disconnect+0x1a0/0x5b0
> 
> Without CONFIG_DEBUG_LIST the same disconnect ends in a general
> protection fault in em28xx_close_extension().
> 
> Initialize the secondary's devlist node in em28xx_duplicate_dev(), so
> that it is a valid empty list entry instead of a copy of the primary's
> node. Removing it in em28xx_close_extension() is then harmless when the
> secondary was never linked, and still unlinks it in trees where the
> audio-only path links the secondary, which is the case the offending
> commit addressed.
> 
> Found with syzkaller USB fuzzing, using an AI-assisted loop to triage
> the fuzzer reports. The crash was then reproduced and analysed by hand.
> 
> Fixes: 826915b6b65e ("media: em28xx: fix use-after-free of dev_next->devlist on disconnect")
> Cc: stable@vger.kernel.org
> Signed-off-by: Leontii Maksimov <leontii.maksimov@tuta.com>
> ---
>  drivers/media/usb/em28xx/em28xx-cards.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/media/usb/em28xx/em28xx-cards.c b/drivers/media/usb/em28xx/em28xx-cards.c
> index 1d4f30cba8..c40cf3efe8 100644
> --- a/drivers/media/usb/em28xx/em28xx-cards.c
> +++ b/drivers/media/usb/em28xx/em28xx-cards.c
> @@ -4024,6 +4024,13 @@ static int em28xx_duplicate_dev(struct em28xx *dev)
>  	sec_dev->devno = nr;
>  	snprintf(sec_dev->name, 28, "em28xx #%d", nr);
>  	sec_dev->dev_next = NULL;
> +	/*
> +	 * kmemdup() copied the primary's list node, which is not linked yet.
> +	 * The secondary is reached through dev->dev_next and is not added to
> +	 * em28xx_devlist, so give it a valid empty node that
> +	 * em28xx_close_extension() can safely unlink.
> +	 */
> +	INIT_LIST_HEAD(&sec_dev->devlist);
>  	dev->dev_next = sec_dev;
>  	return 0;
>  }
> 
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261207-em28xx-fix-20a2b8c4b5dc
> 
> Best regards,
> --  
> Leontii Maksimov <leontii.maksimov@tuta.com>

