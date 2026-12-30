Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672014;
	b=MSFgQ/qAEfyxXEgJPloGrJywEKtQPGqjHrhKPzR6bD5pQjIIjgdKU2EKdPjjv75S+RtP
	 5pCTn6R6gDvaOJFpwJOcrhUag1VMkUwqltR3+8JLbATPMuHaDBSXHvYP+i3vEHF1nR9z5
	 /NOMOrAtqLtByZ6MvCK/5Ny/xMCcRsl13pD2HgNZ5q8YRe4rVqPOYlsZTkX4VyPAgzDpd
	 gcxXlqldEknb/HRbixpWExs2nCW43xshOHDIPKBHSLtrReO6n8QhM7l0NR4HBkjFxSsoy
	 wjSaGgYUz6/Adl4bdMjaEZO67Ss4pj1MfGl6uc03V47+/mURySDEmlhutFrZby+MVWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=SfiA6genkpEp2SGlPoGw9bLOs4jWX7R3GifKjEXpe08=;
	b=NtXZmh8YkA+0ugJrGucnjQaHGwFYbDSl1yllhrXIHFeT1I9IQ7LqjyHHIVPRYdoBFls+
	 nKB3VAg6QJElm1wIE4pfYB6T7uPd5+Hvl8pyCuab2m2RHn/pSvUN6MrqjQP6Z3k5U4MpX
	 8zQhNFfFkOUbUi4gUZ0S/C0a81rd+Ly8kOXZfcsORJ6qdrUqUCbgIEvy3VA+onuo5XUx3
	 VNHclyWbOyFA+WV52w87c5bWE2Yx5uUnvxc/Rd9fmmt2KigRQ8EG/ilc3qe99C/0nrUpR
	 cStsLRfXWnGqNX69BkaKKgJrwKDdJucAJlti7Mgu9OY56qEHlFBRfi68t73aYPSEzqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b9aESZDU;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AE2606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 23:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AE2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b9aESZDU
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so5095172a91.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798672012; x=1799276812; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SfiA6genkpEp2SGlPoGw9bLOs4jWX7R3GifKjEXpe08=;
        b=b9aESZDUpC09+SwAKi06/r89dhy+u1lMX8MaczzNxwvygnumuOp/JGBYcJLEWSdHvD
         zQf+Sun93hUiTpUOoxCfo+HKeP6TNzmf08F+DAPrmJPHRh9h6foM0gwzTe1CJM3XNe15
         MEqiObwnAcE228ofgTRN1G83AtblI6huDlHGLqgmwFrEOcZfmv7LEEmdfaAzQ4cx/n3c
         zPh1dB7XtseWdE+iReKrsyB31nh4WaV6sWTX023xat1MXGfVJrBAskgS2KXtvnGn8Bpi
         EEa0JxjJVCX9QAvph/VloqfejJTYf8g1KIDv7j4aqtlBjyXU76eFES+FSUMv4ZDzPoDK
         e0EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798672012; x=1799276812;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfiA6genkpEp2SGlPoGw9bLOs4jWX7R3GifKjEXpe08=;
        b=1j3K/RzfrR1T5SfCZT1CXLRD+js45G1RfA9kJ9qQOPD2vrsE9BP6PtUYLA14QipgIC
         NEnSpXvxWH/5COlbwKZvWns2X0hPhKRvqaua+oojY6QwyIMnrbb7vmlUC/8LDwtrHV5H
         WjFiRUszrwiensMv00nhXsrVvqFvgArr1Cymahpni8EwVMo3kQaWuluyAOAYVwZ5/9vw
         yeAES2ooyvzCof+xWodvchk9/so8JsSrf/upZhSO21rjbfEDwmS7awi8HI0Zlyl/jNCU
         cJshXaHwxqpPZmldte9WBJIY3s78iR6LyR5ATPJ+Tzv3kB1jc820bAr98FXAzvaCoHPN
         Z2mQ==
X-Forwarded-Encrypted: i=1; AL+hErHJRBW0TyclDt5SrLwlbPObVpbwqjGVuWwpTftQexER/U9/qztkd+A9xhJp7JedRDlD84KIHbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmqOWm30bmry0ewb/DfbORakwBYNHzon+LKRGvQrZLzpCSeM80
	+QH8v5HwQYMIucibxCgyvrX9QwixBI7n7X62ekeeLPuNs57XG5PBovXjsN3cJ8i2tXM=
X-Gm-Gg: AZFdTZfJiGIqzwxMxixAkhx3QR58aRagmhCCNzhSXqdPG8zwrp982qTaLgcYed+NEAn
	Kb8vLp26xQmIgb6PCiBGFpTwn82Zc4ig3qWQPjqEIQ/kO45WpA9vIcZjP1AXArAQ7qAd8pCpUCl
	vZva8Wy5zRykrMiiIAptWT8oRWGynS6uCJLRKy0zUyo3tZVuuos88Q4k18RLjbOOG/hvKan1OfH
	qwQm336njHAwug2Qq2NZ6c+ehMvLOB7GJVi3EpZVFZ7Bj4IxvVq4PKzpHSFwRrqbpg5J5ELXrUs
	QCTUF9Ym5Bqw8obUck2ctH5T+g4LwuA3fWPz9yDkDkmOpc2Q+7uk6Q35F7Uj5kIHXH0jSK1G93e
	BruhbVIC+G/F7r5uvRp6rXagY6gfsjocuARTWS3k3WHbxLtD0anHnfxdr5BcyO8n3gHmNmtEXpE
	2nw70z6UAGskKnmfQTfU+RBan+WmneF47rAvzOGeoJTKo9zgDnVsP7h5BCYMvl565phPdkCKrIF
	fB5HC8A7oq+ocIAmZ8hj68gEBLJ4tk/r1YW4H4Pyq0QNllcEFAqhQ4h7DXFIdmJPXUnue3LUDhI
	hG+iUrFNfwXVj+oOdGjsz4R04jMT456smchus5OD6luSgWBULKM/0C+7aN9uxa5q9Uon354VhX/
	RzwJjc3qg1yhd8tRUMTblnVdPFsZY
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id 98e67ed59e1d1-3bc587a42cdmr11259063a91.65.1798672012177;
        Wed, 30 Dec 2026 15:06:52 -0800 (PST)
Received: from smtpclient.apple (S0106ac4ca5ff81bc.ek.shawcable.net. [174.0.78.230])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm14498434a91.3.2026.12.30.15.06.50
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 30 Dec 2026 15:06:50 -0800 (PST)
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.3\))
Subject: Re: [PATCH] ext4: reject resizing bigalloc filesystems with partial
 clusters
From: Andreas Dilger <adilger@dilger.ca>
In-Reply-To: <20261229120948.3499384-1-foresthhys@163.com>
Date: Wed, 30 Dec 2026 17:06:39 -0600
Cc: Theodore Ts'o <tytso@mit.edu>,
 Baokun Li <libaokun@linux.alibaba.com>,
 Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>,
 Oleg Kiselev <okiselev@amazon.com>,
 linux-ext4@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <6341D5B9-476A-4852-A232-C329076E68B0@dilger.ca>
References: <20261229120948.3499384-1-foresthhys@163.com>
To: Forest Huang <foresthhys@163.com>
X-Mailer: Apple Mail (2.3864.700.51.1.3)

On Dec 29, 2026, at 06:09, Forest Huang <foresthhys@163.com> wrote:
>=20
> ext4_resize_fs() rounds the requested filesystem size down to a
> cluster boundary when bigalloc is enabled, but assumes that the
> current filesystem size is already cluster-aligned.  ext4_fill_super()
> does not enforce that assumption, so a filesystem with a partial last
> cluster can be mounted.
>=20
> When such a filesystem is grown past its current group, the resize
> code may extend the group starting at the unaligned block count.  The
> group-add path converts that block number to a cluster number and can
> therefore free the cluster already containing live filesystem blocks.
> The subsequent flex-group setup also requires the old block count to
> be at a group boundary and hits BUG_ON(last).  Thus a resize can
> corrupt allocation metadata or panic the kernel.
>=20
> Reject online resizing when a bigalloc filesystem's existing block
> count is not cluster-aligned.  Do this before changing filesystem
> metadata so that the unsupported geometry fails safely without freeing
> an active cluster.  Filesystems with a valid cluster-aligned size, and
> the existing rounding of the requested size, are unaffected.

This seems like a not-very-useful solution to the problem.  It "fixes"
the resize by not allowing resize at all, rather than fixing the =
problem.

If there is a partial chunk at the end of the filesystem and the device
is resized, it would be better to "complete" that chunk and then have =
the
resize use the right offset for the rest of the added chunks.  That =
allows
such a filesystem to be resized rather than being stuck at the current =
size.

Cheers, Andreas.

>=20
> Fixes: d77147ff443b ("ext4: add support for online resizing with =
bigalloc")
> Cc: stable@vger.kernel.org
> Signed-off-by: Forest Huang <foresthhys@163.com>
> ---
>=20
> Environment:
> - Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
> - Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
> - Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.
>=20
> Testing:
> - Unmodified kernel: The ioctl accepted a resize from 65535 to 65536
>  blocks; ext4 reported block 65534 already freed and diagnosed a
>  corrupt block bitmap.
> - Patched kernel: The resize was rejected with EINVAL and ext4
>  reported that the filesystem has an unaligned block count.
>=20
> Reproducer and logs:
> https://gist.github.com/ForestHYS/96ef630df598499896113e09a84ad12c
>=20
> diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
> index 8bc79819ef16..4ae059a510c1 100644
> --- a/fs/ext4/resize.c
> +++ b/fs/ext4/resize.c
> @@ -2036,6 +2036,12 @@ int ext4_resize_fs(struct super_block *sb, =
ext4_fsblk_t n_blocks_count)
> retry:
> o_blocks_count =3D ext4_blocks_count(es);
>=20
> + if (ext4_has_feature_bigalloc(sb) &&
> +    (o_blocks_count & ((1 << EXT4_CLUSTER_BITS(sb)) - 1))) {
> + ext4_warning(sb, "can't resize filesystem with unaligned block =
count");
> + return -EINVAL;
> + }
> +
> ext4_msg(sb, KERN_INFO, "resizing filesystem from %llu "
> "to %llu blocks", o_blocks_count, n_blocks_count);
>=20
> --=20
> 2.47.1
>=20


Cheers, Andreas





