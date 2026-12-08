Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723010;
	b=3cIwcBVp5n0aiRkmMiodUsgmZ6jMl+DlYjWKbnp6Ri5CCEFDbIW4kounMnVjLYbxGtxY
	 9SDdKZb/N+VSUV4DxGh9aA5NAYLcaSt86c5VdLQDIBSyGwOWC53Mkc4+EcjmM2ie0fjql
	 y3WSq6WngHypYHWW+5cWQO2RZvHZIquW/Cw8NNsVDVfXGkKgcxM8g85oj92Gdrs1ntS2Z
	 3cUrzkaewrwpnWf00ljr6PZsQyOObmRI3RsM4y9/iKD4V6uuC6JXA3U/3ggCXOXV5WsUg
	 5Ush/MQACIXZ6GN8j5JvFfDb5cuOnpDtaVjXGCBxEIiDIhZhFvSdu/rRN583DTv8Vig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723010;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=uUPvyz3ihTv0vbXDMPNY8BwBXVBbylPzSGrBWP8tiRc=;
	b=TRPQgYtlR25AmLun6mdJI6+eHlV2oe5cfseNOT+fjHDNYOxdrmSxOcilteJzVraf2sXm
	 fRej57s5tamPNw8x/NCnYKhakwO8K1Dn2dp43rTtRssY5+V4oIBsUclPAyejxqv1AnfER
	 0XGqSXRxSQC/qOCTtkVJ2T2FJ1rC4NRw4PwpbYg0NLClFsZevpz4Z4P91zra2TsoyJiam
	 Zo1z3F+TGveEovtnAGlEOkTJ7j2BAJ2qBg75MC4qo/wb1QGVWwWehwODFIi40P9jFcRXy
	 7uYWnwU1S2lWxYD1F0eRGBl4jhnsm3MExME/EGVcACGYS6z+MXCkzxhSVXb46FlBpYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A36A606A31D;
	Tue,  8 Dec 2026 09:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A36A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 841F568D07; Tue,  8 Dec 2026 10:43:25 +0100 (CET)
Date: Tue, 8 Dec 2026 10:43:25 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Shai Malin <smalin@marvell.com>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 10/10] nvme-tcp: Use RCU-safe netdevice lookup in
 nvme_tcp_alloc_ctrl()
Message-ID: <20261208094325.GI2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-11-lee@kernel.org>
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
In-Reply-To: <20261207145416.3697979-11-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 02:53:30PM +0000, Lee Jones wrote:
>  	if (opts->mask & NVMF_OPT_HOST_IFACE) {
> -		if (!__dev_get_by_name(current->nsproxy->net_ns,
> -				       opts->host_iface)) {
> +		bool found;
> +
> +		rcu_read_lock();
> +		found = dev_get_by_name_rcu(current->nsproxy->net_ns,
> +					    opts->host_iface) != NULL;
> +		rcu_read_unlock();
> +		if (!found) {

This is basically a hlist_for_each_entry_rcu vs hlist_for_each_entry.
So yes, we need it.  But the extra NULL variable vs just two separate
rcu_read_unlock makes this a bit verbose.  Care to respin it for that?

