Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127932;
	b=qclNfXgQGrKeArCjueawrQ6p7n0pASIM72I6DXM0F5xQg0+O5xIOWgyzGmbMY0JgTxrb
	 nD6pczKjqypbyGT8omTjElbHI0B2Qu22m/tEwysZ/447am65qFF3eck72slcAncd16k1w
	 r1YCxbWTeBIalFWlKAQe4wYaJffQ+oYp45tXK2iE7BKThdPa10gHEV6UHDJBgSi2fa45q
	 dZSKYBA7H2Z4168SAymoroABJSu3ReviwZF0p7j+R1aki/2i4TbMIcLYuJ3xRPp14dlaq
	 h35S5WCHIkdoHubsBxFypWDDpYR70y5mguewgKMBT2M3nERnCtV5+2V34g1HxfZLXIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127932;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=pbNxFH/6HY56Jx8RH+iDAAm/rn2lSlLK7/M5QpUt2LU=;
	b=PNHWBg8WigIibnH/KZNsL6zWkMlW+wZAv87wrtF6TrtH9kk5BkwPoaMuameupcy1qWeM
	 diKuOvODBYUG0EE/80a0rW6hyk5+5gr21iwWomuZSLxyrQ3iKrg4wXuk+gB1U+7tNJja6
	 3HUbKP8ojgbRSTuPjY0Mj4i9RJIJPKRPsyTIYcAbqAPBMG9fTqUB64CzcUwkBJfHMOAZz
	 E2wWmq4jwPg4mWWaejm3+4MkqhC36lfYSOPumpXDduP/ONEPraY7O1j4vJT8YGbumvV6S
	 CBCzT0v2GuMOx2f+2jcvtPFYBW6idW7d4ZAtgeDWcHj3nhyYjFHmSQm20X6wLEe3Tlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=g7E4V6rc;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB5B606A31A
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=g7E4V6rc
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id cRy5xxstKAR1icZ4OxFEZC; Sun, 13 Dec 2026 02:12:12 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cZ4Nx4BdFI1BWcZ4NxdGaQ; Sun, 13 Dec 2026 02:12:11 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1dfefb
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=SjnaCDP_qEKR7iBYfKgA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pbNxFH/6HY56Jx8RH+iDAAm/rn2lSlLK7/M5QpUt2LU=; b=g7E4V6rcSM4SPR5IbwYbAWzvpv
	9xGOfA6vSbwrcvHqyRdPlV0aL1uL8jEpKaeeslTvncZuydcY+IselN7zCIWbfY6MkuhFChFF5O6vv
	IDsaffdWRGxBSZ0a2fQpju/UAIvTJgQuN0+Msc1AKfY8qxM62HGe/sSprrGs2SwMM3E+mF/C5HlJD
	LwXoFXBLVMber0+XHFy4S+ASmMEwfxOGqqDDLk5wYf3B6WMWOdPop0JbJ6COIFW5Ri++hLacpQTRA
	E3aXcV0NWQupvmF7p3J/4kSzCmKLaBLqKvIsHmrG/H9Ii4oGI94waRtc2pMtS1Of1gM7at6gvLoUk
	zuaqZ8Dg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51298 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcZ4M-000000011iU-3WCE;
	Sun, 13 Dec 2026 07:42:11 +0530
Date: Sat, 12 Dec 2026 18:12:09 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>,
	linux-watchdog@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v6 1/6] watchdog: booke_wdt: do not reset 4xx boards when
 stopping the watchdog
Message-ID: <76f5a8fb-5f94-44b5-959f-7c8567a164f3@roeck-us.net>
References: <20261212233710.415874-1-rosenp@gmail.com>
 <20261212233710.415874-2-rosenp@gmail.com>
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
In-Reply-To: <20261212233710.415874-2-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcZ4M-000000011iU-3WCE
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51298
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfN1nnJb21NRhpYq7CcYFf7nSPGR9BtU79FiFlPVX3zMPRr50VpQL3tAVzNUruUgIfsA64REEo1JupiukOb+iWKotXY2fHW43jc4fl4h9ANDBeQpmZD+r
 tqpPUkRQhNaeVKVlJDTgO/ys6IajLM2sN+tt6f/m5K1DmwkDeaZtbZ/n1zbML3C36f/nAkKm4xsCiZZMUxw9LCoiLcFeEboebg3Yxve0jkXJXgeQsj6i1y2d

On Sat, Dec 12, 2026 at 03:37:05PM -0800, Rosen Penev wrote:
> TCR[WRC] cannot be cleared once it is set, so booke_wdt_stop() "disables"
> the watchdog by setting its period to 0. On e500 that selects the most
> significant time base bit, which practically never toggles. On 4xx, WP 0
> is the shortest period, 2^21 time base clocks, 2.6 ms on an 800 MHz
> APM82181. Stopping the watchdog therefore resets the board right away.
> 
> On a Meraki MX60 (APM82181), a magic close from userspace
> 
>   ubus call system watchdog '{"magicclose": true, "stop": true}'
> 
> resets the board at once, and TSR[WRS] reports a chip reset forced by the
> watchdog after the reboot.
> 
> The driver builds for e500 and 44x/47x only (BOOKE_WDT depends on
> BOOKE || 4xx, that is PPC_E500 || 44x), and already uses CONFIG_PPC_E500
> to choose the TCR[WP] layout. Whether the watchdog can be stopped is a
> property of that layout: only e500 has a period that practically never
> expires. Say so in a WDT_CAN_STOP definition next to the layout.
> 
> When the watchdog cannot be stopped, leave it running and set
> WDOG_HW_RUNNING, so the watchdog core keeps pinging it. Ping it before
> that, as the core's first ping comes half a heartbeat after the stop,
> however long ago the last ping was.
> 
> Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
