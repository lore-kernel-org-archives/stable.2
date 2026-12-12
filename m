Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057714;
	b=v9w8fb2Je0e75M0XkwnnuPKApLXHln/kRZWvYgOX4i0yO+Z3E58l847d6k7WwO8paPni
	 pi/Mt3NNJNucALvsjNNmmjE3QYRTAiU0jeaMrHJ3r9RIGyFtX6HolZU4RhkEKxuurMLaz
	 mDDemRaUdtF3tPVsRskP8Ekjsl24oEZzUVLKQNMrvhFkpLU1ALQozFvunFO3bJeT7WhvP
	 fXDI3ny+DShlyzWQU+fbdmGFdsz+m/V/PAMZO5gTrJm70lvqMwJLTCjyoZV3n+G7/bL6b
	 dKzwWLj6rxwCR/5H79Vv3j6dlIQGYhQZKiyLRK3D8A8OUgVhCfSH8/qZe8CV2oEQj5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057714;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=VRsT9JCXCfhtNZF/6H7YWEXQ7XeJPRzIIwj4wRbwSwQ=;
	b=TeSvRBy89MGpfQlJliaRRYzSPx+dBSy5Mcdmofxx1Xsr/xmGi76fVDDoDmgsXsNeKWRz
	 SoxcVqR0+yhoOLId/2nrUjiO6CRrAVzQ76OMVWKmA14fPXKDuvpUNKzM0L20oq1QPN18z
	 9CLRMBoH+oBwXjB4gYUXfTrZsQsFUIXiycrwMD3HIkidYvyKEWvDgTbb+K7e8bxu+6Atp
	 P12+ALTgaCln+05Xqfogd1zh05/0Xr+WqNFtdtdvon5bNX/wf49hJLK+tX4Ce2AQePGRx
	 knqz4owp7hHcy9DctFnrvp7M+gry9F+bI6p7XZVg1NzPpqYQwV54vpds/JTZtAbZwXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CVVTR1GZ;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958E9606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CVVTR1GZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=VRsT9JCXCfhtNZF/6H7YWEXQ7XeJPRzIIwj4wRbwSwQ=;
	b=CVVTR1GZkXr54LB00OzjzZJBKyeNMxIpM09g+gjcb7MZe3ltXTfjt9tLQLAM//
	JJOhgtFmubzN6rMw6S7KHIsOhbt4uLSLwxYGY26fA8Rbo+bbX99XZKvAFCAm1TKN
	x0magFf0vkDVxPdUQecN8cC+r7YHqA8elMnRtzYLYx8dw=
Received: from [IPV6:2409:8900:1a93:1297:e020:1c88:87f9:8bec] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnj26K7BxrdKqOLQ--.3160S2;
	Sat, 12 Dec 2026 14:41:15 +0800 (CST)
Message-ID: <767d5f37-0f70-4ce5-ad60-34958484311c@163.com>
Date: Sat, 12 Dec 2026 14:41:14 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/6] ntfs: compressed write fixes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgCnj26K7BxrdKqOLQ--.3160S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ar4kJw1UJFyUZr4xCr48JFb_yoW7Ar18pr
	W3Kr9xtr1kGFnrtwsayw4xKr1Svw4rJ343Xry3tw1fZFn8ur4IqFy8Kr1kZFWjyrWFg3WD
	Zw45Za4xWryqvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRS38OUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Q1AC2sc7I0sLgAA37



在 2026/12/12 06:31, Ernest Borowski via B4 Relay 写道:
> Writing to a compressed file on a volume whose free space is fragmented
> overwrote other files, directory index blocks and MFT records.
> ntfs_write_cb() asked for one contiguous run, got a shorter one, and
> still wrote the whole compression block there (patch 1). Testing
> patch 1 found two more bugs. Files could not be created in a compressed
> directory (patch 2), and an extending write read the pages past
> the initialized size out of the compressed data and failed with -EIO
> (patch 3).
> 
> Patches 4 to 6 fix the accounting and the error paths of ntfs_write_cb()
> and of hole punches. Compressed writes allocated as if they consumed
> a delayed allocation reservation, which dropped other files'
> reservations and let their writeback fail with -ENOSPC. A failure after
> the old compression block was punched lost the block. A hole punch whose
> mapping pairs could not be written left the hole in the in-memory
> runlist only, so the range read as zeroes until the inode was read from
> disk again. This hit fallocate(FALLOC_FL_PUNCH_HOLE) and compressed
> writes of zeroes alike.
> 
> The reproducers are in https://github.com/xerrni/linux-ntfs:
> tests/ntfs_compressed_frag_write.sh, tests/ntfs_compressed_dir.sh,
> tests/ntfs_compressed_stages.sh, tests/ntfs_compressed_write_errors.sh
> and tests/ntfs_punch_hole_errors.sh.
> 
> They fail on ntfs-next. With this series all five pass on a kernel with
> KASAN, lockdep and UBSAN, with 512-byte and 4 KiB clusters, and the hole
> punch also with 16 KiB and 64 KiB clusters. They cover
> the fragmented-volume write (kernel driver alone, and appending
> to a file ntfs-3g created), operations in a compressed directory,
> a buffered write that holds the free space next to a compressed write,
> and allocation failures injected with fail-nth at every fault site
> of a compressed overwrite, a compressed write of zeroes and a hole
> punch. The files read back intact in ntfs, ntfs-3g and ntfs3, and ntfsck
> -n reports no errors. The one check that still fails is the dmesg check
> in ntfs_compressed_frag_write.sh. Reading the files back in ntfs3 hits
> a double unlock in ntfs3's ntfs_readdir(). [1] fixes that bug and is now
> in vfs.fixes.
> 
> This series and v9 of my delalloc series [2] each apply to ntfs-next and
> merge without conflicts, but the merged tree does not build.
> Patch 6 removes ntfs_rl_punch_hole(), which patch 8 of the delalloc
> series calls. I will rebase whichever of the two goes in second.
> 
> [1] https://lore.kernel.org/all/tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com/
> [2] https://lore.kernel.org/all/20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me/
> 
> ---
> Changes in v3:
> - Patch 1: each run gets its own bio, and the bios are chained and
>    submitted before a single wait instead of a wait after each run. All
>    five reproducers give the same results as in v2.
> - Link to v2: https://patch.msgid.link/20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me
> 
> Changes in v2:
> - Patch 3: check the sizes before the two GFP_NOFS allocations and
>    return zeroes when a read is entirely past the initialized size,
>    so that path cannot fail with -ENOMEM.
> - Patch 4: unchanged. Baolin Liu's large folio series has the same
>    change, and he will drop it from his v2.
> - Patch 5: the replacement is now a helper,
>    ntfs_attr_replace_clusters(), which punches with a new variant
>    of ntfs_rl_punch_hole() that keeps the old runlist intact
>    for the caller, so the runlist is no longer copied. It passes
>    ni->runlist.count instead of counting the runs (Hyunchul Lee).
>    It returns -EIO, as before, if the runlist is missing or the first vcn
>    of the range is not in it.
> - New patch 6: ntfs_non_resident_attr_punch_hole() uses the same helper
>    (Hyunchul Lee). New reproducer: tests/ntfs_punch_hole_errors.sh.
> - Not tested: the error path where the old mapping pairs cannot
>    be written back either.
> - Link to v1: https://patch.msgid.link/20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me
> 
> ---
> Ernest Borowski (6):
>        ntfs: allocate and write a compression block run by run
>        ntfs: allow index root resizes in compressed directories
>        ntfs: read pages past the initialized size of a compressed file as zeroes
>        ntfs: do not consume delalloc reservations for compressed writes
>        ntfs: keep the old compression block until the new one is in place
>        ntfs: restore the runlist when a hole punch cannot be written
> 
>   fs/ntfs/attrib.c   | 145 +++++++++++++++++++++++++++-----------
>   fs/ntfs/attrib.h   |   2 +
>   fs/ntfs/compress.c | 200 ++++++++++++++++++++++++++++++++++++-----------------
>   fs/ntfs/runlist.c  |  22 ++++--
>   fs/ntfs/runlist.h  |   6 +-
>   5 files changed, 262 insertions(+), 113 deletions(-)
> ---
> base-commit: 188f19c76d418eae9e2f6064ec24f91fbf9aa786
> change-id: 20261121-b4-ntfs-compress-fix-2e6f17734027
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

Hi Ernest,
    Aside from the issues Sashiko pointed out on patches 1 and 5, I have
not found any other issues in this series.
    I have sent Reviewed-by/Tested-by on patches 2 to 4, and will review
  and test patches 1, 5, and 6 again in v4.

Thanks,
Baolin.

