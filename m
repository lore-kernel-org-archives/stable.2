Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797792702;
	b=zs/+9kpG/wPINsGFhEey6UmadvOxYtN83VhDHWdYZdbeDrGtW//F2wOfV1igxAcm9FIn
	 hR6aAjWGSFWLQlcksygxkJ+G01ZnMfK9UT5jMVjmx29FwpJkMZEOrnrtQuZb7CxnL/FPj
	 xIzCt8n7MvClyKOPz2r1lVqevCisoPosS7p8OfUYeho5WMRgr7IPZXEwNMTtgBqsbipmO
	 Uj9L4LVnX42EwfG4aQFPIJIeCFvpcx3v6U5YkuhpHe1/nSnzwYIr23yCQ8eEuzIzlvFYB
	 C+dfp2pzcuVM5zbVFYbwvXdBOslL/h9+YK81s4qNrqoI0ggOFAXlCNPrY09+49LaPLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792702;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=efrSZjg5bTQPTkfGeFuaH7yhwGG5OxQgj8R5jhjPwz0=;
	b=vqLD/8r4wDP6QAeZFsSBMXlIcrrl6Yk1QxlNj/QGUir9B5U2hi57H4+HpbDhJRJSgXKd
	 FYcLAM5l4Ck0+S6qj0Tb7cspKps8P7RF1weIryY5gxfVgep+kxMhOntQ4mkVlUlvyIsEt
	 8dKiGpPLveCWUWbQsfRbMtcxWzqLoIAhktWoKhHTeplbDuB9d9cKmXrrhGVECKxEXd5D5
	 wAUpXSbDuWQRit2BJy9zvb9kEO7lLOg7cDhGkK7/wtrnFkzzKILO7KHRpHXxXwWmPCiAH
	 DtJozG7/nPyNazQK6WgTb0+71ZhT08H8QLVp5oTQTNgC2Xunic+79ZClK9yj6l6Yxzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="Gap5O/Pr";
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="q/LN2yiU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28510606A31A;
	Sun, 20 Dec 2026 18:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28510606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Gap5O/Pr;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=q/LN2yiU
ARC-Seal: i=1; a=rsa-sha256; t=1797792677; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=tqA+NGuKxdhCXotrCHqXXoh35rr3yd4bJZP/sqAAUrKrTYyMvgTiuDS8pkDlNO14kC
    pxthQZ6qE6OWkVjU4fgf6uhQdPoOGIPBTuZFFZGDwygphu/5XS4u9xTsQwAdT/F78LiW
    dK174J8dDqwUyV44ujXUnvtOU7suIp/iSnBnT20p1/PH94993wJt0ryX0Zu/OQ0sg3/7
    uq8D95Oq/VzHJMwnDuWs0wapna5D2U2Xo5ZlS48bxvExYXhmI0334Adx6kVbrZHBsfCU
    Z9ZLttNSn6ZQYKfMHjOZX44tEN7IOe+5+slAW/obn7RLDyoELXPaxgJjlUrQMFXWcjQ1
    dfyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797792677;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=efrSZjg5bTQPTkfGeFuaH7yhwGG5OxQgj8R5jhjPwz0=;
    b=HtOf7IKsXxmJlPx8XMIJ52sMohJ2g/2f3KGlv3CCDk583J7M6jVgFtoBfZjVQg2Tos
    WboNSo4Kbd30XBLtEm71q9xLHmAdbR/UdquALYk1Mssak/j5PoTH6qyLcsOTkTNPrC4w
    7tVqs9jwqrwVanvgc/E1ocY6TrHAj2Ou+zGMtt+0aPhpZJDXxzkASCPoBmcgI9drqstZ
    m6ag8PtBy6RUjWm4hoWFOOWm18EPArVpvhY/dwZ456Y4Cg57cSnGikkEPevCIziSfVAy
    196hPcv9K7G422mKhLiZ4t5I202mrnU25rD2V/tnpyra/kEclHYMz6TEsiIhFsP1lB+u
    qsDQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797792677;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=efrSZjg5bTQPTkfGeFuaH7yhwGG5OxQgj8R5jhjPwz0=;
    b=Gap5O/PrebN2KoGMRJ3aC53Qqd4RqLG09lbbu4HDEkpMZ2aWyfUV1J8ysc/eDqilHf
    FvsiidRKUhIw4CuG/Fgjnz1xKdIa/ZFPXfqzSD7lIJmzBhBZmeksGtrZrmGazrvoDtbU
    LFL+Lg6wdzCQr2cqEemgHl1qPbUoMOXTRmWS6AUE79Ms1a2oMEzlXg3CmpOiZzBA4gNG
    7lN+RGEW3dD2vQK4q7deI5UiSPLpQsqEAz+qc2Jhtr6c5cNr9Nod9Tpfb8zrtze8kyNs
    GBK09BDlY9Bu8DZzyZeIornxe3gAKSCElySa401KmIRTNlSuZzkDQ8HZZg9wxalXpLHN
    n7zA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797792677;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=efrSZjg5bTQPTkfGeFuaH7yhwGG5OxQgj8R5jhjPwz0=;
    b=q/LN2yiUkoCc1slP1cSN4LICgSYXeoBYIV9Cr8u/mtgoijt2dZao1zFIeDGuZtQkVZ
    4WWGDURhH0Np9Ttz/QCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2BKIpG16E
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sun, 20 Dec 2026 19:51:16 +0100 (CET)
Message-ID: <efe609d2-aab6-41d2-9eea-b2ad12230d0f@hartkopp.net>
Date: Sun, 20 Dec 2026 19:51:11 +0100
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
Subject: Re: [PATCH net-next 5/8] can: isotp: convert to getsockopt_iter
To: Marc Kleine-Budde <mkl@pengutronix.de>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, kernel@pengutronix.de,
 25031212351@stu.xidian.edu.cn, stable@vger.kernel.org, byu@xidian.edu.cn,
 wencheng@xidian.edu.cn
References: <20261218111320.787409-6-mkl@pengutronix.de>
 <179774743753.3144.10212929456430284196@kernel.org>
 <20261220-evasive-objective-quokka-5b8ad8-mkl@pengutronix.de>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261220-evasive-objective-quokka-5b8ad8-mkl@pengutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 20.12.26 19:18, Marc Kleine-Budde wrote:
> On 20.12.2026 06:17:17, netdev-bot+sashiko@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 0 · Medium: 1 · Low: 0
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your reply
>> (one such reply per series is enough).
>>
>> - [Medium] In net/can/isotp.c, isotp_getsockopt() now calls
>>    `copy_to_iter(val, len, &opt->iter_out)`, but `val` is a local on-…
> 
> Correct finding. Already fixed in follow up PR.

Yes, the fix inside your linux-can-next-for-7.5-20261218-2 PR already 
made it into net-next yesterday:

https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git/commit/?h=main&id=d7e8b63394a7c15bc46f2e6c5c0d3206dd5945a9

\o/

Best regards,
Oliver



> 
> pw-bot: cr
> 
> Marc
> 

