Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520046;
	b=bOcTL1+RGKsUBa+TqMZJ+yV9WJYBrZuZ99Xm0meLozn52c/ZP7mSAbSx+a1J6aYOBQ74
	 NTZ8s0oNnf/Othd0n5MeiQQ0VsOD4YRdFP2rjxBtL0v0M7UYyjL11ws/vOKUHak0TBqqt
	 OA3YtOSn3fOGhntqN4QMWA4oC1ywxq5zi4aaSh5gI/5wuoLMjb9Rl+GSD6qTvvxj7R7jk
	 5bQ2osaIoMHcN/cvZ3AnI20giY4pKG4lKE4pZ77l8CNMpHsCXajVC72+4lDQEbH+tZf/R
	 USsqQ7D4m7/Wwy4AZmmwscx3DyJJqSfZBR9dtsyZFugLKDZ43+mO9pnzr6QuGePH+oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aFce+ZV9w/ETC7nA1eMlXHrWa0jtslPnGkxfZwGRu74=;
	b=XVBedqkmLBHvT8ApgySAo3CqdTMRawGLV5wiyfWnfLnH6Ab7Kt4XjBQskmmNLnRpR2f9
	 ZOi9cCbZEMfLq/qztW6ZoXg5jtRDfKMQA4NJAvb385eesUhyGzaWGmgmgq//RzARj2QNx
	 LrsmRevXWDrjpVxCJsr2mW9Q9Jh0EM3o22amiwOvzwmV5mQQ/UV4Y3ebXOZO9rYa9p8Hk
	 j6tOi50wyaBTpaVWPxMS6rx70XiFFo12ltBYFUa94ni19cnU+omGFrL5Is39oQG1W73uO
	 HH07s3WFq5aiMF/Of5pnxg40w5xYbFA4o/0NvDUOxNKBkKmGGJrarytI54GQYI0fb2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQTvjAw2;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A48606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A48606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQTvjAw2
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so3170879a91.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798520045; x=1799124845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aFce+ZV9w/ETC7nA1eMlXHrWa0jtslPnGkxfZwGRu74=;
        b=GQTvjAw2woCMFHF+50X1Hq57M6FX9HjaqUSiOGRTycaGN72U3WRmy/I3VLAzjlEs9c
         buZJ9zAYVzeHnls39iEvC5jtqzdnfXpD/c4aH1sBLWk3leFs0z/gI7E+OSLinsmbVoCO
         j7uRBa3Dt3fESXNcdJKHtniCkOHSkGiYg/hzhk0/BaAYH+AcGGO8CIvYb3SPrhlJkUjz
         V0DInSia6i2IArcRgEIZejzGz/MLS+eqPIxqjSbAlhwP2zUBo3QaGEHgVj5qswgBilzn
         kstv55LeMv/K0uQHKrYkX2UUumjxxZYzI+NC3CiPQcTrVB8YRpTOFI1sG+bg+Jy1mOYy
         Lucg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798520045; x=1799124845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFce+ZV9w/ETC7nA1eMlXHrWa0jtslPnGkxfZwGRu74=;
        b=LG92Apm25OF6f+6zVZn+phaeLc7CW5WbxMrkjaAWLPZgIkY5GmzjNNH2XpEBppauzk
         nfCEKsUUztThDE10q+9QWuJeBipNv3IbFtqUW1lSj7dWOmprbGee+Gd+S/goGmCa6ebr
         WpgxHHo7yHHAKYbOW2vWwcwiHPYawYwlJGy+ik/vL1NKTleUGaHmsUesc2MHXck9V/9W
         GW0KaDH5wmF57G8e8laXJL89r5utEkXAzZZOTpffdYooeQCzrcjp4watmUGXb7ImkX/9
         Ld/1Z1D52W9bCYumfZdXHDqWor1xyoY1jBQsAszBMsVJraGBEFyy1HMjyDwNzNhh3JAY
         hjsg==
X-Forwarded-Encrypted: i=1; AL+hErHd2xsJfX1x0z+LCGA7tTuEQdzsTBzHXdSCMj/oH2vgbClvBprUIt7/k8AxJ/+qEbvD91LnCNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYpf2Mhj8r56NXZTAW4axXEj4OWjx1dzg98pcPu+vhrZLBcdB2
	LF6bgLA7fIjwWi4JkRy/RVhL+aKXVxB1luPCSdEveLYyKBZWV/GrTcKU
X-Gm-Gg: AZFdTZd0Q4RVqb1sSyd1HrN42lGF8hKjX5z0DpRXYj602/wGSgdheO5QSBoQULOiyxL
	+q2PQisHIYkQHCSgI0EaBMR9uinbkL2epqnUHcdnX/Iql/jN3vZLJTMMtjQVfUNSEKSujcVp6IP
	VLJXCzyAWw7Jahsr0P1tE8G6/sZRq9cLU6423qVciATp4vH+cwlIemlt0Xe62+CXIdDSKtSGy5l
	96snRinW3+Lm8y4z/Rid+Or+GN/ZEp3D7dzGW6PlvJ4BDECttR7oMMFXqG+teMir7zGTicHGsKV
	5QOlU1wnIsBudHrT3Qpt1XfCT15IFETq4/Mm2X0UlbLb95YM4gR52A+HI42nDnoVYq054Apbc0O
	RZ6ZqPBFbKomUlbXcxXsxZNuBITZ/b5HllsGJdwysAO9vpNZQCoDJn3jldW58v65z7MnRwUBre3
	vwjzSlZHGRKUgaDcsKSz62FqXN19E8HEym6J3l8XhbBJslSvy+wTApAqmAhM0hPgqDFoQPaOFJf
	yfuIYGQN5t4gSpL2K0X2ApSWbGsW3nik1yuaQXepTsp+8EHBpOzE3bSaSMjgUYwBrOYTb4n0pSV
	CrxFR/0AS/eRKFq5NuLzVv0OnmWSYPAglqmzOranx8qY77X1GlHd0wYkBKvK6P3R14wpcvVeqzS
	D9+0mIg==
X-Received: by 2002:a17:90b:39cf:b0:3b3:ba43:54c3 with SMTP id 98e67ed59e1d1-3bbbb4672camr14863414a91.33.1798520044774;
        Mon, 28 Dec 2026 20:54:04 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fd41sm21093711b3a.50.2026.12.28.20.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:54:04 -0800 (PST)
Date: Tue, 29 Dec 2026 13:54:01 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: use ntfs_index_iget() for index allocations in
 fsync
Message-ID: <azM86VzeMFXLs5dM@hyunchul-PC01>
References: <20261228055344.2084116-2-wahidzk0091@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228055344.2084116-2-wahidzk0091@gmail.com>

On Mon, Dec 28, 2026 at 11:23:44AM +0530, Wahid Khan wrote:
> ntfs_file_fsync() walks every non-resident attribute of the base inode
> and gets each one with ntfs_attr_iget(). A named stream of a directory
> uses the same file operations, so fsync() on it walks the directory's
> attributes, including $INDEX_ALLOCATION, which must not be passed to
> ntfs_attr_iget():
> 
>   WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
>   Call Trace:
>    ntfs_file_fsync+0x576/0x1290
>    vfs_fsync_range+0x1ab/0x2e0
>    do_fsync+0x42/0xa0
>    __x64_sys_fsync+0x32/0x50
> 
>   ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
>   code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
>   4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.
> 
> The volume is healthy, but it gets flagged with errors. With
> streams_interface=windows and errors=remount-ro, an unprivileged user
> with write access to a directory can turn the mount read-only:
> 
>   open("dir:s", O_CREAT | O_RDWR), write(), fsync()
> 
> Use ntfs_index_iget() for index allocation attributes.
> 
> Fixes: ae6985a0d20d ("ntfs: flush sibling attribute mappings during stream fsync")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
