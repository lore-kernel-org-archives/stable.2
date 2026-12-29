Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585442;
	b=blM9y3rOGz4zT3Bv6kCCwyU2d1qi7w51At/d84ae8mZAlf7pltxD4rCdKMzdD35AMZCF
	 rTtlBtPz9IkK15TorHI72AjnHzWF1KqtcMIwjhTklED0ejFCEFSJrwwAvneK29CXCGsdB
	 Uk+cQ8bvPFMf68dsximAXeLEJhy+fDuIvUXXqtHJra9DWAHvTRUvE8WF09JTO+NPNfTQG
	 bkoEWpNn4mYITwmwP7ZH+YcrZtCNE4dx11re4VmdGNooX+nwI+kHs1KQ+Df1qwRrdE8UF
	 X7ciOgicvQ+1zlgmmyvPzCer4/B5+RNXoy0KY4rjUY6tdI4p9GE+sjuUjzlxTMGAvgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585442;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date;
	bh=FKIGfxOep1mIdwji95Br31KXZ51wxb5Mw9byBlMJsUQ=;
	b=IzrnDqZSyng922UTKS/sEgUuHgxNCv3f8l8FuTIwHNW/J8NIwKUtY6BiIQkyJagmLVOP
	 1Rpa68rFz8Jhzsi15b9r+7Mlya0WpmVVFZNr2BN8fefyVQ8AbOUWyzrJTBUEvtABQTaKD
	 HZR8MZSB9nJm1Ex+ZTh+2/FMGic/GLqbuDRKrypmYmoOgtDtv3/Tk5PT22f51rVBHBM0y
	 aPliN4Wlzlphz6/92PpbXL0ZkVuPR7F9iq6GC9IMbDDVKNRyzfuaPljdNoP3DVzTiX8dx
	 mxdrBalO5V13wdSdFPLEB0wXlzAxdG6df/EyyqMpVmvRV8WnI9DYijiEGKdSJNuihTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=xGB7zu1o;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9DF5606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 23:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=xGB7zu1o
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id CBC7CC9336; Wed, 30 Dec 2026 08:03:59 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798585439;
	bh=zvs6XwgIT2IUCctj6GlSv05Xb0hU4dSA2XLapHnhlok=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=xGB7zu1ohRsbpNNjQ0qggGdVxaYPEYf1uKdegJe1e4YUdlPwVDLibSTUmDBOUYNDO
	 SK4gtXI3/a4zUwvH5jMVrqQGjHh+2UtCJHQo5ZmHXPamPax1yVszDC3AGmE1SZWkSc
	 UUKgI4bmmvDeWyJnIZMTS3ASN5FqDjkVKtqvBflW7UGIZI3XWuOckLUV4lpLZ87xLg
	 oyjhxLvf6QwAuJcvjJFZHOpecuz5VeeqUenUqCjRIWDBqyGEeE0o7a37UN1w1GpuaF
	 mSV5mbachuZo8YAVLKh7ge/SvxKlVtkPZtg7bR9AhRIVUfHMu6XNKgipzYF5hdg5tc
	 26K8zrC6Bv2RA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Shawn Shao <shawnq1@163.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev, stable@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] fs/ntfs3: preserve hole marker when trimming a run
Message-ID: <20261229-ntfs3-re-hole-marker-1@snowrabbit.org>
In-Reply-To: <179566442733.1993761.672618205872204854@163.com>
References: <179566442733.1993761.672618205872204854@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 30 Dec 2026 08:03:59 +0900 (JST)

Hello,

I ran into this without a crafted volume, and tested your patch on the
ntfs3 master, 1d02cfd37283, with KASAN and lockdep.

The file is a sparse one that ntfs-3g made on a volume whose free space is
single clusters.  ntfs3 then wrote 900 clusters to it, which gave it eight
segments.  For each segment after the first I took a copy of the volume,
punched a hole that begins 20 clusters before the start of the segment and
is 40 clusters long, or ends with the file, and wrote every other cluster
of the hole.

Without the patch, with the hole over the start of the second segment the
writes stopped after 13, and cluster 3 of the volume had data of the file
in it.  With the hole over the start of the fourth, cluster 11, which
belongs to $MFT, was overwritten, and the next mount failed with "mft
corrupted".

With the patch, all 20 writes went through in both cases, the file was
right after them and after a new mount, the bitmap agreed with the runs,
and the boot sector and $MFT were untouched.

One hole more went wrong without the patch: the file was wrong after a new
mount and one cluster had two owners.  With the patch the file was right
there too, and one cluster stayed marked in the bitmap without an owner.
That is another problem, in attr_data_get_block_locked(), and I have sent
a patch for it: "fs/ntfs3: update the segment in which the frame begins".
With both patches all seven holes were fine.  The other four were fine
without either.

Tested-by: Showta Ishizaki <zakinko@snowrabbit.org>

Thanks,
Showta
