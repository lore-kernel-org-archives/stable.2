Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701302;
	b=sNT+2KaAHguZ5s3+qwTW0p6ZaL+SgAN8nym19oFvmbw/o1lhRe1ZMcKuYTbwBPGZZh4z
	 vhEC8iIaS1IBdpHLn/3aN9MQ9uwy+OdgUK5jiMilfZNGog0+A15teLL+NqdbjgEoha2Z1
	 wAPgTU6DfHa6UTszMyiwFHuGIlJxFJmOvkYnd+9dm4kbHRa4qf94Rv5RcPM+9mvTlXT6N
	 nbIqPb6sqY3/6Y9SMO4GqZ3TVcBhGAjIGYpoUCOQa907QowdKhqWqpyKTz8s00BhdYOkT
	 aFa/t4Rh+sZOQt6/PigLvN1H/6RsGLVMLcyDvxY+aS45ezkOpVyYihiapeJKCqsx7ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hIU8a2o1MLF0XjGsYdWZtUxFyhZh2bxmWkOzeyBTLHM=;
	b=zT3hGFNACMC1OMczos7onCXN6zMMr2SPV4GFzfwe6y2n1/wLfg67mZSC5Vsb8pwwJK5y
	 mVu9PXe1sVzKUb0VyM6dwLFtsltYh8v3QElC3dW4/kOKPdd5yTCC3ihSiSqNBEr62lZsq
	 ZOfHQHGFa3VCTOuKQ0CURO4rppCHthlE5yUXhOC5aOdPYWrcG70T6Ifrcg+rn6qkwiO/H
	 jcgIFo2ot78Z1LzUi60bK3tVvHTm3kTydLemUAwBrDI221/3DhNEMdzcCqpPpxX7q2xqs
	 TYB7oHLQEv6MdeX6Jzcvl8mze4hrYZc6QmMxlIdpkleeC64xYG5opgZJafAWKdpHrZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1QRIwbz;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76703606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 03:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76703606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1QRIwbz
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1567977a91.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 19:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701301; x=1797306101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hIU8a2o1MLF0XjGsYdWZtUxFyhZh2bxmWkOzeyBTLHM=;
        b=r1QRIwbzobrnZExm/RCFZHZc9apfP9ACjLcRg1+IXlCuey7fn/5erdTh4ON3Gt4PsI
         1qnzre4MJME0prdRmngjhgfPbJaASwv/CvarKsuWWwUBfQbn+IjK94SYPtLdd4/BYTaH
         YA1cuNEJ/5Uawm6rgYxE+KWj+JC3uXciFyOKiinwyLAA/gCLRguOqcL/DZ1q+eL5EktY
         q+bC5ZVFnItRKNsXoj0D0/ow6i9FKjP972pLOL3DG0myeJkO1HPxE1M8/6xQ6MyOb83i
         BkAUQiw2/KLaUeyMOSpPlh6MIwiwtVccM7Ad4rj3xEMIO1a5bdXCGfpi8/PAunIvNGBQ
         cqVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701301; x=1797306101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hIU8a2o1MLF0XjGsYdWZtUxFyhZh2bxmWkOzeyBTLHM=;
        b=IShY+DGqeI1o2BA2D3FBvEmN3bqpShm5FVtNrOpvsDXQoygkPXopk+YKv8ZvdLKnXd
         CstOLjqhcc+YGslm0MCH604wunciTC4SFnJyhOsefKEnWmSMnJ2rrstxh8ZLGmLbZYnS
         HGyrhjtiYuOttdLIZ6384GOKkk4MVjsWE2TbhnbIOd1yEnZapaP01VZkHzPFQVjucC+I
         23rCSGipj667GMBrtnKrTjCJCFp3z/IHCOfFi1r2UHD7YDxxaJdKIlU5L0vwkCBBapF5
         PEUQ7ewWIAJdwkLLadO9YE0jQnPFta53Q/osSOi1ub1Q1vOCRUVcWKhU1T1rFKmdC4Sw
         vULQ==
X-Forwarded-Encrypted: i=1; AL+hErEv4z6eRKpeInCNs7JJ7yjvAyjQbljzRd/8uPix0v5SShRr0+OoaWFg6iYhcHnSjfQh8WOCSOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/3BkkcWwaIUESkCk1L1I9twY9dN9LNg0NYEbeEx6rsEmIBkFk
	DyvyQlwov/rae0dc+YByae48pd0AGYvyH5xSRfuuSMkxHP/wnlRohom0
X-Gm-Gg: AZFdTZdBAS1V3YEBvz1rZvetS4gvTkND/eIebqhNJXKrn9a3A3y26LLZjj4944ig0k9
	xRpMWg5JLC0vnbgmIbI1+xcnLj+QQI/DTNu+/YJKlriYk+F7fB9KXOeYSQpDFPM2qwvp3qSr2OU
	d+/kGfodqN5aqrmOkIn7ps42I5G6V+0w9HNWuRXfe/HOWvtEtLezXUknOvXsaEXzS1RCU8c/h6p
	e6Im0aLoPVeTxQg8UZs7L4kCza7ToydXM0B3/shDCUcW+KgvDbD4P6Kp4xx4Ef1zoujjFHIb+PF
	EBcQ4EdNmNURK+N/69K6UrcPlubiPyvIV541GcGL7CmcA2m1YAk/wgfm3XhBYL4dbiHDRctDekV
	Bei4qC+9rQJo0CJaIJRXJj0N9BKf73SXK9NHtY2IljPfOq1b4f676d5O8jZl1gGI7mSmYL2wPkN
	9WAYt478usyaehBM3rNtkOPlXwMlbAAAL2IAlV8KcHjE2pfWO73ZwLTzAv/7vfUPqwqte0ZfNa7
	cFIe5d9yE1jkS/d4pN1M3AkdyNk28EbsxUql/KFW1g4wpAbqAGXBpLRSN3thxQDBzMbs7MKkrOe
	Sju0YwgCCXssqCzuKWKmk8P2h63vBrxANRsno6pFiqqfsuRX0eG8nZ3hu6M2IVQBGxqj0HG++4g
	4yyHaVg==
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b5e061c180mr9950694a91.14.1796701300745;
        Mon, 07 Dec 2026 19:41:40 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bbcef1esm1973738a91.0.2026.12.07.19.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:41:40 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com,
	Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] xfs: punch delalloc blocks past EOF before mapping a pNFS layout
Date: Tue,  8 Dec 2026 12:41:33 +0900
Message-ID: <20261208034133.33-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130130206.GA28398@lst.de>
References: <20261126-xfs-pnfs-delalloc-eof-v1-1-509deb79a255@samsung.com> <20261130130206.GA28398@lst.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 02:02:06PM +0100, Christoph Hellwig wrote:
> On Thu, Nov 26, 2026 at 10:45:47AM +0900, Daejun Park via B4 Relay wrote:
> > @@ -192,6 +193,18 @@ xfs_fs_map_blocks(
> >  	if (WARN_ON_ONCE(error))
> >  		goto out_unlock;
> >  
> > +	/*
> > +	 * Writeback stops allocating a delalloc extent once the page it writes
> > +	 * is covered, so speculative preallocation past EOF can stay delalloc.
> > +	 * Delalloc past EOF never holds data. Punch all of it, as
> > +	 * xfs_free_eofblocks() does for preallocated files, so that a layout
> > +	 * never maps it and a LAYOUTCOMMIT never moves EOF over it.
> > +	 */
> > +	if (ip->i_delayed_blks)
> > +		xfs_bmap_punch_delalloc_range(ip, XFS_DATA_FORK,
> > +				round_up(XFS_ISIZE(ip), mp->m_sb.sb_blocksize),
> > +				LLONG_MAX, NULL);
> > +
>
> This is basically a xfs_free_eofblocks.  I think we also should do a
> xfs_inode_clear_eofblocks_tag here, and we also need to do a
> inode_dio_wait to settle i_size after taking the iolock.

Thanks. v2 calls inode_dio_wait() right after taking the iolock in
xfs_fs_map_blocks(). For a preallocated file it also calls
xfs_inode_clear_eofblocks_tag() after the punch, as
xfs_free_eofblocks() does. For other files the tag stays, because
blockgc may still have allocated blocks past EOF to free.

Best regards,
Daejun
