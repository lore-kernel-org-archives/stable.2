Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554093;
	b=E8/x0l+ayad6yJ2qf9KKqW/0GvbtOZNI0bw/gPeZbbB3pX1qsHqWsiJOA5/jJ1Z3T7kG
	 Se2udYwk5vjK/aGn/ldBdexNQoyGUJEQqsHkT1knD0IFlugbrTKK4YFsmpSMFscppgryN
	 4lCQPGZNSllyj4tE9Yl2eOIno3BMS08H8qi/mEPbRVzIxOb6A2KaX0emYWOaVw51UQlcY
	 wAIWrqzgkFkK3DREv00cQ0U81oJzx6f/8DUEDUyekHA6wW5GUPkKS93EjTjrS2UgY1Dl9
	 Axv5qluSGKIH3sgVkwB3jUZodXTmfNQNMkyybQQGNZrEceWSTVT7I7W33bCVhNOA0HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
	b=JJRSLraOqP55h881tezqTs0t0+0VTUh8nucL1hKfI3URMyUBN8q+KTELN5Uh2DKuh9UH
	 2yQkT+kDrAEJc8X7c/sFYw/xgY8GHtOua0jwfulmTx43wHLNtewKZPj5g1N/q6yeePwQD
	 2QrWf4fpnTCwbl/I9DmVmywV/8vAMhNYxYP8BDClxWdXmm9KNQ/yIiGVnsFIC/SRnjnTc
	 ABM8TP7/tgA3F3/pZO1HKOLqAFc6w4EsHaKI9JKa2pX30/LPqlHDp0/Lz07JHZSOpiZUl
	 d95ih52cU1X2GVmdRlHwzAyMjJ24M1JpO0MfPRnCXMEWWyEoi+0ucslTkEoqCpT6iXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7g5QU3L;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE7B606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE7B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7g5QU3L
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9215934a14cso14523866d6.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554092; x=1798158892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
        b=W7g5QU3LTThvBBb0JU1VOWpVcOOsqO6jQvQ7narAJF1W1UvkY2JdyHNRuBkNIfv2Lh
         ddFsK9wTfAgOPqn1l0dUyFv6Vv7oZ9Rh25z2uxBcJoVOi6s834kII1cf1hcpSeeBKynq
         ls+MaFWhNKChxOU6/+y3ltb1EnWpMOOVfWdFFC+OTRPQOCBctSuyzVwJZrQNEHySp9fD
         nU0p2o44zvDPwlcRhfhE7ERoygtVSu9JyulI4Ugaqar4RWF9mGMQnGLJbn5SrNzd+OzV
         ZnNGzdqnSByPzdRuPPm/Jqh+KNJPWSrnQykgTMLZP5KhZz61w6x/148+aHifNqUTCCVA
         QEGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554092; x=1798158892;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
        b=GiFxT2eiGyAsxlcLzVdyS7yRL8qNnyRWGsKqWS+QwxZE3nn9pySWALfQFpCGR3Ovy9
         Z6kowAjsOZ+mlqLYkNFXFKEWFZq8p09cGe4az0/8Rwqaqn9kyhShUzdBdH7UXF2YS+pb
         UiBMmHoj5BmeUzPeHnMGRVRRFl8zJBPRLgYNQgMBgOTx/wqNdq3/OaYTlrFUfsyiIEK5
         JbikCXQ/0e9RWcU/FB2zVbA68HC+YPTZUmk8s4Eup60NZqHzdMgMJ0pBHf7lBMnEPx5/
         HXS4mkxovahNnnqQWrbtCDiP2FMJwZzdJP4qkRLyLH7AuC5RLPUc81oq4noqGfNU7hdB
         GFOg==
X-Forwarded-Encrypted: i=1; AL+hErG8Jw7/iEeDhYotvhw7eFQpQAnvkrqVtaRl30PB0PHXV7mga4fbpctg9rk/rbmcNWgFiWywpFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFFyTqq8epWLVUpS+J/ThzidzwolUn27Cma0TQ3LI5lnyx/iBz
	4xFzp6p684KDjAuNS2SlQ+uhYs8CG0eyYdd4oCAigwnlMj3pbQR+brnxFdCtrUC7EDAzlQ==
X-Gm-Gg: AZFdTZcozgx6FMk0NtSO8OgNB/yXmjI8KLqAzl3pH5OZkV+ZwY8aeZbagZYpvnk7evr
	5/ZPb/KR6m5tNKP4UPu0IQsKlgcKKm/TLKRRl5siTk7ys86jFkBbXhu00hCpu7vDmkPefnmuQRo
	3KTf1zLS0Ex4z+nuCmXPeDURC/KFSbY7EtynknpjXBZMfsYomv/aV/Lg/2UqAQHo8cp7iZKiQAk
	4+3I3lC0rgeVARGC5XsZMmHehwx/zQTV3SoJMNNw39gDZ1VOR2psUROxu5/TkBhHxOEjXNA4D85
	ciQ5bMVqvxjIkoqvNvIPvqzeBeJMrFTRIrmTYjzHC7gHgnMTINxo84gqiPTjzZXtlybQU5Lmuq6
	tVcNSyEYeTvvZNNJokIQ9obeVe0Zwl04k2Bcx/HHL+hn6OfhoBQtL0j2J++Vvjd1ZdxPb0Popjg
	qSe3rCIrkmn/DqUfWvXaYmm/d6Hx4BwLucWedMWG3bVdmuH7gZBWdJZXMnBl01sLEBfqZTs7QXh
	Q2n8n+HrwgRxFLhlgDQMMlmXtVR/it9oPE9Kk5C9HQH0DiTv59P8AWJFNFlZtloAWXN4tFQVI/5
	kwBJ+FJDEB1/hwmaTwqL8vHJBGvDl0NRb3ZFu5i68E9yT83aWcV/Xs7v587DYH3yaXjS56As0W5
	4Z/bcM3rSpENu2oMJYRGa9SvuK8Z9aWoJSz2pOQeWTpjle/4=
X-Received: by 2002:a05:6214:5f05:b0:923:decb:89b3 with SMTP id 6a1803df08f44-9245336f4b3mr72980596d6.22.1797554091755;
        Thu, 17 Dec 2026 16:34:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435824798sm56914146d6.32.2026.12.17.16.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:34:51 -0800 (PST)
Date: Fri, 18 Dec 2026 03:34:49 +0300
Message-ID: <68dd59dfd04fb43c61d2d1ddfbaf9984.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?Q?P=C3=A9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
In-Reply-To: <20261217164132-mutt-send-email-mst@kernel.org>
References: <20261217191106.18-1-ndokutovich@gmail.com>
 <20261217164132-mutt-send-email-mst@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Thu, 17 Dec 2026 16:41:52 -0500, "Michael S. Tsirkin" <mst@redhat.com> wrote:
> And? What happens then?

Hi Michael,

The wrong offset reaches the VDUSE backend through VDUSE_IOTLB_GET_FD /
VDUSE_IOTLB_GET_FD2 and makes the backend access the wrong part of the same
backing file.

I reproduced this on an i386 kernel (7.4.0-rc7-00213-gf6d1bb828be5, same
tree with and without the fix) with a VDUSE block device and vhost-vdpa in
VA mode.  A tmpfs file contains 0xaa on page 0 and 0xbb at file offset
4 GiB; one 4 KiB page at file offset 4 GiB is mapped MAP_SHARED in the
vhost-vdpa owner (pgoff 0x100000) and registered with VHOST_IOTLB_UPDATE.
VDUSE_IOTLB_GET_FD then reports:

  before: offset 0x0, and mmap2() of the returned fd at that offset reads
          0xaa (page 0) instead of 0xbb (page at 4 GiB)
  after:  offset 0x100000000, and the same mmap2() reads 0xbb

I also mapped the returned fd MAP_SHARED with PROT_WRITE and wrote 0xcc at
the returned offset: before the fix the page at file offset 0 changed
(file low=0xcc, high=0xbb), while after the fix the page at file offset
4 GiB changed (file low=0xaa, high=0xcc).

vduse_domain_set_map() copies map_file->offset into the device IOTLB and
vduse_dev_iotlb_entry() returns it to userspace; this is the same mapping
documented for VDUSE backends in Documentation/userspace-api/vduse.rst
(iova_to_va()), where the returned fd is mapped at entry.offset.  A VDUSE
backend using the returned fd and offset therefore reads and writes the
wrong part of the backing file (4 GiB earlier in the backing file in this
test).  Both VHOST_IOTLB_UPDATE and VDUSE_IOTLB_GET_FD succeeded in both
runs.  Device reads from guest buffers can therefore silently fetch the
wrong data, and device writes can corrupt unrelated data in the file.
Eligible shared file-backed mappings whose VMA starts at a file offset of
4 GiB or more hit this in the 32-bit vhost-vdpa VA path (e.g. an owner
mapping a window into a larger shared RAM file).  Only 32-bit
kernels are affected.  I can send the small freestanding i386 reproducer
if useful.

Thanks,
Nikolai
