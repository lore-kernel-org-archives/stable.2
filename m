Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582546;
	b=W+qT/fcIi0usdwFVbMk29QDnmfXR6aZ2r4RBcLa6V2ySviRyfldHPonvZO6Zq9qQL0KS
	 uuw07/quR0JLTXqtI7k5aJZdaEiK1OTRxTmI/HXS3uqDaY0kpKfPR6w18zW0pnu8aiX7U
	 1SFeMAONQ208zERZ7H2jgJwbDNKlXjjrxLVTty44W+8DVM/PXLInjSZVBtJCpr3WuNOKL
	 yFRVQf0bNN2ZbIOS1vTpqJCIKlrY4m9bhiJEKK4jQ7XlEJBKEMLQZ5y8GLXYGCNjoZuqH
	 1EI8cPPcgTb27qrlqc5KKWAPtEmw0QelZCwPeoRqInY82AdkhZGreIaCFDdh7Bw1sgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582546;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=jB86znh0ucxiom9Wh/LcJCdTFpAlj8fSTGOWgicP9r4=;
	b=h8YGZBlrTMox3aew8ChPKRXX1yT1Xz2umlcJroABWv8BIY105Yu0ZAEbLMJaa5mC28p1
	 pZPj2BTBiraPJnSNCgmF8P++wV30a8Gw0/f3DeoIm0GvfGbBFlCirKmEHSvu1Z/SPUfY1
	 BDompoFLB+qj6FMbaHFhc75ZgpLvxcLf9yWvuo7bDvmQ7gubb3GLtN4wk7ynNlvXlwXw9
	 p+cEIVUFldpv2PO+AslwC/rlhzagqJinRLO6ql+aNXHVjt9lv8zED8whTj6kKckM+rOc2
	 FVIYWkyVY0gCYU1Gepc4nKPfAIjCxKMidPz18nN113Pw0UkF39qzQ0sSrXbpJVgjI1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1834606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1834606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5590768D1C; Fri, 18 Dec 2026 09:29:00 +0100 (CET)
Date: Fri, 18 Dec 2026 09:29:00 +0100
From: Christoph Hellwig <hch@lst.de>
To: Brandon Busacker <bbusacker@micron.com>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Sagi Grimberg <sagi@grimberg.me>,
	Weidong Zhu <weizhu@fiu.edu>, Chao Shi <coshi036@gmail.com>,
	Sungwoo Kim <iam@sung-woo.kim>, Dave Tian <daveti@purdue.edu>,
	"linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Message-ID: <20261218082900.GA12640@lst.de>
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com> <20261216055909.GB19945@lst.de> <IA4PR08MB791158B094004D5F8B95357BC7D95E2@IA4PR08MB791158.namprd08.prod.outlook.com>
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
In-Reply-To: <IA4PR08MB791158B094004D5F8B95357BC7D95E2@IA4PR08MB791158.namprd08.prod.outlook.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 16, 2026 at 07:01:46PM +0000, Brandon Busacker wrote:
> I went back through NVMe Base 2.1. I don't have the TP history, so this
> is from the spec text. ETDAS (Host Behavior Support byte 1, Figure 407)
> says the host supports Telemetry Data Area 4. Only then may a controller
> that sets DA4S (LPA bit 6) populate DA4. The reason it's a host behavior
> bit looks like log sizing. DA4's last block is a 32-bit field (bytes
> 19:16 of the telemetry header), while DA1-3 are 16-bit. The spec has the
> host size the log from DA3's last block when ETDAS is 0 and from DA4's
> when it's 1 (5.1.12.1.8 and .9). So a host that doesn't know about DA4
> never gets an extra-large log or a different size calculation. That's
> the same kind of host-side handshake as ACRE and LBAFEE next to it. The
> telemetry theory of operation (8.1.27) also lists setting ETDAS as the
> host's step 2.

Ok, this is another of these issues where the spec people have the
misguided idea that "the host" is a monolithic entity.  I've been
banging the drum in the main technical working group about this a
lot, but my time / reach doesn't extend to the MI working group,
where I think this was specified.

This is a bit annoying as the entity that needs to understand the
new format is nvme-cli in our case, and we'd need to set the bit
for a new enough nvme-cli.  I'm not really sure what the right way
out is for this, as with containers we could even be mix and matching
old and new nvme-cli.

For now the least bad would be to revert support for the new format
in nvme-cli and go back to the NVMe-MI working group to come up
with a non-broken version of this, which unfortunately will take
a lot of time.  Better ideas welcome.

