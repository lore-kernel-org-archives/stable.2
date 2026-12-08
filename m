Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755758;
	b=lRDycmP9o7N7OvdkI8C4+s6dZWbJ0D3eMUVrmj/O2b2rdAr42B/GYiUjBBrqlY5e6+f5
	 8mzef19FJuo0cfQ8/62G85tGmJSeyA2SF7XepQNbo/1WAch2akAluj10iaXg7uGFtYhKe
	 /cvDw0eupuMDxQ0ZRcMUQPubX3LCoDjWBRp6Ky2RXztT8dRwUBpY2jK9w48QPzqvAD7Ah
	 ev5Zjp0kDqAa8tnb/ykeAkVEY6ldSQHwDTCZxw3C1X6AUWryeSZhw4jFy0UoPlwV07NF6
	 pr5j/Pkh7+d3rY1XKt9eYQ6PKWHR0ynky1vwZWOjgud8qyHvhTY+MLzxoUBS+Aai2QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755758;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bNZpAbVfpoRiaWYka0d60DzZQ0DIZO+3BlM1p4GLtjc=;
	b=mVFwVNZVn4WbQQMSQ6lJwHce/RtmKT37/K+DxS68G7knnPtvcOkk2oTvFgQdVYYoCkSJ
	 yznIpZ+cw1TNUEPw3U5yIkFHt1pyTzWR0jwoUrMLE4BQdjF2jlBjAx1zQ7hEPEGfh5fP4
	 QGqFhvYC+iqMNoYjYZoPAhL5uFx4ZEj0SvTZWPR00fCmla7aZIhtblHkDjjiAdhe+U067
	 OJ4gu8mr4dCPb6wy0SQUqudAZO/wCI0Qm9WPWsldknMlue9j2lYbU96BO91BJm760BpmG
	 STKKyyEnVdCw/iYU+kb3/siiO600q2V4xp6LRFFw0Q43oS1yvPlgHgdxslasxnuE6JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=f89Zchcn;
	arc=none smtp.remote-ip=79.135.106.97
Received: from mail-10697.protonmail.ch (mail-10697.protonmail.ch [79.135.106.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A2A606A33F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A2A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=f89Zchcn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796755754; x=1797014954;
	bh=bNZpAbVfpoRiaWYka0d60DzZQ0DIZO+3BlM1p4GLtjc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=f89ZchcnVG41SEiXsCQ5waH/HuGUK3+lA6RR/k5kBN7hdzRAeL70WZrEAvKEA1EvE
	 FpGnk8ewR6T8JgXvYeUDOu4RwfAv1ODbuJLv5Km6jQU4bJkHLIbFTYsaeA+efQ7swz
	 wWWZZFGn16s6cYLEQNLd82RdGQvF76eMtrpSAr1UOXSOtB/uPQVYWR8yTBScHIufGL
	 MVVb6FZqfoF6I+A+hf+u4eIs4nLezDKOMy/6CLLz/YY4dPbv3iZ8YcHEqnfZYmPosF
	 cVzKDrRoKcTYiqXeYhoViTq/ltYb1vO3ccUX8ngqqFBSny5adWRsU+0Q0pGaubDFHn
	 Ryg81yPLh/xAw==
Date: Tue, 08 Dec 2026 18:49:07 +0000
To: Qu Wenruo <wqu@suse.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Filipe Manana <fdmanana@suse.com>, stable@vger.kernel.org
Subject: Re: [PATCH v4] btrfs: do not split COW direct writes at old extent boundaries
Message-ID: <179675574146.3153615.12580142480486620272.b4-reply@b4>
In-Reply-To: <c90320a4-8427-423d-a0f8-f9bb28df6122@suse.com>
References: <20261208-btrfs-cow-dio-extent-split-v4-1-8da2b58f78dd@proton.me> <c90320a4-8427-423d-a0f8-f9bb28df6122@suse.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: ef56ffa5ee943f72c357ca46e3f6cdbebd5a2f24
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Qu,

Thanks, v5 addresses all three points.

The cap at the previous allocation length is gone. When free space
is fragmented into 4 KiB holes, a 128 MiB rewrite now takes 0.21-0.25 s
instead of 0.18-0.19 s.

The comment is cut to its first paragraph, plus a short comment
at the PREALLOC check.

Compressed extents later in the range no longer stop the mapping.
v4 stopped there to match the existing fallback, which is needed because
a read must decompress the whole extent. A direct write replaces whole
blocks and needs no read. I also dropped the inline check, since
the walk only sees extents after the first one and the tree checker only
allows an inline extent at offset 0. A new test rewrites alternating
uncompressed and compressed chunks with one direct write. v4 left
30 compressed extents, while v5 leaves none.

Your example starts on a compressed extent, so it still falls back
to buffered IO. The compressed-extent check in btrfs_dio_iomap_begin()
runs before the COW path, for both reads and writes. Letting a COW write
start on a compressed extent would be a separate patch, which I can send
as a follow-up if you want.

Thanks,
Ernest

