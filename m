Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331239;
	b=XfoWWrBiY8ja5GCZA7slIX+td/f0+DWk9rAfYt0VnhRSkL6SEPtlOLdTmunRZ9u4OcKz
	 +Cm9T0FwwHpnPKCAnX92z7jRUNd5/HOxtPd66EGb3eZJCwufioj8/73pxJR5B0sWVzXkV
	 Whb/2vXMaUlQf8OMrhFqvZ5iTlZ0lFBGJX3k/X5ufRe44feIXUk/OFHxiKBL0S8y2C8/O
	 G2o5LTiM/jwoU6YvfZQagPw86d6lr408vRTEhNAUxULLQWPQ2jLu+5eITZ+PSwvNP3Ve1
	 vIkCSG17NEPwZR1ORK0/nuf8oUZRrukOfLYo3exiD9QCVbbwJkpHVMLPoO6iqEfO6qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
	b=fSE+vDAGXbMN11J13UFzfDTIN8SCXf2SuCGGtHTDjRFY/qqOSgwIjPS2nl/4mGd4/CpN
	 43eKEyueM8gcov4ZfwQz0PiKcMPJsaHFXtce9yKAYefsYYQd4VEhB5xCRS+NYlBlK5dLE
	 raat9csuoQOkrapAGqspzMQRvfRffewK48xX/wjzlPFZivXRi6CPa8+p0XlVtLW2lfvzo
	 v92TbxJKo8t6tWlvsUeTyxeYmpF5xppecdo8CKU20LtLUUlLNx4jQJgCn67M1dZRALvzO
	 QJbnbCOHE4jUc5SYMQoZKH3LGVOwVRlWSkYXlatD/nzuKKeoKrwj10GPkeyWvl7l8rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="Ztta/d7g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952EE606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952EE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Ztta/d7g
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c89ddcf254so192950a12.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:40:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331237; cv=none;
        d=google.com; s=arc-20260327;
        b=s+rTnyHci0y+jA41ETBE6oU5na/bH/l31Aq0HDoRWI8EJ2NM0MdbTfNrF6tF2aO5VA
         fvMmSbhnjDVTDOWlAtKsYEO7Gd9b9Z7cfyndjlXsUcjsuym1pwCIzJavIgzTXznysZ7F
         SbiOUmfGdxOh0R4/xO2DVKhX12wQKHY8m7lnijCNB4mBXdpY/Du/n5p1XDHWuUAO9Od/
         YMrQbU8UyoBVG/c6xQ7iMkwRqkilRfZhGX0Hc/iVe3sKXvMqzO9Gco4007u6UCjqoWOY
         d6KLp4lF1Vyl/yQNh7gA52whvAD7LrQicN+hBctaDfM+WLPjjQdjibHYj8PWR9GFGEWM
         RaAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
        fh=Nwka/4MHlbLbL93ad7zSyIRrfEPoucoOSy7r/Sm+FMg=;
        b=HtrUcJj1zRpU2lchjGrb+NBa3EF7EvBhSt3SK+/54dfNuQNTe36N2x4nJZe7yy6LTN
         abD1++VIG9EWCmiFBOCKU5O6SBqpEFRuc7wwbtODdoT5X2EU/n0Dd5VB/pfA2Lnw2zw3
         GqqWs1eoy4wLHmetpsGteLTpFfNq3m2DIvjY+5oZDXfzzRJ9baWl4rFwoKV80ganrVJ1
         GLHraTpWClxqEc49vRVhIoEKNTikb31wq1HwbN5MVVj4BhjFEEmLOeJueWsYyOu+s11k
         kypLvgtLWhNGi9UecPjNc2J1VLF9Orfoiuu9T+yM2TyGgK2NH/oW/P8BM/uLSZuky8CZ
         IFgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797331237; x=1797936037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
        b=Ztta/d7gqyv4fkPdbH2lAQpFaSgwvJrfb2RYzaqigR7ZSX2zfQ1agsGbnZs6DnS2Ld
         IrlHHZtph0pRzUTlss/l+prvCgUaisQv4HovAC/CQG9VjlT34NOYdCamAlE6ElzsSR58
         dY6qrT/LG3XkAh9JH03jR/hazK2yqc1GbMU1m1tD0mbbmMKNRUMMrzWGcrzOakR6Ni7z
         8nTNot7XflBjpYFq1JMKdDFVViSdo5bJ6yLeFklpa9XDBKSTxQEHkKmsaw0nZWOYaVP1
         2W388ZvbF/dm4YOZLh6ac3IKTbidyuRqyIXeGM0E2lHotfRR6UAEXgnLRF5iNEEYBe3i
         zKhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331237; x=1797936037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
        b=2P4I59mEjHATJM4tBjGpnSN0VEgajlEJZsv9IB8aOfEVALmW3vAtuQAXfrkRWMDlDi
         oHmBOJAXQyLfso6A+E2McWU4uvThuAKLj6M9tz4W0+bWpWyp4CxVwhna7mfRQmI29qt4
         vCn4ADcAbvTog0kHMh8mLPBI6u71smZjjdU4TWHmEUYo/6NfyUnFQVng2nQSfO8zYaKW
         eNsEWUdLbRvkQWhXFHJIsG7IhvzL8smpP4tq3KMUtgm1ifyEob9QjaP5CHMop1peXD/W
         b8j1y5K8IFOw1X3XPqorvtytX8p1eIVfv+iA2eqgp18H+B1qwCAs7Y0sTaifPbVNnQzZ
         uc7w==
X-Forwarded-Encrypted: i=1; AL+hErEpAADNNUeQw+j03m3AdfY+MCtcFEPiUv3vjdkv+TlyXL+oRNSON7GvlpJ6yj16FqOM6u6ZQcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7VqL51zAaAFTsRH0M1v//D6vwIWSA/2vpJOt2U31Mle3tS8Tn
	gCJC6adoFjmhlbiZTIA9K1cPGmVeI/TnABiwXr5KkL7kY89M+kuwpSxrC+QtNhSJbPx8GaqZ5Rq
	2khlc5VG3oMiL6VlumvwFr1Muxt73nAloeKYPlXguBA==
X-Gm-Gg: AZFdTZe6wq5lMCF2odCzwsZurUIswHCrSrR86qQsGoF53f0YjrSTnmsU1m6bqEgXIkg
	lcrVHRNmQzFrEPIDDi6wX5787sA+zMRouRz46xnYMpliRMlSGRkx7BFDwxn9id+flsjkPNzgCfy
	bFCJvpU9ZZy7SkeMvuzLrekfb0PgKG+r7i+F3YxdB9c45Cl5NLn4jNaPaXlOq1pY0v9jLiFhZF2
	CK40/WcbPJoq7i6OLTYYG390JNN12ncPjKGmC9BnbTSZoxxN7V0OHX+ZxULA22uJ/0nnYI6/UB3
	uCPwKR5JoAfk5R6QQsnsyRhaXQDitDFQgU4p3qDqBcf27oaXdgoa6gUeWZS9PtYneyjpvX6E9Uy
	I7RbtQm4LE6dL2nqDCSlNKAxpvAxgsDlW831gTRDICj0dAFNPQUBzvx4NtPtZEYdsAe4wUAF9Nz
	HLqd21BAhfXf/WO+rrTWqZbQBgf/mSlB2pNgtuWKoE5AGG6BVh55jbQRflIgEEQFtR1dd3
X-Received: by 2002:a05:6402:1d53:b0:6c4:a908:5c4 with SMTP id
 4fb4d7f45d1cf-6c4a9080f4emr4327066a12.38.1797331236713; Tue, 15 Dec 2026
 02:40:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Date: Tue, 15 Dec 2026 11:40:08 +0100
X-Gm-Features: Aa3M54ocFDFt10FZUcY0anY74vatMp_PG7Mg6n3js2PQ863y1K-T2SIGmbNup8M
Message-ID: <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>
Subject: [REGRESSION] block: lseek()+read() on one block device is serialized
 across processes since c0e473a0d226
To: Jens Axboe <axboe@kernel.dk>, "Darrick J. Wong" <djwong@kernel.org>
Cc: linux-block@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org, Christoph Hellwig <hch@lst.de>, Luis Chamberlain <mcgrof@kernel.org>, 
	Tal Zussman <tz2294@columbia.edu>, Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
	=?UTF-8?Q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Since commit c0e473a0d226 ("block: fix race between set_blocksize and
read paths"), several processes doing lseek() followed by a buffered
read() on the same block device no longer run in parallel. On a device
with noticeable read latency, N such processes each take about N times
as long as one. The commit was backported to 6.1.y (311427c9384d, in
v6.1.159), 6.6.y and 6.12.y, so it is now showing up on distribution
kernels. It was reported by Th=C3=A9ophile Bastian on the ceph-users list,
with random reads on an RBD device backed by a slow HDD cluster [1].

#regzbot introduced: c0e473a0d226

Cause, as far as I can tell
---------------------------

blkdev_read_iter() now does

        inode_lock_shared(bd_inode);
        ret =3D filemap_read(iocb, to, ret);
        inode_unlock_shared(bd_inode);

so i_rwsem is held shared for the whole buffered read, including the
wait for the I/O. blkdev_llseek() has always taken the same lock
exclusive:

        inode_lock(bd_inode);
        retval =3D fixed_size_llseek(file, offset, whence, i_size_read(bd_i=
node));
        inode_unlock(bd_inode);

With several processes doing lseek()+read() on the same bdev, every
lseek() queues as a writer behind the read in flight, and the next
readers queue behind the waiting writers. In practice exactly one read
is in flight at any time.

Stack samples taken on 6.1.187 while 4 dd processes run (3 samples, 4
tasks each) always show three tasks in

        blkdev_llseek+0x2f/0x60
        ksys_lseek+0x69/0xb0
        do_syscall_64+0x5d/0xb0

and one in

        folio_wait_bit_common+0x13d/0x350
        filemap_get_pages+0x60a/0x630
        filemap_read+0xdb/0x340
        blkdev_read_iter+0xf0/0x190
        vfs_read+0x23f/0x310
        ksys_read+0x6b/0xf0

Reproducer (no special hardware, dm-delay over a sparse loop file)
-------------------------------------------------------------------

        truncate -s 2400M /tmp/loop.img
        L=3D$(losetup -f --show /tmp/loop.img)
        dmsetup create slow --table "0 $(blockdev --getsz $L) delay $L 0 10=
0"
        D=3D/dev/mapper/slow

        loop() {
                RANDOM=3D$1
                for _ in $(seq 20); do
                        dd if=3D$D bs=3D100k skip=3D$((RANDOM % 22500)) cou=
nt=3D1 \
                                $DDFLAGS of=3D/dev/null 2>/dev/null
                done
        }

        time loop 1
        time (for i in 1 2 3 4; do loop $i & done; wait)
        DDFLAGS=3Diflag=3Ddirect; time (for i in 1 2 3 4; do loop $i & done=
; wait)

Results (wall time of each loop of 20 reads, 100 ms delay per read):

        kernel                      1 loop   4 loops     4 loops, O_DIRECT
        6.1.158 (Debian 6.1.0-41)   2.1 s    2.1 s       -
        6.1.187 (Debian 6.1.0-53)   2.1 s    7.6-8.2 s   2.2 s
        6.1.194 (Debian 6.1.0-58)   2.1 s    7.6-8.2 s   -
        6.18.3                      2.1 s    7.4-7.8 s   2.1 s
        7.4-rc7                     2.1 s    8.3 s       2.1 s

Replacing lseek()+read() with pread() makes the 4 processes parallel
again (2.1 s each on 6.1.187), with the file descriptor kept open or
not. The same slowdown is seen on an rbd device, and the processes are
parallel again when each one uses its own mapping of the same image,
i.e. its own bdev inode.

v7.4-rc7 (741be8d29b7e) behaves the same: 2.1 s for one process, 8.3 s
per process with four, 17.3 s with eight.

Tested change
-------------

blkdev_llseek() only passes the device size to fixed_size_llseek().
i_size_read() is safe without i_rwsem, the size of a block device is
updated under bd_size_lock rather than i_rwsem, and
generic_file_llseek_size() does its own f_lock handling for SEEK_CUR.
The lock looks like a leftover from the time block_llseek() open coded
the f_pos update under i_mutex (before v3.11).

With the lock removed (diff below, against 741be8d29b7e), time per
process, before -> after:

                    1 process      4 processes     8 processes
        v7.4-rc7    2.1s -> 2.1s   8.3s -> 2.1s    17.3s -> 2.2s
        v6.1.187    2.1s -> 2.1s   8.3s -> 2.1s    19.7s -> 2.2s

Also checked with the change applied:
- lseek() results on a loop device for SEEK_SET/SEEK_CUR/SEEK_END with
  in-range and out-of-range offsets, SEEK_DATA/SEEK_HOLE, and SEEK_END
  after growing and shrinking the device: identical before and after.
- 90s of lseek()/read() from 8 threads plus buffered writes, racing with
  BLKBSZSET, loop device resizes and BLKDISCARD, on a PROVE_LOCKING +
  KASAN build of v7.4-rc7: no warning, no lockdep or KASAN report.
- The diff applies as is to linux-6.1.y, 6.6.y, 6.12.y and 6.18.y.

Not tested: blktests, xfstests, 32-bit, architectures other than x86_64.

I am not a block layer developer and cannot tell whether anything else
relies on that lock, so please take the diff as a tested suggestion
rather than a patch submission. If it is the right fix I will gladly
send it properly with a Signed-off-by, and I am happy to test any other
fix instead.

For transparency: the root cause analysis, the reproducer and the diff
were prepared with the help of an AI coding assistant (Claude Code); the
measurements were taken on lab machines, mostly KVM guests.

Thanks,
Fr=C3=A9d=C3=A9ric Nass

Ceph Solutions Architect,
Ceph Ambassador France,
Ceph Foundation

[1] https://lists.ceph.io/hyperkitty/list/ceph-users@ceph.io/thread/P3YST27=
UQPQ7KREREY6OZUHWADOLIGFX/

diff --git a/block/fops.c b/block/fops.c
index 084379778..acc60a0b5 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -587,12 +587,8 @@ const struct address_space_operations def_blk_aops =3D=
 {
 static loff_t blkdev_llseek(struct file *file, loff_t offset, int whence)
 {
        struct inode *bd_inode =3D bdev_file_inode(file);
-       loff_t retval;

-       inode_lock(bd_inode);
-       retval =3D fixed_size_llseek(file, offset, whence, i_size_read(bd_i=
node));
-       inode_unlock(bd_inode);
-       return retval;
+       return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode=
));
 }

 static int blkdev_fsync(struct file *filp, loff_t start, loff_t end,
