Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798607323;
	b=IiDbJfFWpLJU13ETg9sZO5t8OFuk220iA6SXAsJv471UTMZ/6AbYSxGi3TpaDBMXtqh2
	 n3ZH0cx1+8PJYMtmDaf5qvlxZBvKMxr2DUbNmubmdyXDq4SyGZyvQJJIQaeoCFw5vi7hd
	 lk/50b9iaXTFEP0jd4QvxcheA+ZcDsFNAfycrMjBGk+PebTBxYZOeDTILu1PXSh9JNbi+
	 DMVqSnhCpwKUgNqoL0WwDZkb2kOl+84VNBB+UqHVPlXqV+AKr37j+V59GyticnUVVxUxU
	 83hTbltxOuuU9cpgVlPk7xLYNlmdw1IpmbEh4qPhVe1KEg4cOJN0oZD4D1owQ3NSJLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VB9aoIo8HqgTBG6/bNILdLAwPhENY71WnNnx+ifzOYQ=;
	b=oy+tZBo9zRa3H5xfJkM77jmW9jHUtWF3SnjeZqTMePt3l9/VdsNqcmDPq8Op/ofp/Pu/
	 i6xx5RpvxAzShz2AnBL9Jhm1e5pvgRm/gMRMw1ex4Gm1rKFYjxRnGQXkqdnaUnAOTOs2s
	 tiNZRaPD4pjCrxHNSGdeSpmEX4OBJAdHyfUx9NH/llyUu24S7PdhF6rbLYq0mij/YjyUa
	 9v6y3hahHMnSCSxVfIjNz8dZOtJANNy3Kv+jo9lFhDyNqKY6aydO83V9QNQ8feHGq64d2
	 w4MWTr59aQlWSDADGeCUmg4DHBUDammJG9LieMbRAgqKBAyyDBSnyxynMmMpOq++9LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Sv4/QweC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87633606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87633606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sv4/QweC
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-95275a6db79so686195685a.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 21:08:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798607322; cv=none;
        d=google.com; s=arc-20260327;
        b=G2QRKW55WVhM4HSKSarxnHYvQZ1mox8w37BOn90wWHnRjkOhDqtz6uv97mGuEtn5Qv
         aDtbG+ATQhPPLAdAVHdu3eBaZYnAoRyBMKI5/a0veycoWjqkJ1nTaL3yKKyseu95cxR9
         k4aEI5kXUbu5k1fN8/uR0fOrJbvd1VhdvuBlXvq4YqL/T8q0h9rc1F+GJbwRCLlRHf7U
         HWSrhWcbGDwER1D/XhwFtmGAnmit/O38xA4bUhbDdoAV5EonaBd8KN0mjDBMAtgeBm2Y
         qSVlb5TDHoGjHJ+wDvvdkjwIqJNorG05i9Z9cqtmEul3FusBP9xM2PGdEjG8B83HhB1K
         yH3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VB9aoIo8HqgTBG6/bNILdLAwPhENY71WnNnx+ifzOYQ=;
        fh=8jjVW8DZo7AQvboNiqRsnxHvD6uAZeKdiA8TXRMwcXs=;
        b=eJJRHni4AU9BqYUrUWovhQhf93B6xfL7BA/Q7NKyOZ/CKYkM/liUBKVxXL3by81L35
         lIzBe9qbeZhxdgDc+QpFIA+PsXYU6pVGBl1JexjGPxD4pVKhmdiUn2dbQJ0DT7OPkEiN
         S/dhzMxIrJZnO16+8TDLzdqFef2cDo7Ai+BSltw6VSoNYyk80Vgyn+hDvhHRbJlqNuSR
         J2TmlBytqIpAW9S+L5sQ+yVUW9oWPPKsTNMTgYzGWZer2WluE7u1Z7Brz+lrOyNWVPjM
         3PG0o8hodca8nDids0GOtskLn7w4ByKPVsA963CLcEg211aagNR0SoSDa8oDUngXWKuu
         pf0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798607322; x=1799212122; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VB9aoIo8HqgTBG6/bNILdLAwPhENY71WnNnx+ifzOYQ=;
        b=Sv4/QweCsS/2OOlGsoMzajjzz1+NS7MC+sBlpBWQN2jzw7/GpI+FkG2fA08M37ow0M
         UC371fv7uOhkKthO7g42XgiHg4z78eMHuMLEQCkLWpFTvafRHiAaxOVeGdjt9de8ik5l
         yTIz7ZNvqYIDEP7DMk+fc1OLSXHtkxnX2dvANAUqZT+sbuuNHJgm151ENz8EHzXT8S4X
         LjlbIgUAe7Wg5dSyE/gQQNK3mTCFG8x81mQTbx4tHFWZ5FTp5wziAMKZDBYg9j0EjWxb
         rY2a08y/W1ETowbOMhcQPVSdz9Yp8YBiY610TINjYnTx0mT2G0OLyYxEQ+RmslBcQwtK
         O/DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798607322; x=1799212122;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VB9aoIo8HqgTBG6/bNILdLAwPhENY71WnNnx+ifzOYQ=;
        b=ldd4fPC9GRIibGsGwlc8ASCPlfPNZAzu+mJlAHWIpmeTIgX7MCYkdYzcwL6ra6g45M
         IQ+Zheq5QnlXTm1iovzKG6eMKdPElthhvb8OdY1bDLq1yiDViyvM7ucth3Jhg62o/IMc
         XaOXyTVcmTGHAX+Z40eGyOIPE43dbS8EWVhF5E2K6rBeLmkHVl3a3GVm1a28X7P/GBPX
         JHTBNTQ4rmKz2mC365eHHu205cYwhWq0S8yt6xZtsT6YDnLOR875gwNs6XoDFliVWO2h
         c2nNebCjapCI38xZ+w5sEs2ScGUj4WcgTgtDio+F7C0SLXR6Bt1IeXm9UVjS7lmlWEoW
         oQTg==
X-Forwarded-Encrypted: i=1; AL+hErHxUoHaebCF/qyXUG+BMWfYdLIEGt+I1LxgWTlJjTMNP47DNFuq8ReYOqyOZ6BhSsCuqj3YV+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcEtmsaEcRsitKDyIKjSSkvtu96Q4eV1oJn0bfHyMdEd0t059h
	zHqFwYNSTAGdIxP/JwAWloiratmcvn+rb/BGP+BwIcyOifwdPx1Kxg7+nR4OCARMxZ7iQhVtB0S
	pH4vnyNP5moAwogRrQkn3oziO4C9jnyo=
X-Gm-Gg: AZFdTZfd05KXcptf4I/QxyaJ3qGajyOxSTJu2JnQ3gIbSfw5F63mMUK/C2fdasMcl8k
	5T1BBqnn/L8zM5owEw01BoSWFlziQvpqpxPBtDRzPlN1yentNZW1Z0H5OexgasbIEVX4QvhtvVA
	e1UkhKN+2vWltsbl4Rga/aenXt8q1jfEEZu0dZUOw53OarTjJ6UzKRDDuuf8h2bWkDgQ7rIC7Sn
	kBGQSrVUkbP/Q72uwyXG9GUQg/gHOR6wDWm2LdxKfaVOrWyyLEtWpT6q27nwasbMip02UxVBeOf
	6Gi9j6jhq1uqnyGg9HSI1Rtjfo2QBxslQcIRI8+40vCWC2WcM+s7aFMxcijMc/3kL8Jp/xxDDUX
	vkVh/LvXNevLc+8CRL9QZLapy5cbthExBMKnW0cgHO47lzFetlnt/RqxRQrEtuSbakD8zE2ypJc
	i6n9UpH4KOyWE5FthcaXPORHQtFWG+JVgXtYa8MRFhPz9/xWxiJ1JPQphB2ZuMoy+hZCcr/dI3r
	GxMyJFr2xaVsOOqoiAx0Y1k
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id
 af79cd13be357-9562d1841afmr4742081185a.67.1798607322449; Tue, 29 Dec 2026
 21:08:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229151457.1399451-1-sashal@kernel.org>
In-Reply-To: <20261229151457.1399451-1-sashal@kernel.org>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Wed, 30 Dec 2026 10:38:19 +0530
X-Gm-Features: Aa3M54ohCsQe9hXFX_Rkwb91RUT5d_ts9hoffM4bCE6bvRmB7fFlPcEXI2isThE
Message-ID: <CAF+NdqFJ=Ud7tQKts4aTLCrOjJXSMqLELCc6=xbfU96L4ThhTg@mail.gmail.com>
Subject: Re: [PATCH] nvme-fc: mark a completed AEN op idle before it can be resubmitted
To: Sasha Levin <sashal@kernel.org>
Cc: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>, Paul Ely <paul.ely@broadcom.com>, 
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
	James Smart <jsmart833426@gmail.com>, Yi Zhang <yi.zhang@redhat.com>, 
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
	Mohamed Khalfella <mkhalfella@purestorage.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sasha,

I could reproduce this and tested the patch in an x86_64 virtme-ng guest
with KASAN and lockdep, on nvme-7.5 (aa83af9da4f6) plus my three pending
nvme-fcloop fixes. The test is blktests nvme/058 with nvme_trtype=fc.

To widen the window I added an msleep(50) right after
nvme_complete_async_event() (test only), in both kernels:

  without this patch: crash in the first round
  with this patch: 10 rounds passed, no KASAN or lockdep report

The crash is the one from your changelog:

  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  Workqueue: nvmet-wq fcloop_tgt_fcprqst_done_work

Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>

My use-after-free fix for nvme_fc_fcpio_done() [1] changes the same
lines. I have rebased it on top of this patch and tested the two
together, so I can send a v3 if this one goes in first.

[1] "[PATCH v2] nvme-fc: fix use-after-free of the controller in
nvme_fc_fcpio_done()"

Thanks,
Soumyadip
