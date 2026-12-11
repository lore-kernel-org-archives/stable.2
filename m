Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025748;
	b=a7ZLQMUYpz9HHyj6K970/gTPqknVJCdv950+GSnW1s7SifB6xzYUeLDnbmukS2Os0qmQ
	 77t+Kn+DHjcXGKPZJWwhU5uKllXdz1ITthUfXDY9OG9stcIqAk5vCLmcXOr1uenjlLQwC
	 Mgqce4UigqfzELsyxpovQax2jsShoL7ICCMMc6m392z+xG7wuLk2tRIrqY2jkfzBnXCJV
	 1e6UC6C9IOUfdDBlXT6EU0j1EIsGQ4NgqpB4vszMmsMnfih9gm7RLCH5seTGMsSyKanCI
	 N8K42wVY16hzUMQ0dabML87hz7XeVHx1oN8vFlm8oxNWak0I6uEUFHi09rVAFoEtKYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8qrdHfEAPuXji82q09dVSFEjtP5Wb9eWV8K/hNJ6Ddc=;
	b=ayFf8KQcZxU4xYzh7P0lFMnDr5pkD2nbKIaQaVG3o6oWqW1+B88OGD6g5/TK90wcC1H4
	 35UOBeLTpi+PxVy4iH2ZNKv7bFXF5Czt5QMw1vIipiL5knjxMvqhdiaedE7p96LbULmdG
	 fbRKxx86FNO8XK2/iWvzX5ggRYCi6McWCQig6YFiyssQpzWp3EJn2/N2WzQAi+CDOvPDI
	 BX0/NfSXMXHE84DyZALw+DJ/calh+gnJFJce1C9fbuiQ019x2bGxGNKYR0gQ+R70QdBQ+
	 2AWt6Ue05wSc59Ghx39miT4aKqaUzEWBra/Obhemwy9R6RmNZajf8Zi9ixLdtQoyRVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CQ9uCZLn;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F5E606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 21:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CQ9uCZLn
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc20334795so13660985e9.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797025746; x=1797630546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8qrdHfEAPuXji82q09dVSFEjtP5Wb9eWV8K/hNJ6Ddc=;
        b=CQ9uCZLnm4V6yaKUdgJ4Rv/kLaVAt1fjWWfeO5SseLCFhR7RHh9hX+b0IJdzXCfffJ
         +txjMeju1quiS/WBnMet2M6afdQgAG+VvoJ0VPNON7cpCPbl+IrQpjfBF2StaMJ4fHtW
         cYTav+9Ne5nF8aCIoX1fGbTwky3+PIjJvuJjmj97v4rqIGxGbq6T6fGT5mGiYqvqwkxE
         uC20M9WpJbUNbTw3QuDt1WRFmeG/kduun89Oh8MaKpmk4JtrxW+WcmUgTiKr++pLC7MY
         PO/vM02solDC96KaI6iuIAcvqfNzzq9tljcW1ZJlXGCfXTdKEhnXTLTcV5sTFUZ1lMhU
         0U1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025746; x=1797630546;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8qrdHfEAPuXji82q09dVSFEjtP5Wb9eWV8K/hNJ6Ddc=;
        b=nOfEEZ45R5nTZxFLMXTvbb+5C7O09D+xFmfqhHIK4SWYaRrobalIju85gDlRSNw+vs
         Z21fc4ukLWhOnsj7tArob0a/u+zQNZTu62BaNnz5pVOWzPftu0hKI49dq21Hfq/CGjqu
         jr/obpaagGhiujza14EoGjfNCfO7s2ZaT8UaevJKJrpAb4CV1lDzTagDQibrKZJ+20iR
         SIWnR/TRFc57SYrRt26FwSZ0IOupdswMYHJhjvIAJE8neAvwm10q8jCtrPYTsmdeuio/
         ruELs2ECWfT3Cp4G07MAIdN3rluJjzUdo/lMlekZycnlsXW1Gnybr4t/GISHc4syEVgU
         +xpA==
X-Forwarded-Encrypted: i=1; AL+hErHpA+n+bjuYCDP+TnQMnCcAVK7RvKZlgFXl0nTAmsdCix/9Cf9zENKnMwI2KjBGcT15tfauq2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SiqBFHCzDTw+USQ67UCuSouUUuCaZSIY4EPp5qhmTqFR4tnBs
	KKcPaMXlqXUWk43smU9qPreQxy1YmgUh0Q1fg0WRUXzCLZ9cdKmPTdI=
X-Gm-Gg: AZFdTZda7iOD0fyirD11qDnhpbXaLg48kduXPnSqhtFLSUsFFxrz4TjIJr2/rnWkU1T
	La/UnGR5AfUbo7in6PeFr2NRs0ZcT6L0v1YzbuziAXN/rexJ4hTPnDARt6Rk0kduDKt3bWhRfNt
	CCYc7cnmC9yK/O40+Y9d2bm81oGgjZ+n36oIkcQW2fOGKTLhFicz9tP3cdhzE1CENmtNCeBu8je
	ZDD9DFS0MZ+4ktijL8bI9ozyiJIOdjDlJSRCVVGQ73W2oEdBVvHHLmoXbqaGp5SYwRG5UkeiF/X
	tLRjnKJ9b+BFm8Ka65OJKjK/peYHz3YJJr+7U3Pl1Bv0oF8c5ysbXBgt/HYMuOw3XbwACIbIa1Y
	UYpVJlUUKMj0+02IcdqDYjZtMCL701tpqFayBLj6Zrm+cWuW4v9AvYM4jvyY8S4hcIxWOgi6qEz
	eOIlEY3yj1N7AdHVLoXKCLtaylJA+9hpyDp08i9wFLNOrUvYd/Ksn0HeoC49NIO+glIQQIuMm2v
	sRxyV81yEb0aRWqOU2Xw/zvjwO3QWtKVR75uWrFCN0q6BflqvpbzGeBQsR70CY+0Yj19kZ/6aiS
	AslR+RQf8CJLSJCCfjBPc2kn7ycJHpJpYLHSEk/xdSgOW4pc1fgCdTvHtLg2/+LQ9he6owWyGCa
	DK82Z
X-Received: by 2002:a05:600c:4f46:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bc277eef76mr93415295e9.0.1797025746391;
        Fri, 11 Dec 2026 13:49:06 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm75827205e9.6.2026.12.11.13.49.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:49:06 -0800 (PST)
Message-ID: <328221a9-9257-4327-beb5-3326c0a6929c@googlemail.com>
Date: Fri, 11 Dec 2026 22:49:05 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105209.181041834@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:06 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
