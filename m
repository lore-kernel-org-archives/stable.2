Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797776421;
	b=OAO2lcomWcLpT25j0VaNNt6/QrtA9wFjLzcFSOYk/XseC82oNgbcYkhNRQWIQI4XT+XP
	 zAgfxjPDv/SBJIxSGM2gK7NvVTLAI6V/5H/fh7GN0pqOmBoIOzEraYphSmFd059FMh7fj
	 ykL41iQ9+B4tfipQKmu9EdDy5gOakeSWztH7xVM8MeGC2EvjzBjtGxwdaLxmcAXgeZmpx
	 n0nsw6aM0x1VNt99lskgtFAfNLrswImFLINZd6gRPHLTK9jHcVGXSLAev3jxoqN+YlFFn
	 ntrgjonkBYGxfH/q/4SgwcjpUI+i+zNfHpA87TaEQh7NZxRTgyZPBbW4krSsjtu4g0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7PlmEGmPwj34XERYO1lYZD2qyxvU2S/af3FqZJ/CqJM=;
	b=wtzvqrN2YlVUV6KVrznc/OEYBQCxPTxgoQfRQbJJePRRLzvS2mOWq1tatEpvfY8D4hjA
	 ta5vht4rYmpYgePiQFn6E/VOTj6OANllQvF2AFQ4cFRZMJhPk7usigkoo2uTYjg8jNV/t
	 GZGxVyTRSL4QXLfdKjpAN/OXPciX8o5aEEJNEPwfKaiEaLTlVzdbJjny1DG4PrXRzDxOV
	 jGuO4wPSLUaJsinRYlE5BeQTbaAVeZkdgnAEttZf4K4w/Ej3SlF2TE+Pub7pcw4Onc57F
	 Bow7Ocz/lkzc8/dEmm+Dg24jZm6/q+lPFrNO85QhSQq2QezxB+dqcVjv1EjrMAF2dOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3GQzQxw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.73
Received: from mail-wr2-f9.google.com (mail-wr2-f9.google.com [74.125.225.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D591F606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D591F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3GQzQxw
Received: by mail-wr2-f9.google.com with SMTP id ffacd0b85a97d-4efa420fb0fso232057f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 06:20:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797776419; cv=none;
        d=google.com; s=arc-20260327;
        b=Hq7xOne6WUFUWWVWiuy0+3/K0mzVA/9TAvtHY/FRaC9tONjcdlsV8OOx+6Pkc9T/JC
         /15/UOxXTgST0vS6lG+F7Q7esiVDoQVNzR/puEIHS1bwJFuQHbzA8obXLwMcincoNKP9
         H8F1nE0hirRvkBi8HTwJ26zgQnHxHlNp5vK5WObI1baJtlma676ILprqqjovAyIjP8zq
         OCrjmoOiBu6MQiQFx1BL9w0ObNfRpCIEBbO/U+B3AvP4jvw1H3a7NIBA1p6oJ5bBXG/E
         srQaqCaCZ8SoE4S449e9D1gBDYg2Ez7xnkuRFCJD+3jBjIqCHRrFQDDYtkO0bJHkXNLw
         7TeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7PlmEGmPwj34XERYO1lYZD2qyxvU2S/af3FqZJ/CqJM=;
        fh=FOtEJ6Sr57Cq2fPsxMXfC5qu/9ByVV/E9QYvs83MKj8=;
        b=KS+BuOgXpxjEBqNDG4RxdiZsElc3iZjD1xyDduSK7zA/zeStfgfX8nqrQZJQNQ882T
         jhXnNRSK8L32qMpJyNwiOGxZkWr7jLSlUZO3iPrkoS6QhRYTx37k2Tf3OpEcXaDcLgDm
         Axdj9X00z6t0CoLUJLPYK+/XXqq4feU6VdwzSKRYSr96wNEACnTOUluoBpiIvLU7y0W+
         q2KQTZ7wz/raxlWEFP5QWmAs/L0Gd9U9uFOFniSW3xMRfyAZpB3Z0kXrMi6cNbk9DhBS
         4J3xvDv3Z/kdO5d8nU2vy1tEfNQwbARkVs0q5zSqPQn7lB59Wew+XRGhOBO5z20XxsAU
         Z+ZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797776419; x=1798381219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7PlmEGmPwj34XERYO1lYZD2qyxvU2S/af3FqZJ/CqJM=;
        b=y3GQzQxwXr2IV2LSW5epw+Geaq59cEm9re+BB6glnZA+uS5fiar61Tt5gShFRUZnDD
         0tKrksG7EQoOUPx7Fki6ehNKzj3vrjUqhSy38ak6dxWIGx2QjLIJzQaFLYXErLr/Zvdn
         rt75Sg8QYsWgfc59cQQRetV0GWl95FvtmxVdu4H+VPz1JTboAZDQoeLmt6GY2qqYrabN
         mlAvLmfVLgHQlP05o4q3X5uoXIyIoif3BslikpTYUOdOy8WH6oI/i04lMIg+2wmGVrmh
         OLN/QKt3YjPvaGdYfKnJEICZpdzOWrE5PMd4oBX9TDV155DBNiSJL+LuSsYbmSDul9QX
         olWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776419; x=1798381219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7PlmEGmPwj34XERYO1lYZD2qyxvU2S/af3FqZJ/CqJM=;
        b=JQqb0cMCp3HQA+vMqlyZnGsTjdZz0kaT3zx0EfsWuKie84oCEzLTfGyFbBRWzObyYC
         DewuvVv8KVcU+mirWERcMhW5gSvLpq0h77UxPv95XhcgCLx6H3V7vfrMjQUEN3s2IL/J
         8ZLEQD9OyqUa97dmBr/weMUqeHPN7uZogko6a9M9f4UDsh0BZumCVV6lw9mc5Wld2doy
         qPfuUOvllQ7fAzZO3dLyav5CNFPl2uxG8iwh2wUfKx72lAjiZH9VD6Dxgp2Pg1bj2l/r
         1/sAWvwVToIA56+nTOaOe4buDKJiXDpnFGsXd3fpHxnDYVTFu8CStx5qe1aDZQD7E4lt
         YK8w==
X-Forwarded-Encrypted: i=1; AL+hErHRMIoSYARZFZ4FnOmb0+uiFnTw+rXT5iywEMRQdq/66gRzux+mzEkIU1m9Gm6kpZ0q39pXDzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE6mxTTMHsCjKbz9UBBZ+NWEqrhmxsDf4h2Vaiw9fjyUhhSEst
	DBft0USq0J+6xenE4wiBhedWdXizBee9ziSs63BOFNPoO9nrQt9UJw57rdFS4VCZjsgTUvEAslZ
	FfuCgopNFkyv5p3WTrviz5PmTBj4NmJQ=
X-Gm-Gg: AZFdTZckpRs+iOTUo1aORw9XETDnjRhYKojYVs/u75GYJXOeRUeWJmUsXbs9rAWxweQ
	vfyf10rsW/uXZsya7veMJbncY2tRQ7rzdpASGelO996ztQ0Nm9mWRrdJETq3Qd71otDUSKCxZ3d
	+tyUpuWsHZTdFSU6MEht4Staek7mKv+fEUI65YSWfxwgQaOwtQ8O00fWNZefaCXm+jeOiZ9nWb6
	qLXUBPXuFk1qrHj4HUH0LhnzgYiGsoRBx8ViwNK48wtHnWm+3aoNxEvyXHiz+/18g9gC6hqt5I4
	nPAmEHaZ0dRRfe3IESYyO7hCZRdZP5GBsisgyyWI/68nK1CzhXbO+qi4+HN/84oKSy3I6YlMkhK
	8XWUfO2e7sZpTAtd4G17R54S8+LPmwUktjeXLIaa7ocILAJQMxol0kxCflsd7qHYf1Uw9aB0lW8
	U4vYcYUaVSbL2Tmb8=
X-Received: by 2002:a05:6000:41dd:b0:4ed:8a48:62e2 with SMTP id
 ffacd0b85a97d-4eef68d05demr6969564f8f.16.1797776419027; Sun, 20 Dec 2026
 06:20:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-ar9331-mdio-ctrl-v1-1-e0de10fdace7@gmail.com> <6fed4799-6257-4b40-9db4-e2405f86e3c5@lunn.ch>
In-Reply-To: <6fed4799-6257-4b40-9db4-e2405f86e3c5@lunn.ch>
From: Matt Place <matt.d.place@gmail.com>
Date: Sun, 20 Dec 2026 09:20:06 -0500
X-Gm-Features: Aa3M54qTSibADZCp6S2lU4MKAyU-JiUnGyFVLMfv_j7Kir2iKiQDKXfK_T5Bq_0
Message-ID: <CADZxGNtAQHrGtZHuY9RNerm-swR1_yKOM06Tj3+0Md4cSY_yMw@mail.gmail.com>
Subject: Re: [PATCH net] net: dsa: qca: ar9331: write MDIO_CTRL lower half first
To: Andrew Lunn <andrew@lunn.ch>
Cc: Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Florian Fainelli <f.fainelli@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 5:40=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
> What about these other _BUSY symbols. Does the same problem exist for
> them using BIT(31)?

Hi Andrew,

I do not believe so, I don't have any qca8k hardware to test on
myself, but looking at the code it appears the qca8k driver writes the
halves in the other order.

Looking at qca8k-8xxx.c, qca8k_mii_write32() writes the lower 16 bits
before the upper 16. So QCA8K_ATU_FUNC_BUSY, QCA8K_VTU_FUNC1_BUSY, etc
will not experience the issue observed on ar9331.

In ar9331.c, MDIO_CTRL appears to be the only register with a busy bit
that the driver writes.
