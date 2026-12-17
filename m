Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493707;
	b=deUNZYVW310bkvd5uAr7DOSaKj9xh53cGhGGPILvOXvVuEc8YqowMfyiCU3fzyXWdiWC
	 2UIAnah3ImKYcBKpfiJeMwYIUYMO3UhBuDxFwf1OLBOK+e+B3jUHJP2QS+jJI9rgoUvzN
	 GH6eHgPte9TX0G6I2EtezSGyv5j6OLIh3gESQwPGV8mcWYBZzr2roLScFA2j0TcR1027u
	 jBZ1suiWWd+oqxzLf9okAYKEw34yMutSA0sX2TmGNhuwa9aslVBZQcGhRTS2SekpB9PXV
	 7GTOViHrkZM1Jrnhj5U76sp3hyDF5zlKz9neLttaSsH4eAB22D5hTnPQglG72GG/DZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6TPW1xsnBh+dC/vtVX0C2wYR3UCCxoacq9fXRNXMyoI=;
	b=xWjx2yOfK1MAZGrxwHoJ+dacz7JkQiXPGsFNVuzkoCP3FrqLf5t7y4q5E5mstt8QDhd9
	 lBkyWxgtFwrO3KKzmO+XGrp61kBSVmp6o7q5CgBwmlArcatW3Vfnv4JcobEq5kyOQVruI
	 yVJhw1KiV8f0Q9N68aIG7+xewEYfWauA2hNvOwcvR9aM26wuieiCNmOfi8PoH5gp2gECq
	 gC55YEiVzWIAYFaUB5I6shjpbsJpST4Kar2rYqCE+cTAl/H8fX5SwslesWJe+EZMlGXo+
	 1vcM3pWVvoE6ls/L8FPd+1YNtxVNBqs2rCcosmITV481LdcQ6gBuS13j4HorLW0bV1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bnL245dk;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCD9606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCD9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bnL245dk
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so1225873eec.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797493706; x=1798098506; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6TPW1xsnBh+dC/vtVX0C2wYR3UCCxoacq9fXRNXMyoI=;
        b=bnL245dkBThHB8QwE/dtDnL6STcV8TF5pVXX2xn8COF/1/3O1nt1bOekJVovxRoESY
         93lSQJFakh9bewy9iydwnIYkJ06t3XbdO3tDmsVEEpJY/kA3JqrFFnuF3BfXua2JKkSg
         KFR0hjcraF/cO1fLrGZq13tJGGtdkhVQhPHyg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493706; x=1798098506;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6TPW1xsnBh+dC/vtVX0C2wYR3UCCxoacq9fXRNXMyoI=;
        b=RDOxUhBcfbtNWAhblZF3JGIouyiEZ1rZHd64zDH3SEgfCfpgZ1MKqicKGNE574Qsv6
         YJDVMF8eo1YgDZhXl9KqkNiJYfEMSlFtiMLkhZHnJNzArBQuar7tznlU1JPPmZbB79Nt
         a6qO/Z5d3u6W0LH00DIC9jhJ7o/mUWFqn8EtV2NHuHkWaHkFk3NnQe2pL9NegAnxscR1
         k4JRr76xdklNoJP5hKK26hqK2Bp0HAnizWi6k3IOXt4TRsmXbk9WL+NPkIgHDIw2aFDP
         EueFH38xZV1XfdlaI4LHyQq4q3YYk8ZM+h/lSUMfjV4BveH36TBwcr5XJzghP5Pn5dBd
         UDgA==
X-Forwarded-Encrypted: i=1; AL+hErGA+xBsIBCt0QxPN/5HGE89Zk4+FCkK0VC72FEAhT+2Eml/rJo4oK39G8QAGaMypY4J9XgK60o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWCGvP9CfouBhsqlN8pqRC1SRRT3GEtkpCcD09xPfUbhIHmjI/
	C+reywHve8qoWjd7LifJ/WkGb3AjBaAmEZdCRvdWYOd7kd3H4DTlse7TCnwC1pJeDw==
X-Gm-Gg: AZFdTZcnVheb+mryzmaiJpI6bM9VOkT1AlK+h+1kKUPjyQK27jTGv04tDBz9UoESOlT
	gDi5hajC+r+2wmzP3vPyjt9yT939/+LZpyRcc4UFEj5z1iaP4yKwISXGCJZ3TKEVJj2AlJr3duh
	yIOz7J/ZFhn58l7P1YKPhBRR2qbxvE3Bz8QQ4S9o1Uw70O8UA+/0IRvUV1O1Lc74inZV7vb1Kl9
	FGB+P/aVkkgUcZGT0wZaC2fQ2EY8TFa5Vnb2DKSA+5I+HVIDXVnTO0CaKI5ZJTMP5Z54tFRUn/K
	JkZcPu/szJzERVBWmNHc75XiBLMv/oztUhVv7Ce9rC0dBzMK5axE+6RXxdQuc36iJH7sG90Agr+
	8bIpojWanxmhU3BULWDFJaCykElIiRAPFeLwx/Sq0JgORuZyApPXmVVujAcVsUGftHvaRAwHMs5
	MyqOOrLFjhv8sGCTcpfBnlLVGmslSfOxmJJ1VJqWbWkfRh8+H+WGgFk68P7qc7MJja9HNzCRxRb
	PNlTj5eRWnRDZkCWyltOUtsccFPvxh5ptHhsppdIxwfCRgdHrfLo7+xlt4nM0WEcFULySMqQ7XA
	6iQg84j/i7rVpDgdoP9lsELV22qDsCm5kLZynr/sAyyeryhYWXUr4UuoRr67/rVtN2lO8dkhl9X
	+x8PrBpdK0VcxTpQ=
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id 5a478bee46e88-38a7262b5bbmr1301107eec.27.1797493706239;
        Wed, 16 Dec 2026 23:48:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:d977:9565:d36c:70d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm20439807eec.9.2026.12.16.23.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:48:25 -0800 (PST)
Date: Thu, 17 Dec 2026 16:48:21 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
	Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, Keith Busch <kbusch@kernel.org>, 
	Mike Snitzer <snitzer@kernel.org>, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] zram: set dma alignment to page size without partial I/O
Message-ID: <ayOSEt-0B8iGFxPX@google.com>
References: <20261216135548.226368-1-zwwe1f@gmail.com>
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
In-Reply-To: <20261216135548.226368-1-zwwe1f@gmail.com>

On (26/12/16 21:55), Chung-Wei Lan wrote:
> With 4K pages, zram has no partial I/O: it reads and writes each
> bio_vec as a whole page. A write stores all of bv_page, and a read
> fills all of it, whatever bv_offset and bv_len are. The queue limits
> don't say so. The DMA alignment is the default of 511, so direct I/O
> from a buffer that starts 512 bytes into a page passes the block layer
> checks and reaches zram as bio_vecs that start or end inside a page.
> The write then succeeds and stores the wrong data, and the read
> changes memory before and after the buffer.
> 
> Set the DMA alignment to the page size when there is no partial I/O,
> so that the block layer rejects such buffers.
> 
> Fixes: bf8d08532bc1 ("iomap: add support for dma aligned direct-io")
> Fixes: b1a000d3b8ec ("block: relax direct io memory alignment")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
