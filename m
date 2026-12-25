Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158048;
	b=zFshmbU0Ls4H9/9Ab1v2qfSuH4qI4qJkVlalm40aW440Va+JLmfaKwq2IfD+PRtAUies
	 7SACMehsB3P3DGMidZcOLLRyFz4oqtaRRy2biZJ2sIcQC3H4ATaq1COCMQVqCqML2sRij
	 HSygRtlutwjRvtRDO1M6Pxapu1zNScoLInLgCAtKpWKuWWakruQU1TDzvtaAQk+fv4qga
	 fDlJCu+ZiAbG/4BJ4nmQdHzASNhuzQL/ADxU4aO586oefAh3VutE2Dy1gjhiHsD+WNCYZ
	 VqCvtSnXf1QrPgXZyWCJY0P0Zpy03OWTfqUuqn/p5UbFu/jtkk+Or6sRhAnZH9k8moQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158048;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=C9+JT5hHhfvshHLctAFV8LNfEoILQ+mfv/bhius3iL0=;
	b=ad2q+f8Ber/5N3iB9rSO3qkVry0Mxa8TdtFEKnMAusS2bGoK9xO7RTyiMKl7lUYgDBg+
	 GWs4Zi4AI9KqfPgrLZm3hlcGxoHpNxuUyE53UckIF41qULqxaMPoMWPIdP707i8IlzVz8
	 KLB5kUWrY5sq+mEKfNoc8FJPLP8JBd08WvL4SiJfbAQ4bz+hTZBdt7eiJEBeX9tTyoPU4
	 Ux9SEWeLbbDqa5YgZNT0aZuIK6Fp2ZSDj9+yTwp0yoIPtHyqAciRHWBNNMCkPGBHGBQy4
	 JGW7TiI+pfgDtvlAkO9EhH1oUbWQ+grRF9IZNtgIFUBddkgJPEqio4c/JjESWyjcspw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jf9uBwCH;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC982606A31A;
	Fri, 25 Dec 2026 00:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC982606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jf9uBwCH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=C9+JT5hHhfvshHLctAFV8LNfEoILQ+mfv/bhius3iL0=;
	b=Jf9uBwCHhN9LJTfNpFXuSAm5fpHL/Axlc4NEF7iLTX2k0hJ088pXBWno5oVBnp
	F6vzNXt/pPLMg5pMxwiQpbX5zEHJjkEL7N4eEANP06sQUK0ro7k4UXUrihQ9bmPp
	sNXidBpRkzqzlBMspOcfB6yY3qWm/AhNhbEBkAnHJ25u8=
Received: from [IPV6:2409:8950:6ed:703:be25:3a4d:bc21:b1dd] (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCXhDbFti1r41iERQ--.6405S2;
	Fri, 25 Dec 2026 08:20:22 +0800 (CST)
Message-ID: <0fbadc9f-731e-4707-88ed-1677a8c75e6a@163.com>
Date: Fri, 25 Dec 2026 08:20:21 +0800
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
Subject: Re: [PATCH v2] ntfs: accept $BadClus:$Bad covering the last partial
 cluster
To: Michailovich Den <d3nchk@outlook.com>,
 "linkinjeon@kernel.org" <linkinjeon@kernel.org>,
 "hyc.lee@gmail.com" <hyc.lee@gmail.com>
Cc: "ntfs@lists.linux.dev" <ntfs@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261224163013.3317969-1-liubaolin12138@163.com>
 <VE1P190MB0877012D3FBA81A1C07F1FBD8526A@VE1P190MB0877.EURP190.PROD.OUTLOOK.COM>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <VE1P190MB0877012D3FBA81A1C07F1FBD8526A@VE1P190MB0877.EURP190.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wCXhDbFti1r41iERQ--.6405S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuFykWFW3Xr4UGrWxJrykuFg_yoW3XryUpr
	Z3trsxK3WrJrnrKws8G3W29a4ru34rGr4UGw1DXw1IgrnYyr1kJF1qgr9Yvayq93s8tr1k
	X3ZrWw4293s3ArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UaNtsUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gcFz2sttseKBAAA3e



在 2026/12/25 06:03, Michailovich Den 写道:
> |Hi Baolin, Thank you for the quick fix! I have successfully tested your 
> v2 patch on the original affected volume. Test environment: - Debian 13 
> - Kernel: 7.3.9+deb14-amd64 - Samsung 990 PRO 4 TB NVMe - NTFS 3.1, 64 
> KiB clusters I applied your v2 patch to the Debian 7.3.9 kernel sources, 
> rebuilt the ntfs module and tested it on the affected volume. Test 
> results: 1. Original driver: $BadClus initialization failed (-5),   
> forcing a read-only mount. 2. Patched driver: successful read-write 
> mount. 3. Reloaded the original driver: the error returned. 4. Reloaded 
> the patched driver: read-write access restored. I also successfully 
> tested file creation, writing, syncing, reading and deletion on the 
> affected volume. After the read/write tests, I checked the kernel logs. 
> No new NTFS or I/O errors were reported. The patch fully resolves the 
> reported issue on my system. Please use the following name for both 
> tags: Reported-by: d3nchk <d3nchk@outlook.com> Tested-by: d3nchk 
> <d3nchk@outlook.com> Thank you for your work and the quick response! 
> Best regards, d3nchk|

Hi d3nchk,
    Thanks for reporting the issue and verifying the fix.

Thanks,
Baolin.

> 
> 
> ------------------------------------------------------------------------
> *От:* Baolin Liu <liubaolin12138@163.com>
> *Отправлено:* 24 декабря 2026 г. 19:30
> *Кому:* linkinjeon@kernel.org <linkinjeon@kernel.org>; hyc.lee@gmail.com 
> <hyc.lee@gmail.com>
> *Копия:* ntfs@lists.linux.dev <ntfs@lists.linux.dev>; linux- 
> kernel@vger.kernel.org <linux-kernel@vger.kernel.org>; 
> d3nchk@outlook.com <d3nchk@outlook.com>; regressions@lists.linux.dev 
> <regressions@lists.linux.dev>; stable@vger.kernel.org 
> <stable@vger.kernel.org>; Baolin Liu <liubaolin12138@163.com>; Baolin 
> Liu <liubaolin@kylinos.cn>
> *Тема:* [PATCH v2] ntfs: accept $BadClus:$Bad covering the last partial 
> cluster
> Windows sizes $Bad to the volume in bytes, so on a volume that does not
> end on a cluster boundary $Bad covers one cluster more than nr_clusters,
> with its allocated size rounded up to that cluster.  Since commit
> 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount") such
> a volume is mounted read-only.
> 
> Accept this layout when the volume does end in a partial cluster, and
> let ntfs_validate_badclus() take the number of clusters $Bad has to
> cover.  Mapped runs are still limited to the volume when the runlist is
> decoded.
> 
> Fixes: 8506a8031ebf ("ntfs: validate and reserve bad clusters at mount")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/ntfs/ 
> DBAP190MB08704041C4667B4CE5B9D4038526A@DBAP190MB0870.EURP190.PROD.OUTLOOK.COM/ <https://lore.kernel.org/ntfs/DBAP190MB08704041C4667B4CE5B9D4038526A@DBAP190MB0870.EURP190.PROD.OUTLOOK.COM/>
> Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
> ---
> Changes in v2:
> - Drop the unused vol parameter from ntfs_validate_badclus(), as
>    sashiko pointed out.
> - Link to v1: https://lore.kernel.org/all/20261224160834.3280951-1- 
> liubaolin12138@163.com/ <https://lore.kernel.org/ 
> all/20261224160834.3280951-1-liubaolin12138@163.com/>
>   fs/ntfs/super.c  | 34 +++++++++++++++++++++++++---------
>   fs/ntfs/volume.h |  2 ++
>   2 files changed, 27 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index a939484a01ae..6271fa33761b 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c
> @@ -995,7 +995,8 @@ static bool parse_ntfs_boot_sector(struct 
> ntfs_volume *vol,
>            * Windows currently only uses 32 bits to save the clusters so 
> we do
>            * the same as it is much faster on 32-bit CPUs.
>            */
> -       ll = le64_to_cpu(b->number_of_sectors) >> sectors_per_cluster_bits;
> +       vol->nr_sectors = le64_to_cpu(b->number_of_sectors);
> +       ll = vol->nr_sectors >> sectors_per_cluster_bits;
>           if (ll >= 1ULL << 32) {
>                   ntfs_error(vol->sb, "Cannot handle 64-bit clusters.");
>                   return false;
> @@ -1627,8 +1628,8 @@ static bool load_and_init_upcase(struct 
> ntfs_volume *vol)
>           return false;
>   }
> 
> -static int ntfs_validate_badclus(struct ntfs_volume *vol,
> -               const struct runlist *runlist, s64 *bad_clusters)
> +static int ntfs_validate_badclus(const struct runlist *runlist, s64 
> clusters,
> +                                s64 *bad_clusters)
>   {
>           const struct runlist_element *rl = runlist->rl;
>           s64 next_vcn = 0, bad = 0;
> @@ -1640,15 +1641,15 @@ static int ntfs_validate_badclus(struct 
> ntfs_volume *vol,
>           for (i = 0; i < runlist->count; i++) {
>                   if (!rl[i].length) {
>                           if (i != runlist->count - 1 ||
> -                           rl[i].vcn != vol->nr_clusters ||
> +                           rl[i].vcn != clusters ||
>                               rl[i].lcn != LCN_ENOENT ||
> -                           next_vcn != vol->nr_clusters)
> +                           next_vcn != clusters)
>                                   return -EIO;
>                           *bad_clusters = bad;
>                           return 0;
>                   }
>                   if (rl[i].vcn != next_vcn || rl[i].length < 0 ||
> -                   rl[i].length > vol->nr_clusters - next_vcn)
> +                   rl[i].length > clusters - next_vcn)
>                           return -EIO;
>                   if (rl[i].lcn != LCN_HOLE) {
>                           /* Each bad cluster is mapped to its own 
> volume offset. */
> @@ -1678,6 +1679,8 @@ static int load_and_check_badclus(struct 
> ntfs_volume *vol)
>           struct ntfs_inode *ni;
>           s64 free_bits = 0;
>           u64 size = ntfs_cluster_to_bytes(vol, vol->nr_clusters);
> +       u64 volume_size = vol->nr_sectors << vol->sector_size_bits;
> +       s64 clusters = vol->nr_clusters;
>           size_t i;
>           int err;
> 
> @@ -1695,17 +1698,30 @@ static int load_and_check_badclus(struct 
> ntfs_volume *vol)
>                   goto iput_base;
>           }
>           ni = NTFS_I(bad_ino);
> -       if (!NInoNonResident(ni) || NInoCompressed(ni) || 
> NInoEncrypted(ni) ||
> -           ni->data_size != size || ni->allocated_size != size) {
> +       if (!NInoNonResident(ni) || NInoCompressed(ni) || 
> NInoEncrypted(ni)) {
>                   err = -EIO;
>                   goto iput_bad;
>           }
> +       if (ni->data_size != size || ni->allocated_size != size) {
> +               /*
> +                * Windows sizes $Bad to the volume in bytes, so with a 
> final
> +                * partial cluster $Bad covers one cluster more than the 
> volume
> +                * holds, and its allocation is rounded up to that 
> cluster.  The
> +                * extra cluster lies beyond the volume, so it is always 
> a hole.
> +                */
> +               if (volume_size == size || ni->data_size != volume_size ||
> +                   ni->allocated_size != size + vol->cluster_size) {
> +                       err = -EIO;
> +                       goto iput_bad;
> +               }
> +               clusters++;
> +       }
> 
>           down_write(&ni->runlist.lock);
>           err = ntfs_attr_map_whole_runlist(ni);
>           if (err)
>                   goto unlock;
> -       err = ntfs_validate_badclus(vol, &ni->runlist, &vol->bad_clusters);
> +       err = ntfs_validate_badclus(&ni->runlist, clusters, &vol- 
>  >bad_clusters);
>           if (err)
>                   goto unlock;
>           for (i = 0; i < ni->runlist.count - 1; i++) {
> diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
> index 911a27983e13..d43d6038916c 100644
> --- a/fs/ntfs/volume.h
> +++ b/fs/ntfs/volume.h
> @@ -48,6 +48,7 @@
>    * @index_record_size: in bytes
>    * @index_record_size_mask: index_record_size - 1
>    * @index_record_size_bits: log2(index_record_size)
> + * @nr_sectors: Volume size in sectors, as recorded in the boot sector.
>    * @nr_clusters: Volume size in clusters == number of bits in lcn bitmap.
>    * @mft_lcn: Cluster location of mft data.
>    * @mftmirr_lcn: Cluster location of copy of mft.
> @@ -125,6 +126,7 @@ struct ntfs_volume {
>           u32 index_record_size;
>           u32 index_record_size_mask;
>           u8 index_record_size_bits;
> +       u64 nr_sectors;
>           s64 nr_clusters;
>           s64 bad_clusters;
>           s64 mft_lcn;
> -- 
> 2.51.0
> 

