Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061957;
	b=Bwy+yAmGNR1kPmuU7tGy5VyfubZJ63bWrpIv9VvUA8UPm733utBoNd/BUYkqv4iMpw7O
	 XQrocrtlb//I7ARb+JKi7/CKVL3Bc5bZQqOElMsTOfrH5M3oJA5cxjNzyK4Zb3+KaF8P+
	 7kCdizfrzr/EtXzy7UApWCrOKnNcEu4sluPDufGw+2JVSAQvJ8ku/UlpixaW1vsnh9T/d
	 oD29tptbmzk7GPRMQTicGdyBgNMrMnZYvuGCmiyhbkieZXyFa+RkVDRslCGjEZiAi4b8P
	 WV087AabmQjOH8Xws0DF4efv7Yz2VdAbYxLIjb8ZPWnu2uqq1Z3BmEibGM0xs9qoEwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061957;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
	b=vmxia6gpAgZ5PfQ5X4fyP2P68ebWtNu3U8001anvh5F/dy6jTckiUFDx3huhELCU+TlE
	 NyHQ75LVYB3djMRoGag4kOiun452BXTA1n2q65kpeGHJyPp/Oufj6cqcEyBnhAOTMnh5T
	 YvQ/EHRRWDhPrG7y3Fs3jJ9joG+rJNZlLIVC+gIGyaG7Mgwgj9wg4WqlRMfs91nfUmOwG
	 GS+OynIbvvbeND7Z4IkuNs6zqwHXm2zFHWvoXE1hCfo/rlRSnlfn5+NHCKYKFq0geXXe6
	 ISTDY4cy3CYyRT/Sl4uYBfZHZtIwUHXBbR8KHxzJT1jqN+Nzb59fAC0c7RwP6j/QZcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F+brs+B9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m63FF19E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF88606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF88606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F+brs+B9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m63FF19E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061956;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
	b=F+brs+B9tSnpn88NA68qzPTEMUlkMM3Rz+SdFTQhpvz3MRCR92910o4L+ah+2XrVwBi59F
	qexpn8QLVvBIzB6lbkxSFx+r2reaeOjrFoHxaH7P0ZIrZ/jKxTdIYQqjtWR64cWcEPmWBi
	KB3Yb8M3cbbWnqeqYZLrHK2vMde87Qg=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-692-M91Cgi10PouGw3vkam3efg-1; Mon, 30 Nov 2026 18:05:53 +0000
X-MC-Unique: M91Cgi10PouGw3vkam3efg-1
X-Mimecast-MFC-AGG-ID: M91Cgi10PouGw3vkam3efg_1796061953
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4b2b422c5so98948927b3.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:05:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061953; cv=none;
        d=google.com; s=arc-20260327;
        b=achOj3fQTc/gXmgjTLfrLiyQyoPOa8rqdJ92SOwzBqtFb+4GnMfahM+Yqe/7xi7osD
         bnLiskg18R/sXZpsbAMljCUy/yUEW0wm6LQFS2DofcHvsZw+xJNkcb8YkMR7K2YfBmbk
         DUth/Kwi/FUrBRJHwtSnANl6SNrdW+kErREtSYntW+yPd9KQkM4gCCIecbjwEXXW0JcQ
         UNFvWrZ3umgqkD3sV3OZ8xjn6yBO+Xm6AmqWEsfdU78KI7ilV31++8r7RFk1U2ihz9bQ
         Z9yU4U5q6ecNKC/ogyyWzptDlcbVNZDdnAHHJPgQFF7eQ7Wc0dQMHo/mJolzFD1+9P4d
         Je/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
        fh=DqedukIMQedp1qXspM7whi9aJhvyNkL+m+aLhqnUIBk=;
        b=APcBomM7+FLXb/CvEf/sD7SZnhAPG2lKWPL701Zq2NDk6Lz4f5HR9gZd7OmFSl+9UD
         tPLq2oyr19Yqr/3Quynxbk8F1QZjsUYux+WnPubnKv1yKAl1Ep+Mq8NdiAzNfaZBIrcR
         VCSWmG1q8+XP+9muI6IBvFiQBKGUpKBhEWmvMHADDFYVJEcorj82ZF0gH+KaKPfQANIS
         ZPLidXosSmeBhVZgY68VyBNx0q5DZIihTZsmeijHzOH6i/+SDyT2hlQixvKvdDUq8paB
         yo3+aXSmhZC7GBQ8nfOGrIsxywL8FgflazTbxDRKdc2m4UaQENUcoBbZlfHl3scb5nT2
         IO1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061953; x=1796666753; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
        b=m63FF19EgNBhDX2sAzX1u7V/+xbF0TvaQCQ64qmlyhdrhXpI9nS1P3SLchyLdvODGw
         tVZfghIhzzj6V+DUNqsNb+kQ/qjrdr49ILPABID2WMkkj9Y39ovUAFo7J/ZqTdw7qem7
         pR7FQbdCdN2UhHI2mVtMD/0ZG48dCLkjy/fpeEl0yjNbeYI3w3b9FLc9/J6aXQnWDjUR
         CYVorF3x+mzV5EzstiTbJOgd/AdxKpQgArrT4PGzPzVMG1HIsfNTCsQYBedAky2kk+Fe
         Tll7IZQygY/0v3MaZAEb9zcePCJQXbu1pE0U74Fb+oKgeWVswMun92XTyDguPX/s3bpC
         KiBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061953; x=1796666753;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QGQPXpvr7aLid8+GH9G0xB+Uj/V/V3fXfl+H8jTP3/E=;
        b=UXJfSi+rmfKEevanpGiKIpXYvcRS18HZo2+N/k8pNDpg/V0H7ghvLenvHH4SU4LZ0v
         I2Oi4A7LmgbEYgkgsnjx5aJ+C6m9uTGARWuu8Lq76Pe9bWgfNLzBF7hbynoyOp7SWfQ8
         JOiJQf+HjZwLEVazbsH9+hYukWpgu2Gg46aQoFaF23FX5Mxl4NJQlL/nutLDZrjS9/Up
         UNoe0cXjXRie7BeCLeGEsog5YgwtVSTHWV9UL3m/RtIDz3J5rGwZJIa4tqPfFVZ9gy0j
         bqjfZWJb8hBJJZ1HSm2nvRQm93DFa8ioVjaO3QI1Sr5s6px7777HI6UkYw4UTSHrV47p
         kLLA==
X-Forwarded-Encrypted: i=1; AL+hErGwk7g0jNb+V1LYpcCTFW4ey7GmmW9jgEfDFFK+OugIsd1ju1SjGWaH/HCCF6AeEfgrotPKQIU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YbPM06g7JhPmKWvHnbeTlpHnzRrPmTJ9RAohRsgQ7JUGqAflQ
	aAV+/DHIllbBJEn1xgernYfVLcK8GV4kGbe86MmcImGTP1/EL38SK4dy1PgSMS8V00xRWbxMnJu
	bCkf4C4PDtXVDPJ5Q2DmMRPaMaM2kspvqvn1y5UbQnZ4sjKlYIQFWqqrlMryNOFVOA0vOeSrWkA
	7NMv5pRvBet6BFODWhExYaZIwrOh6zeQS5
X-Gm-Gg: AZFdTZf/QSBpsZCxPlA2GD2gcAvFPH0uHU/6ckL9tKRD07QYOA9xiAiY2ToIOAHGI2R
	jPQfczfUti4yLsWPd4/3PM/NFkflLFdWiu8B76xXZrjxTp9dkoadHdmuiFyV1Z2STfbIIllcHSx
	EBqN4lxEzwjUNishPhmeRn2g4zJU+CPjN10fBdHO/Rumn0xlN9xk5V6gSQ6MOnEQZ+ZsC0rxDCr
	B8bcKbJOdgGu4hYrOOVD/qb38OvgMaK6n0Yk7LfsPDWzA==
X-Received: by 2002:a05:690c:4b8b:b0:8b5:6873:52d0 with SMTP id 00721157ae682-8b5687359bbmr80397007b3.78.1796061952972;
        Mon, 30 Nov 2026 10:05:52 -0800 (PST)
X-Received: by 2002:a05:690c:4b8b:b0:8b5:6873:52d0 with SMTP id
 00721157ae682-8b5687359bbmr80396687b3.78.1796061952601; Mon, 30 Nov 2026
 10:05:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 30 Nov 2026 19:05:41 +0100
X-Gm-Features: Aa3M54pD_ONIs742EzqzjnMyazCNAMqauYh3xnkIvZVjoiDK7Pv54Clt0bzAksg
Message-ID: <CAHc6FU4Fyg5qaNg6W_Hw53mq0-UfbZVrNg4t+2YokTbvjrFOSw@mail.gmail.com>
Subject: Re: [PATCH 0/4] xattr: fix AT_FDCWD handling
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 16:52, Christian Brauner <brauner@kernel.org> wrote:
> Two bugs in the AT_FDCWD handling of the xattr system calls while
> reviewing Andreas' patch that lets *xattrat() accept O_PATH file
> descriptors (cf. [1]) surfaced. Both predate that patch:
>
> * fsetxattr() and fgetxattr() operate on the current working directory
>   when passed AT_FDCWD instead of failing with EBADF. They're
>   implemented on top of the *xattrat() helpers and since commit
>   f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD in setxattrat(2) and
>   getxattrat(2)") those resolve AT_FDCWD with an empty path to the
>   current working directory. That's a regression since v6.15.
>
> * listxattrat() and removexattrat() fail with EBADF when called with
>   AT_FDCWD, an empty path and AT_EMPTY_PATH while setxattrat() and
>   getxattrat() operate on the current working directory. They never got
>   the same fix.
>
> The f*xattr() system calls now resolve the file descriptor themselves
> like fchmod() and fchown() do instead of going through the *xattrat()
> helpers. That fixes the first bug and leaves the helpers to the path
> based system calls. With this Andreas' patch doesn't need the
> fd_maybe_raw class anymore as the helpers can simply use CLASS(fd_raw).
> I've reworked it accordingly and it's the last patch in this series.
>
> The new selftest covers both bugs.

Thanks, this is all looking good.

Andreas

> [1]: https://lore.kernel.org/20260722151023.1308069-1-agruenba@redhat.com
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> Andreas Gruenbacher (1):
>       xattrat: accept empty O_PATH file descriptors
>
> Christian Brauner (3):
>       xattr: don't route f*xattr() through the *xattrat() helpers
>       xattr: let listxattrat() and removexattrat() handle AT_FDCWD
>       selftests/xattr: add AT_FDCWD tests
>
>  fs/xattr.c                                         |  73 +++++-
>  .../testing/selftests/filesystems/xattr/.gitignore |   1 +
>  tools/testing/selftests/filesystems/xattr/Makefile |   3 +-
>  .../selftests/filesystems/xattr/xattr_fdcwd_test.c | 265 +++++++++++++++++++++
>  4 files changed, 330 insertions(+), 12 deletions(-)
> ---
> base-commit: 4a3b05a191ed84099d4ffaff7d29f73f08d27408
> change-id: 20261130-work-xattr-at_fdcwd-misc-7b6ba7c0bc79
>
