Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811781;
	b=pA7DauZieKXy1ozKxHU/q61BgYglQfy77NTd0KAPNkfrYvX2SftDuDfO+OoT3Zagmohq
	 n0ojsbXlfJrzlQQlrn/M091EE5SXypHDWIxv0TWkmR6aBTRmV5MCCLbC7kQ8RaGIMWUZm
	 8zBW84OXOS0YTlwSx8XVACL+gN0PKOamsIQGzb3khvC6sbQA9pJXkJKuTygMz6Ic7vH1D
	 rowBK7j76oXmLpV+UtM7Iho/I9kqvukwj+1FjOX5XKG0i5i78K3J0WJvIOVOfLY3oG4sR
	 jpiSMo11uGvbndFY+AsF5vlJQT3n5j5WKMpfT3YCbIRxyQ66U+wVAmHRkrUn862RCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811781;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=5lC/MyPrg1s6YRKEtv9AFccju6LVI40E6ETPrdgNlcg=;
	b=TSnQ53lO7UHVQVnVq2LkURTgsxJXmFWRK38PQrUSyzICTmdgQ5ZbPyqd2/BUjY/cQZPC
	 FtPvaTrwtzjJmz8tXuB1ccMeAWTgpFTnnc/DtM/HDorqyuJq53mqnKdp/BuZyfjU79EPb
	 f9S4HQylodU6GGUIEUYN4pMPdv3MCgsoy3xLBU0kjcMjmbMFD0e2DLT+dv6/0sBUiLHmB
	 F/Jt+p8swUbuSqVHmqWf51G2vvvSHWRbXgwNIJyUGNESj8TYDLinEt1bCBL8BwJMl3A7T
	 qSuH56K+CcgPtvpvwANrpKMyR2yQ4k2bAVXT5xlhLsFWQBzMGu3FLSEGOjIpDoNBVlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=S4AsrEWW;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE88606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 13:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE88606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=S4AsrEWW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=5lC/MyPrg1s6YRKEtv9AFccju6LVI40E6ETPrdgNlcg=;
	b=S4AsrEWWzcxJNwuR8Gog3ZcS/u/Unw2MHxt+aL/3d7HnXWBd/A/CiB109dqNkf
	aA2tohJ5FtW0jlstjf5NlU+dZZRj8IDvq0yrdT8xZrKoiC5vVjV6nU1knW27LFlZ
	zFYjKvHqqOD+CCblc+Siy41h5nxS4InzrZ5fJsLhcf9UQ=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3dwpLsDdrY5g5Sg--.30970S2;
	Fri, 01 Jan 2027 21:55:25 +0800 (CST)
Message-ID: <47edb7f6-5fcf-46d8-a5bc-bfd04073630f@163.com>
Date: Fri, 1 Jan 2027 21:55:18 +0800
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
Subject: Re: [PATCH v9 00/16] ntfs: compressed write fixes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3dwpLsDdrY5g5Sg--.30970S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AFWrWw1xtrWrCrWrWw4rKrg_yoW7Ww4Dpr
	W3Kr9xtr1ktr1xJrZakw42gF1S9ws5A347Xr13tryxuFn0vFn7XFW0gr1vqFyDtrWrWw1D
	Zw48Z34xGr98A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRxHUPUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g-nsms3sE8FPwAA3p



在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
> Writing to a compressed file on a volume whose free space is fragmented
> overwrites other files, directory index blocks and MFT records.
> ntfs_write_cb() asks for one contiguous run, gets a shorter one, and
> still writes the whole compression block there. Patch 3 fixes that, and
> the other patches fix bugs found while testing it.
> 
> The reproducers are in https://github.com/xerrni/linux-ntfs
> (tests/*compressed_*.sh and tests/ntfs_punch_hole_errors.sh). One
> of them, ntfs_compressed_reread, needs patch 1 of Baolin Liu's large
> folio series [2]. That patch applies on top of this series as it is.
> Please take it together with this series, which lets some writes succeed
> that fail today and that depend on correct reads. The series applies

Hi Ernest,
    [2] is v4 of that series; it is at v6 now, and its patch 1 is
20270101103427.3388463-2-baolin.liu@linux.dev, changed since v4 and
with no open Sashiko comment.  It also takes the compressed reads off
the block device page cache, which is where the Sashiko comment on
12/16 comes from.  On today's ntfs-next, 8f2594c03330, this series and
that patch do not conflict in either order; only 01/16 fails to apply,
against "lock named streams and base inodes in rename order" in ea.c
and file.c, with or without that patch.
    Namjae, taking 01/10 of my series before this one is fine with me.

Thanks,
Baolin.

> to ntfs-next ac9b790b8ed.
> 
> Patch 10 of v6 is gone. Richard Varone's fix for the same bug
> is in ntfs-next now [1].
> 
> This series conflicts with the delalloc series
> in ntfs_non_resident_attr_punch_hole(). That one also replaces
> ntfs_available_clusters_count(), which patch 4 calls, and uses
> ntfs_rl_punch_hole(), which patch 9 renames. I will rebase whichever
> lands second. It also conflicts with [2] in compress.c and file.c.
> 
> [1] https://lore.kernel.org/all/20261222114623.154272-1-rich.varone271@gmail.com/
> [2] https://lore.kernel.org/all/20261223071424.2567274-1-baolin.liu@linux.dev/
> 
> ---
> Changes in v9:
> - Patch 1 (was 8): move it to the front. Patch 6 fixes the read error
>    that stops most writes to such a file, so it must come later.
>    The message now says what goes wrong.
> - Patch 9: no error message when memory runs out. Patch 13: Cc stable.
> - Patch 14: do not write the block again that the previous write ended
>    in, and look up mapped clusters under the shared lock. In v8, writes
>    with gaps between them took 1.7 times as long as without the series.
>    Also zero cached pages past the end of the file, so that old data
>    in the last block cannot become file data.
> - Patch 16: use the check for resident-only attributes that is there
>    already, and cover all of them (was: $INDEX_ROOT only).
> - Link to v8: https://patch.msgid.link/20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me
> 
> Changes in v8:
> - Patch 9: do not copy the runlist. Hyunchul had asked for that in v1,
>    and v7 undid it, sorry. Also check that the range is in the runlist.
> - New patch 11: refuse a store through a mapping that is older than
>    the compressed flag.
> - Patch 12 (was 11): write the data of a small file to disk when
>    it leaves the MFT record, so that a failed write cannot lose it.
> - Patch 14 (was 13): leave a gap without clusters alone.
> - Patch 15 (was 14): correct the Fixes tag.
> - New patch 16: $INDEX_ROOT stays resident on a crafted volume.
> - Link to v7: https://patch.msgid.link/20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me
> 
> To: Namjae Jeon <linkinjeon@kernel.org>
> To: Hyunchul Lee <hyc.lee@gmail.com>
> To: Baolin Liu <liubaolin12138@163.com>
> Cc: ntfs@lists.linux.dev
> 
> ---
> Ernest Borowski (16):
>        ntfs: do not compress a file that has clusters allocated
>        ntfs: do not consume delalloc reservations for compressed writes
>        ntfs: allocate and write a compression block run by run
>        ntfs: reserve the clusters of a compression block before allocating
>        ntfs: allow index root resizes in compressed directories
>        ntfs: read pages past the initialized size of a compressed file as zeroes
>        ntfs: fix compressed writes past 2 GiB
>        ntfs: hold mrec_lock while a compressed write updates the mapping pairs
>        ntfs: keep the old compression block until the new one is in place
>        ntfs: restore the runlist when a hole punch cannot be written
>        ntfs: refuse a store through a mapping of a compressed file
>        ntfs: do not write uninitialized pages after a short copy
>        ntfs: return a short count when a compressed write fails midway
>        ntfs: zero what a compressed write leaves before it
>        ntfs: do not give a small compressed file 4 GiB of allocated size
>        ntfs: keep attributes resident that must be, whatever $AttrDef says
> 
>   fs/ntfs/attrib.c   | 159 +++++++++++++++------
>   fs/ntfs/attrib.h   |   2 +
>   fs/ntfs/compress.c | 398 ++++++++++++++++++++++++++++++++++++++++-------------
>   fs/ntfs/ea.c       |   9 ++
>   fs/ntfs/file.c     |  27 +++-
>   fs/ntfs/inode.c    |   1 +
>   fs/ntfs/inode.h    |   3 +
>   fs/ntfs/runlist.c  |   4 +-
>   fs/ntfs/runlist.h  |   2 +-
>   9 files changed, 460 insertions(+), 145 deletions(-)
> ---
> base-commit: ac9b790b8ed2d225382caa0d815b68bcdf4bac1e
> change-id: 20261121-b4-ntfs-compress-fix-2e6f17734027
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

