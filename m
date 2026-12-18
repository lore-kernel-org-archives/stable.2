Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584078;
	b=GN2NqLsA00jOZiFi8cdS2U+OokaMrraoo02r32NqDv0qCK0tgMsgdYMCt3/hxF79jCQf
	 n5QUnFDUcJfM1A499VLPgvIc41SbWjrMvg8lXQ5y9cwkFQipRB6qhNAKXRKk3aJaBdNk6
	 D3Nayz6ieQdiUfBI+ua9kveQiF1yWS9hi7nb49XRjeMittee8Pt6kOSI9exjPyvypvdgy
	 BgyhSxPE/HsUgelNJaCM4KlU3JjE6mFWAdA5nQkz+H5kZuXBJu0W9mw5P/myccTC4L77K
	 bSKkrQX+p9or4R6jHzkeUM4fkGUbmY773KeFnGXJFhotzEwW/upw+sfrDebo1rnqH/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wWc+AwBZOpXr5Jero/mHCDnDCjd369q/hP61OAAuhLI=;
	b=44Lo/zf9/o/ivVWD1QNWhpeC9l2jDSlf6Q8KkX9m3il4isOTz/X0peMqplxMOF9GRRTQ
	 M6c1OuL7FY/0hRRUc3fbDX+j6SVakxQdjR4dJ8+uQLRntfrPmqO9nGQFQmmOm2BdNx0TI
	 ZRYc1yBrTOIyiki8jZ1FbM4jCq0ooX4d0ih9G1us5y0N+ky/F0O6YQhvwvREXZWJ9zARL
	 yXvRSllyYnucr1IvcVGOPAGIIdrbfdexvThbIrjIPp+s49IQ3Wc/LlRQYDKkobSftbmF8
	 gqFX0h219tI5wO1J7PopPb68YrUfMsg+4gvo17Bwv5WejkhAUYvXYR5Qp9xqv6Q8Lyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycLbwPjh;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CA7606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CA7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycLbwPjh
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce13ae177a4so164465a12.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584078; x=1798188878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wWc+AwBZOpXr5Jero/mHCDnDCjd369q/hP61OAAuhLI=;
        b=ycLbwPjhn+RNYWLbitqNLd1KjlFFfrjoiNknIZ3wO8iuNvcDV7fJFaxZkz1fEXsg+H
         M8KwzoixuIJUVUI+AEhfULO54zmpAbCu/cicUOxjVHpOHSOj1o9lpIm4sDJs+eOlMiRn
         uoIBNzOS++E1d7sFd4xianu7V6FvJ1sfbOU6NxRZrknyQISSIKm6E2sZp2FbNZky2jKj
         s8I2kxFWIS+PLRkOUBHeXLjuy6b3zFi0I5PeYhG07I0SDbj06eeFFmrQTgT0M0E0Lbrf
         Ca5b5osy8NTUFhuc3EjfG0+b7ihkg0UiFo1UJI0YFAbUI0hT4/SfTOuQ1cJb9MOmAuJ+
         psAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584078; x=1798188878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wWc+AwBZOpXr5Jero/mHCDnDCjd369q/hP61OAAuhLI=;
        b=25/IamI7KsEnWw0chxi5CUYIoqE0YdtcKeAUrIbsXre7Di/79x1UwFxj3h7G5ir0x6
         ggLQNF5B+64mAsDm0c35XEhLSjtA6tmaINbNVSEYU4V8RegdNm5dbriQkj0eq27ngbh/
         I4MbFVLgaFF0Xgs24TfiQq/K/K6U4ooLMj7JRusK7z6x0+gcxvOkUzVVz+oZGz5MN09w
         cAVvPDW4SWktyQ+Ks1xia8hjyrVSB4fZeA6X3mXZ4RMuBrXDTMjfuore4icqWnD1b/TX
         Cq84tp3wrJe9wBk5SmSWJI67vgJlB2n6cd+QHtu5EVa32ybPz6MNVjHo8sWXL910dUKe
         Xdew==
X-Forwarded-Encrypted: i=1; AL+hErHrJ2Et0SxFREbXNrS2yhSduH/xdqcX4NyR0oRHJ/Gd/xlUCRSTOei3f0agxyaQtyGschnn5TQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA6V53lV0UwLvPPKI/fBQj/kw3fGoaoUYJsh5019nzh8grEkq0
	FE4JYoO2jqHieLXlouCIm+ctgWluKxvyaMppnUrTOsMkzg/+jkbkT1oW
X-Gm-Gg: AZFdTZcDs+ST69LuXJ0PFu43dtZ/Y4TXLZGRrGmngF4ZYqPvtQXVt/k+h/JD0tQIaWW
	QCg3yY/Q9xnrYn5+6HksqBaZx51pvbtZ9rEiSVO1UF0pil1vH8bgMPwo+uAjPozN0yASsN8gYuW
	o1xMS2TUHB14SbtKr/JIsWgnjPGmOIkcye6qyPXt4T64HQW0uxv6kp/KmkMoesMNRXqqAQ2b+8s
	SYJ23d6BOkCtrXUc4zU6+6EZnUdCP2IIy3loCKMuoMXpiro39phUxn0O3fsMQvK+waz4Bh5JccX
	juXDLcIXmKZO9dBxkWVO6n1jtWakW9I1fMIkTQQVe9ZUqfx8rEXaum1jZgYCEtb5Rc7tN39E3+6
	7s8I2LzKKSHCIgGaVECnT2Mw17KMAn79aTt5mQBD8PpgFNRl3lJgh9LYFz2zEFq01Nu9BOoVPCC
	QfbqROLA5svtp3SkeP6QZHuFGPSspTxgQhtWvidIpr9r6etVNySRvCbycrhV1NkwmAJuDgpKgJA
	QOY2WsfuZxPtDd/rHlUVOAniCm61EGwbn9QYzq8XduxFklcIjYY4pvB5weHrcvG6SiqQSbNQCmY
	3bF9M6wAW5EG6yOy4R3YE5NLSzNeTr7n+xL3g0m8aqv7xcsKAhZ9Vu3zUbixTzuF2OKKQ478LyB
	aT7DVFcxu2j2ByHsUG/60jJTHPUd4Dkm6tZjN
X-Received: by 2002:a05:6a20:c52f:b0:425:4c44:ee98 with SMTP id adf61e73a8af0-429e79aa87fmr5778466637.1.1797584077745;
        Fri, 18 Dec 2026 00:54:37 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm8298985a12.23.2026.12.18.00.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:54:37 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvme-loop: set dma_alignment from the namespace backend
Date: Fri, 18 Dec 2026 16:54:17 +0800
Message-ID: <20261218085417.5084-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218075851.GA12127@lst.de>
References: <20261218075851.GA12127@lst.de>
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

On Fri, Dec 18, 2026 at 08:58:51AM +0100, Christoph Hellwig wrote:
> Multiple issues here.  One is that we should not add infrastructure to
> the nvme host code that is not backed by the spec just for nvme-loop.
> So if the backend has a higher DMA alignmen requirement than the dword
> requirement in NVMe, we should just refused direct I/O in nvmet, either
> entirely, or on a per-I/O basis if that helps.

OK, v2 leaves the host alone. nvmet records the memory alignment the
backend needs and checks the data of each read and write against it.
A command that doesn't meet it skips direct I/O. Per I/O, so aligned
commands still use direct I/O.

For a file, that command uses buffered I/O, as nfsd does for writes it
can't align. A block device has no buffered path in nvmet, so there I
would copy the data through pages that nvmet allocates. Or would you
rather fail such commands?

> > +static unsigned int nvmet_file_dma_alignment(struct nvmet_ns *ns)
> > +{
> > +	struct block_device *sb_bdev = ns->file->f_mapping->host->i_sb->s_bdev;
> [...]
> > +	if (sb_bdev)
> > +		return bdev_dma_alignment(sb_bdev);
> > +	return 0;
>
> Also duplicates of this code need to stop.  Please add a dumb
> generic STATX_DIOALIGN and wire it up to all the simple block based
> file systems instead of poking into file system internals here.

Will do. A helper reports the limits of sb->s_bdev: the DMA alignment
for memory and the logical block size for the file offset. With
__blockdev_direct_IO() both are the logical block size, as it checks
memory against that too. Of the simple file systems, ten do direct I/O
and don't report STATX_DIOALIGN yet: affs, exfat, ext2, fat, hfs,
hfsplus, jfs, nilfs2, ntfs3 and udf.

I'll send that to linux-fsdevel first. nvmet v2 goes on top of it and
only asks for STATX_DIOALIGN.

Chung-Wei
