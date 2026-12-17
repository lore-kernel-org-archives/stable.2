Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498697;
	b=lsxtKo99mn6vsVVGeCzWv1Hrt1Nm8Z6Doi4qgYK+pqABNRJfbsTvRRxvML2rwVRIF8YD
	 j9CMc9l90du5+Ht7Asit8eWAZ0DAYP19mbGqoF/rgkjVAhhVT5PCnWPaqzu3o3pnkKWQs
	 tPO4yBCobw0Wb1cWdn8ORRWaqEa2pyHCvHrFRI4k6o7mtdGY02vV2t3WRyuC+Ojc4xTIj
	 +tLAJ6Y4k9dyYXu+mF1yKgHk6MKjvR3RUhfADRRsbs3WmtK/VdssP8LsC83Mj7VTPVO8F
	 BI8Yv6LPLdPzQKjuqrShW9Ll6YzTML3i0+2EUCJRfH+nQyK+bBZ6R//BFoaAzAKPywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FFTp3Jm191OvizcRzSJkL3Qmxqx9OAS4T6pDs2F/eCo=;
	b=qXO9nUByPV1gyswiRytdiL3dr++DYf8s7gz5cznEF6Op+2vuLGMBxrKnDdD9yCPhmsit
	 OyMKYKxfk/VQjsKA1InZQybreMcJw+Q+0ayzE42wZ2DbPtsLaefuRHKij3Iui60PeD6dV
	 L8xWGo8itKzY3ubGauE/cWJwc9hIbzVjFsqgUviH5utfpe054nbmjfvNT55H+5GEHI23u
	 BcVg403bTy8ax4WHLIjlLMHchxaxU9yXc3TOTvI8nCPX4mFz4aKW2Oo6qQpw5xX+ChL4s
	 s2qzvByCqOv/pP51Knpfhmxj3Qv9N6xHgYhnJgTomgUv8/IhEFFwYe0aw0TlNV6AF7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MDNO5sJP;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B0C606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MDNO5sJP
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5688a6079fso132849566b.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797498695; x=1798103495; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFTp3Jm191OvizcRzSJkL3Qmxqx9OAS4T6pDs2F/eCo=;
        b=MDNO5sJPHJrYB3LaeIysjvbkuq/XFfqB9YrS8VFf6g54rsOKJDKt6Zb9Hhi6MNAe8a
         BtiFjo5/IdccAMuPeEPVtqC+bm4SCf4UJ+Y5qWZUAFyax4o6wjOrUyVLXFTpzY/B3wqn
         d1GJWZasTTSZfgYZPo77bavNaT+Y5A9E3CUnbNZmwQq4tHrlWSAIoWTkVsZyfk1oKGe8
         Sd9WvjWV2ZkXhpBTLihEBhN2gaRjGNNhB7e3sxyKPhh5RUCc9F1VRZUlaBcVGLVda2hw
         nbRnPyFUE4I+4rGZVuZpVvThy8QTSTT6Nf95SVfUDvdUaalfZsJVA+DHgZK6oq+Ta6lr
         +i4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498695; x=1798103495;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFTp3Jm191OvizcRzSJkL3Qmxqx9OAS4T6pDs2F/eCo=;
        b=i7EUJLK1Avssf6GWjVHYdenDsio9OJG2TLw5kaDayE41d1G8e7bXV5K9ucrtjFiB3E
         FExz2LS9ksJqHUm+Q9gbWZi4C8M7iSrE/0KW1NTaegVJw4F3jk1ZERDJFtnMzM/tFrTz
         ZR0avVhXS9++x3sExi144UV281FLr3yrkVgaQd82SLgVeOrAVClBBPugzE33Mk3Lbxcm
         mEoGGB7CyKXiUee2ofR5kanzu0JO1Q/NfjvuzDzzbL2fXE8ferjGKRm58a/RSIOCf6Sb
         llWa5avE/MFXMOnmFl5aD0JypLilyRoVMeOWWppwj+xOt0JwIPl5lH33tfktz2vUByYK
         +JSw==
X-Forwarded-Encrypted: i=1; AL+hErH0PJjhVDh4HmI4vDRFurteRL2U1WUoOZJklPEpiEc7Qsu6xQOImq68bce1bpGFpCJa7zHARgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGpIEGK9N6bmxbXlfaZZmKmUVUVcRJ247eDIcxErcMTjd6Xe+E
	SA6kcTL4kVGL3y8bWFWM97Q797nQMMlE2oE3gbbJzPsgxyC3+WAZr14AVzgS6HwfBQk=
X-Gm-Gg: AZFdTZc6gbeSXeo4U83AF/Bu4eBiCVNW/Bxu4XhSeriYBx/BHu9aTOmCwZE9U6x5zII
	NXzDbzbVsrfdBY2LsPLgjM1AsCkmv/Wo6iZltXHz38O5ByNnUS8y4q+QYuhRf2LMGX3Z4bXG0Ef
	aFeiRhpE1cdsNChRgjWU4FZE3DWlEQMz+bHfd/1UYSLa4P31x0erHSDOx3mBMlCDboifZBq4F5/
	qPpNyEET9HPlnCk9UUXtVAAh4xnwSNSMJRHf/iLTmyqTGYxASviYp08WyAH2vQCNhllASGU/BAD
	pisWaLbThAOFLEc3fMvacMSRrFnGebINEKyRXUiNzSVQd8vcFw4GviCXYuXDMeH3BEoLZjPg0H9
	xbd/LTL5olKjXmxtoM5//Ln59cZF4A6wPZVQlvSqTrVV8uqBlHYeSFNmsxhj3dRqRp0ACTsZbK/
	gtl596hPj5wZ751mAl1vtk51K3Si0Q0csESd/1zC8Nxv1VWd3AfJk/+VxVH0PON+N/4IrrwNhJG
	A+dRT/TioV07ENFTfYh7375Zfu0c26OFx0ToeLKAoUQR+5DDYQi++QuOKkaeX8GEwKZobJQriGR
	/r/crD/vAxmoZNZnzTtYHt7uYw/xB1lBcNcIiNafHi4=
X-Received: by 2002:a17:907:6095:b0:c52:5185:e6eb with SMTP id a640c23a62f3a-c5690fbf610mr196240466b.4.1797498695067;
        Thu, 17 Dec 2026 01:11:35 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm7405563b3a.34.2026.12.17.01.11.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:11:33 -0800 (PST)
Message-ID: <bb7b91b3-f60c-4f78-8591-faf04ffc6dbe@suse.com>
Date: Thu, 17 Dec 2026 19:41:29 +1030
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
Subject: Re: [PATCH] btrfs: tree-checker: reject non-dir inode sizes above
 S64_MAX
To: Jingbo Fan <fanjingbo1@gmail.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, stable@vger.kernel.org
References: <20261217085020.68640-1-fanjingbo1@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261217085020.68640-1-fanjingbo1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/17 19:20, Jingbo Fan 写道:
> check_inode_item() currently skips all validation of the on-disk
> btrfs_inode_item::size field.  Because VFS represents inode->i_size
> as a signed 64-bit loff_t, any non-directory inode item whose unsigned
> 64-bit on-disk size exceeds S64_MAX becomes negative when loaded by
> btrfs_read_locked_inode().
> 
> For a regular file, this directly breaks the buffered write path:
> during a buffered write, btrfs_dirty_folio() compares the unsigned
> u64 end position with the signed loff_t i_size, converting the negative
> i_size to a large unsigned value so i_size is not updated.  A subsequent
> call to pagecache_isize_extended() then triggers its signed
> WARN_ON(to > inode->i_size):
> 
>    WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x248/0x3b0
>    Call Trace:
>     btrfs_buffered_write+0xf82/0x15f0
>     btrfs_do_write_iter+0x6c2/0x8d0
>     btrfs_file_write_iter+0x28/0x30
>     vfs_write+0x610/0xee0
> 
> More generally, no non-directory inode should carry an on-disk size
> that cannot be represented in a nonnegative loff_t.  Reject such inode
> items in check_inode_item() with -EUCLEAN while continuing to exempt
> directories so legacy filesystems with historical directory i_size
> accounting errors remain mountable.
> 
> Tested on v7.4-rc7+ by flipping bit 63 of a regular file's inode size
> in a freshly created mkfs.btrfs image and recalculating the leaf
> CRC32C checksum so metadata csum validation passes: unpatched kernels
> reproduce the pagecache_isize_extended() WARNING (3/3), while the
> patched kernel rejects the corrupt leaf at read time:
> 
>    BTRFS critical (device vda): corrupt leaf: root=5 block=5242880
>      slot=4 ino=257, invalid inode size: has 9223372036854775820
>      expect [0, 9223372036854775807]
> 
> A matching legacy directory underflow image (0xfffffffffffffff0)
> continues to mount cleanly, and all CONFIG_BTRFS_FS_RUN_SANITY_TESTS=y
> selftests pass.
> 
> Fixes: 496245cac57e ("btrfs: tree-checker: Verify inode item")

Nope, you are adding a new validation, not fixing a bug.

Or every inode item related new checks will be a bug fix to the 
introducing one.

Remove the fixes tag.

Otherwise looks good to me.

> Cc: stable@vger.kernel.org
> Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
> ---
>   fs/btrfs/tree-checker.c | 16 +++++++++++-----
>   1 file changed, 11 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
> index a2aa4013e..70b3fe31d 100644
> --- a/fs/btrfs/tree-checker.c
> +++ b/fs/btrfs/tree-checker.c
> @@ -1287,11 +1287,6 @@ static int check_inode_item(struct extent_buffer *leaf,
>   		return -EUCLEAN;
>   	}
>   
> -	/*
> -	 * For size and nbytes it's better not to be too strict, as for dir
> -	 * item its size/nbytes can easily get wrong, but doesn't affect
> -	 * anything in the fs. So here we skip the check.
> -	 */
>   	mode = btrfs_inode_mode(leaf, iitem);
>   	if (unlikely(mode & ~valid_mask)) {
>   		inode_item_err(leaf, slot,
> @@ -1319,6 +1314,17 @@ static int check_inode_item(struct extent_buffer *leaf,
>   			btrfs_inode_nlink(leaf, iitem));
>   		return -EUCLEAN;
>   	}
> +	/*
> +	 * The on-disk size must fit in a signed loff_t.  Skip directories
> +	 * as their size accounting may be incorrect on older filesystems.
> +	 * Leave nbytes unchecked for the same compatibility reasons.
> +	 */
> +	if (unlikely(!S_ISDIR(mode) && btrfs_inode_size(leaf, iitem) > S64_MAX)) {
> +		inode_item_err(leaf, slot,
> +			       "invalid inode size: has %llu expect [0, %lld]",
> +			       btrfs_inode_size(leaf, iitem), S64_MAX);
> +		return -EUCLEAN;
> +	}
>   	btrfs_inode_split_flags(btrfs_inode_flags(leaf, iitem), &flags, &ro_flags);
>   	if (unlikely(flags & ~BTRFS_INODE_FLAG_MASK)) {
>   		inode_item_err(leaf, slot,

