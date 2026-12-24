Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086100;
	b=HGc7fBUn60GNOojbPLJN0m3O/NvDnOg/k3eFsjDKtrOABP2owiScfCA16DU60TLj7goO
	 meIbXq8FJ89P845MloHoPR9HAWxSBwbF0MHghDOKggXt1pt8Fc4kKXL2R9HEGyoYkH36W
	 vffuiTNAKUhxN0B0brBy0LGhVovTfm3erW4b7zWFTW+O0LAnmwdUgk5HvPM4SoCw3NqDt
	 RBP9FUjx56rq7iwQcyZG03E9ELhpIavhEAaKue6HICmpxoeQCxpjoiN/Eu1duyvkngcso
	 rh+wT6v5BRfyoKLx1b/1/7/JoGhsvIjs0BLaLS4pY3Fc0gdcIiYhX4DLMlfy1k8G6GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5/iNs3fW/7dtn3j9HRHbgZzvaBo9w/6RdhWfiJbHc30=;
	b=deJdnfLDE0E9yABCgOXzBnMgZCX9vKMgsCcy+b/NWCd/XUg2f0yMbiOUK5N36dNuWhY0
	 IGbN5gNWfyLDzTga2yDP3dRhot7D3Yb0H1gDuHy/79TaVJirHTzLfNXD2Y3Vt7fmya6EF
	 ZsBUj3i7OLUeyXYntuiQ1CE2Pqaf0rN/AIxzcafdWoydjsFSRJQ1ZK1RGhenTjQYbfndz
	 n/PUpZehXt72JSV4x/vxhj4hDY6bEQYkNkds+UdHg3hGwSQVC2pWyXymqrpINNmUkvAuM
	 R1o3XtnXaf7/i14u4FKYyrFn454ppNgQnaf3QnreJRDFRlYltX35sovuQ/yYJnuMQuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mS4pYjPQ;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DF4606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 04:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2DF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mS4pYjPQ
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so1176003b3a.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798086099; x=1798690899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5/iNs3fW/7dtn3j9HRHbgZzvaBo9w/6RdhWfiJbHc30=;
        b=mS4pYjPQjIrb6e4WuNSvUzCoIfwLtlH2KqT5jb5ZKzFJdv1XtAlVSSeB/Iuof/5rHg
         TLNG1dIb0PQqDf+U7kqDq4qDGyWqYEA+XIzjfpCKfvboOt0fdqT00Gs+oWD7Ds/s2WKK
         FxqZv2y903Zlcgr3DBZC4KkLsIHiA+3oqim8oCrIRMJ3nqJ5UoudF0ykWph6PcN6jYaZ
         350DuO/6eaNmTrJB9DUrfuB6No7A1vfQ1YDwU7svuPP/W9UYRMyfrwURa9TbGehZUz4s
         Q06YuUq8i7CNv23GMBTuO9+v0rGxd3AgFS2a29xgy2mDEsy+EJpbE5eNix0ms0oYFtTr
         E+zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798086099; x=1798690899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5/iNs3fW/7dtn3j9HRHbgZzvaBo9w/6RdhWfiJbHc30=;
        b=af8ofRC1H+jMcIBEa1XMM0jJwGSOHcdBevC8KsC7SFQ5yWkuLrPS2RZwuBr4CNzntn
         7R+0qJtkGJ/DJSAGmIKszhgEmXdd+Xr9gp2fZKWdU33f75vQc1ohN44A6yOyBIUeOcjd
         ggWfrVR8UEh/DwxCSFzyvj4KyJL3Q6IgpvcSY65psw6xcn49FaCtKyliJnhC4h5iT9xJ
         NbBCDWHHDGluD8qoE1kXvbbageIQ3S7qjghMFgpDLsD4tqdagDoxvSxXvosv0HgvUTv+
         xkJsuYTrY+XcubOtxNZ5ObXUaciHCT1Sd8VoW0rI/RyWA/d7PyU2xJBxxjp1hbHV8kJ1
         wd9g==
X-Forwarded-Encrypted: i=1; AL+hErHhIw/gVyW8dc8bVo/FrPBiJb3Rf5NCasZQka3WKmTm/Gm8+7CplMvo0HyBfYS83roeBVBTPb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwz8Q83Qby6bdy7gpjetyWaZFLPeEVMLzkIra+cX8GS9aWsHFH
	/ANWyu2ineOez7pfK4oFMQm0YEu2mLnJJ1tYwLPw2uWzZFWm393gkDhL
X-Gm-Gg: AZFdTZdI+NhSd0LcjWJHJhDKt2Ef4CQ+NG3wX7xgtkJkFi9vuLHe4033wgBMTkv5nLO
	vOvxjDvl+ZPx659XE6E+tfQiPE6n4AwBHe2Sh6E7YEeRmtT0QqkgMeF8b08YXs8DVMNxZA8rkYw
	K5qXM9IBWP/ruYzUcRCzyc0pamhWW9JsYpwnfI1nDon01HMNAvlvb4JXdRMOEFrRatERDoLNq5N
	SqeilJy5h+xSt63JcYNk3qJOoLI0kbFE+SA0sSNua6lG+FEOyEXHHgGYECJ/XOg18zixCdpls6j
	xdkjBXTnqTcIx6MlCUreYd/BUOen+29BZpmKz0kIuGTfx22jFKnPze7hbnJgyaVpDCzuoAyH5vr
	j3n3Sxa5z50+3cVS5xRIXQ4pvkgquNvluWh5EKwOY4P7UpvgFNtm4CTm3xIoVl6keayduqdKc+z
	SKxKaLTe09UeS62wxrCi8zgsAsKf0FWUPA3FipUFegoffKg9z10E4CbwrM/KJqic962L9K1EYXc
	t55szlMZVCUEAfnejI7gJxbb0HD4S9oyRKcRnAEdUK1KWVGFwkOXyFOk98ZnskFOzwkMgZw6C+M
	B9AA4As8tpAXLw67kSzWNXHp9htzbQQdigrjld3TrpzM3nDteQ3nbfkCukkBt0Nq/1gVXKto1EP
	hLOhpUCwGblJIF6JYVa794E4tAVTAwItUx7nkNAnSkaxUmYOo7G27+Fk=
X-Received: by 2002:a17:90b:4b03:b0:3b9:b417:f78c with SMTP id 98e67ed59e1d1-3bbbb7d20fcmr6133610a91.42.1798086098799;
        Wed, 23 Dec 2026 20:21:38 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm25929415a91.0.2026.12.23.20.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:21:38 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v19 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 13:21:26 +0900
Message-ID: <20261224042127.500-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221051409.1009-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

v19:
 - Pass inode UID/GID through the mount idmap
   (i_uid_into_vfsuid/i_gid_into_vfsgid) to smb_inherit_dacl()
   instead of raw i_uid_read/i_gid_read, so inherited CREATOR_OWNER
   and CREATOR_GROUP ACEs use the file owner/group correctly on
   idmapped mounts.

v18:
 - Preserve DACL_PROTECTED when stripping removes all NFS mode ACEs:
   keep the DACL present (empty) so the protected SD is stored and
   DACL inheritance is blocked.
 - Pass inode UID/GID to smb_inherit_dacl() instead of session
   UID/GID.
 - Updated comments and commit message to document behavior for
   originally absent DACLs and stripped-to-absent DACLs.

v17:
 - Rewrote the absent-DACL handling as a single early-return block
   completely separate from the normal set_info_sec() path.

v15-v16:
 - Incremental fixes: return -ENOENT after notify_change(), skip
   ATTR_MODE to preserve S_ISGID.

v12-v14:
 - Incremental fixes for the -ENOENT vs skip trade-off.

v9-v11:
 - Replaced posix_open with strip_nfs_mode (Namjae).

v2-v8:
 - Rebased and iterative fixes.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c | 16 +++---
 fs/smb/server/smbacl.c  | 96 +++++++++++++++++++++++++++++++++------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 99 insertions(+), 16 deletions(-)

--
2.53.0
