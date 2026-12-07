Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613466;
	b=b4bY8KKkp1Un8GmputkR2M78jcRPNInyiHRvx7280b0pUs/QOlv0aPujDWJmyJvAL55n
	 knYiARF3KphPBeVAX/zwLMCsv3avuOyQ9IUCTX8VpMh+/zQLQZdJ+ZilFlQ8SHMlAX9gT
	 dyUJyV1Lt1nXTa6gb6MZ2iBINEcXNGAz1//Ub27kgLxD8rzRPNZt89bk7/We8pP04Kl1C
	 VQDvjMKCVIf4JjKunGP18slHOXN3qWR43T2xPPcZZwHKLuld0yC68BS3unq9b1NxESdBH
	 QRahV1qrI69gQc5BTU7JZVUzHCWhczQsIJ56YP395szizYMexLOWIsJqEoQeYdkbuJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=r5k4CGNzWhFarQNwNJg3CK8Z/fFeeH2cPQY58DdsvR4=;
	b=w3+hRKw79YP/keN+hWFB39hBKzi6Ubr2NkxBsAtIJYWKL+dj2oMUr2kO4Ydh2V2YOwhK
	 5X2YkGE25VmZLe2qAFYfNUVTNujpjsSOmLvMpabUuL60lex5DN77zubjAWXlK+zgcNtDK
	 uuWGycEgnD+NhG6v4x7GejjG2loKGrQ8TDxVcqrkIYONgOE06G1IMVCszbFpPTDDvOaIq
	 lhAeuYZ1Xlfz2y6CKVH6wJJNjQ0DrMBc1ZgCmdQR5nLIRNViCwjv9T6Dc8CG6RyZTAmmx
	 A5imRt62IF4r0qQ4WAhRAYyuttyrzh6G1OHBP5NAlderXhlpWSf+zSsfziGDToKR5cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xl9UnfdC;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3A6606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xl9UnfdC
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so4014505eec.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613465; x=1797218265; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r5k4CGNzWhFarQNwNJg3CK8Z/fFeeH2cPQY58DdsvR4=;
        b=Xl9UnfdCnm9JsA1Z9Y0bys41VrUQliSaZ8KcjWSYp3Tby3NIxopp69ztg4ipAKL2El
         fVflA1+gvJH8eK9LApNUDNDN8jdpuOMT5U5MDSKTrXhEzg7zehSCWlZr5+pG9Gf/qthU
         v5s1MsuFJuPc9ovcZNXH+t1OYZulqxSGIR++OFFGO+beZ5K7d7rFtyV4aANl+5mjnnIJ
         3nVfww45v2b5nYWbT6oz6QFYoqlB0DUaCJpxCfDQepM4B35tCu//eLRJ8f7YcfB3z3Ak
         BCjNYFhoiyf8zlFqfh4ZNijCucj3LJFBg7CJYrC2nftIBaDSw1O7Nrfeabq9/Z/OqRDY
         /lKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613465; x=1797218265;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5k4CGNzWhFarQNwNJg3CK8Z/fFeeH2cPQY58DdsvR4=;
        b=kbFMJ5Z+eNZRlDzVF2dp4UdYfx+KdzLf/ZqEbm6URkNBsEYcFmfsCSmlCm2jig3TAB
         W6v5GsxgFLXbz8XXW82L7zdmeqSV8ghd1F5jvYF57YdRaYG6jYhttlOVzw3DCdvZdw6n
         IXacuuyrZjk7ZbSIfSlM8rsXX4a5Y21I5kceWHhb9wPw3PhkGM60ZApvJmIIxFMM9hVl
         mfp/yAae1kvxbOxlm5Lm9zuM4KSC+92iiMCy15W7EiV7RedgyTRZuvtK6FlWOwGu/WK7
         +IyRJDQDgzH3B/NhHTi9XilLmOGjK1UjAIUjnDBCgHTOhrGntZ9KIg8OzKx8Q5974cME
         1qxw==
X-Forwarded-Encrypted: i=1; AL+hErGynAeSVGitB+qXXZWVH/4cl5gV06yiMexY5wc90ut090hvWts72cBw06SUdvktykXY98IA3aU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfTzscxl4yidZAAGjL4f83DWVOd9UeYvZ8+ZzGoBBWRleciZ0m
	m62XacWeG8wPrWUN5shkpMJncHUr5prV9RjSvHQhM/80KafXzKrUECcA
X-Gm-Gg: AZFdTZddJduIBEwusPDtzTPqOMOoMXZbOSG8TfSEMTjcaOgfaEhbUI4UyRCv/JX3D1j
	fiYlEEMTApEiyy1wVbMo1+abF5ddm6KZG+Y2XDgOuzEqtjawaCvCpdjCDdYmEC+2wtpGQtZSQhV
	WLX0on5R+43Y64LjjXb8AU1WR+pXxrNeyOaXK+gypxdp9ndh+vHDiBwpyq7CYS7ZQpvsI1htDgB
	A3Dd7l3jwncBD/lb97Lzqm9fPn7oxS8YFJ+bkiBfBW0TlOPeBA+bK8CpW3xgBAIUs2fLfh12xfS
	p+011gZl0QNKrlC22T3WenNbxZJxEEthMy2KmgCvBMlU+pnfkY3ZZeU2waG1YBKoqLbPiqi+3vb
	69a3XilRPqoyrU4IkjVJ1m5GbJUQhgiAgKBI/3SKuauGHMrvw7bXnpUvz/L3fSDy1QM6l8yT2OV
	ElmHJuy0UUkIEJk+cYTajb7hxAC+rucn1HZNSswj96mUfPVRqQZtPKaoFZSRsu0yZT6PTu79L6c
	USFoRbmjJvM6/TIcwCxHrpi7QqWr0qCHbgHUGwMkPhncs2JFTrOkxCOV7oBBFGP8gvwRtMTX3Nm
	tnostac7vyxc4qjlmHMunpy+6IdD
X-Received: by 2002:a05:7300:b214:b0:380:f32e:d257 with SMTP id 5a478bee46e88-387520b0e11mr12302726eec.13.1796613464634;
        Sun, 06 Dec 2026 19:17:44 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:40::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm37295586eec.26.2026.12.06.19.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:17:44 -0800 (PST)
Date: Sun, 6 Dec 2026 19:17:42 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Coco Li <lixiaoyan@google.com>,
	Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>
Cc: netdev@vger.kernel.org, Narcisa Vasile <narcisav.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH net v3] eth: bnxt: split TX buffers that don't fit in a
 single BD
Message-ID: <axYlVqTNkjNybVau@gmail.com>
References: <20261204060015.15576-1-narcisav.kernel@gmail.com>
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
In-Reply-To: <20261204060015.15576-1-narcisav.kernel@gmail.com>

On Thu, Dec 03, 2026 at 10:00:15PM -0800, Narcisa Vasile wrote:
[...]
> v2: https://lore.kernel.org/netdev/20261201030158.28732-1-narcisav.kernel@gmail.com/
> - Remove the check in bnxt_start_xmit() for skbs needing more
>   than TX_MAX_FRAGS data BDs, as it can't trigger (Michael)

Hi Michael, Sashiko found a path that causes this check to trigger:
a VLAN tag pushed into the head after bnxt_features_check() has
counted the BDs, which I reproduced, so I was wrong to say it's
only defensive.

The conditions to hit it are unlikely, but the fact that the skb size
can still change after bnxt_features_check() is reason enough to keep
the check in bnxt_start_xmit() too, since that is where the final skb
is seen.

I dropped your (Michael, Joe) Reviewed-by tags since I re-added
the bnxt_start_xmit() check. Otherwise the code is the same as
the v2 you reviewed.

Let me know if it still looks good to you.

