Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928255;
	b=vCQip/mhJvRQ1dFpx7A5MbBvWK1+y0CdzTnLV5vjgmVoC1wWIUubpoECxvH8ypi6GH4O
	 2UomlQE6UL3wwPflbvxsA9VXiBNHb3wCjZEf6bCzx1FToPh8OxNsiO2tR6ErnNpEafftb
	 N8xUozVwD0sIGB9JW/oLB+Kl3w8DNZs34O8HVng/3A67H1ZIfDtWUlJF0rzucMeDx4J0O
	 Kz2vObnNcrF0Hi9A4EHg5c4uCwaeckdYBmk8IhrjTmUZmd0SwGYFmcywVvut5SezOqGh3
	 YiMG9zQdUk9XJloq8EfxNzoIvN2ME2Qjhvezy/Dc6HZWsiM6XzMMFFM9Q1p6xeWja1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928255;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VqlGDyOXoNKpsnbYpRt932YPx5qDbRJk892qX/H/5RI=;
	b=JC/p07PMA5SZAcVnjakVYzYDO2Za7ZKRdaEX39AYzEXD4LQxcYNlQnAyI182Ylytl/Aj
	 sht7L9V0tAJO/EvJtJ7JfQJUNDHvR9nu8H1SrWhbVTt5YkgHypTvQOJGtl6UY0GdjJDl4
	 4ycrqsX644rJz3xH8dVfHhZ9iRbM8lWigkNz5BlHFzcDMIPLi3bWMxRGr5rwFuolwcjml
	 QuIltcwt3O18tl+y0nE4au+dogePMOeGNuaVHEhRv7qllS8rFMkzAhM5zc+LrVwjXOpyN
	 5xxr0F4Vd+/1kEeXILUvnRCI1BcAYjgvqaLlAO1T/5EovF3MatdkD5iYPg+uKjNgFKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59C6606A6B2
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E59C6606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 052FD68D7F; Tue, 22 Dec 2026 09:30:47 +0100 (CET)
Date: Tue, 22 Dec 2026 09:30:47 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Brandon Busacker <bbusacker@micron.com>,
	Jens Axboe <axboe@kernel.dk>, Sagi Grimberg <sagi@grimberg.me>,
	Weidong Zhu <weizhu@fiu.edu>, Chao Shi <coshi036@gmail.com>,
	Sungwoo Kim <iam@sung-woo.kim>, Dave Tian <daveti@purdue.edu>,
	"linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Message-ID: <20261222083047.GA12956@lst.de>
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com> <20261216055909.GB19945@lst.de> <IA4PR08MB791158B094004D5F8B95357BC7D95E2@IA4PR08MB791158.namprd08.prod.outlook.com> <20261218082900.GA12640@lst.de> <ayVVDFmvzpiNP1pr@kbusch-mbp>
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
In-Reply-To: <ayVVDFmvzpiNP1pr@kbusch-mbp>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 18, 2026 at 08:45:16AM -0700, Keith Busch wrote:
> > for a new enough nvme-cli.  I'm not really sure what the right way
> > out is for this, as with containers we could even be mix and matching
> > old and new nvme-cli.
> 
> Why not just always turn ETDAS on in the driver? I understand legacy
> applications won't know to look at the new field to see where the log
> really ends, but is that a problem? I think worst case is the device
> wastes some time generating a log the host doesn't care about.

If that are all the issues always enabling it should be fine, but leaves
me really puzzled why the heck the MI group even came up with this
host behavior supported bit dance.

> > For now the least bad would be to revert support for the new format
> > in nvme-cli and go back to the NVMe-MI working group to come up
> > with a non-broken version of this, which unfortunately will take
> > a lot of time.  Better ideas welcome.
> 
> Oh, so the MI side can toggle this on/off from under us? Sounds racy. If
> kernel owns the feature, we can prevent in-band races from different
> user space programs, but nothing we can do about out-of-band.

That's not what I meant, but now that you mention it, host behavior
support vs out of band MI commands is a minefield.  Urgg.
