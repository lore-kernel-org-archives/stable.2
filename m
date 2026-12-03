Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315664;
	b=HXIAZQXuGGamQUK+gsMIZiS2bYjSF1hDgGr7TBLJ4f+z/FymXdIlvCxXresyJyzIOPJq
	 C2UFquPDapTJLvXMZybojYKXmQe6ToBKn+OMc1GHC5f8MQjxUJYEmIbN7Z5mEdhS55kJy
	 r42ujEXSxl7rby3Lqw4BdZDq0osCyOpaNJolRMbjH2b9/LKH0VHjGVx2Tf6IDBQGrpSQ7
	 PGTN9jTwLqSj0f1N6ZZCC9lw1/qwVNt44huowPkXIf41jfzofS1ELWdbRY7S3PF3yS7o6
	 4/8qbpS67zvmsu9oAwatxNXB5WBEdBn5+n6Zhw2YhrAfBTE0Zu/JUsO2KRDP4krZhWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
	b=lItNKVi+CAjE98yt5xj6mztokKG0FKNhKsRiXL9AKi47V5qD1s0p4g3X3ymdUHp6EHmc
	 KLqzb1Eb3gTpS4PlHv8sFOBnjWE8spS8M1mrOKeFqHT8PqYWYpwgNqDSaa15i2VyhEydW
	 k9r1Xua1FjEKIUm5zr3WSPXtS1SizMmoTdSM/rVSrA1+SIi1IN5nNKf0OudQfyN8wl+Ar
	 jb4uiwYI8arQNlBTgtnB2f1FeDM39auy881c8eOSeg1Ol7x37KnsWN14e0w89pFUbrTsF
	 /j5QbFOxCwBnjawvK0xadiLLFpobRuJaSJxLciB0TtWPvwxTnveqz9uGZT/dMP3DqvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY1SzC81;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A81606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 16:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A81606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY1SzC81
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b59dfe466bso8450336c88.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 08:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315663; x=1796920463; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
        b=vY1SzC81tlZ//9jzAYXg6QEUdE8MtOl3o+x6XCUdtl4cBZxd/JDb2NVtAk3e4y3W4z
         6VOS6Q8BPSULpkT2Vx10LwJttN5PDTGrKTyjitkmRo9RBVKk5ncQh1dBPXZgSVkHfUh5
         fZ2voDqTYkInMuRE2/v4nOOnbsNqcStCUxT7hF70ZC64KhD6BGKZDsJFdnuwW6POeQ1o
         NDqWcFcv5Run+2Ryp5RG97ULAWgEWLD+h8swQwkBjsLBNofKxofzKcPytsTaDgHUxl1H
         nA0cxMfGSfpsJpVj5KvfLGSscXMEkqaNlqiXjKf7PBxb0oQ9s/+kYom0vDOo/FXLnAxF
         z29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315663; x=1796920463;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
        b=rqkvjiBDf/KjMpcQD71LTKBgPqbdLIBZMhzehK7VzZCly4LGawosGlU/ZC3nIZhYQW
         hxH+CQjbscQGaV1vftUs6bUHerW6TbdF2LzMC30tL69x3eG3dvc72gCTEHulS5sUN8I8
         l0Bg9/8TTeRfFrMa+w4yqUpGqycvFiaBi6iKGWCLVS7NpTGawZ2FIPzRzEpT5FKFZxME
         yWVgN9rkk4U5/GAbUp9dq7AbuzcrmLEIV20F9A2oUUZghHYeMZ2w7+WYMLjkbCTKV8nV
         jKm5bYxoFh6VfOGakTjMr0vaTUYE9LPxESW5KCfuo7hUzWgh4IzwNkd3FNIFGD282Rss
         J2iw==
X-Forwarded-Encrypted: i=1; AL+hErGBuANER/nQtx5fj/EPFpa3HEazyq2a81f1U+W7rXkCC9CcudZfy9UjhSpye0tDFEgXx3WSCis=@vger.kernel.org
X-Gm-Message-State: APuU4Z/p1Wrc3rgjWwSi40jfuuphp/NicizQHQ8Edb1Y44e3gDjm80eL
	C2Dx0kj8hn6ZKWBmmDw0ktSf8ZiaGrKUmQNlObsiIyymz5FIomiHmaft
X-Gm-Gg: AZFdTZeptSCxo7py3YnJx05LBAlU76SFuxzXyjkiAfx0LgxsX4rK3MUGfYs9J3+utbA
	itF/JZ23T1Nw3PBpGoXIXWKcWji3Yu/VBQTsigw10YBl+HNlb2o7C3HXImA8X3puJ47DJkvUOVw
	DXcPzzFPUb5X3NlDKtkg2Pe3fGzynxOojq5e4zsxBI/f0Gdpek/dzSHJd+yjKeYACjIiwPcy40Q
	TMrmGUgqq1KRIa+tzQLSOu5fC+axlqQyvm1CudOtf769qAjrxwTHLCSZuUtA1v6ey4lF9b/nFvu
	Xlee4eM1uK9S+o4iMH4ieLpNOC6Ad/cjbUPNi6fBABwjcPwS3K+Mq1cIHGZjVhrpCNbUgsjF3Dn
	2JIDM9kDp1EoKZcXD9Py31rCQkkyMOBQdRWbsm66tqtzZw0kgKMBjZInsXQLtuccWJjViZwyYyU
	RdAWWaHfabDWfM6Iy/TotrUIJUqqyORhgDzHnuEUqk6UXzSmU/d3eRMSCfQ4HvPd9thijkfiaxx
	W0HgSWWfSgjJntsYP8V5+bZn2bVmpVGniS+beC6SdN9oxhubJpMumwqSZzJh0B8rR7aisKW09mJ
	GdPcgonl2AXq/XWb
X-Received: by 2002:a05:7022:3a8c:b0:1b5:3490:d715 with SMTP id a92af1059eb24-1b55691e0camr42514959c88.34.1796315663131;
        Thu, 03 Dec 2026 08:34:23 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm95469607c88.11.2026.12.03.08.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:34:22 -0800 (PST)
Date: Thu, 03 Dec 2026 08:34:22 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Rustam Mustafin <rmustafin@cloudlinux.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Christian Hopps <chopps@labn.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm: iptfs: report the too big error to the
 frame's own socket
In-Reply-To: <20261127142550.66326-1-rmustafin@cloudlinux.com>
References: <20261127142550.66326-1-rmustafin@cloudlinux.com>
Message-ID: <179607493115.673138.3309220324418518327@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Nov 27, 2026 at 09:25:50PM +0700, Rustam Mustafin wrote:
> iptfs_is_too_big() calls xfrm_local_error() when its sk argument is set,
> but xfrm_local_error() reports to skb->sk and dereferences it.

I hit the same oops independently and sent it to Steffen and Herbert
privately on 2026-11-18, with a patch that checked skb->sk in
xfrm_local_error() instead. My reproducer, an unowned skb on an IP-TFS
SA with dont-frag, oopses in xfrm_local_error() on v7.4-rc5 and runs
clean with this patch, so please take this one rather than mine.

Tested-by: Kyuwon Cho <kyuwoncho18@gmail.com>
