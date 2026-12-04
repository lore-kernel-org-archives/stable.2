Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796424969;
	b=U9rM7QuYSSr0FQMbjIGqdXXrC5YrTiwfT5Na+tI1TqoO22/Vb/H0hgilPErAbzRTVCgD
	 zciN8o+m9iwuweqR+HTw8zCgnGnW8bBFz7OOqxcXbljX2ad90Q1jGN93JyEqK6J4tXXw+
	 8avTymkG2dnmU0+z9HAKbHhhtNXOVJT65qk/w5k8WowXBGCKI37WjyRjtkenXZyl5zY8z
	 M5oWDT4tGsdpfasc76PlM0FBWjyX0mknfe7Qi2nTKuMFZUI83/+pj/qQh2Jiqyh4DpJzo
	 C8B3NVNaJtesR1mrYpyr49N+eaX+XcjKeFlPBUIeNoXxQ4FgaVqiFcSuGWLN7yHhJSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424969;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
	b=LCFfRIE8/PygjcHzeG/GDizxjyH7L7z7nuHmUOQhaXzIP2b8WWe8fiOjW1R+5ibEEtTc
	 NEt6DOcixAC3iTclhmfwJhA4NRCUGXovPYYXpBuR8KgG6Ni15EXFOJ6MgncDu1K7YhoUh
	 tXwms5Le5KoFSH8c21iM76IOg7b4iipEciq6SsO5jyYDFJp8Z5YRDOOo5c0arnBdQFRTd
	 tAOKPEf3Gu7Eeb5t0tiIVmEHAosZmKPfwC0ZyH869V8neVszIlgmMUXBsVYd4xgIv/aTJ
	 EeEKnDOuU510ZTrJBQgQ5PhBZlsz01LH2MpxNWnndCiJp1+x4JpGFXNbE2WurjougYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=crHUWgUo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B4OaPL7z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FC9606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 22:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FC9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=crHUWgUo;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B4OaPL7z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796424967;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
	b=crHUWgUoz3iEUsVrr20YbwdAkqfhM05SRN5N9wh/LhJFlYkIlOoqbUvFcvoetqGDlVmsVi
	c+KUUxQHGM1tPvo8QXhuCSAyhlxS79xcP87EXBlN22LaJioWCQ9B1951QzWocDZVQo16jV
	tlnb6SF3wQzueo15bf46CyJn9tXOgqU=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-321-d1ogq368OPi4bnTYNxpBCQ-1; Fri, 4 Dec 2026 22:56:06 +0000
X-MC-Unique: d1ogq368OPi4bnTYNxpBCQ-1
X-Mimecast-MFC-AGG-ID: d1ogq368OPi4bnTYNxpBCQ_1796424965
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387568f8f14so1389557eec.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 14:56:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796424965; cv=none;
        d=google.com; s=arc-20260327;
        b=Xcm6zKOx8b64GoZqZXkex/+tdYn7hodgL83nRIaVtuG2CIXAKqLcntr2viNqu9HfST
         a/aAS0PyxXQYw0R2FbBgHxg4cTF50Jx4G5LphzAuwwrjvxKiALyPFdWbAELnFZP12FUc
         wxOtqx9NE/pcsxEuR5RW2QwjdmdIuhq3G31NbI37/wtsbfpGR385reJnsOUKAWRw8j5x
         9PqiO/sjy8Mb/WkpcHsX+iuhVLpe9VMA/zq8+SJ24GMqCkY0mi8Dp9Yraid02P4dZw6R
         KHmuOAk56fPpLw/fmXBhbSq3gu7BBXX/R1z09cM6+p91SvFftR5bM23zGPG4WOcklYoU
         +fGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        fh=rWOBFEWnp6bL7p9+2BFEflIkx3DtFhp/05u7NK7SNnA=;
        b=aLUQEu0/KrmYsfKWRHGKRAHotri9ogpybZhspubVESXh7q+pwES9ekxa+g6ktxQ02f
         ZIsnNlOrZoBE1YrtDjaLr0gx62EYE/zLYisMq7nFttCztq0mrH5OLNpQbbCXXZiqatvu
         AB5s+D8Y7mPS/T578AwE/YfR4ifhVR63IZP8i9+aNQsFIJmYzNvjNCFRslWyjqkpxGIP
         Myk2pNS0aTOuOoKpJc+F4oiE2U6jAshVtR7/rnq7/gqeBeANLb+OAL+GLbsRXs4rVKf0
         JcX+iYTwbpw3FFHfxdxocHzTYF3aC+km7wvdvHXD+G1yU40aEzw5SCwXj0J9iDJqa0ad
         1Amg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796424965; x=1797029765; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        b=B4OaPL7zLIq0RtiwjbtzM6tQNLm52+GwsVqZQWEIkvzjwQWEinlzzcDQhvBQQw24u4
         NF8QinemSyeZLh+DKEEpzMTsovDNo2LLAcTLeM9gjRutVTn2aPdwMfurjKMD/eHl7Qon
         nE5cf5tTdXsM7a8n7sScUnRTPWscMxgbzxdJ+KwSOxSZNFUCUIQ+A1ui9SHFRxM5lJ6+
         ZzUeamqLN6BoUUwiW0iy4rlxtXXjSkOf78Cpf663IfL6/1XhbkWtOlAMfOpMeD935x2A
         lFxSsT0GIzI5q9v9MGUyFdn+spa/t1H8hCtDglvKSNlQSBilvLmPWtR6RTHfd/gXS5cB
         SdLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424965; x=1797029765;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        b=Ue0+Iy3Y/8SEyte1Nfe0P4HI0A+3TB84Gajaxu0Aj2WD37FsT17G8Pkd5L0e91ZL76
         nXZQ0bWqIn1kiuG5J5xaSnXDBf2ZZNX1RU1p59ghiXFTaWpsU6aKXwDZUrz4Y6yrTbfy
         3c6FpbqcOEIdo3ZPPqGr1mpVhAMMnmKnbtEZq2gyTP+/FwODuYbHmJnrQZ00pHDXmrdZ
         23ib5YWg5DAeQ1Q+kAbl/r0yw+Fzbm4r1bo/s3b8DqKU/ReJSnmN6ySk0+CbeueppGyB
         85vx6MYuN4eee9oPkGNL6vjOY9jpFei+exXFMmVQgn/3MX3Zezj6dj2AH7IKAnpeouWF
         yKew==
X-Forwarded-Encrypted: i=1; AL+hErF+chQda+vkao+Y2ES3SCsOvwNBVOvIJWrKY67wEZKSYt1ZCaSJJ1YSB1yCELHOmDNjqcsaUsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4qaBhqWDC1uRS5ZfHPqIU6b8vcJxtMZ5We0G+W8xGj4vrTIJ7
	QAvE5KBFyPs3l4ecaIl4WAnX2tIsL++ZV5NiXmyUn1Fh6PSZJY8lNkJOYBGwgUINNcPQfNYHqsm
	CUOuqwFXGH6ifBd2njMvy9kauZ4xbs7VKyGoo+ZM6LMWCOQPkuRyQg4q+zj+OvHVbQ4sA1HF4El
	301cc3Wifep67QX9r7Bilc7buW+r179HVH
X-Gm-Gg: AZFdTZfR1wCqxaQNSHtBXYSZ+eMEA8WDMFpHKVuWoOi8riwpnP2zUWtYIj3T/PGPr9v
	jLN6Xv7mYWHDU2Mc3Lw8WJ4RziLpY9c+Kb8LDB4nytmZ9RKOE8GqHhtlgPsWyKGeGuO1cVaI6Ah
	xm+ZU86kl/mH9rixDXrLrfTySrVbgLQRMzyT7aC1CHaiPTrswisGGpYjgZuWZ4AFGsxN+jjmS1K
	QU7HIufAWOPL7gGV2Q=
X-Received: by 2002:a05:693c:42dc:b0:386:d2a2:135b with SMTP id 5a478bee46e88-387521c81c3mr2956459eec.39.1796424964882;
        Fri, 04 Dec 2026 14:56:04 -0800 (PST)
X-Received: by 2002:a05:693c:42dc:b0:386:d2a2:135b with SMTP id
 5a478bee46e88-387521c81c3mr2956426eec.39.1796424964392; Fri, 04 Dec 2026
 14:56:04 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Thomas Walsh <thwalsh@redhat.com>
Date: Fri, 4 Dec 2026 17:55:52 -0500
X-Gm-Features: Aa3M54pdyc_2x0uSmKQVh_2jM5IbgbmJFmQxu-AkKLo7kZntcgljs0c9DhmBlQM
Message-ID: <CAD+aA83UT-jXQ+hS1VjrCd2-VLtfVt8iY8gQ2ZKewqmce2Nq+Q@mail.gmail.com>
Subject: Re: [PATCH nf v2 2/2] netfilter: br_netfilter: clear stale VLAN tag
 on refragmented packets
To: parri.andrea@gmail.com
Cc: bernhard.thaler@wvnet.at, bridge@lists.linux.dev, coreteam@netfilter.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, fw@strlen.de, 
	horms@kernel.org, idosch@nvidia.com, Jakub Kicinski <kuba@kernel.org>, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, pablo@netfilter.org, 
	phil@nwl.cc, razor@blackwall.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey all,

I wanted to provide further justification and testing feedback for this
patch.

This has been tested in an environment facing issues with packets > 1473
bytes.

Prior to this potential commit, when bridge-nf-call-iptables=1 and
net.bridge.bridge-nf-filter-vlan-tagged=1 are set, the first returning
fragment was untagged, while subsequent fragments contained an 802.1Q
tag.

Since the IPv4 fragments are forwarded through an untagged bridge port,
they must be transmitted without 802.1Q tags so the destination
namespace can successfully reassemble the packets.

This proposed commit solves that issue and we observed no issues during
testing with this change.

Tested-by: Thomas Walsh <thwalsh@redhat.com>
