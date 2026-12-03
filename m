Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289158;
	b=eDJzpl5gACW5sP3EzdNY6U0iFK+NCEOVbEPmsoXXjKeFPWbZQd/6pTiQcMLVatiYrsl4
	 kFNS6w+7WbKFFCNFeSxpSxulGBsn0xTyk/oFqSPgdmMpGPjLfQ6wx1FbiUkEmDtspszMQ
	 4G50VCODDCrplfxD/Mhy6GsXiSniHJiumjwJYsVz5ivBW99T1XhBd7pSFHGmASyD0mwCj
	 V19acZHDUeOrfyGCPv5FIiZSzH1CCJ10A70gcBmTb7eE7qVTeaxynZVEEugLxjgRb4/ru
	 vErxSZNusYMc8QaAju+QgRtCZQuOovWa7QRBrSNSNAfqrE3RJDSctFjeI9LU6yY8l/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289158;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=CO9DIXJ7Ik9mh1tLxRCD1LahlfNYbdVltbQIobSV/zw=;
	b=MVgrzkndT+WuI3iOTj34PAVi6li/Rtb0mYuIXGFmr/dkMvrfk4poTVWGYztW72CD2VQR
	 buUwqT5hpWaq8kZJQTAl7H0HwULpuqzlpN3GzpmTOXh37e1sKpY64DMJzMgslzm6CfMu4
	 gbGex3HlWeqT3zbR01FUskGZyDSo+e4VbuBhOru47wtaXC+GlnARFgMeCexeRqgxZ/OX4
	 /EqHDv8GobYJE/+INDqGpDt+QhDqas0+y2yijH8Fe06f8nFuusVkqRiXAYUMuvTP2TQhF
	 MZOkG7Y5hmwtsltUuBcqZgupFnoQ1iZ0sq+BEH4C/bBx+eUP759tD+aBjoPfI6nAu2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="r/vdqYNR";
	arc=none smtp.remote-ip=91.218.175.194
Received: from mta0.migadu.com (out-194.mta0.migadu.com [91.218.175.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F30606A33A
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 09:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F30606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r/vdqYNR
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CO9DIXJ7Ik9mh1tLxRCD1LahlfNYbdVltbQIobSV/zw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796289155; v=1; x=1796893955;
 b=r/vdqYNR81sJHFVvBZVrPpDQW7Y7QU6SvPJs3nJWY7ajLeh0895eOwSqTirAi7SgzauSFVlJ
 xJA61NhFNUNjoqv7jYjf2OmR4+MA64c5vkcHW5uQ6tjgefRsKZ3FO4TE/lMhQNCYGnHnQw+Cev/
 hf79NGFE1muMm+rBU3DdB8/w=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ef794125d73a4e09;
	Thu, 03 Dec 2026 09:12:35 +0000
X-Mizu-Trace-ID: ef794125d73a4e09
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 RESEND] ext4: cancel dirty accounting for folios
 without buffers
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203090009.16730-1-zhujia.zj@bytedance.com>
Date: Thu, 3 Dec 2026 17:12:17 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Theodore Ts'o <tytso@mit.edu>,
 Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>,
 Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>,
 Zhang Yi <yizhang089@gmail.com>,
 linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <57BEB77F-5829-43A2-A325-A3B7DE613D27@linux.dev>
References: <20261203090009.16730-1-zhujia.zj@bytedance.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 3, 2026, at 17:00, Jia Zhu <zhujia.zj@bytedance.com> wrote:
>=20
> Since commit cc5095747edf ("ext4: don't BUG if someone dirty pages
> without asking ext4 first"), mpage_prepare_extent_to_map() handles =
dirty
> folios without buffer heads by warning, clearing PG_dirty, and =
skipping
> them. ext4 cannot write these folios because there are no buffer heads =
to
> map and submit.
>=20
> That recovery leaves dirty accounting behind: folio_clear_dirty() =
clears
> PG_dirty but does not undo the accounting charged when the folio was
> dirtied. We have seen this in production as Dirty/nr_dirty staying =
high
> while Writeback/nr_writeback and device write IO stayed near zero, =
with
> many writer tasks blocked in balance_dirty_pages() throttling. Thus =
the
> warning-and-skip recovery can still become a dirty-throttle DoS.
>=20
> Use folio_cancel_dirty() so dropping PG_dirty also cancels the dirty
> accounting. Then cycle the folio through writeback state so the =
generic
> writeback helpers update the xarray DIRTY/TOWRITE tags.
>=20
> Fixes: cc5095747edf ("ext4: don't BUG if someone dirty pages without =
asking ext4 first")
> Cc: stable@vger.kernel.org
> Suggested-by: Zhang Yi <yizhang089@gmail.com>
> Reviewed-by: Jan Kara <jack@suse.cz>
> Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

