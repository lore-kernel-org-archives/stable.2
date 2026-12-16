Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420014;
	b=cdeZt9sw8q8TQoz5nIaWz8m1RRH8u48AC7jN+lRqN2MBHKz0FR5FTdNJ0l8xv4XgTbk9
	 B2ukNMoULy2GQ/3X8DaGjx/l1DEn5Pzu2vzkdJQOXX/Te6O4OFwwRjzeMa1b4fRdzEx1C
	 1bEnC43D7/REaAnndQ9N4ttEXyKoTqD9QFdzeaPwHsVvZaQFFp2KIAZoNg+aQp6MIWEDH
	 /OLx1SxjXt+d/VUX+ZYLeitHYMQFRWyZvgh7jlQlz1MmzWxyir3PxSq4VqauQkLJz/LG8
	 qNbDd5cZAk22Ut5jk+faD29xBDjEODI5/4Da+brpyRxlUDz+Nhw/G1erN52Dx+F42+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420014;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
	b=1lxSDLU2UlN3Xhqwi6CH8zPK/xKjm/OvxB2lAeXBihYdDDrw8XfXjcQSgZauEKfwaJIe
	 L9c1rasMEEX1bGoLCek6s3Km1EWp9DLzzIFTUj3aIdNs48SNAK3QhfJ+otyqnZnV2ZfgP
	 mjYbYcDXPRjxBamobiOmtZOjMbeLvcTypEErWIAnTw7VQTTGW7OYqG621kzj75ArQOdRI
	 +/Kh63OsbJHEp7756ra2WoXuiRR6U+l9phB5qtHO6cQt2g1LkG2IgLJDNYpZWQ2iW/cSS
	 w2uhoZKj9b04gzamvTECb6N7mUlfe66uAIyfFA0YELyXSsl4OGAggDs5/lU53YR3SUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XUzA8WYG;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BCB606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BCB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XUzA8WYG
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso1021159a12.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:20:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420014; x=1798024814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
        b=zzchxqHLqu8RZYuyVpjq8Y/2Re0oU4EM0tQ3vnpDlGyWkFeWx2+Kmd/xb11uihgIjO
         9uUcxQR7YTsE+ZqvMtKVaLtk7jldsiU40LSOjwYJbnVRChPZiHXLtuLzwRVD2HGPdl97
         1Xe7bhvETJ2WF3WXFoaXM4nJU3qLxzWndLq7z7s5zQWRCOxDVFqNEfqS4VDIQFFq8+OL
         Zmqfp/d0o/4erDe3s+/xH3511zYYBr0S1aHLBGXmnqewDn64OnoifplKEoMWAAlpRxWZ
         yb7MuiMMKvP2U/U+RB06k+zr4SxhWO+3ZJ9Fcb4G74W+mz0dF3CddNlhbQXtazgyYShv
         V6Qw==
X-Forwarded-Encrypted: i=1; AL+hErFgdRM5fQtCOEO6kJquDr0LlVavm39fNlBjCivw+t7DaKpCQbdnM6na4G9BGtYDWMIQgL5H6nw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRcO/QzNYWMkqebpMY9D311KEaCIJPQyNSQ+zK76hwFddPezYz
	ak9kn1OGq7MYlDL8aa50WgEaeP3aBxitmfBPt5mprB7dnBAdy9seWMqyDIb49SjbkdR3D9CP8ae
	8Bz+MAqPMgU5ZwvkWrxoXNvyG4JcWerwUdX5BG0LZ8w/LadYcQaxcc2Fv6Xph2F91QcP1g4v+6j
	Dj8G5uws3RiLFsNuCrnfjSPCW6EfL/d47L0XGH8l7zXwCsMz9ttQdZ2iUbYNGMXXN6N5Wb38LCy
	d5+GaPb24GKEpA=
X-Gm-Gg: AZFdTZd3/vpywIuHmaNlvGxkxix7z8Mvx2AY+nz51mGZ86d8vttr5bbGICk7WpDmmpM
	gmW5O8yN54lvTf0IOduDCXcc+oBWfuLj0qxGJILpJSKi1LWPy/JhjtZySJEpQpok26Ty13GIMRc
	eFcn8v0c1gOpSFMAMQY9kouhc+CJaCAqdeEOrfi4wa4GJoHzORJMI9dCnTVsMCWsD6/vZIKL9wV
	TLEY8Ovr6ZwpUvulqOIafWLE711tHuTQaSG3mvAM8NWqfFML/gtX7YkdzeHOdI/BHbbJh2qR3dC
	c/0JZHPO/R/Dj1UYLbEfd+T+n2cb2MPpTu4pF+FKl065ORVrMZ8jNA/hk+7slAhfywfQgXXYW8S
	ojaaTgG8maL2SD2OW6m2J9OClcp7nzP4ptGMgvv3ZAP/oCsmhhzmv0T9ltJJg0sVlJRHrGj7rjU
	XHFkRPTmZW/1No8uN7/A8mow4tcUf3L5XjqpFqIZgTgg+xVx0=
X-Received: by 2002:a17:90b:2743:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3b9460225b2mr2137853a91.10.1797420013797;
        Wed, 16 Dec 2026 03:20:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9510bc434sm640534a91.2.2026.12.16.03.20.13
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:20:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso2539605eec.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797420012; x=1798024812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
        b=XUzA8WYGDJ+1KO2TwvY7qd3+BMG/AsdX/OlvmMdat9PI1MXRzXKlrDUC0GuAGP1fXj
         dPtg1TEBNUG3o+M/Nqx/QjEP8eyy4+QnWAZ8qka+29FXDPnzFGwwjlsCp+na0JoVE5Xh
         e1gSfnPJrAntv8LB7ryT59teodAw5UFtvlU5M=
X-Forwarded-Encrypted: i=1; AL+hErG6+s9Jx5e61tBaWWX1aX5cjO838CSQdRXfP9mmO8bdvTl5GV02CtFGNWE05aueqxIBjtWm71I=@vger.kernel.org
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr3423232eec.11.1797420012126;
        Wed, 16 Dec 2026 03:20:12 -0800 (PST)
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr3423182eec.11.1797420011321;
        Wed, 16 Dec 2026 03:20:11 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm13231396eec.8.2026.12.16.03.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:20:10 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: attach P2P before wiphy_register()
Date: Wed, 16 Dec 2026 12:20:06 +0100
Message-ID: <20261216112006.1978118-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <11597277-F0D7-4A75-92F0-6C4867FE4DAE@stu.pku.edu.cn>
References: <11597277-F0D7-4A75-92F0-6C4867FE4DAE@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 08 Dec 2026 22:48:34 +0800, Yuanfu Xie wrote:
> Move brcmf_p2p_attach() in front of wiphy_register(), so that P2P is set
> up before the driver's ops become reachable through nl80211.  Because
> P2P is now attached at that point, the three failure paths after
> wiphy_register() (wiphy_register() itself, brcmf_setup_wiphybands() and
> brcmf_fweh_activate_events()) get a brcmf_p2p_detach() call, and a
> failure of brcmf_p2p_attach() goes to priv_out, since the wiphy is not
> registered yet.

[...]

> Fixes: 9f440b7bc786 ("brcmfmac: add peer-to-peer group discovery support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/wireless/broadcom/...cmfmac/cfg80211.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)

This is a long-standing race rather than a current-cycle regression, so it
should go through wireless-next rather than wireless.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
