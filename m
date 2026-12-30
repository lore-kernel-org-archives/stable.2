Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656723;
	b=TPjSxhFMUNuaec6rw1O0yRTVd2PPMIJ2XHZlJ+H10mOABB9+u/2SnF45/eLCntzqs4/L
	 aNaHb3XwpY7RiT/xD+ffOLaCANPkGtwOSmuNhQXvLnZuuYhD/3B1SrJA9TMXTqGkouY5k
	 +WUdj9UsUW+Hcm+SnZrU/Ps1rYZ6Kgh2N4U9Tdv63r9IGAJfI2vW1EU6xDVnL4HrN1sHI
	 52YA3sJdS2HoLsAu4tV5j0TbtLcnwJRRffYYnM9/TpqAqwPOUG5hBx9+RH3A5nsW+EWhE
	 B41RqqKeu5GD3YcP/1WQcYwopaNiJ+mnVO4lC9qQyd/dJK5JwsHslijkorJS4tVWp2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sv2Kj8tH/uLTy8n722xfgjDbZsljjE/VY3+hslURbWo=;
	b=4wIViawLj7zqQTvCSyOBJ0uqGXWbylnLB7hNufKcnoyFnl610mO6CSDJmXNik3kjTCM2
	 PpdFBEE0r0m6MVomSoZbgae71oa698B16xP2rdbN0D4Iqis2ReLVNz1OH7esd+Nnp625t
	 7cRu4FOAujNcoYWWLpHk8fIzd8aZKNaXUWRf5wI7Dabsd+WXxAIJVqy8qhMACCfeiDPRs
	 6TFQ0wdsSkYdoiW53L/T3MnXImsZ6cXM0qX8D9QD2jE+J71krCkRyDvYkV/rvEeu6jcHd
	 /TiN0K+GEVuCLNjUtEQhaZQrKP8omChaduPIMoYK95cAfnJUZAyMi4NkknyCaFuIfiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7IEt1gx;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E28F606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E28F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7IEt1gx
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so1357892985a.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798656722; x=1799261522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sv2Kj8tH/uLTy8n722xfgjDbZsljjE/VY3+hslURbWo=;
        b=C7IEt1gxjfw5qVisDOydCCYVRmev1IbWyk5gDy3lkHVvQ9VuaEvwyyJDvL/VolHc6X
         8Mh6iNFhj+39S9muL8MH36eDxTZfeAkte/WQXl90jz6ngfyMAeLXjxJ+dGQEYb7pTgg4
         aaaGJtrX06QKMLdi+qyR16YwGjJHNVaM+BKz6GNMXoOj+ga02CCB/WDn/QkwA6XSiw14
         iyRTk/ykP91WMyxTVrqMxn2TnqZ3+T6bjVRsckf4BjtHUSmimnZKkCq9Bpa/SiZ24+cD
         rLcT1wPo1dBSXNVzaou2VfLXdyGjWmwVR+ycZGmtApw0THdb27tVqKHzOzXG+qvbCmVV
         VVOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656722; x=1799261522;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sv2Kj8tH/uLTy8n722xfgjDbZsljjE/VY3+hslURbWo=;
        b=jLtBPaWzhRnpbC+X7WFabUmb3Rod+llypPv0G5mjysTGgbO+P3EW+9RS+D9f0sz9pi
         NucqnFAnerpcos23LYppUQc/chsjh0u+d6hwT0AaSysnDoAQ/k0LSULPA87L1QxsIt60
         6wxBkYmqr6IVnE2If0UlGW0d4hig9CuLmvEdYyC5cE6DZc/HJ0BJSzrkFzK1pLBmRHDT
         j8e9sj4Lya5TZiTnTEyrgpdKqeX82Yndl4vDPmxvpvbJ8//A0+k4ZVNQKvDK/zMHn+hT
         FCtW3VnaL3AHMM+qdc4ab66Cbkk3TGHZSQVil3Z416Ld9dwuqHEnwvT/3Rwygaa41AfM
         /kEQ==
X-Forwarded-Encrypted: i=1; AL+hErH8J7hH7VANE24J669ChWcCepjwjYt7N1euOR9kOGR+k1v/DdcSmH4ObcxwnMC5u+EDcRESqE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLKuv0nmHSBxhDukkrWeBn0qaltkEvGBEAcbGe6nJV0wk4azSZ
	Z8p3pYemo78B/Xp+7V5+lWKbAB4t2x/ye4waQowkd9T4JBr6m1vfPY+x6chMDMGQf+yIr590FNs
	xNPlosju8Gw==
X-Received: from qkkk26.prod.google.com ([2002:a05:620a:7fa:b0:94a:cf62:b883])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:410b:b0:95c:5f1f:88b2
 with SMTP id af79cd13be357-95c5f1f8988mr3094362685a.27.1798656721802; Wed, 30
 Dec 2026 10:52:01 -0800 (PST)
Date: Wed, 30 Dec 2026 13:52:01 -0500
In-Reply-To: <CANgPUi2SoikKG=_B4d2CfpSbVsan2KnpL=RXVGV7Yk9QYj8GEw@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221180854.2398402-4-bestswngs@gmail.com> <179809259157.179043.1785032580392231265@kernel.org>
 <CANgPUi2SoikKG=_B4d2CfpSbVsan2KnpL=RXVGV7Yk9QYj8GEw@mail.gmail.com>
Message-ID: <willemb.aaf6b7aa12af@google.com>
Subject: Re: [PATCH net] gre: derive GSO outer header length from GRE entry mac_header
From: Willem de Bruijn <willemb@google.com>
To: Weiming Shi <bestswngs@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, co+e2314469e27fe82e@bugs.sh, xmei5@asu.edu, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Weiming Shi wrote:
> On Thu, Dec 24, 2026 at 2:09=E2=80=AFPM <netdev-bot+sashiko@kernel.org> w=
rote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] The fix covers GRE but leaves the UDP-tunnel sibling with the
> >   same bug.
> >
> > --
>=20
> Hi,
>=20
> Yes, __skb_udp_tunnel_segment() has the same issue (fixing
> nsh_gso_segment() alone would miss outer NSH). I sent a separate
> fix for the UDP tunnel path here:
>=20
> https://lore.kernel.org/all/20261224130228.2545831-2-bestswngs@gmail.com/

Applied both.

In the future please bundle such patches in a series (but indeed as
separate patches). That helps establish that no such gaps remain.

