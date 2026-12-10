Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903743;
	b=XiCpGfoNHILCTxt+JmqC2uotyFa+dTOygX5x5BZ39l9ik0R4cb76iqLDG6/gNKW5EpDQ
	 dEvFIrcbZqPKQqzy+obFExeFmWBtndeTIpEk5X2EZjdW8ct5pQAa8lkiqvw6J8TSVY5wc
	 LkJjrA6m6rW1V1HzZ0dPvJwnSP6Mudx246aUGNZ8+VhiCycarfo4PvnrZzvCrRNEneQ6l
	 zb+Hb18cLUgbpJCifHDe85rRIPwKHUw+l8IF5K6TTYuvNsuUHCiZjaVJSezA8bMf1Lgr1
	 WHY0t+93OhfXg4/r1ymdbWPXOrTPOl95MEv5Fgr45A61eXV3ABIT+Zletw6C/HEL8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903743;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=D8a9mtSBPiEfSOGwhsk6qUXXC9HYnuo8Nci0KuP1ngU=;
	b=EjDlyjtGHWP/MDeH0CuYt37bxFpqFwr2ONNAnHFi6j8cXaRiKUj4ouLhIuICb1BH0ZRr
	 JMKmf9TUXLrfBZH1z3vHF1UQEf2TI64j/JNKHvE9ES1sw/Fek5cO4OM04dYwwO9MMvaKF
	 YaVhPuf8gInETP9n9csp2orbJ7exTf0+kQOrAmJcu/xTYFM7FoeD00gmPT/fO6xhzUTjf
	 KNLQYWXGw0LY6AKxcUHx3h5+UnjUTvaCpQ5eCqgTeO+Gi5mflRzNup7X/HLsxn3sHaXq6
	 Ir5nxGcOT8nFcWd5R/HN2xbZ/dwIr7LQBfDRf6INatdCsYhnZ2TnjSKZVXhYGKu5Iug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N2OzRFU7;
	arc=none smtp.remote-ip=95.215.58.240
Received: from mta1.migadu.com (out-240.mta1.migadu.com [95.215.58.240])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3C3606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D3C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N2OzRFU7
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zYz3y9fozTnbJvdWSzePyLNuAmcJCVC0wFVTEIUjpjY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796903740; v=1; x=1797508540;
 b=N2OzRFU7ijzMbt0th0zV1lg6Sd/+kf9EQtWuT+WAR3RJ5mfQBos8EFqF4jeyMRlxSYVXZRpc
 o7ulH8t8EPGdGk3Hl0gd9DmFB4hS18tdrG2ojynRTtFwPUBzVTvkZpzhY1Nii6IS0k+fKsdJ8uv
 TK5d6i8E9catSxe1zHgQtPfI=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 19fe10f27373307e;
	Thu, 10 Dec 2026 11:55:32 +0000
X-Mizu-Trace-ID: 19fe10f27373307e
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
Subject: Re: [PATCH] hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode
 tracepoint
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210111950.852198-1-studyjinhuang@gmail.com>
Date: Thu, 10 Dec 2026 19:55:16 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Christian Brauner <brauner@kernel.org>,
 linux-mm@kvack.org,
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <EC7F5601-8F53-45C9-9F1E-7531EB0048F8@linux.dev>
References: <20261210111950.852198-1-studyjinhuang@gmail.com>
To: Jin Huang <studyjinhuang@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 19:19, Jin Huang <studyjinhuang@gmail.com> wrote:
>=20
> If security_inode_alloc() fails in inode_init_always(), e.g. because
> the LSM inode blob cannot be allocated, alloc_inode() passes the inode
> straight to ->destroy_inode().  hugetlbfs_destroy_inode() then emits
> the hugetlbfs_destroy_inode event, which records i_mode, but nothing
> has set i_mode yet: hugetlbfs_get_inode() sets it only after
> new_inode() returns, and inode_init_always() does not reset it.  The
> event thus reports the mode of the hugetlbfs inode that last used the
> slab object, next to ino 0:
>=20
>  hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size 0 nlink 1 =
...
>=20
> Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.
>=20
> Fixes: 014ad7c42a69 ("hugetlbfs: use tracepoints in hugetlbfs =
functions.")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: =
https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aae02fc
> Cc: stable@vger.kernel.org

When to Add Cc: stable?

Must fix a real and critical bug: For example, causing oops, hangs, data
corruption, genuine security issues, build errors, or hardware quirks,
among others.

This fix doesn't meet the requirements for CC Stable since it's just a =
debug
info.

> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
> ---
>=20
> Reproduced on 07aa4b02beee without kernel changes (x86_64 virtme-ng
> guest, Landlock enabled, slab_nomerge): after hugetlbfs inodes of mode
> 0751 are freed, failslab fails the next lsm_inode_cache allocation of
> the test task (cache-filter, task-filter, ignore-gfp-wait=3DN), so the
> following file creation fails with ENOSPC.  The event reported
> "ino 0 mode 0100751" without this patch and "ino 0 mode 00" with it.
> The normal create/remove path still records the right modes, and the
> hugetlb mm selftests and the memfd hugetlbfs tests pass.
>=20
> On this path the event also records stale seals.  "hugetlbfs: zero all
> hugetlbfs-specific fields of new inodes" [1], now in mm-unstable, =
fixes
> those but leaves i_mode stale.  Both patches add a line at the same =
spot
> in hugetlbfs_alloc_inode(); with both lines kept, the same test on
> mm-unstable reports "ino 0 mode 00 ... seals 0".
>=20
> [1] =
https://lore.kernel.org/20261208-hugetlb_fixes_2-v3-22-c58829b0625c@kernel=
.org
>=20
> Tool use: the analysis of the report, the fix, this changelog and the
> tests above were done with an AI coding assistant (Claude Opus 5.5 in
> Claude Code).

Using AI tools is not a problem at all. Please make sure to check this =
before
sending it.

>=20
> fs/hugetlbfs/inode.c | 1 +
> 1 file changed, 1 insertion(+)
>=20
> diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
> index f83c85caf874..7425aa662390 100644
> --- a/fs/hugetlbfs/inode.c
> +++ b/fs/hugetlbfs/inode.c
> @@ -1194,6 +1194,7 @@ static struct inode =
*hugetlbfs_alloc_inode(struct super_block *sb)
> 		hugetlbfs_inc_free_inodes(sbinfo);
> 		return NULL;
> 	}
> + 	p->vfs_inode.i_mode =3D 0;

LGTM.

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

> 	return &p->vfs_inode;
> }
>=20
> --=20
> 2.43.0
>=20

