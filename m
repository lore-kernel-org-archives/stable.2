Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798564736;
	b=zfsMTCnxk1OjPSBLw2+ffhT1QE++qbM+T5r169ZV8Yk9RM0s9YkFqJpgp+IzJGt+JIy0
	 XIFXK0WVnel3iZdK4YOZRJI2LRXQ48HD1EaDoGWO/HuKUUy0l/LERV/uuBnGih/Rs4cez
	 7gFrCjsRGapTyMpnfmu/1BkdIgb0P/Bi9FvLQbGeOCqh/M6NKrMKO2JXOS3MBdxLiZDOS
	 NpeBdv//K3KOy6b3Opf2qgmnddDGdw5cP36r8SsYsJp/9SuAN7zLdJ7Thp0sXLFWxq3rc
	 AnxeJnACSebc0I4GgMbm3ruq27uglvD0nkgc9yCkYZllnKU38W/iswxD8h8a+WIUuGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
	b=lCIx9rzvgzykW1Cxf0LRzRadj7CuJLYov2Tp4syYy2sxeLlAZvc5jjmgR3WDRZ6JVR5r
	 lHOb0OXGlCa+IMN3+8dNh0lIEAw+wrOnEYRcUS/MQ+XMOJJF/R6edsqPKu5CCDwXjXoov
	 1f60L/sRA2L1OTbzDYQohhWQlt8xWq11g/vcexsrMzmfxSAIxGXfmtFxG3W6jUCfyGmN6
	 fnfqlnjWegD/uQwLxPTfTw9UDmlIIStTNh/sVy+UScNGdljhNJadfhp5iAe38KsSj4uZm
	 EeBxmXwUMPigjKCMNmGDUn4UZAQHYHITmiCXbCMRvTceGfd6f7Pt6SSzBzNLlK22rcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiEDyxfU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8417C606A683
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 17:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8417C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiEDyxfU
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6820c8356e4so4854503d50.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798564735; cv=none;
        d=google.com; s=arc-20260327;
        b=LnqAHNEoav+2B2sxi/91WDGJbDWohKIuVy7fO65ntzrVipGgngeK+f1Ziyuz4YHDwL
         5beA+3qIO5scVROj8ha4CORPFm4zuHcE+bo2ns25U3vlqXAocZ4nOkipnt59PRPDcAzv
         y71FgVuqFFrEBPiC3sCXNR6fOsuNiQfozIFEht4uQ9ucB6VII050HFvO9pxCku0ZTkNk
         nNI8H7YVGFYXGj4Ta16m2T/JRYraQsb+oblTYOh/gB8ugoWtZbzJ9+jgwMau5DGvdykR
         iRVZjNYsVjYZ27Yg02DmIpFYNAZ4cPln9ev770IxbmyX+6hpD4vkNz4lbj8kySirfAoN
         sbfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        fh=YvlOPy/dMAHHt7aKdUgbQh5j9WMOTHpFZ5yC3u6+LYk=;
        b=HleLaJwq3x8CmdDKg+NtX+v/apb5W6IO1UHUNuuWF0calCjUWQTyjCrEsOsY72eWVj
         9gRDNdzn78GhLV2IX2Ecg1nHY5j1YUppYFHytjlPFXtuUP6KOAuIpjgu48olP17ZmBR1
         R/dqEUVEpGoh4Woaz+Igt8wX+1ELOB3v0+IvLNEmkzcbJMLsWWkiGA1Q/Ig70L5I66XK
         aCytsaGn2YoANlCmN85XGgrH/422fqOpwT4fO3oDJh8LEKf8jVdgwsCEdX3UgCXwMy1N
         5Tj1dJ0bfi2+BsCSfbeI/hmsblnhIZbS8aafSbRb1LQEaNxfln8hmtCNqoOLpEfRfWVu
         fI8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798564735; x=1799169535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        b=BiEDyxfUl/mST1q1lLglLKWmUCZiGKLeWjJUzYdBtSJBPjRjvVPAfvTVygycvUBfho
         I5nbf6sW/CKDcPLYyYCMdHG2vhY2PoPrF4YtN5/0DSeuIcorFmYLuM9gQjN+SKaY7FoT
         pEp/4KKeQdpR85xNkUoiOVo+G/ScWmpSnQVJqItLHvtBIDUyhY869vI267o/RBCfFbb3
         tv/r3ywLA2qdeqGGYk2T6QMhdVfmmhZ7DztDhB+GGnrzvKPs5mWhgUt9w01+buow/vYv
         gnjh521PXDhRAGazHncJ2pCtPxKEM/6VEJtsRdiW+FNFZ7UfNQPUBPbC4xBc2mS8s/DX
         qztQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798564735; x=1799169535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        b=hNPXvkJaHQbCETtXxkq7bFsNbVrfFDDzOZuR4PilRr+nIpSuPMoqTbij7NP8qbV74w
         knImy0dAic3LsQWZ4W70uuK86OlBGKYnt7nqpq7k2o4916YRGZZFPm65UWOwA393McAA
         Yaadtt+3zoN/SB+59+NS7V5bJciIUq44HXodncm0MjPB2xB3qvWxbfd5BkoPRbyI3m22
         lUlOLiIWI+R9ZTrBMFSkTyKorQxTMdgsctR/AcfFH5d8H3BQR7X/C/JioV2Hi649shXn
         RjU7i4ZGJs+MAF/py7d3kJLOQmKRAyfqP4HRAX+xZvC7GIMO2Tl7WjcY/TYnSBWDqveC
         Iapw==
X-Forwarded-Encrypted: i=1; AL+hErEWC5zOS9LwQK48K8S/Wrdco/RO3d15jH+jDwxWmK4Mwklcz8LCoGQ0Baf+O8XrguurOYY0EAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDTxO0NKbxhDHH4G9PAQZDa4qILE1HDCZ3cQKLBr35gGyAAg44
	zBF5itMOClElf+CevChFUV2baX2STsZy+WcIj3cJOWkPL+pYtBZr8J4jRCnkgSVHwp6zedmNUCH
	PJFu38wDSpWt+wO34LNWLif8n795yoi4=
X-Gm-Gg: AZFdTZe3EC68+ALbjK4LKMCoaIXh+EzJLRkLGI+ZUDoSk1n/qphMtrYIi2Pl1HDz6wo
	R+njKEqzntswElxrbBd+wWbpzqTxzJympwIFdx92LXB13NkBtv2aMmuRqjwxtnELTVACV+L8fGZ
	1vwudU7qZo+3+lNxcg/mVZEeJp1YHYtHhQvqnVG8uBa3Au7zGx7SSzZ99YLsovIaGrXI7eaSVVk
	efOX8yrBBtfJA/f8L1PD7wrBzdvesGkHuyaaHxG0tE+xfsGM8C2RAFxsLAT/3bwj6aooxUSVV8l
	6f1lOUeLea4EOl5YVJu58hfinIMO7WRvdXSiLBGbpKp9Uv4kyfC5TUxQq5CAHjJdVBVMK2aZh09
	X35RDkG0JRoMt2Sq023hLcoNUIjPhTTb6/I83sB4XxOmootrbkhsop8DKN1dsEHNoXPBUE1oVk4
	KMqXCEd5zxMmvkcg04Cajt+dtXvJZsO3TgVuFK
X-Received: by 2002:a05:690e:4812:b0:681:f5a4:c278 with SMTP id
 956f58d0204a3-6820eb78772mr3558778d50.80.1798564735487; Tue, 29 Dec 2026
 09:18:55 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227092827.19088-2-bestswngs@gmail.com> <179855814569.2435140.6550107355122681933@kernel.org>
In-Reply-To: <179855814569.2435140.6550107355122681933@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 30 Dec 2026 01:18:19 +0800
X-Gm-Features: Aa3M54rBjAbUEy5WnmOlOtx2SHj5P0cLwNJFNmx3feNyzJC3DYiSBK4sN5VI_No
Message-ID: <CANgPUi1Rb66FPFFonvAAuf1Y78BPBBZgGhHiDcBHHVuX1iZojQ@mail.gmail.com>
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
To: netdev-bot+sashiko@kernel.org
Cc: daniel@iogearbox.net, razor@blackwall.org, idosch@nvidia.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, bpf@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu, 
	stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:29=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [High] The fix caps headroom only when it is supplied through
>   IFLA_NETKIT_HEADROOM at device creation.

The bridge/vxlan ratchet is a separate, pre-existing issue that also
affects veth. This patch only fixes the unbounded
IFLA_NETKIT_{HEAD,TAIL}ROOM policy from b9ed315d3c4c.


> - [Low] The commit message says an unbounded tailroom "forces up to 64
>   KiB of tailroom reservation on every locally generated skb".
> - [Low] netkit_policy now rejects IFLA_NETKIT_HEADROOM and
>   IFLA_NETKIT_TAILROOM values above 1024, but the netlink spec was not=E2=
=80=A6
>

Daniel, Nikolay, and Ido, would you prefer the rt-link.yaml
"checks: max:" update in a separate net-next patch, since this targets
net with Cc: stable?

Best,
Weiming Shi
