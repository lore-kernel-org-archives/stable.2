Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456721;
	b=aKEBFFKt+V8HpqrqOCEel3D2b0hdbX2iJuqkB/w/sXwY/X92gQKrZHZwU2F8q/ClVuXT
	 SVeTtQf7UFLqKtTEPR8JUtEaSopnwDdPpppKwy8FXq1Q5zEFMUWiKkNjUaxlSDyj/7nJz
	 R28OGfwwOye2NlrXUQ5hAiDfoVB8ywuGAfIagHffz6kflnetGsZRyDh3pr3m8Rpmz9h8a
	 aPuwvLQOz/k+GTP98b32XePky+W6jzteMf9eUrNjjL++9cjWNZHYJm10/FpJ5YuNPs/cu
	 T/3dcWXMxZO31XSG9RFXjvfccGnXHAx3bLO1h2Osci2ss4WE2CjcY+54rCrgM0dOnMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456721;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CtnnIxmHId6mClR2+aa3QsearGpuzqI+DMsh2QY8TdE=;
	b=K958YkL8cRVXQIlKr4T1/mHggRb/uHj268tTDLG1YI8lqO9Ak7nWDaLeWNYquGshGRmR
	 sm+btcmo2lBdljenBsnbBrm/jhjYdehSHpa02W5dveAZekBytmpl/Kumy1nT3uJrXvjt8
	 ZN966pJpPkTQUIJF/5tjepQf+LEYkVCy56Hxpwy3I0RIGm6OTv68J8x3DQ8mZe7xgov5c
	 JguHSnYVQ9gpyJrVjcojULBjlcXFnFyIQTbEpKbPkjg5kjo9OzjO+1SGIO1YF6r2yhZAd
	 pIvOW0u3VvdnyP1feYHNAYhbwk2KXc7+u07AtnVXAIGug+CHBdasErpPonNLRDdfs1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COpiusTw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD23606A322;
	Sat,  5 Dec 2026 07:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COpiusTw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FCD61F00936;
	Sat,  5 Dec 2026 07:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796456720;
	bh=CtnnIxmHId6mClR2+aa3QsearGpuzqI+DMsh2QY8TdE=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=COpiusTwKWcHw8SMHsFI51ndtjIUdvt4FvbQ4l+TGvyawS7DIVbxveeVzIzi2bnS6
	 tibXuCgWKI7sxkTjMb74ky7hf2wsIlHLLEpYr2citdac/QmV+7DSNVCGDXzgJcgLA0
	 X7tK+yskrSKiucWwaaHkj2pKDg8MIwrs0AT5/LGPs/ikan0Iy5QwLdFOeRNBwlGpZF
	 hJDKT+sWhvZntT6DSPZG3V/bROL7GrpnIEP5mPH4xGPii1JEsOZ3/VnVz4gq5VlP5/
	 padMLGIcIP6kbgaXS5IK2WZXWbIo/8lURkNKIPW8igijNBfDh0g+WEjKliXD4xFUrV
	 GyqhB7xQBIGuA==
Message-ID: <50959303-c31a-4bd8-abb1-a0fb153571c0@kernel.org>
Date: Sat, 5 Dec 2026 15:45:17 +0800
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
Subject: Re: [f2fs-dev] [PATCH 6/6] f2fs: atomic: fix to disallow shrinking
 atomic file via truncate
To: Daeho Jeong <daeho43@gmail.com>
References: <20261201110842.1825797-7-chao@kernel.org>
 <20261201110842.1825797-12-chao@kernel.org>
 <CACOAw_w2SJMeKaf6B+=7OEYjfzPpF2rBiyX0HZwN726j5mFbyA@mail.gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <CACOAw_w2SJMeKaf6B+=7OEYjfzPpF2rBiyX0HZwN726j5mFbyA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/4/26 02:08, Daeho Jeong wrote:
> On Tue, Dec 1, 2026 at 3:09 AM Chao Yu via Linux-f2fs-devel
> <linux-f2fs-devel@lists.sourceforge.net> wrote:
>>
>> From: Chao Yu <chao@kernel.org>
>>
>> In f2fs_setattr(), truncating an atomic file to a smaller or the same size
>> calls f2fs_truncate() on the original inode, which can't be rolled back by
>> aborting the atomic write:
>>
>> 1. It zeroes and dirties the partial last block via the original inode,
>>     while the folio may hold uncommitted data and have lost its atomic flag
>>     after it was written back to the COW inode, and it frees committed
>>     blocks beyond the new size:
>>
>>     write 10000 bytes of 0x41, fsync       committed data
>>     ioctl(F2FS_IOC_START_ATOMIC_WRITE)
>>     pwrite(904 bytes of 0x55, 4096)        uncommitted data
>>     sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
>>     ftruncate(5000)
>>     sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
>>     ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>>
>>     After the abort, the original file has 904 bytes of aborted 0x55, and
>>     one 4KB block of zeroes, w/ 4KB or 16KB blocks.
>>
>> 2. In atomic replace mode, i_size only covers the new data, so even
>>     truncating to the current i_size frees committed data:
>>
>>     write 512KB, fsync                     committed blocks 0..127
>>     ioctl(F2FS_IOC_START_ATOMIC_REPLACE)   i_size = 0
>>     pwrite(0, 100000)                      written to COW inode
>>     ftruncate(100000)                      frees committed blocks 25..127
>>     ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>>
>>     After the abort, 103 of 128 blocks of the original file are zeroes,
>>     w/ 4KB blocks.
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
>> Cc: Daeho Jeong <daehojeong@google.com>
>> Signed-off-by: Chao Yu <chao@kernel.org>
>> ---
>>   fs/f2fs/file.c | 15 ++++++++++++++-
>>   1 file changed, 14 insertions(+), 1 deletion(-)
>>
> 
> Hi Chao,
> 
> Shrinking is rejected w/ this patch, but extending has the same problem as
> 1.: f2fs_setattr() calls f2fs_zero_post_eof_page() w/ writeback, so
> fill_zero() dirties the EOF block via the original inode w/o the atomic
> flag, and do_zero_post_eof_page() writes it back. If the folio holds
> uncommitted data and has lost its atomic flag, the data is written to the
> original inode:
> 
>    write 10000 bytes of 0x41, fsync       committed data
>    ioctl(F2FS_IOC_START_ATOMIC_WRITE)
>    pwrite(904 bytes of 0x55, 8192)        uncommitted data
>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
>    ftruncate(20000)
>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
> 
> After the abort, the original file has 904 bytes of aborted 0x55 at 8192,
> and still has them after a remount. This is on dev-test w/ this series
> applied, w/ 4KB blocks, and it is the same w/o the series. W/o the
> sync_file_range() or the ftruncate(), the data is intact.
> 
> So how about rejecting any size change of an atomic file here, as in [1]?
> SQLite doesn't seem to need to extend it via truncate either, as it extends
> the database file by writing the last page.
> 
> [1] https://patchwork.kernel.org/project/f2fs/patch/tencent_13F84AEDEBCC170BE121ADA2D44EA69CEA07@qq.com/

Hi Daeho,

Actually, I kept extend truncation intentionally, as I investigated that SQLITE w/
atomic write will do this during commit phase, I don't want to break this to cause
any regression.

And previously, I noticed the post eof issue, and fixed in another 'post eof' patchset,
which was in my tree below, I have not yet had time to send them to mailing list, sorry.

Please take a look.

https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git/commit/?h=bugfix/common&id=2ecf6804d6b58b01402260c140115a6a357ca6f5

Thanks,

> 
> Thanks,
> 
> 
>> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
>> index 5ad772a41f9b..fcf326e3d19b 100644
>> --- a/fs/f2fs/file.c
>> +++ b/fs/f2fs/file.c
>> @@ -1279,6 +1279,14 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
>>                                  F2FS_BLK_TO_BYTES(sbi, CAP_BLKS_PER_SEC(sbi))))
>>                                  return -EINVAL;
>>                  }
>> +
>> +               /*
>> +                * Shrinking an atomic file would change the original inode,
>> +                * which can't be rolled back by abort, as for fallocate().
>> +                */
>> +               if (f2fs_is_atomic_file(inode) &&
>> +                   attr->ia_size < i_size_read(inode))
>> +                       return -EOPNOTSUPP;
>>          }
>>
>>          if (is_quota_modification(idmap, inode, attr)) {
>> @@ -1338,7 +1346,12 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
>>                  }
>>                  truncate_setsize(inode, attr->ia_size);
>>
>> -               if (attr->ia_size <= old_size)
>> +               /*
>> +                * Nothing to truncate for an atomic file w/ the same size, and
>> +                * f2fs_truncate() would change the original inode.
>> +                */
>> +               if (attr->ia_size < old_size ||
>> +                   (attr->ia_size == old_size && !f2fs_is_atomic_file(inode)))
>>                          err = f2fs_truncate(inode);
>>                  /*
>>                   * do not trim all blocks after i_size if target size is
>> --
>> 2.49.0
>>
>>
>>
>> _______________________________________________
>> Linux-f2fs-devel mailing list
>> Linux-f2fs-devel@lists.sourceforge.net
>> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

