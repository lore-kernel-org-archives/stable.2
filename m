Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487184;
	b=G8xSKnfCFz5Er9vJrzrLLi9oAR3Q2cZJP+Ok6v0zpnRvYT16GiA+GxlipodPo2ex95XE
	 F6dmGV4M+zuDfMLAlREhmgE/jbjzBGCEmwyewswHvqdVoMxYn9eNpXh7ilzcDNU7ZRUGt
	 VcQgXBQIjCKmJGQC6cjNUZPFlYMNOleLFRRkKfmuDR9GBV/Lk43fAQPl6RpQXEA2pSPKi
	 tfGvor24xt5Q65EfYnB3wiXGRh4nUVZSoWLbpj11CMXr5xDRwaiwIjWp68fDHUgZDt2OB
	 G7VRFzXlWHBzrCG/04ahY9qUcHhE84+HN3w8/3RSo8k/8YG/SxHE0dqJZIhrY5JwDhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487184;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dpVepoWKQRN5yOflS/ThWMVDiQULtuyKKpnQEYMvdnI=;
	b=5T4XXguTNZfKYV9bQ9M0PDYgzI91YnMUHpwQmTH+B9JMr/Ubz2wxg/QyA3Jng7H4lgmr
	 t55BR2xJPWoQCsUZDb5m7rcK1b+KE3oI+JaEhkECWNbLxLUcLqIR/rspxD12cquQcL795
	 xyUBEIY2CFSEG6cgwargCshi1hTonIKY1t3xC4jaog932wVLmL59fcsBssv5FGx3vgdOf
	 FVHKVHx3Es3kxqaPX3Ef05UD+6yltNUimo8fJr5akaT4n53F4TabqP00lGzsxSzlWyzLR
	 64Nzp26tdRda57eRb5s2mSDsZ/oF62C0lVGd6LSGnkcZYU45rUj9PLScB8hKRvMeaDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UmwZKu2u;
	arc=none smtp.remote-ip=95.215.58.221
Received: from mta1.migadu.com (out-221.mta1.migadu.com [95.215.58.221])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C33606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C33606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UmwZKu2u
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dpVepoWKQRN5yOflS/ThWMVDiQULtuyKKpnQEYMvdnI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797487176; v=1; x=1798091976;
 b=UmwZKu2uldUiZpawFavcVRrm31i+6X1o47lUtzJ+wmpIel05k3dl2cMb1YLJlWVPbbfw+aoP
 nO0YJEYQv3NznHyZxjoc7dzDXjzrcYDfXAkzPZTHFQbWRD8eqvNkdCggmetBu1IJ/ZnuSGTo2qu
 pb/mOujIOP601A3+Hth0lxK4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bbcfe6a6e2689cd9;
	Thu, 17 Dec 2026 05:59:36 +0000
X-Mizu-Trace-ID: bbcfe6a6e2689cd9
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 05:58:28 GMT
Message-ID: <179748683266.1226721.93140235968984963@linux.dev>
From: Lingxing Guo <lingxing.guo@linux.dev>
To: Jan Kara <jack@suse.cz>
Cc: Theodore Ts'o <tytso@mit.edu>,
 Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>,
 Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Harshad Shirwadkar <harshadshirwadkar@gmail.com>,
 Lingxing Guo <lingxing.guo@linux.dev>,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5] ext4: reject fast commits for non-extent inodes
In-Reply-To: <zkfiit5inyyizso5pxrqalxzwb5r6nzjtmbgn7fg2jxizm7sia@ksidh4dnzpkn>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261210085302.1836366-1-lingxing.guo@linux.dev>
 <zkfiit5inyyizso5pxrqalxzwb5r6nzjtmbgn7fg2jxizm7sia@ksidh4dnzpkn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi Jan,

Thanks for the review.

I agree that ext4_fc_replay_add_range() should check EXT4_INODE_EXTENTS
and return an error if the inode doesn't use extents. I'll add that
check and explain the restriction in the commit message. I'll also
look at ext4_fc_replay_del_range(), which calls ext4_ext_remove_space().

For the helper, how about ext4_fc_inode_format_supported()? We also
use it for inode and create tracking.

> Why is indirect block based inode making fs fastcommit ineligible here?

Even if the block mappings haven't changed, replaying an INODE record
can reach ext4_find_extent() without an ADD_RANGE record.

If ext4_iget() finds the existing inode, ext4_fc_replay_inode() calls
ext4_ext_clear_bb(). Later it calls ext4_ext_replay_set_iblocks() for
non-inline inodes. Both paths skip inline data but assume the remaining
inodes use extents.

That's why I'd keep the check in ext4_fc_track_inode() for indirect
files. I'll make this explicit in the commit message.

> Why indirect block based directories make fs ineligible as well?

You're right that we don't track directory block allocations directly.
The case I had in mind is a newly created inline directory on a
filesystem without extents. It can be queued for CREAT while still
inline, then switch to indirect blocks before we take the snapshot.

ext4_fc_commit_dentry_updates() writes an INODE record before the CREAT
record, even if the directory isn't on the regular inode queue. So the
format check at create time alone doesn't cover that conversion.

I agree that forcing a full commit for every indirect directory update
seems too broad. One option is to keep the directory early returns in
ext4_fc_track_inode() and ext4_fc_track_range() and check the directory
format in ext4_fc_snapshot_inode(). That also covers create-only inodes
while journal updates are locked. We could then fall back to a full
commit if the directory being snapshotted has switched to indirect
blocks.

Would that be a reasonable place to handle the conversion?

Thanks,
Lingxing
