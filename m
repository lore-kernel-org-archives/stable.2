Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229179;
	b=LBKIBX/X7alM1xxags1jRI3mlcRGB1jzGl1yFtek/glFG605UWPq+CIu3Wu6jip4C2my
	 pIlye5l/+ka5qNKwYHBB+BvZtcrKOC8qHqaDN2JnbB5P094lJmLSQ2sNnTEIF3UpGR6XJ
	 2Y5/ebA0kuGfZRfhrp0VrlNOES2DGeJdCQV3h7Jvrx7a9cT30wTv/CcxaK1huUQg+PoTO
	 t8X2NOiCIsOrwZ9k85ebXg+4HAenvvIcdwlYxfOF9ohtJIhXMq18YeRdALTRwJQ6fJZzc
	 Jg5/ldOOLKYEiqWwUc0j7l0INfoHLyM0ahFEk8QYHAOmEvO1GgZi6DRIinDfJ7bOgMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
	b=5qPSH5kSm8odDZmDKTBiZNMmoveDhz2EoVZIG/qrhitTdj5P9qNL2q5hGq9hoqznJOzO
	 OzZaarI6G6OKtm4eDGVgQ2vKQGjagFZqMGKQiBvCgG+OzIHAxsd4UozS3NpUruHA2hYTf
	 YXWHoigGoCPllFTP/vzQ74NtuA8Kn3OzPDwCvNDgVgmu+FepcPa3xaL1dDXz8HvOzKtx7
	 a+ZyiziUCLeHujUdQDTnQWbQLOwdcPTTWPBdgHrRVCxijQ2Jj8aJG4D+9zF3N1G/Qc7Hu
	 svFcygRnu/h1O1FuG7XNPq0YjuDBeSxl1rDJ+9ogAx4RTxpHEca6Bzf9mY8bF3r09RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5NwBCBL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B942606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B942606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5NwBCBL
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so3264926a12.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:19:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797229177; cv=none;
        d=google.com; s=arc-20260327;
        b=F378cmsn4ExNpFLQW2UdIibYrvOvVdN+pHvGLYFgROgrlfmKXgWOEg4F2UqPLwP6YU
         hRWfaO2TDStQJVl2Ylgb7KTzFGwRs+Ifi2fcD6kFXEDBWWdda6D7j8fsrAHg0S7om1Bn
         YG8vqDUR/ngmX9w6sx/SXbuHx+AwOSv8Fc5skYxHqFT8Sx/tfyj2z9XDjZ/KPtm3sBl4
         E7xD+Qthq3y3/cJwsozXl5aGY3SmtiuJNKZHWYK8BhIO30JjF/sRNmyB3f2tSmPsH330
         UW4mMr4j/qTiBwL+7iE5CF0ZerKGx0txSi5JdRBVvkB8MGrpe7Q3mVduRNTTtImWMXrm
         rwlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
        fh=EG7Qkjq1SF0tBDXl/PUp89f5fA3V1kQH+9aNRnjutog=;
        b=VD/XdJzwPN2mwcLAe/+JOUMLRe6Mnv0JQJofgeSD2Oig2sSz7Kbs150UUs4ZyrrSPW
         ilcOUkkvn2M/2FTCQQR+fTXQC2zk5W1Jcl90LJiJBDvESyOFfB9pI5lRkZEAzJCsSLs2
         uRtSJVxUMXkTLVtrZO8KLqfKePSMxpIMVUhe4pmF/CEz4wnEg1OeSO4FbR2+cUq2OROS
         KUpf5+YQ5grh4L3jR9Rlsvh6tCWfsRXAyhpEjCq4pjPzCNIKklq1MJEccetUl81T8WUj
         ql/fenqOLj5RmvyNH0Ny1kxFQIP9+jTbKTqIWJwnQhHk5N9XC3PXczo0zX4xlLfjYQWU
         my1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797229177; x=1797833977; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
        b=R5NwBCBLV2hF3k/B7IWNIFgPtTbTFmlZ7NbN+NVglnI0s+1q80UaZtB/rD4KynmTaY
         Ogauk0W52MEihdNGZki8gCdwr9cXObLXag9Ijk5iVh29HOY5raj2+mVgA1xfLKBM7FCl
         KFid+Zg5pymMf+RjNraRlM0jdoNAuCPzzz+UIdPQaDwvH0I/RnfOJ2mexAjw7xu4wIn4
         tzOWetD3NPb0IuUV1XpCYeuWbwxFSbcZ7MAbqxgQSWYlGEbQ/tdp8kYLVCFSo+nG20QK
         LKQmx+hf2vEoId/jvSUx1Z9SDAaywuaAZh7/M9E4rC0j6U3HCU62AKpznDtoIjpOe7RQ
         IhDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229177; x=1797833977;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
        b=y9WK/a8WcV+BA9gSd2y0OowcL8vhFBE+0RatlwqaAx8pgmBo0QO+dNiojLrg82Y8GM
         JO6fsuo8F0HqlPAzYF9JgIys9j1WSz4LPWn5YedmdGr7zVKvEyQapr3Rycvio0TR0o0i
         4ogCnyu12aS7O/77RddDFnHyWtuCP8/bBHbuDMSlGMpvZuXSGjNdvG6Txzuel6Yd1Dzm
         gWZyb1vICqN01VQ2Y+aZswl6zwF8AC0FGSHnWwvePxzKzjoYceL/eOemExakGG3+h7fG
         i3+VtAXqLiT6VIw9BsIcQt5BtgB/IxhO84fmgr68rDrcGp1F+8F6x/PpaLFE9IoREB7K
         yTpA==
X-Forwarded-Encrypted: i=1; AL+hErF6aC5fGa6FFuYPRoW5gxCyIdsX2BrrjmOuX2Y+TXShBU+4fbKOtby06dvHi3umVlfJD7S4zFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5Z9TWV5ZZpcE9Eued12uxhOTpEfrLxZoO9IkKzWssZlapqGs4
	+3oq4VMp6t67UaVSMlqBTzPLL2TBE4//bF26gxgUARVQC5GB71AmxYd/z9AoK+KBTcVsrQI0Wcv
	bdjYjAOLSLRVCPtvgaYAfLoIJZSjAQRVuvaq1hoRenWdab5YKiuF72uGFC8z8
X-Gm-Gg: AZFdTZcoabFd5e605acG04w90l8sPLmenkrapHpse7WYpO+04mwVz1yKqt9vnvTCCO9
	vULGIc5CdrQ8+kN9/3vPdCutVz+nsuqdJ1fVbfwmtsLSBhdqSRJrZxBAfi64re5w5GOFKk7BDXq
	i1BC/BWBfiNWoBJpwWBoAc9RYzKPJpo2ZoHM3Me6FKEGAkwvG1U2354DZlkJw8BddgoV+/dbfHs
	wuvF7Pu/9cS1rCB0Orixy+Hj4oUyMtK0PNcV/ElA6yDtlxOUqKO3uGOvp5DjUfkXg9mtWzzwbmV
	FmwCpHW3GHeDQ/7e3eMBHTMXxJtcflOZiEPMvIIbYPW4ADOf3ufW1xBcs29BsmmnkUcwparyzLu
	WUj/90m/hpR+JNj1MHzP6mO4FMhK/r2bTQdpDWm5jwE8dR0wlnJSMZoRvyU/4Zu6K9zMZEZyRFR
	5NuEUk4RyRkq+2hBpYMuVAdZpw3es=
X-Received: by 2002:a05:6402:c74f:b0:6bc:2073:15d5 with SMTP id
 4fb4d7f45d1cf-6c36887744amr2607547a12.3.1797229176874; Sun, 13 Dec 2026
 22:19:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com>
In-Reply-To: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 07:19:22 +0100
X-Gm-Features: Aa3M54pK7bMx0i8TJ_j2UUGymW0X7n5eknbJn9nsTokNiHaNmPqOmza9e_gpkCY
Message-ID: <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com>
Subject: Re: [PATCH v2] ceph: do not copy unset bytes into snapshot file handles
To: anhnh.4work@gmail.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anh,

On Thu, Dec 10, 2026, Anh Nguyen Hoang wrote:
> fanotify allocates its buffer for this 28-byte handle with kmalloc()
> and does not clear it. A FAN_REPORT_FID event for such a directory
> then carries 8 bytes of old kernel memory in parent_ino and copies
> them to user space.

I tested this with and without the patch, KASAN kernel booted with
init_on_alloc=0, CephFS from a vstart cluster, nfsd in the same VM.

Without the patch, 20 FAN_OPEN events each for d/.snap and d/.snap/s1,
as root and as uid 1000 with an inode mark: in 70 of the 80 events
parent_ino held a kernel direct-map address, in the other 10 some
other leftover heap bytes:

  ino=10000000001 snapid=ffffffffffffffff parent_ino=ffff888109242800
  ino=10000000001 snapid=2                parent_ino=ffff888109130d00

So what reaches user space is mostly a kernel pointer; it may be
worth saying so in the changelog.

With the patch, parent_ino and hash are 0 in all 80 events, and the
handle equals the one name_to_handle_at() returns.  A handle with a
parent (d/.snap/s1/sub) is the same with and without the patch.

> This changes the handle that NFSv4 LOOKUP returns for these two
> directories. [...] After a server update, a Linux
> client gets a different handle from its next LOOKUP, drops the
> dentry and detaches any mount on it, once.

Confirmed as described.  Without the patch an NFSv4.2 LOOKUP returned
parent_ino == ino for d/.snap and d/.snap/s1, READDIR on d/.snap
returned 0 for s1, and "ls -l d/.snap" detached a mount on
d/.snap/s1; NFSv3 returned 0.  With the patch all of them are 0 and
the mount stays.

I also tried the case you did not test: an NFSv4.2 client stays
mounted while the server goes from the unpatched to the patched
ceph.ko (nfsd stopped, cephfs remounted, nfsd started, dentries
dropped on the server).  The client's old handle (parent_ino == ino)
still worked: stat of d/.snap/s1 succeeded and the mount on it was
still there.  The next "ls -l d/.snap" switched the handle to 0 and
detached the mount, once; a new mount on it then stayed.

=========================

Not caused by this patch, but found while testing it: decoding a
handle of a .snap directory on a cold cache fails and leaks a dentry.
On a fresh mount, open_by_handle_at() with the handle of d/.snap
(the bytes name_to_handle_at() returns) gets -ESTALE, and the umount
then hits

  BUG: Dentry ...{i=10000000001,n=.snap}  still in use (1) [unmount of
ceph ceph]
  VFS: Busy inodes after unmount of ceph (ceph)
  kernel BUG at fs/super.c:731!

This happens the same way without and with the patch.  The debug
log shows where the dentry goes:

  ceph_handle_snapdir: ENOENT on snapdir 000000009facd9c7 '.snap', linking to
    snapdir 00000000ea6015a7 10000000001.ffffffffffffffff. Spliced
dentry 0000000084356b83
  ceph_lookup: result=000000009facd9c7

d_splice_alias() in ceph_handle_snapdir() returns the existing
(disconnected) alias of the snapdir inode that fh_to_dentry made, but
ceph_finish_lookup() then returns req->r_dentry instead of that alias,
so the alias's reference is never dropped and the lookup does not
return the dentry exportfs expects.  nfsd gets there too: after the
server update above, the client's GETATTR on the old handles left the
same .snap dentry in use, and the server's cephfs umount hit the same
BUG.  I will look at that one separately.

For this patch:

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
