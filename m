Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718684;
	b=oA6UnADpL0nX3yUWF3uLbPvflyUuSnfHi7mbPQLHyq7zqodWE+iPi/id9deNY+j7gHUI
	 dTs+rib2xkODQvXXijF9Fu9s3l3VNwTNKs30ZIdDI0TsDyF4CaTrcy6p3diyZCdK9X+RH
	 jxENktA9nHXZNDKCoOvu2T4G8Ip4Ho9GUW9vIYI2TtpBBBnDbwzVYz34iQZck5rqAfLh2
	 K/xhS1UyLKlu+P169Bz+tvWVqmPt3CCVxivMtyOhl2jZLrQrsPt5apaUErVcpJXmEis3v
	 lR77eio8DVSetS5FX+KHO1Kmt6zuYgf2ejfhYS0YLoqOuCJXwHZNcIVZaNiPp8mmmYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
	b=xB/H65mm7J8qd5uFb+hn1yoH8dXNa8vkIPh4FB2VvLmuHeMhXQGOEEIBzIX8EGHAM0du
	 63ylFDA8no/sz7CUcx6juC3Q1bNycSa9XmTbyquDPakf605vKZK3DxRcY91HnQhtkFFYW
	 8XLlEH2jyC1PKO/VAPzXPBlZeaaMNT9xUbHwX5DfZ7dYjMm8na60hXeJC3vGhI5wQCFkG
	 nXcW6voP/gim8/JX0Bnu02CiFwgv3VLR/YLRP53U2tVxguFZWpxJX6TDY0N5IgMLDF+xB
	 2SCgufJGT5wTXHRp1oW6Yn1CLqXB760MgWG7NfXB2itgxmwEjxbIzPX0wIxmNJFgvTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="nRS/zJfK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2854C606A6B2
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2854C606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nRS/zJfK
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso5064547a12.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 00:31:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796718681; cv=none;
        d=google.com; s=arc-20260327;
        b=OL2Bb5a9Go3a8eUMv+DZJchYvDGqSO0ZsUyjGOdkMb0RWdRHIB/ZdPLzoTjhObC+47
         uH76qOcCAldnh1xPeLnBmKcUDMCSRik5QvlLtTOmGud7ryugK9a/T9M9/f/ngGcyMUuX
         FeYQXnjHghOrQlf/EIP8h+8yxpasfWpkqGRbaC8QJvBR+dF/Nhqz5p+JIlYbb2gGWi02
         QHVll7FonW39A6a5+rKORuN9waWic142s+aIdZoTfBlFnYSZzK0BckIMn4QK2CcdD/KP
         T1K/2N7Nm596xAjcEWZAE+ydD9h5Rfg8kx9Fyic92Fu8HkGmxCfjU4RFahmmZOV+lYO1
         Uy0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
        fh=2McbphgjhFxnDN1m9gZk/uAXMt0SSEPIfTB7uaFQF9o=;
        b=pUwfhw+sxemLahkr/2MLuq6HgRZLVIoww8oE3RQ502zxx+56OcAltbNYbfTsBNn3rh
         8hvnGaZylXoyTx65LAWAx4iHmbqzYLeu8fpTx2Mt9MME6FT2Zxwd/kEhiz7CJaPKGvUt
         yoLUqmj4RpqPJ64GwpRBF7qn+/cyU4F75F13dxU3vyNTL4AkTIsW1TtEGqL7IPbTg4th
         5/z50BBa757qV9NYjfuR6a/Oa9iaSrKEVb0MZV0kPXwOLzSlV5nRW/p0DBVPCpqE3k+w
         WLkhzQNdtDuprE0wCOqjuCiQC7+9wz+knHYEyGw24HSX71iqgYCxkTx+FVMf3j81F+qd
         Dd/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796718681; x=1797323481; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
        b=nRS/zJfKqyfKpOP7+UzUyzPTES4RSKz36plEiqY3YFZ7O4ti08VgsaiqQrlOAZ028/
         9SRWLmvOJP14XznhzzUXoeqvgVkWuMxZLdFyso0B5eFtPkEygtDDahaSm++AXUVk/m4A
         jCnHmEIoLercC/4L1Lf5shBMyuuClwuRMpXCWD7qmUtd3I5iLaQK8t4XDjtk0X6RmM+M
         P0qKk9eEZZCZr8U+zuWtlOVEOQBsZZtbAZzBPvpOdUDNsyCglMjHAmii6oTmXEWTm0+d
         Os9xdL7SrUzZYeYafADAZl/m5G2Z1JTYM4iF0W74Mcsn0rIo9j0xntdw6kyA8HzbS9IZ
         Kx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718681; x=1797323481;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I5p8Obh0IujC0kVPRHxZamIKhspJWV38DuOvmoGtWRk=;
        b=vhoz85iqE1krxqBXCbJ5brElfMEwIsJtEFqUZtquof1IcrtTulshRWs1Njwtv5OxgN
         I0ZHDS+0QSrEwQ3hVqwpQPRxDjitKUtwyD/aLBg5LBzho+P0XJEQl0ZtVwODs8Y7OboP
         Wp8FVUPcMPc2r0wd/FLihH6D1dBQlRF9ZxyWMa1rPX3Sc66UcxvzD/zcX60H851pAoux
         6wZLqV5YHeoIWpZ4QptYcATuUZ9jHJvzRo135rQawTXQp8uNZrKZLN5NoLW4GOmrkJz3
         Stc2Z1Z3Ker7j01HOtXhmGZZDJLimKpk3bGSjoe+nME22RTLQzBtUPk1w/xjmZTAUAKb
         sKQw==
X-Forwarded-Encrypted: i=1; AL+hErHx7C2ApS/b/gaR6Bftq8SSqn0m76q0cKvVE2uEmAovcPETvW5gFQ+iTWeS3IwwhSGP6od3qUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEhJ0ZTrbymbwdFGRrSpNYslvYNkyOhKfwxNCGNvgRO7fIlCJP
	3UN9JBIYOcKuCzz595NxwH/DJDVGYwzUfVrrGWQeS+NdSQSpP37tdFYOzjJ+QLp2GRyEpGeVjxT
	00M2KuHHwLTllDDiugoiFgkXUQHaCVSUfpxqbBA+FGg==
X-Gm-Gg: AZFdTZdD3rfclJCt3fx8kIkas0v+S2KJx5cjfxEOzB7cJ+PJb6Igx6uhgm5je2ZAiSL
	x2tUDZFL/0GR/GRJITwr3OxbA19hNW4sUQAS6wOAu2E2+WPUvWdRY48nGKHv1aaveLHhxZA7ijI
	EqwsqiPIas/dinhJFuO1uWhJXXdcNjQuYuRA1PrOL6qcSOon+tovM1ldIlGgjreIvf0keoemZ1h
	5oZJrxUpT/nfPveSuB6omzIQ9JhpYDWvq/5SzqtfnYmJE3Hmpa62ZEKrUkKwD0WrNc/FPBYnf2G
	HT4Ydf9bEwMJ1vM7M2Tdqzgj0Xjm/b7a4XY5zMzR2Co3OHIrqJCkDuvqe2AUvmKgPcyEcoBtkWW
	7a0Tc/P4Lccicye830XNHEOEHFdfvNmOYn3Lv3ImjYU3zf0jTXqNZtnUIKAw3sG6cTcghNI5Gvx
	XhBTc67WZ44zieo0uvuAn3MP5N5xY=
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr7435071a12.38.1796718681360; Tue, 08 Dec 2026
 00:31:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-ceph-drop-stale-wanted-v1-0-763882859c5f@clyso.com> <20261207134752.1539059-1-amarkuze@redhat.com>
In-Reply-To: <20261207134752.1539059-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 8 Dec 2026 09:31:10 +0100
X-Gm-Features: Aa3M54qGAYIetgp-oXhEFO6zo38xVvFGyHW9ZcH76Nts2c_85mWqs-uAqLptw84
Message-ID: <CAOJNxRJ-zHuCexaxDOw1GMhvkYO26593kRvZFHTZuy2H7w3PeQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] ceph: tell the MDS when a closed file no longer wants
 Fr or Fw
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	=?UTF-8?Q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks, you are right on both points.  I reproduced with two noshare
mounts and test-only injection.

1) With the close update delayed and a reopen for write in the
window, the MDS took the reopen first and then the older update:

  wanted pFscr -> pAsxXsxFxwb
  wanted pAsxXsxFxwb -> -

This predates the series: the delayed check after a write-close has
the same window since ceph_check_caps() stopped taking s_mutex.  v2
adds a patch that queues the cap messages of an inode one at a time
and sends the latest 'wanted', so the delayed update now carries
pAsxXsxFxwb and the MDS keeps it.

2) Confirmed too: after the failed allocation the requeued check sent
nothing, and the writer stayed at ~50 ops/s for over 75 s.  This goes
back to the original cap code.  v2 adds a patch that sets
CEPH_I_FLUSH_FORCE and requeues the inode at the front, so the update
reaches the MDS ~5 s later.

v2 also skips caps holding Fc, which removes the one extra cap
message per file v1 sent for cold reads.  Write workloads send the
same number of cap messages as before.

Thanks,
Xiubo

On Mon, 7 Dec 2026 at 14:48, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> The wanted-only update is prepared under i_ceph_lock but sent after the
> lock is dropped. A reopen can send new write wants and respond to a revoke
> before the older close update is queued. If the issue sequence has not
> changed, the MDS can then replace the new wants with the old reduction,
> so a write can wait for caps until a later update or the renewal retry.
> Please ensure an older update cannot override newer demand, including
> across revoke responses.
>
> Also, if allocating the close update fails, __prep_cap() has already
> changed mds_wanted. The requeued check can then skip the update, leaving
> the reader's old wants on the MDS and the other writer without buffered
> caps. Please keep the update retryable after allocation failure without
> losing newer wanted caps or prematurely acknowledging a revoke.
