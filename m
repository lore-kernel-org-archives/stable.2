Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409277;
	b=1NyNYGZgxUWnRjAurQ+RM0YfdtPm/qGSy43c+6aNIqO6OPOLztvZuLi3NvBMtjtvDZxv
	 pwqgVdzK7wA9EgSZDccfOFtJQourDSZl5DLrThwJL2DAW5oOHjDu+AmvJOPTXyhh/oieY
	 RG0LcGJHPjj/vVCPmzTqzcyk/U0epzyS4dpDVDuOr0Tlh/5QJ+HknDrnKng5uzT8qP06z
	 LNdy0/PqKBKp1NYVEnGdBq7x9FJBLL5EieXZ453f1rY1kKaa3B38L0447fbEe7L5w/R/E
	 ca++htf8ZN6uLNfbR/ao7VLIVB4rTc42ar3fQweMVj+WyAJPLJTpaMstHc7woFCDryA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=veXImNaRLBhQ7rQlSTuhVnuhVkl37GUInXV4uQ7x/o4=;
	b=wRpn2omHXSF6cZoLA8ib+jABikX+UgdwuFdCQtmuEiYNwKPuU9mL6ZZBvnYM7ovyfa56
	 cc5kdSO7r5nCwY3IQi04frxVhQtF0RsrkQ0tc2tvZjiAGqupoEXoHvtsRPM1ANOOIa3O1
	 wDOtdS5kswGfrMY481eOqAomghiAFfzOB6t8ZaxADMTDInpQFMDpR2+wGD+BKDPU78Plc
	 EmAzNhPMcIQ+AfiGIW1NAc5brRRqeN+U5E1dF1T9HrLHvAkNWcRaLNK0qBrg4cERArTtK
	 1nMZrWdyAeQqL4z/8Go/Ynmeh3NZiUtpkzisPWhiojeldb+6REO7lLOmHq5aPFZCcgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=JPu7Unpx;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03228606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 18:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03228606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=JPu7Unpx
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71b45386310so601320eaf.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 10:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796409276; x=1797014076; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=veXImNaRLBhQ7rQlSTuhVnuhVkl37GUInXV4uQ7x/o4=;
        b=JPu7UnpxmnLi/VAvPklOkridLpB6nle59/83O2E3k4JfcsQrokbCBonxHwOlEriPyx
         lR95bwnyjQpYB1mvf4ahifllohVL9hyI1um/QEtp9a4hdbV0+XS6r5TQ6AnQaq3t33nr
         Eo+OjTrlMXIgQHRIUduJKr1AoM5oWs1Hruqp2yUAQXZ6CsWNopAYUHB8Pxe4PEqZEUrf
         JxJ0mhGgXhTaeZG+69KP+bBhcIkLjHhSn2LRHnYZrHCKoG6xbJoJHs/kvErZWO8YXgkU
         goF2SbzprC/jbcYknOnsihZSa8Drxf6UmMTMAh9CgLlCqr/Ms851ZHcsppUNS12RG/D4
         Gceg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409276; x=1797014076;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=veXImNaRLBhQ7rQlSTuhVnuhVkl37GUInXV4uQ7x/o4=;
        b=0OxVAA6jcQDZlVH/Qv38szTDNz+TekgqllpzEJPeSrsEaHnxFc7eNJlq7tQptQ7z3M
         +aVkGhTELAgoX6zJ3e+X6W5Ui5MvtGiR/QLdwMWDVodl9hf1Ormo403LhBeu0czrob2C
         hmzDIgZHs4ayl+pfvmZVITlOucNhvgo3i9z8CO9wIRCiBbtnGXzbPx6jgBuF4IupF/Ob
         3vUj6CnM8t1TllXzWrs4IyvNaE5Gh+9lF7CZ7TcfGrSWfEsUZKcSY51ydxnr5Zs8clda
         0rW2cWBOGp1WohB2ighmCsASpxrShQI8yoYc/Kdr+kJHpY3W8PZDMflfy29r6PxrWFu/
         q7dw==
X-Forwarded-Encrypted: i=1; AL+hErFilwfkLX726pDPu6wdAqA2QzKayd0HXVxXkJvxDFWBQeh4flOu8y+6MaRWTFf1LQbW8NgqFzY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TJadzXYZTn7xOAAkp8edBWjeEQvSAr5SpUSxNQOTc3axLe85t
	/AY5xtUp4MzAmbdvbnXfOQTFRN2/vHL/a9YpsGwgZSchySR/YtQJMUscXbBn0BUgduU=
X-Gm-Gg: AZFdTZfUsEFUBsWcNLaI5b681z6hsav0Qb7j57UdS6ZF6v4a4o3A805zeAixnvpvvly
	o7BWFoaKI5G+aOIkTqhcAfE4ZBuoGmpbTm1BncI5jtJf0UcK+mnYdnPp57wLkpBA822eThITHJQ
	8xTyYhnRrn1XPATaT+5YA8uPTHOeUmt+X6KAsVdTeMSTq5eriPCTvsZj1DBjayO3ZEBHaqerKEN
	UGBUhvc1fnTEWCordskhj3fXrQlRVmn4cHp5OIGVgrwLIauM3l2WMsD5tBCL70MSr9lY5zF1WM9
	LZbuGepGhnm0rzWlsz1uyvETDd5D2qyFaRI8wQWTv7x5YqtmoC07FptALmdQo5gOwSKFQ2IBnRw
	GQlklaCjasCQYyr2qu6OC0CHs2lavaaFpp6v+psoPeWa37o97Njxv2dUcD3+BzhvkNAgHHjCJxC
	wX819KfztuibO3AJmO8BnHV2oRCd5t5gqb/MmlZODRONDAJeYNoysPIX562wYXshmOm/xed7c/m
	vBcwfSFLrxPLz/D7JmgWaBBLCWJaGs2WowaCNlXs7GBL5toSnXRqRj3kXysXjLb9U7SwyA6IjBk
	H0bTICv4utA=
X-Received: by 2002:a05:6820:1504:b0:71b:77ba:bdfa with SMTP id 006d021491bc7-71bf20aa492mr2334235eaf.76.1796409275962;
        Fri, 04 Dec 2026 10:34:35 -0800 (PST)
Received: from CMGLRV3 ([2a09:bac6:947f:1cd2::2df:108])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm1971111fac.0.2026.12.04.10.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:34:34 -0800 (PST)
Date: Fri, 4 Dec 2026 12:34:31 -0600
From: Frederick Lawler <fred@cloudflare.com>
To: Jesper Dangaard Brouer <hawk@kernel.org>
Cc: Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
	Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Michal Kubiak <michal.kubiak@intel.com>, Jacob Keller <jacob.e.keller@intel.com>, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	kernel-team@cloudflare.com, stable@vger.kernel.org
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation
 failure
Message-ID: <axMEDJ11lwWwpzxL@CMGLRV3>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
 <axLapClCVubkBxg4@boxer>
 <0decb7ce-f359-4d77-9baa-0d9c8f5f6154@kernel.org>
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
In-Reply-To: <0decb7ce-f359-4d77-9baa-0d9c8f5f6154@kernel.org>

On Fri, Dec 04, 2026 at 04:37:44PM +0100, Jesper Dangaard Brouer wrote:
> 
> 
> On 12/4/26 16:22, Maciej Fijalkowski wrote:
> > On Wed, Dec 02, 2026 at 05:01:46PM -0600, Frederick Lawler wrote:
> > > In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
> > > NULL when it cannot allocate an skb head. ICE currently clears
> > > xdp->data before checking for that failure, then passes the buffer to
> > > libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
> > > find and recycle the page-pool buffer, so the NULL pointer can cause
> > > a page fault instead.
> > > 
> > > Leave xdp->data intact on the failure path so the helper can recycle
> > > the buffer; it clears the pointer afterward. On success, clear the
> > > pointer only after the skb has taken ownership of the buffer.
> > > 
> > > Observed on a real machine. Patch not yet tested on a real machine.
> > 
> > Hi Frederick,
> > what stopped you from testing?
> > 
> 
> This have been backported to CF kernels and is currently rolling to
> production.  I guess at the time of writing this was true.

Indeed. I submitted the patch to ML & internal at the same time given
the triviality of it. I have it on both 7.3 & 6.18 builds and am working
on roll-out.

Best,
Fred

