Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960126;
	b=x4HJHw8bpy+wdFqyi1mvbMO55ZZ0pSslZPPRifIa/i5HIHSPUDJ2wj4yl9ofzRJb2non
	 c5rW3CYHjMNhQ/5DT2S7KP5ltP/IgMO+9gGo03Qa5yZLL1Vh7oqzKvZB+r9zL6PCNwtZ8
	 RaSB1RRwwg5PoIRjGeGaTbGXJCGAVDSLlqsI89K/EDFvl6kiaWrzy4x8D8xZ978eg4D/W
	 1g+mEDixqE5wfylM6GwJIl/RhlLQ0C+V/3bpJgGYFNFBzOJjFNLbWZmiKQQyDv0OH5nr2
	 DxHdkTTIo/+ON876A+jfHXEM4356W90bRG5/Tx8US/4XWjMwNFD5ZM8hJb7UUfu2gbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960126;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=g+kIXt7LMa6h3L1G1jOchXCOaWG0hfu/Ip0ejUVMbJU=;
	b=DvKS9LmHx65rEKcS8d/wedJcRRQQYQ0Bw+sCofxlPFctufGk36i4xE70ozUZ3Zj55X+R
	 /r2dI4vKypQol9GSOqj/8tWdHv0vGOiwtz8bD+r8BLiSS+sCu3WflKZ+QzhCMOzPhYtqh
	 cZk2ZTKm3uMJzGxZfSyjh0yvh7t0LkRegJTooQ0wLDwqvqSqeo6JFDpUGjyi9FCKaOuGx
	 zQipy5aFzTqBNFxwA5z1Qbiq/+GAWuFDgSOysHL7zibclPySwB/tRFEpwkCIqz730kYch
	 94nZyEG77BL/F1BqLy2rRWgjZ7mgvcbExWqOC/USdUfJQUpbeKKQvEVMpT8iYT3Fttg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QYi49Jiw;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174AE606A31A;
	Fri, 11 Dec 2026 03:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 174AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QYi49Jiw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=g+kIXt7LMa6h3L1G1jOchXCOaWG0hfu/Ip0ejUVMbJU=;
	b=QYi49JiwsJQHGROiBWZGH6AkaahFx9SMcoLiWsvZ4QiY/2LcgBVYUxxhUaiOcp
	7gjk2k/42fy0AJ3mVZiV5ko8v7cUxSzsSj6cGyU3ydAa8gFrG4MPRUYeAiB4mEll
	MEdG6XRfJsruJn3OVR13dUC+g55dsvtRIfNvQ+RhoReWc=
Received: from [IPV6:2409:8900:1a93:1297:92ec:52c5:fd1f:3323] (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3nzJnbxtrtfLUNw--.15599S2;
	Fri, 11 Dec 2026 11:35:05 +0800 (CST)
Message-ID: <bf9d55ea-2527-4546-a9d5-6d0bc33c092d@163.com>
Date: Fri, 11 Dec 2026 11:35:03 +0800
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
Subject: Re: [PATCH] ntfs: rename the extent inode slab cache
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211-b4-ntfs-slab-name-v1-1-046cfbb13253@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261211-b4-ntfs-slab-name-v1-1-046cfbb13253@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3nzJnbxtrtfLUNw--.15599S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW3ZFyDAryDuF1DJw4Utwb_yoW5AF1rpF
	Z7Jr9xXw4xWFyakFWvkr4UWFyI939rJrWayr1UGw4xZa9Yqwn2qFW8tw109FySqrWxXFsF
	vF4UGw1kWF10vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gmXYmsbb2mMLwAA3D



在 2026/12/11 08:49, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs3 has created a slab cache named "ntfs_inode_cache" since
> it was merged in v5.15. This driver creates a cache with the same name
> for its extent inodes. Kconfig allows both drivers at the same time
> (ntfs built in or as a module, ntfs3 as a module). When both are loaded
> on a kernel with CONFIG_DEBUG_VM, the one that creates its cache second
> triggers this warning, added by commit 4c39529663b9 ("slab: Warn
> on duplicate cache names when DEBUG_VM=y"):
> 
>    kmem_cache of name 'ntfs_inode_cache' already exists
>    WARNING: mm/slab_common.c:111 at __kmem_cache_create_args+0xb0/0x410
> 
> The cache is still created, but /proc/slabinfo and slabtop then show two
> caches with the same name, even without CONFIG_DEBUG_VM. The classic
> driver used this name too, but the warning came in v6.12, after
> the driver was removed in v6.9, so it only appears now that the driver
> is back.
> 
> Rename the cache to "ntfs_extent_inode_cache", after what it holds. Only
> ntfs_alloc_extent_inode() allocates from it, and inodes for the VFS come
> from ntfs_big_inode_cache. ntfs3's name is left alone because it has
> been visible to users for years.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
> Tested on ntfs-next 4c99144c5e44, debug build with ntfs built in and ntfs3 as a module. On ntfs-next the slab_cache_names reproducer [1] sees the duplicate name in /proc/slabinfo and the warning in dmesg. With this patch it passes, and the other fs/ntfs reproducers in the same repository show no regressions.
> 
> [1] https://github.com/xerrni/linux-ntfs/blob/03b1e1d92c03/tests/slab_cache_names.sh
> ---
>   fs/ntfs/super.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index 39ff56cecf6..c091825e2c7 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c
> @@ -3045,7 +3045,7 @@ static void ntfs_workqueue_destroy(void)
>   static const char ntfs_index_ctx_cache_name[] = "ntfs_index_ctx_cache";
>   static const char ntfs_attr_ctx_cache_name[] = "ntfs_attr_ctx_cache";
>   static const char ntfs_name_cache_name[] = "ntfs_name_cache";
> -static const char ntfs_inode_cache_name[] = "ntfs_inode_cache";
> +static const char ntfs_inode_cache_name[] = "ntfs_extent_inode_cache";
>   static const char ntfs_big_inode_cache_name[] = "ntfs_big_inode_cache";
>   
>   static int __init init_ntfs_fs(void)
> 
> ---
> base-commit: 4c99144c5e44ef57c3f620b0e0451f6e61780800
> change-id: 20261121-b4-ntfs-slab-name-d1bc8d730a82
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

Looks good to me,thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

