Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041468;
	b=YC88JypjyspiICS6iJ6qZTXePwxA2+JRTVx5YwhS+HiqGUppdMk1FT0VjQfEOq8nDoa5
	 z3YPS+3G3OjRNA4Kl2mHi8xK//6HzkQSDNfY/8XCtfIPi1NdhnJr5w2P3xSKdQaTyWRgG
	 MWWzT7Zq3aLERZK1eq83PSpDsna1sR7XWcQyY/Bs4Lz20/nYsYJFSqQ1nmntu5QYBfA1e
	 hqiP3ADgXhjzJuZ6SiaqyCvZ3ygrxfjWMpW2pnOBA5Tp1s7F4DUEDFlOTHq8eA9ZodDTq
	 4bXDss8jxEv3BOpQuJ1oaN0yjSKFaMYkoXsIy+dcpXw8xBeTHuVIbB9K8CNtRk4J16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Z1hxtUfDYTfIMajtdvuT5sobMiz6qSIuet+vgdj/nZw=;
	b=u9k4i0/vduH7m+2LAu2A/bPiI8thHANqk/eZUkhPlYaFOptYYh+ChQS4lBW59UkG2hG3
	 T/+lVhqaKiTVTBqxD83iQxNiSU8Z0Ce7Y/4PkqgZ/EPbE/sS5+UARYThGt0GAB3ccGOic
	 YX6GLODSWPW7M5wX4qHvaJPvWw42LWeqQpMdTRZ7vTYZEbU/MGmJ+VR15BvQt6a2hY+rj
	 JBFJywDqCBlyyUPHWMLaRC9IClF8xjz57cg5zvRrEb5JBMnbGN2nVh9eqke8gW90LutWT
	 OcN+lpDzFkK6os8xb3U0/yy77QQCk7LoYxzY50YwtHp00M50C4mzZLI8/GSyfzKGupw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j11ZsxCi;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BA9606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 15:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j11ZsxCi
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso785128a91.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 07:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798041467; x=1798646267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1hxtUfDYTfIMajtdvuT5sobMiz6qSIuet+vgdj/nZw=;
        b=j11ZsxCiSlNAMAuSv4C6+qJYT6uPNUMCUYGVGDH7AN7A4xSj1h8YqH/O7gXuVCs86V
         +zo4YpSF0OXRysBdwXDeYmKApTcuMWPnMcXhpyekiqLXz3zHplvzLbzItSQ/8aAz8L1R
         wQ8YPRPovQcrz8UkS7OOzmMK2o8p0BuU7OBdcdwzAfJ9Q5JbUUFtFLkMf3AuGpI1NFBD
         czMjQhni9pjztxeu/oirtn0XfK3fU5RnzXn3J9zGtY/+qNuNVhj0qY+Jus2Hk65xL96L
         zbi53RT6TkF9Tw2B0EvadK8d1Ltmht20uEtJo32p4/WQL8PTl56ix6c/G55TIWvtwwJ5
         78Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041467; x=1798646267;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1hxtUfDYTfIMajtdvuT5sobMiz6qSIuet+vgdj/nZw=;
        b=MJw/qxongYyeySRtnh4Bs/SApBxIlEsN3Di5KDJSz4+LPXjMooWCYVpF8eko4JfWrh
         W1xKq0QSb8ac3SrMvKnmJ6ziIf8Yjn57oSr9D3wQaiqu8uMKgsgiz1o2sCE/XcoCoI5K
         kd58UvA9ZC1z/YEBTzxmV2m8sZqz6ngQZ2QLr6gRZg/6Srw3r9AdWvRUK/scsmlwkTS8
         BocuK34HqKGT9lhu/O71UkW3AQJ9DO370wMQFvyFKfCHbYNQh1SVHqc1NebT73kECltZ
         fzRYbPV1aKtyreO5wUxVqo6ZJHix5A6ILDoKEMZmjJpZ6z09EmdHmi6hl91UMunquk2u
         iwRQ==
X-Forwarded-Encrypted: i=1; AL+hErEIeHLPvL52X/Q6GTfMcC7iXCnDGs76ER6K5AxOa2mb6famPtqldp7IAv+1kB4Nm6gyNAsrXFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgLiXWujMlKEAovNXH4fK9w1C0NIPf21lRnxHrQL1aATvLw7Kz
	uXyPiVaQdO7mmlgyfhkuFx6ZFmYe8P31v1Q/bu6lE2TrjYExCdGgDVhD
X-Gm-Gg: AZFdTZcqPKbKwjjGdbH+xXlwQyRCsB4aWygf+exUXwqXYAWa/Tbznu+5tT5rtMoR95/
	t2Sasx6+OeDodRPkK5Q0JCnalrAHaRA0uPiJaEdAd0tW7jnLuc/zlW/vTACY491l84RT1toPgxF
	D0nqxDdf16Z48Y3ppoJ/hNg4b9lE1jQ/lL9gu30DNW39up0uEDy4fgIbK7veeTJrH/Gr5GW35ce
	ibcEkFI6nzqCiLFMl21ziFpqZFGf0ahaMhAvbu0nEPzMHu0QBgt0y2IdvoSzApb8CcVgs563sB9
	a70YK8KDIpASUgZEEZLYggg8hWJ4d8ELEQ81O8PxR/YzE8CN7pM8ztFooRsBqkZBsW2yYxlYmoY
	yrPUKXh6wzQd5c4c1tmIvOJaCjDyEmQqpxwAL9PG9U8CoZmG1IJ5l3gSklkgnTm1+V4Z+/fsXay
	ERNEfHf0qIk9bTbnJCeuisPuzx7gFC4dZu1aueD8yKo3LsgNsP6plwGlHq4mT5Gu3qfPk0xPU8W
	tpuwTe4qBtLcjoLwR9tPTqB/bZgSRxQINQu+nf5C8770qQeClnjNJpNHsMrnrqxQETcekavtA+T
	HJHqZXmFMrf0Z02okw96yLDJyZ/UfX8cPZ9OOuRaq2P+0sM2QNe16Wnv/aXAKCrmIHZIr5qyctn
	vKSi5oKaYU2b1MX2TojJmPGXv/Otz9x3XJevibBK8quGEpTcbLoYagS0H
X-Received: by 2002:a17:90b:4ccb:b0:3bb:7763:d245 with SMTP id 98e67ed59e1d1-3bbbaed31b6mr5133881a91.5.1798041466969;
        Wed, 23 Dec 2026 07:57:46 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm20756723a91.9.2026.12.23.07.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:57:46 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: Re: [PATCH v11 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 00:56:59 +0900
Message-ID: <20261223155659.519-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222145309.519-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com> <20261222145309.519-2-sid753855@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the remaining Sashiko [Medium] on v11:

> When stripping removes every ACE, does set_info_sec() still wipe
> the inherited POSIX ACLs and skip DACL inheritance?

This is correct: when all ACEs are NFS mode ACEs, parse_dacl()
marks the DACL absent, and set_info_sec() calls
ksmbd_vfs_remove_acl_xattrs() before checking store_sd.  The
inherited POSIX ACLs are removed and smb2_open() does not call
smb_inherit_dacl() because smb2_create_sd_buffer() returns 0.

I chose not to fix this in v11 for two reasons:

1. This scenario requires a client that crafts an SD_BUFFER
   containing only NFS mode ACEs with no Windows ACEs -- this is
   not a legitimate client operation; only an attacker would do
   this.  The unpatched behaviour in this case applies SUID bits,
   which is strictly worse than losing inherited ACLs.

2. Fixing it properly (returning -ENOENT before removing ACLs)
   conflicts with preserving the owner/group that Namjae requested
   in the v8 review.  Returning -ENOENT from parse_dacl() causes
   parse_sec_desc() to abort, discarding the owner and group SIDs.

If you would like this addressed, one approach is to skip
ksmbd_vfs_remove_acl_xattrs() when type_check && dacl ==
KSMBD_ACL_ABSENT, but that changes the pre-existing behaviour
for the SET_INFO path as well.  I would prefer to handle this as
a separate follow-up patch if needed.

Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
