Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692668;
	b=gdGUTdkN0r/Kb8iXlBuUijTs9Ni6HDEAmqAZL5ZcxT4GaiBDeJ1Lx2zz+oqg+EWu3fgs
	 QGCx56shQ72UdBYqnCJZHMLj0kkeGqfe44cLOwZB8Y8eViRBBaTrL4l57fTGYRxox5vJa
	 CEayZr2NHkBG8gE8cH2mIzG2rBalbcTxiRuKVKq3xS41v7tsv1G28pf2eHiKk9U3IcLxP
	 ngv6bO7b6UhMpSzRH0DvXjT1fGtuVRopgTOBkNRMaMedldaADr/MVjkYMTrZ6Bql3cTyF
	 lal4ZiGwGwNeLNfRvWOZDktOlr7yL0GVFA5z8v1qeM8llsjjo3b6DD/jDlsgRNtnIKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bUTUMzh+3ELNiERTXolEA111ssuFJYrsBzLFmRcJHF0=;
	b=O/KJeNP5m1X5t7cDGovr+lPdT3ZYgGgxqe1IR7mLBI08HWGBuQzcbwwjrLm4EndLaR0v
	 coGRJ0MrMbCsdo+IAfEnjjIqE4pQiBYSX/zAw3DhrPnQrYPl6Ph0fa4i4tOSmpLE9OphM
	 2LAdzcHa1CZCSaYW0BEs7VUq94cjjhhzCBIKRYZB7C+TqQx2nPlAicwxnUO+iw1hzT7jJ
	 WhsLN1V62o7yRFNRm2kd1QjuM7h9oQ7n1Z0EDQvE8W2xRfwcliIjAul+vilXMJOScYcVE
	 Daf7c3cHXrv9AfYUbfKvgu9ogZBl6GQg/i+IwAzs0VYJmMamoFuDVxZtkE8FlrI4Z7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KBhxF/Sv";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A7B606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A7B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBhxF/Sv
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so5843344c88.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 17:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692667; x=1797297467; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bUTUMzh+3ELNiERTXolEA111ssuFJYrsBzLFmRcJHF0=;
        b=KBhxF/SvOTLRCaN7ExwOqN36Yvj94fJuGor3g27ROLyCYUiY3UTBGg47iSST53bK0v
         +TZSTPya7Uaj0LlsGwgRNIX1Tq/JONffaNNkSCCjC/JsRxaPRJn0HNXKgPZsldV7y950
         dPoACAtpUaD8KzTdfYH0O4SJ2RzftDTvjvVIQoBcXGBHXnDEmpD0Dcsw2kPU5bZfaS7s
         Pm1uA3/NexCsPK0uL2rkba9Hv3LaYHtrVjkXHuOsxuE//c1uO46RZPpy04QWCovrf+bl
         WgMEFHBeVN5HiTlNzoK3V5E+02JrMU6nvPUjHREHDFI78RfvlZa2hLiNv0755PdkCATl
         xPRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692667; x=1797297467;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bUTUMzh+3ELNiERTXolEA111ssuFJYrsBzLFmRcJHF0=;
        b=rbuMIHCQoMjmJC5yomNBqy0r9OVyxeZqshuwxS/obaArYN9bbMqxICxKdsAQvF27R8
         GTbrZ6dHfipsy51ij0bM11tkOkbrR4P43ZdR4sw+GhhL4kkkM1cE9d1shaCMcHUwg0iI
         cc3mlXSRIkDxWz4NvOpgQk452NDIHUfkgSwO0yTSTd70rXmSTpiR4dJxInNV5jv4OlgK
         3FhtgDCAq9u09B1N6I6gC5/brWd7RjMbdIWhV11X90EQFTYyktH1ItFQUEAhyJQqszPj
         Wk14m8gu0+p8B6SYiZN80nq3NvFreGC4PjGnutIVP28idMb3HW5QsPpS2hdmTsEbiGd+
         PRVQ==
X-Forwarded-Encrypted: i=1; AL+hErFmEfMSnwpF29lMhwsQ2i22z7NtL0oc+Ql5gGs/I953UYKW3wUb/9oQ69J7GXsowGf7VyGkU+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcYeV+Jgpfe6EqzVnJhTZhihBqnHaVyRhmbUWOKDOUnjlvxm4W
	ATM9ihuHjUvlaRF34lSo8yt/n6xqVgYzafYpzcOgG3HhIghBS97BCei6L+bsBw==
X-Gm-Gg: AZFdTZfHBtQf8Wo+gRzxHkHgTDFN7axdd/pNxTD9DwGsadd2o2RlpujUxHFqqKppk7O
	UIZ7ngko5JRN354wx9w53tZfbaPyf9k40wnTZ6ZvoX16uyspwL8Hu9xeW++3U5mR90VKOLEqtkN
	c2CLuJYG1pyFqbRSZkMMaZ0eRi82iUDilcMRYWtAgJsNF9X15bytfrMve+vI4/+3pp8VULydUML
	FFnLGs4X63ZeB5cTsUKzGJw90KbWjQvpKuUg4UJHf8F5FWkmuCddztiQx7hSzYX2KgioRIZH1Pb
	790p0t/mfmykMN4yOwRVNgFfAFG05hUV43yBmVxBZuVvrRhrYWGtnb3rZKxdF+GfxV6qjvih6Jf
	AZ5buxSOEcXyrJXfurmg0Qb4oCQkXjroDQpmb+xqCRBsx+Dq9Km8JeBN6XWsA0MAC0bRK+/iXwq
	Ip6p6X0WMUEToYEx/QLp8/+44Wj3tWZPbFrQd+PhdIuXXvntq0k6u7LDRF3fqfiDn7Jooh6tXo9
	RVmMh/9VOuNy7CFFQnseO/WKX11X1a9GkHOHKZOkCYvect2fEgf/m7tC6SD+kP8xymgOE9Cz2Ip
	/6zcXBo8JyM7s0iuuOIb7rW3pgh3TRTI4DyuaSKC9evgX74TTg==
X-Received: by 2002:a05:693c:821c:b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-3875223f0d8mr13586537eec.41.1796692666602;
        Mon, 07 Dec 2026 17:17:46 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:67::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm46597917eec.24.2026.12.07.17.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:17:46 -0800 (PST)
Date: Mon, 7 Dec 2026 17:17:43 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Michael Chan <michael.chan@broadcom.com>
Cc: Narcisa Vasile <narcisav.kernel@gmail.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Coco Li <lixiaoyan@google.com>,
	Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v4] eth: bnxt: split TX buffers that don't fit in a
 single BD
Message-ID: <axdat+Y6F76Tys+Q@gmail.com>
References: <20261207031637.42671-1-narcisav.kernel@gmail.com>
 <CACKFLikvwoVbWqOMhsLyMqHtXwrF7Ra-TguVhU-vwBPkdfUwWQ@mail.gmail.com>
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
In-Reply-To: <CACKFLikvwoVbWqOMhsLyMqHtXwrF7Ra-TguVhU-vwBPkdfUwWQ@mail.gmail.com>

On Mon, Dec 07, 2026 at 10:46:18AM -0800, Michael Chan wrote:
> > v4:
> >  - bring back the TX_MAX_FRAGS check in bnxt_start_xmit(), the skb can
> >    still change after bnxt_features_check() (e.g. a SW VLAN push) and
> >    only xmit sees the final skb (Sashiko)
> >  - update the commit message
> >
> 
> If the check in bnxt_start_xmit() is really needed for a rare case,
> should we linearize the SKB instead of dropping it?  We already have
> the code block to linearize, so we can just add some logic to that
> code block to cover this case.  Thanks.

Thanks Michael, I'll send v5 that linearizes these skbs.

pw-bot: cr
