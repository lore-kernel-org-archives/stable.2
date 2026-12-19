Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797664278;
	b=2IwAHMHk9jUblqdijFaVsmzX+fNh4u8JZrb+51L+rER2/Nuf60tLDFcvkESY7BPRsk+n
	 W/zk+9rDUauVL9cWQYvEv4XkGgDgSW4OIWp8cZhgEPKgSCJNkpQydNUuHx4esbMAHuAws
	 0/V/TlJ7CD1RWlJam1Wb+zmfk687KIQUaaOes8gBBt/c+b7kI8ImrP+vB7FjcYbmpOZ9w
	 JsL17cHaDvi8Nodz0C8v/IrrWmbcg9fhQ9WzdlMVbsEyxkq5hvueZr8JhfSmL0ETPMoVe
	 su681UEZx5Qa4jDxsowk3nv8vnvXD2y3rERg8GsfHZsaCgk56LjbOeNBd8few2TOr0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
	b=WH07QTcTkcmYqd7M6oZeiWaQ6+GXip0r9JXRP26t93fEbUE7ScVvrVpaqPVvcL5K+aA6
	 3jZhKHOvQ3RXwCBpTwoeH9tKQPdeOz/wkxfagAN1JlRi/VHyzSWqJNTMdNae0pf1Txchn
	 uf5lM3iu/mv10n6i9QTNIQfJb+a+7j6ubXkl2tYqY3RyG3BaaJXjpZ5LX9S5MWC00zLL1
	 NcsjVW7Ch69DUuceCK1KLfPOzKGwo3JTC5n3WUmVXj3Mds65VePwAUS7r175HdN4CLLUq
	 IchLNmOQhPG05LyxFcInTdPU7DlGco9LMjYveg7e9x8KObLcvTrsuh7WuUJCjIeySnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdEqYemW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCA3606A331
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 07:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFCA3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdEqYemW
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3387510a12.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 23:11:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797664276; cv=none;
        d=google.com; s=arc-20260327;
        b=pmNQ3KpqwpV4bKY2o2G12AoOhZW3MX6pFnttAwwlMWA1f4RrkPJyfk96zqqTa9zUDX
         G1zSeKvh3A+XKvaS0z+o3MkFXikwl0caQ+zbfHSeGCDZZ5yixAtiAQHNLsptkv579GyF
         MmZ2CZiFM/OEC5O7dY0hfDRLFgYxRzh7np/bGo57Brnky7IJPmCC8ZuyeXNw9alkxk8Q
         GqeWgwdgS99KkaUYygJ44itoMzDwp1t2tNQmcI+LH23mP3B97HFa3dXLKLRpgzAjA4D9
         04LwLC5XimpEnVbItBgZBIB2eKRG3jE+HmJgrZ1wmEcthZXVOsaC+b11i3D19rWgKk2e
         MrLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
        fh=OOnTMR9TORN4rfSoJaj9gXLgz96GEq0a4O0in6FLREw=;
        b=iBpE8yEZ2f6HmNx3HOLnoo7pUq9SP/z7fU0oJF0hvVNuthSN4xGUMEEk4nKaPz8wVF
         TE7MNkuE+etSPGnQDs+Bp9ZIlhhRaNUZ4F+gfp6TPIIcA6/ZBOfQ/k5pb+wQlukffA8g
         KBhwhi14tv1XYRe1Zg0Xm+oJPs/fDFoRDhkHzRjDW0Sg2pjeXxT4+Zy1R4z1CU6PzpzO
         wKU1MN4xTZ5xWZZbBJZplCf8Km3GjH4eZlyeEiIdC+HuzxCQH2bAlzgwh2vPdlETQpZ/
         XDTbHlT04BQ65m/DN9oifOzC9RA+CZVnMyc4pXE+ARc2vmCmVR0O3jgdYUVWNaBPzGr6
         g8UA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664276; x=1798269076; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
        b=YdEqYemWwk4HpgRLnS8AHxOiKHWHqLoORLDLW7BScluAFq+giUaoOdV+JIS8hFitRM
         zeRE5pIe4H7rUmboAsQHCalghdlWcHt9d5IBQIj5ASFeHmok1e80/Xt+4Uh+YyHh0hhm
         +svi4y02V7oU8iR2Odiyh/H3R3LfXJjceAl7dRQBoHhxDBhg/+uV4JIFi/SNoEopgNxL
         2SpuNIT4KRHEC6/2LdsM/J1qKQ+czW6XSHfAUi7fKX68BSSOV6gzr+68+0YFSauJN1q0
         JXZvmNGBZmQp8UDcdvPUkR7ud9HWCDEUTOFWN7bxt7UC8A69gPPy4J9Az4fSUrn1O0T6
         RRuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664276; x=1798269076;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
        b=XwM8ApAXUZ9zqsBTktLxWnPKlM3KgA9/pVlpi/TYtXE2PZ5adc1BA3gOMFviAbFrHw
         Hm3JYeE8JBi78HxtRav6Wg8evdwjLQTfANTSSh9U7DG5XRJt080nVXyPlVTxLSaPIGKB
         B9j/4pQ1nzqTleouM/2kyas9ohJWZo/Ji+kx+q8e91r1KL64u5g8vMC03mTw9MGpcsJv
         Kx8+0Cj1BA33kevjnF6JnY7NyO/MAG1W+IuclNlkod5+5g1lwivJr8FTKy4/FFClcpAf
         rQSo7kfKgjN2D0GSQckCYsd7U9BOPCJwBlsU/T+BHiaRMGMOoIAo/OnABrh68/CFxeHl
         BMXw==
X-Forwarded-Encrypted: i=1; AL+hErEtZ6ifpCFpb43oWbbEtElIhzpF9KiUEg/RiRj+yK8ux3bGalbsOLRV6ssW6cV/7rfp+T9QrVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfv0qyJ1PqxmvBzbVdRUe7LLzTfaGvgEZArihIX/11ofSKSZcW
	U+revWIUDYQwLMJV4w5Et03+QToiO0Yd6/QOCJd2w4M4GFqKsYXBmLTLrk+WqxIHz06Eae8/RyJ
	E9TlBYqM2Z2oHpLsViGLRv8w27uBQkHs=
X-Gm-Gg: AZFdTZforVUfIi57Dg6Ib4NLzN7HV9QOXiDKNrFreNU6Zmr3avmBFdtlVJ6rD/1WfVF
	oYdHi7611v1XnHaXVY2ZCbvLyz/pSCgsh2BtZaYA4R1KJ5pY1H4odIcH5b51qarfglCAH+Q2hpa
	eKEOBwnYbViL83jRVV5q3rx/fOIzUi8LAZrcveSfVXgnMTrqS1qkuXaQpQqn5tQYPLj5hexO+Tx
	gHzHCB3Ej56t4OvJu6uM3IdYtrsO2wBsC7iFSvViYI4dtGSwE+iRn1P2dUNkMzskHgFB6Jh6hFW
	3L5aNaZ1IRc2WLlNmOhuOkmSaMVKue503Wjocm4eaSkKo1yEJn/cQLtI6Fqp+vqSzVEzjgohp5J
	fMAsHbkKNkT9vN551C85Jf3BVICrfvatAtTvLnG4R9V2+Ko3NdcDISzyZ7z0Gsjhq+v201ZqLGD
	ZVlETleTZH2IB+nFqlFqREy4KBP/2XxF4NZXMf
X-Received: by 2002:a05:6402:2101:b0:6b7:221c:beb with SMTP id
 4fb4d7f45d1cf-6ce5e5e9868mr310870a12.0.1797664275874; Fri, 18 Dec 2026
 23:11:15 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218225909.8647-1-realbloodik@gmail.com> <sashiko-outbox-278752@kernel.org>
In-Reply-To: <sashiko-outbox-278752@kernel.org>
From: =?UTF-8?B?0JPQtdC+0YDQs9GW0Lkg0K/QutC+0LLQtdC90LrQvg==?= <realbloodik@gmail.com>
Date: Sat, 19 Dec 2026 09:11:04 +0200
X-Gm-Features: Aa3M54oTW_nRa77dECQjCa6xQLLCGROFmqCbe7LnwsRv5WPQv_Kqx-XxuF5fViw
Message-ID: <CAJP3crWEd20zk4uaEZy+yBbeMdvOG89x+Wxzwbudz2Ze5yfH6A@mail.gmail.com>
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R G10
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, broonie@kernel.org, Vijendar.Mukunda@amd.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 19, 2026 at 01:06, sashiko-bot@kernel.org wrote:
> Is this new entry in yc_acp_quirk_table[] redundant with the earlier
> Hewlett-Packard HP 255R G10 entry?

Yes, it is redundant. My machine reports DMI_BOARD_VENDOR
"Hewlett-Packard" and DMI_PRODUCT_NAME "HP 255R 15.6 inch G10
Notebook PC", so it already matches the existing entry from
commit 00aef6b609bf ("ASoC: amd: yc: Add DMI entry for HP 255R G10
laptop"). I tested on 7.0, which does not have that entry yet.

Please drop this patch.

As that commit was merged without Cc: stable, it would be nice to
have it backported: on 7.0 the internal DMIC of this laptop does
not work without it.

Thanks,
Heorhii
