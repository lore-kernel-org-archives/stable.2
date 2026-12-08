Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743825;
	b=NHnfIAL3llH5sPkZmHv8Okteiy8/UxvfGB7qn0k5NYNDXLEGzoES6fjrPjxGQ3KbdKD7
	 s47LIgOPCD1jbbeQCtM4Yrzz913FYaZLTq+QE0EGiZCciSFY01DIAEkHyIeEwMuh5ACCR
	 C5GkwBSakj04TGUfiHvtgzlMza5PKNBT8/rWt2fe4eLkDYWxxm0CKLbvYBMEcvJcoVKU/
	 3ypuQNAefWjWtpezjYknSGcS2FZVqdXTMJlc10grVgiAN/2v/bV0PU8jONas9R9mcfC2B
	 1T6Y0BdjIlNllIuh+1RcBH5Hi34xBxHGw+78011917eh06WJRwSAhQBxyBiufKlkcPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743825;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=qY1sHEgVNlTSIcf1nd+5teszzyjMXlv7cZ7AtcxyaBE=;
	b=VuHeExkwB7rNlHs08qCZzj6oIY8bo9qMKmKJJE8BodvN8kqJeO9QQhEhVeH0bYgEur+1
	 aOrGIXLB3+Lw5vlC4MTvcLmIIIvMZGp6Kol8J13M+8Ukyu+KVSf6TC5qKmBK66kxNip5q
	 qp9nkP8tVZ1l1W+afvVGeBonIY0jSliakR4aJjuL+UZeWqh4KRaemqHTiGdCmYtHaKcGI
	 m/eC19deY1JGO2OBh1fpPHQT6WwIJQdLBkQBqMwfeM5tbgVKBmWnVKgyQlbN7sAQRGhQ4
	 Z8kJ67xLzBWqM3whavkkTyVlkegxxXWlX8nsVL+XJKqsml4tbXCnAOplqtij6S6phxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=XOgS4xoV;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED06F606A335
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED06F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=XOgS4xoV
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id ab1jxKH9OX1kwax96xpMl3; Tue, 08 Dec 2026 15:30:24 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ax94xuXE4qJ31ax95xyRfY; Tue, 08 Dec 2026 15:30:23 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b182290
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=601xgJYqw_oMrx_JFpIA:9 a=CjuIK1q_8ugA:10
 a=GvGzcOZaWPEFPQC_NcjD:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=qY1sHEgVNlTSIcf1nd+5teszzyjMXlv7cZ7AtcxyaBE=; b=XOgS4xoV2J9iRJxlNotu1S/VBh
	0I4+FIUYaEZqEvd2LK+pKKw0OmP98Xhn8Dkm5SBJhYgajpKNBBqzHH99lcLbAS1VXrqI+Tnyyi3Xr
	3hy0/A8pJEjNRGT9iQdZRdusvrQbib+iyqFiumXe2VFxUpp92apVw58YPOf+B+yvmhY+pMkeA6R9d
	q2M4Q1CF3w6O9VsCUqJ/B0xyKt8WAo4GXQHS+U1fz8KrTOI7q6ThHM23A+UNtVFo5zkrfjUNfq+l6
	ox9t3MiD3g/ezaVAV6T+tHeX+6IvFLAhSOaAdbhmkcOsN+mpWgVSnEHKeLgi6AH3HO9SqWidHEsal
	IFw8SaSA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:58400 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xax94-00000004Lbj-2g4n;
	Tue, 08 Dec 2026 21:00:22 +0530
Date: Tue, 8 Dec 2026 07:30:21 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Lee Jones <lee@kernel.org>
Cc: Support Opensource <support.opensource@diasemi.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Mariusz Wojtasik <mariusz.wojtasik@diasemi.com>,
	Adam Thomson <DLG-Adam.Thomson.Opensource@dm.renesas.com>,
	Primoz Fiser <primoz.fiser@norik.com>,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] watchdog: da9063: Stop ping worker on system
 suspend
Message-ID: <3121da61-ea52-491d-91c4-eb679042576e@roeck-us.net>
References: <20261208125014.4059679-1-lee@kernel.org>
 <20261208125014.4059679-2-lee@kernel.org>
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
In-Reply-To: <20261208125014.4059679-2-lee@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xax94-00000004Lbj-2g4n
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:58400
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 15
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJJccdFCLJNWpQgnPn2HQBJfxF/b1PTvtTnNZBA+G+edOiLyDLE0/yI4+GlyKN03knMlyqqo+h63FByS1SvFT/CokGeqiC5HwgQrrqbfJ+IaQuL/+Rv8
 q9YQG5u52VMLFaoJSmkxw52Ynvq6C0VuHQ6/HjTl3mJpuIR5DSJ3tWgRDkLPb8DVkjvkCvWc4dZyS70o3ha2imc0w0pKzWD7Xim4xESZO7ksjpOa6RXD4/Pi

On Tue, Dec 08, 2026 at 12:49:55PM +0000, Lee Jones wrote:
> da9063_wdt_probe() sets min_hw_heartbeat_ms and may set WDOG_HW_RUNNING,
> and da9063_wdt_suspend() stops the watchdog when dlg,use-sw-pm is set,
> but watchdog_stop_ping_on_suspend() is never called.  Because
> system_state only switches to SYSTEM_SUSPEND after dpm_suspend() has
> already suspended the I2C bus and returns to SYSTEM_RUNNING before
> dpm_resume() restores it, the non-freezable watchdog kworker can issue
> I2C transfers over a suspended bus.
> 
> Call watchdog_stop_ping_on_suspend() in da9063_wdt_probe() before
> registering the watchdog device, and record the restart timestamp via
> watchdog_set_last_hw_keepalive(wdd, 0) after da9063_wdt_start() in
> da9063_wdt_resume() so watchdog_dev_resume() respects the 256 ms
> reset-protection window on resume.
> 
> Fixes: a7ceca4398bc ("watchdog: da9063: optionally disable watchdog during suspend")
> Closes: https://sashiko.dev/#/bug/linux-896288e5-bcfa-4a54-b0d6-ddb5d024eff1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied.

Thanks,
Guenter
