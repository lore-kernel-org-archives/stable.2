Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335834;
	b=gpW3NDPw3Ho5MraiAB+qLnStnGQSmjmVoPVQnyr+6j100hDd9VottnIvf5errFm3jd+L
	 sVmoBsftK38hUEW8VTcfFEIGwC74SirWdGutKe4TtMnWv+zFb18U+4MllLX4EWT+BUF1u
	 gPmSYVvk+FHtuBOMfWx9A+/7HyCeoRav3lXssH1cdlT5lj0Kr/7lwdPbcgUbDoWHUJ3Nw
	 Uot8z+0Q3g9Zm207V+6jvI/n19VJ7YICR36WQuTMMIiAwtaUV+6Na8eOxHqS8ixty7hHJ
	 B0F0nzjBqiwC9m/r3EYebzZV8RWOxG+jyoNYz2m1VFCUYTuDMnMC2NXlaTq+wVIdECQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335834;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=nFujOjsBJs497VEnOSoGxwPXl6woaDresEePLmW1q7g=;
	b=0i3XAs9c8as31sb/qSaXSzMaeTfDetLUoJb7D4a6/277M4FnGpHoWdSpp4KJcfUuSCPX
	 g1yOiZ8naK/et8S34lfIC/xTnCBBiVi5u0TXwLV+iWvDRujkMaJz/kUHt0rOkgfsNiIfh
	 MpjK0Nr5qJr5I3XXJjhEAn3V3BzXpuLhd/QqX4fydenlKQW/t9pgyxlR6iyvOfWlcONJd
	 D2O1xUukkjeMlO/3s5IdQ0yEeW7TxpboW4bQrHnTvCt9nlULBvIY+O+OhYDYGJ4eaoyu2
	 o9i0IU78fwG7himglBW977Mxvm4kFy0LRic6hALXgCkR/d5qXCSlj5RgbAOAmE28k3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rj9gAmAd;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C03606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rj9gAmAd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=nFujOjsBJs497VEnOSoGxwPXl6woaDresEePLmW1q7g=;
	b=Rj9gAmAdcM5rYPeJjs15+1YBQ+bW7rFHFB3KWa44ECxVcjtPJc+HaDcS3ll33+
	370rjsR0yhPnV4SRfo8et1Ue215pdtnPGG4Cg4UdsWOMI6MXqn1YPzs4STO0hNt0
	VvC3KLqUsWDUZJ5dg9t+uqQyexOiEFhwHVDzoQFHGZo5g=
Received: from [IPV6:2409:8900:1e87:de41:1d6b:232f:3a97:dae5] (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgB3lRzoKiFrHnEULQ--.54229S2;
	Tue, 15 Dec 2026 19:56:26 +0800 (CST)
Message-ID: <f52caaa9-0a53-45fc-a55d-31af6d2bf6e4@163.com>
Date: Tue, 15 Dec 2026 19:56:24 +0800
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
Subject: Re: [PATCH v4 1/8] ntfs: allocate and write a compression block run
 by run
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
 <20261215-b4-ntfs-compress-fix-v4-1-e1a889d07151@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-1-e1a889d07151@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgB3lRzoKiFrHnEULQ--.54229S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuw4DtryrCFWxur13Gw1rZwb_yoWfGF43pF
	ZxKw1ayrWfXF17XwnxtF4q9FyfKw1rKryUuryxWw13Krn0q3Z7KF1DKr9Yqry8CrWkuw4k
	ta1qk3sruFWDZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2-erUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QrnsmshKuqCPgAA3A



在 2026/12/15 09:12, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_write_cb() allocates the clusters for a compression block with
> a contiguous request and then writes the whole block in one bio starting
> at the first allocated cluster. A contiguous request returns a single
> run, but that run can be shorter than requested: ntfs_cluster_alloc()
> stops at the first cluster in use. On a volume whose free space is split
> into holes smaller than the block, the bio runs past the allocated
> clusters and overwrites whatever follows them, including data of other
> files, directory index blocks and MFT records. Only the short run
> is mapped into the file, so reading the block back fails too.
> 
> With 512-byte clusters a compression block needs up to 16 clusters,
> so writing a few hundred kilobytes to a compressed file on such a volume
> is enough to corrupt other files. ntfsck then reports corrupted index
> blocks, and other compressed files fail to read with -EIO in ntfs-3g and
> -EOVERFLOW in this driver.
> 
> Keep asking for the rest of the clusters until the block is covered, and
> write the block run by run, each part to the clusters that were
> allocated for it. A single non-contiguous request is not an option:
> on a fragmented volume ntfs_cluster_alloc() takes only one run from each
> bitmap page per pass and fails with -ENOSPC long before the free space
> runs out. Each run gets its own bio. Each bio is submitted before
> the next one is allocated, as block/bio.c requires of callers that need
> several bios from the same pool, and a single wait covers all of them,
> so the runs are written together and not one after another.
> 
> Reproduced in QEMU on a 32 MiB volume with 512-byte clusters whose free
> space consists of 2-cluster holes: writing 256 KiB of text to an empty
> file marked compressed changed the contents of other files
> on the volume.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/compress.c | 153 ++++++++++++++++++++++++++++++++++++++++++++---------
>   1 file changed, 128 insertions(+), 25 deletions(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 688d13239a8..3de81d92b53 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -17,6 +17,7 @@
>   
>   #include <linux/fs.h>
>   #include <linux/blkdev.h>
> +#include <linux/completion.h>
>   #include <linux/vmalloc.h>
>   #include <linux/slab.h>
>   
> @@ -1339,6 +1340,129 @@ static void ntfs_copy_cb(struct page **pages, int pages_per_cb,
>   	}
>   }
>   
> +/*
> + * ntfs_cb_cluster_alloc - allocate the clusters for a compression block
> + * @vol:	ntfs volume
> + * @vcn:	first vcn of the compression block
> + * @count:	number of clusters needed
> + *
> + * A contiguous request returns a single run, which can be shorter than asked
> + * for when the free space is fragmented.  Ask again for the rest until @count
> + * clusters are allocated, and return them as one runlist.
> + */
> +static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
> +						     s64 vcn, s64 count)
> +{
> +	struct runlist_element *rlc, *rl;
> +	s64 got = 0;
> +	int n = 0;
> +
> +	rlc = kvzalloc_objs(*rlc, count + 1, GFP_NOFS);
> +	if (!rlc)
> +		return ERR_PTR(-ENOMEM);
> +
> +	while (got < count) {
> +		rl = ntfs_cluster_alloc(vol, vcn + got, count - got, -1,
> +					DATA_ZONE, false, true, true);
> +		if (IS_ERR(rl)) {
> +			if (n && ntfs_cluster_free_from_rl(vol, rlc))
> +				ntfs_error(vol->sb, "Failed to free hot clusters.");
> +			kvfree(rlc);
> +			return rl;
> +		}
> +		if (n && rlc[n - 1].lcn + rlc[n - 1].length == rl->lcn) {
> +			rlc[n - 1].length += rl->length;
> +		} else {
> +			rlc[n].vcn = vcn + got;
> +			rlc[n].lcn = rl->lcn;
> +			rlc[n].length = rl->length;
> +			n++;
> +		}
> +		got += rl->length;
> +		kvfree(rl);
> +		rlc[n].vcn = vcn + got;
> +		rlc[n].lcn = LCN_RL_NOT_MAPPED;
> +		rlc[n].length = 0;
> +	}
> +	return rlc;
> +}
> +
> +/* The bios of one compression block, see ntfs_cb_write_runs(). */
> +struct ntfs_cb_io {
> +	atomic_t pending;
> +	blk_status_t status;
> +	struct completion done;
> +};
> +
> +static void ntfs_cb_end_io(struct bio *bio)
> +{
> +	struct ntfs_cb_io *io = bio->bi_private;
> +
> +	if (bio->bi_status)
> +		WRITE_ONCE(io->status, bio->bi_status);
> +	bio_put(bio);
> +	if (atomic_dec_and_test(&io->pending))
> +		complete(&io->done);
> +}
> +
> +/*
> + * Write @size bytes from @pages to the clusters of @rl, one bio per run, and
> + * wait for all of them.  Each bio is submitted before the next one is
> + * allocated: holding one back while waiting for another from the same pool
> + * can deadlock when memory is low.
> + */
> +static int ntfs_cb_write_runs(struct ntfs_volume *vol, struct page **pages,
> +			      const struct runlist_element *rl, u32 size)
> +{
> +	struct ntfs_cb_io io = { .pending = ATOMIC_INIT(1) };
> +	struct blk_plug plug;
> +	u32 done = 0;
> +	int err = 0;
> +
> +	init_completion(&io.done);
> +	blk_start_plug(&plug);
> +	for (; rl->length && done < size; rl++) {
> +		u32 run_size = min_t(s64, size - done,
> +				     ntfs_cluster_to_bytes(vol, rl->length));
> +		s64 pos = ntfs_cluster_to_bytes(vol, rl->lcn);
> +		struct bio *bio;
> +
> +		bio = bio_alloc(vol->sb->s_bdev,
> +				DIV_ROUND_UP(offset_in_page(done) + run_size,
> +					     PAGE_SIZE),
> +				REQ_OP_WRITE | REQ_SYNC, GFP_NOIO);
> +		bio->bi_iter.bi_sector = ntfs_bytes_to_bio_sector(pos);
> +		bio->bi_private = &io;
> +		bio->bi_end_io = ntfs_cb_end_io;
> +
> +		while (run_size) {
> +			unsigned int off = offset_in_page(done);
> +			unsigned int len = min_t(u32, run_size, PAGE_SIZE - off);
> +
> +			if (bio_add_page(bio, pages[done >> PAGE_SHIFT], len,
> +					 off) != len) {
> +				err = -EIO;
> +				break;
> +			}
> +			done += len;
> +			run_size -= len;
> +		}
> +		if (err) {
> +			bio_put(bio);
> +			break;
> +		}
> +		atomic_inc(&io.pending);
> +		submit_bio(bio);
> +	}
> +	blk_finish_plug(&plug);
> +
> +	if (!atomic_dec_and_test(&io.pending))
> +		wait_for_completion_io(&io.done);
> +	if (!err && done != size)
> +		err = -EIO;
> +	return err ? err : blk_status_to_errno(io.status);
> +}
> +
>   static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   		int pages_per_cb, unsigned int page_offset,
>   		struct compress_context *ctx, struct ntfs_compress_workspace *ws)
> @@ -1346,7 +1470,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   	struct ntfs_volume *vol = ni->vol;
>   	char *outbuf = ws->outbuf, *pbuf;
>   	u32 compsz, p, insz = ni->itype.compressed.block_size;
> -	s32 rounded, bio_size;
> +	u32 rounded, bio_size;
>   	int sz;
>   	unsigned int bsz;
>   	bool fail = false, allzeroes;
> @@ -1356,12 +1480,10 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   	static char twozeroes[] = {0x02, 0xb0, 0x00, 0x00, 0x00};
>   	/* more compressed zeroes, to be followed by some count */
>   	static char morezeroes[] = {0x03, 0xb0, 0x02, 0x00};
> -	s64 bio_lcn, bio_pos;
>   	struct runlist_element *rlc, *rl;
> -	int i, err;
> +	int err;
>   	u32 cb_clusters = ni->itype.compressed.block_clusters;
>   	size_t new_rl_count;
> -	struct bio *bio = NULL;
>   	loff_t cb_pos, new_length;
>   	s64 new_vcn;
>   
> @@ -1431,32 +1553,13 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   
>   	new_length = ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->cluster_size));
>   
> -	rlc = ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
> -			false, true, true);
> +	rlc = ntfs_cb_cluster_alloc(vol, new_vcn, new_length);
>   	if (IS_ERR(rlc)) {
>   		err = PTR_ERR(rlc);
>   		goto out;
>   	}
>   
> -	bio_lcn = rlc->lcn;
> -	bio_pos = ntfs_cluster_to_bytes(vol, bio_lcn);
> -	bio = bio_alloc(vol->sb->s_bdev, DIV_ROUND_UP(bio_size, PAGE_SIZE),
> -			REQ_OP_WRITE, GFP_NOIO);
> -	bio->bi_iter.bi_sector = ntfs_bytes_to_bio_sector(bio_pos);
> -
> -	for (i = 0; bio_size; i++) {
> -		unsigned int len = min_t(unsigned int, bio_size, PAGE_SIZE);
> -
> -		if (bio_add_page(bio, ws->pages[i], len, 0) != len) {
> -			err = -EIO;
> -			bio_put(bio);
> -			goto free_rlc;
> -		}
> -		bio_size -= len;
> -	}
> -
> -	err = submit_bio_wait(bio);
> -	bio_put(bio);
> +	err = ntfs_cb_write_runs(vol, ws->pages, rlc, bio_size);
>   	if (err)
>   		goto free_rlc;
>   
> 

Looks good to me, thanks.
Tested on 512-byte and 4 KiB cluster volumes whose only free space is 1
KiB holes: a 64 KiB compressed write now takes one run per hole, reads
back correctly and leaves the neighbouring files unchanged,
while without it the write overruns into eight neighbours.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

