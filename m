Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842159;
	b=p0Ex6+d1dyGtcfAHTx+mvViUdwgHxeeSyMtVf0e3gxbcHxzgwBjnL196iJJ1vi7zpyBm
	 XhVlrb6YpfPxYbSVQ+T/PX7wrH0LSiwke/WIh61NUVrtS7VTXXbFrbBIaSbXb+GakVLkC
	 6kTSja2zDXTOJoAKz21EVZFeOftRJ2kVbZyMiS13C8lG2wWemIVFjHYLRnTbqKrbbYOvN
	 hI3n/w4B0249kmZBMasyNKF6q27FlR1NPqkpaZu7zs9onHxsHQQlOwqPTzH/Fi6c2m/PZ
	 h3uyHpq7LKylINHnKqqiAJdivLfuSWK9Rxj3ig8Pc2juD9YbR7zydrNppA9ojOJ1WZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842159;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bFfWSAdi7DUkNSN6QUUu54MJrLZ90nehcLZjUrpzIFU=;
	b=YeqHa+FJ6Bnhtl3UVOXLEh983niAfWPhUHC4Dl/5h1v4IlcMBtG3rAUPf7nLRAzayn+s
	 rfAC+t4KselBKXll6oa2XV6ftZgeRMmIsT0qBQ32RSdkKzZlFkHo7k12u9JL4CXqJhSiA
	 /vzVTrcWEigTKxsINdlzZ7ssVuo6HyVjKSKTerzbJPhfS11WLefX17vZvKFVCipew1Ew7
	 +y0ByuJKNZ5jUMAyVMmYHvxmN6LubEGkaXZ/tgwj9RFD+01KwI6GPW/t4eeBG2tWAT863
	 wpZuKZfmaFGVkbqCdHMncaZL+B3ncJYP2hZ4nZQE+6zTIjJhpA1PyzNJj9dlyK7dubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4orq4L+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90F8606A682;
	Mon, 21 Dec 2026 08:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4orq4L+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A851D1F00AC4;
	Mon, 21 Dec 2026 08:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842159;
	bh=bFfWSAdi7DUkNSN6QUUu54MJrLZ90nehcLZjUrpzIFU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n4orq4L+dDjCPoeH7nBiEZLZsFsbozwTKSrQQIy3+6gJP73jx99t65pfzHjzLWy+t
	 N4e/jJuvMzuG1aNN+ccLi88zYF89jHARo2WMyFmUmO2SnqjSTQSn96QMFX7ISqda5F
	 cZ959oz5wm3gWO8jfvf8P4weMBh7UbE9wpmT54cgaBjpXvCRUp2P7+hTnEvX7aZJhj
	 Mq4UD+FJZChYO3lMD8FygGc6TWDac0oUFZOrUTUD1+YojOdv53w2iE9xuefPDplox0
	 GZWubMuLA6uCh9qEaL5M++JEwAaB/o8ht4XuOHCCTcCKU2814+3Dp8X6OjmplssaP+
	 dQ6kDkMZ+Bz2g==
Subject: Re: [PATCH net 2/2] net: dsa: ignore the ageing time of ports outside
 of a bridge
From: netdev-bot+sashiko@kernel.org
To: ms@dev.tdt.de
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, jiri@resnulli.us, f.fainelli@gmail.com, linusw@kernel.org,
 vivien.didelot@gmail.com, john@phrozen.org, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Mon, 21 Dec 2026 08:35:58 +0000
Message-ID: <179784215825.3147.10268393727653917779@kernel.org>
In-Reply-To: <20261217-dsa-ageing-v1-2-d6f460b1b42f@dev.tdt.de>
References: <20261217-dsa-ageing-v1-2-d6f460b1b42f@dev.tdt.de>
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

- [Medium] When a port leaves its bridge, nothing reprograms the switch,
  so the hardware keeps the ageing time of the bridge the port just left.

--

net: dsa: ignore the ageing time of ports outside of a bridge

The commit changes dsa_switch_fastest_ageing_time() so it only counts
ports that are currently in a bridge. A port that has left its bridge
keeps a stale dp->ageing_time, and before this change that value could
cap the ageing time of every bridge the switch offloads later. The commit
message notes that the switch is still not reprogrammed when a port
leaves its bridge.

> diff --git a/net/dsa/switch.c b/net/dsa/switch.c
> index a670a04edb723..4d2fe55eab930 100644
> --- a/net/dsa/switch.c
> +++ b/net/dsa/switch.c
> @@ -25,8 +25,10 @@ static unsigned int dsa_switch_fastest_ageing_time(struct dsa_switch *ds,
>  {
>  	struct dsa_port *dp;
>
> +	/* Ports that left their bridge keep a stale ageing time */
>  	dsa_switch_for_each_port(dp, ds)
> -		if (dp->ageing_time && dp->ageing_time < ageing_time)
> +		if (dp->bridge && dp->ageing_time &&
> +		    dp->ageing_time < ageing_time)
>  			ageing_time = dp->ageing_time;

[Severity: Medium]
Should the switch also be reprogrammed when a port leaves its bridge?

The new dp->bridge filter only takes effect when this helper runs. That
happens only from dsa_switch_ageing_time() on DSA_NOTIFIER_AGEING_TIME.
dsa_port_ageing_time() sends that event, and it is called from two places
only:

  dsa_port_switchdev_sync_attrs() on bridge join:
	err = dsa_port_ageing_time(dp, br_get_ageing_time(br));

  the SWITCHDEV_ATTR_ID_BRIDGE_AGEING_TIME handler in net/dsa/user.c

The leave path does not send it:

  dsa_port_bridge_leave()
    dsa_port_bridge_destroy()        /* dp->bridge = NULL */
    dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info)
    dsa_port_switchdev_unsync_attrs()

and dsa_port_switchdev_unsync_attrs() still ends with:

	/* Ageing time may be global to the switch chip, so don't change it
	 * here because we have no good reason (or value) to change it to.
	 */

Take lan1 in bridge A with 300 s and lan2 as the only port of bridge B
with 10 s, so the switch is programmed with 10 s. If lan2 leaves B, or B
is deleted, the switch stays at 10 s. Bridge A's FDB entries then age
much faster than configured. This continues until bridge A's ageing time
changes (from user config or an STP topology change) or a port joins a
bridge. In a static setup without STP, that may never happen.

The new comment calls a departed port's ageing time stale, but the
hardware keeps applying it.

With this patch, the minimum dp->ageing_time over ports where
dp->bridge != NULL is well defined whenever other bridged ports remain on
the switch. Does that weaken the "no good reason (or value)" reasoning in
dsa_port_switchdev_unsync_attrs()? The value is only undefined when no
bridged port remains, and then standalone ports have learning cleared
anyway.

Could the leave path recompute and program the ageing time from the
remaining bridged ports? That would cover the case where the departed
port held the minimum.

>
>  	return ageing_time;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-dsa-ageing-v1-0-d6f460b1b42f%40dev.tdt.de
