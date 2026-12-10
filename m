Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870768;
	b=CvBeTf5UMumyAyE76/b6bBxTcW7rYOXwg103e3SmEZtKtp+tZNlLnHDkxvaCF0/Coh9w
	 Mi+p3biG0DoDeSNUi9Al3j2rVGesS8rb38Nzxd46fC22OT226kGiyUf0G87tBSdycrXig
	 DZSlJU/aoKWBN0pYKpFfHk/D4dI+uh0hemhX+vc/UXCuLoC8BEBZUGtovMnNfAL1UXSRu
	 VyxWqylaxASkZzl8qP9H2rKTUH8fs8wBiwLSQYjq7ryf91rWGK4dsjQu4V1yWnA8MNbak
	 k/bZ4k39kbOis6QDtCgqOyqpBB82H7g28aHR37XSLQASXxJMxUAt24VqtN7zPZaQC+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870768;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lUpnow6vCivlyDCc2qx6CY4HB1Ewicm03PSwE/RgZKc=;
	b=ZNISCM1V17UX3Sm+C3g5RL28cyVgRDJIwlhzsa083gpeZdbBw98d4LfaFABtOiY1m87g
	 OWmYGBULIchoUSSIAxARsmo1UTk4Nb/sb4Q8UnB1r7IuzP7/gZar3ANVcq1lIvCGRzBow
	 0gxCDkeVj0B7lm2ysSBN+5zafcHd6YeUjiVQyMqbUCLN1kRJHemhHx+ulXKEQPqCMI9mT
	 R8h3qCcJhB47DCuq+Jt40mvQGN5RqOgL98n3MEHSbY01RKviGfungu/XK9icn4Pc3ZFMZ
	 bVj7MqyTTDb0jXDARaufh3QGCNasK58COEKecNUYIQzJWDfJv12K085r0h1OY8c/ANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZI2BkeM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9680B606A695;
	Thu, 10 Dec 2026 02:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZI2BkeM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860011F0092B;
	Thu, 10 Dec 2026 02:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870768;
	bh=lUpnow6vCivlyDCc2qx6CY4HB1Ewicm03PSwE/RgZKc=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=nZI2BkeMgQIbn7uV7eCMUdnhwhwhRIraj0bf86wSpBK3aU51KpDawx217pbp0r4m6
	 DZfaUpwHlN2IqSEpfBuA7A9oQFZiZXIzHxJdjr34PlUSMzeCg/mhgOr4H9jYmBo+S0
	 dbrTeJv4QxcaYSr7ngJhAn5KmP2J9N7lgTGVfK3nk601PddgdQT0uFdUGCq/JwwJzs
	 iYyYc5Y20HeqWI4Vfm5gv4XCeD/+c7wWR2DFkaXezUPAGq2ozmvZe7UNYFBvE8y1xz
	 brtGE0cH++hBvdkPb1eIk8bQaN1xArKLzaMLOIuJoakNrWoMNSZ6IiYSwypcxceyDR
	 pCz3uxALfPZrQ==
Message-ID: <b93b0742-f9c0-405e-9f41-c675174d475e@kernel.org>
Date: Thu, 10 Dec 2026 10:46:04 +0800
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
Cc: chao@kernel.org, jaegeuk@kernel.org, Daeho Jeong <daehojeong@google.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [f2fs-dev] [PATCH v2 6/6] f2fs: atomic: fix to disallow shrinking
 atomic file via truncate
To: Daeho Jeong <daeho43@gmail.com>
References: <20261208085814.1779213-7-chao@kernel.org>
 <20261208085814.1779213-12-chao@kernel.org>
 <CACOAw_wqQnrHiHomi7xEu+BHpj31XFqP3MdjAipfdh0aAGTONQ@mail.gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <CACOAw_wqQnrHiHomi7xEu+BHpj31XFqP3MdjAipfdh0aAGTONQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/10/26 00:55, Daeho Jeong wrote:
> On Tue, Dec 8, 2026 at 12:59 AM Chao Yu via Linux-f2fs-devel
> <linux-f2fs-devel@lists.sourceforge.net> wrote:
>>
>> From: Chao Yu <chao@kernel.org>
>>
>> In f2fs_setattr(), truncating an atomic file to a smaller or the same size
>> calls f2fs_truncate() on the original inode, which can't be rolled back by
>> aborting the atomic write:
>>
>> 1. It zeroes and dirties the partial last block via the original inode,
>>    while the folio may hold uncommitted data and have lost its atomic flag
>>    after it was written back to the COW inode, and it frees committed
>>    blocks beyond the new size:
>>
>>    write 10000 bytes of 0x41, fsync       committed data
>>    ioctl(F2FS_IOC_START_ATOMIC_WRITE)
>>    pwrite(904 bytes of 0x55, 4096)        uncommitted data
>>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
>>    ftruncate(5000)
>>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
>>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>>
>>    After the abort, the original file has 904 bytes of aborted 0x55, and
>>    one 4KB block of zeroes, w/ 4KB or 16KB blocks.
>>
>> 2. In atomic replace mode, i_size only covers the new data, so even
>>    truncating to the current i_size frees committed data:
>>
>>    write 512KB, fsync                     committed blocks 0..127
>>    ioctl(F2FS_IOC_START_ATOMIC_REPLACE)   i_size = 0
>>    pwrite(0, 100000)                      written to COW inode
>>    ftruncate(100000)                      frees committed blocks 25..127
>>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>>
>>    After the abort, 103 of 128 blocks of the original file are zeroes,
>>    w/ 4KB blocks.
>>
>> SQLite, the major user of atomic write, never shrinks the database file
>> in an atomic write, it only shrinks it after commit. So let's return
>> -EOPNOTSUPP for shrinking an atomic file, as commit 06dfe4a7eb69 ("f2fs:
>> disallow mmap write and data-modifying fallocate on atomic files") does
>> for FALLOC_FL_PUNCH_HOLE and FALLOC_FL_COLLAPSE_RANGE, and skip
>> f2fs_truncate() when truncating it to its current size. Extending an
>> atomic file is still allowed. Then ftruncate() returns -EOPNOTSUPP in 1.,
>> and the original data is intact in both cases.
>>
>> Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
>> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
>> Cc: stable@vger.kernel.org
>> Reviewed-by: Daeho Jeong <daehojeong@google.com>
>> Signed-off-by: Chao Yu <chao@kernel.org>
>> ---
>> v2:
>> - add RVB tag of Daeho.
>>  fs/f2fs/file.c | 15 ++++++++++++++-
>>  1 file changed, 14 insertions(+), 1 deletion(-)
>>
>> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
>> index 5ad772a41f9b..fcf326e3d19b 100644
>> --- a/fs/f2fs/file.c
>> +++ b/fs/f2fs/file.c
>> @@ -1279,6 +1279,14 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
>>                                 F2FS_BLK_TO_BYTES(sbi, CAP_BLKS_PER_SEC(sbi))))
>>                                 return -EINVAL;
>>                 }
>> +
>> +               /*
>> +                * Shrinking an atomic file would change the original inode,
>> +                * which can't be rolled back by abort, as for fallocate().
>> +                */
>> +               if (f2fs_is_atomic_file(inode) &&
>> +                   attr->ia_size < i_size_read(inode))
>> +                       return -EOPNOTSUPP;
>>         }
>>
>>         if (is_quota_modification(idmap, inode, attr)) {
>> @@ -1338,7 +1346,12 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
>>                 }
>>                 truncate_setsize(inode, attr->ia_size);
>>
>> -               if (attr->ia_size <= old_size)
>> +               /*
>> +                * Nothing to truncate for an atomic file w/ the same size, and
>> +                * f2fs_truncate() would change the original inode.
>> +                */
>> +               if (attr->ia_size < old_size ||
>> +                   (attr->ia_size == old_size && !f2fs_is_atomic_file(inode)))
>>                         err = f2fs_truncate(inode);
>>                 /*
>>                  * do not trim all blocks after i_size if target size is
>> --
>> 2.49.0
>>
>>
> 
> Hi Chao,
> 
> dev-test has "f2fs: disallow size-changing truncation on atomic files"
> (ab95d49c8188) now, which rejects any ATTR_SIZE on an atomic file in
> f2fs_setattr():
> 
> It comes before this check, so on dev-test neither hunk of this patch
> can be reached, and extending is rejected as well.
> 
> You mentioned that SQLite extends the file via truncate during the
> commit phase. If so, ab95d49c8188 breaks it and should be replaced by
> this patch. If not, this patch is not needed. Which one should we keep?

Hi Daeho,

Thanks for your reminder.

I feel we'd better keep this one instead of ab95d49c8188 in dev-test, how
do you think?

Thanks,

> 
> Thanks,
> 
>>
>> _______________________________________________
>> Linux-f2fs-devel mailing list
>> Linux-f2fs-devel@lists.sourceforge.net
>> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

