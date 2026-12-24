Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087257;
	b=yxo74lhmYUq26hYXf/AeCvFmidA2guHNSTH/9LHcxO1wJxyfXEOYYs8kO129JiZ1tidw
	 4g+ErlbaO4IONby2ZcD7yJ5MG2kKN8cCnXN5ZUcBNG/vUxO6M590TkM9yygtsJ3UzqJf8
	 C10TkqmwFKLisR9Ds4hlD2xoOQrz64QGIYBbzpsyhieBcc/Sb0Pobo5DPA7978KkT5gNu
	 9J1B1q/HcfPYRYQHwKxcPjH+pibcNY+AyQyJsH27nElFdMpe43VoZbSY+C0ITl5oGHALW
	 YtwEkLzCif8Lmp7afUCG5jHL/Aj72m2nSJEwrIJpsOM/8Et0eXMKGxf7QbUi5fv8WnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c59L2U9RrVDOf0NYQuzHthBJqyiE68tneWWN1mlqkt8=;
	b=NwxIxhWrcNlBiRByM9nB4zmg7LEx373JI+Avwa3ytl4TeCQgwR6DmQndJHy5pN1M2a8G
	 52AEeNVBHcPBNl1wEPIAlHLSKNKNIsYublF4zRp6led2f6fL74E2sk9kepjHvYEbvrDoy
	 uQzrWUMpDTkzQk9JaziX7p1gN9raXJC4Iyvk+RZOFQdot3m9kJPMEOSj2+WXI5lyolstA
	 g+6cMIRFTS5WHCR9gkrVb8Pou9zO7IPnyn81R1Y9ALxstpX/3snqLNEsWXe6a5IX8BDFe
	 NbybGu2dnEuTH71BsAp30XbeLbKIKq5+9bUzCJnWn3/QHRoZI3qZttwy15td6cVITbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2yHzX7g;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1A5606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 04:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2yHzX7g
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd69954c755so2270673a12.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798087255; x=1798692055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c59L2U9RrVDOf0NYQuzHthBJqyiE68tneWWN1mlqkt8=;
        b=p2yHzX7gqp3HMkwqCI2eTjtY9qOTRH1IzerIaEvAxSwvZCsfXF8QrLVxLxumd0+WrF
         84bgrqQP7ouJ3FqIrbmqLVqITQrCYTEl36k3NHh9iy6Lu+JaVDy8FnYRpa/HksFVK+gz
         MmmIHl2jsqKWayll8Qk7K8uG1s/q1LksI74xYEwKDshxva7YlDlZ3FVSit/jPg3ZmYAR
         7KXT/vEWpGShE/CzFqIIW04IRiaypEZ4IgmltUxPNEwh+IdHNH4fMMbB3ib6PhJ7nMJN
         qNhZDUQRFXdJXyQgvelqqfum1JQIagA0NwO2472LhS6UaPy8bN4Txo7D4eaLe+g2RJRp
         xZqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087255; x=1798692055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c59L2U9RrVDOf0NYQuzHthBJqyiE68tneWWN1mlqkt8=;
        b=y0qKRHje4QLeOEBRqGw/OstDLjQsnTxA6wx4gcSubwlbvcio9GaIN4SxAEXDms113y
         yNCvF5efBRwuDuyh1TTo3eS7KYPosNcYZ/kmtrn0Qy5gI+rrLvvKN3NVTgi4bP96I1Rf
         2q9SnWRqH91049dV1stb1XBkCf7XfJATvXfJWMOI8SEyWixQyFJyhwgPzZaycglt4p7L
         IwbpRNpT1rvWzYglDDpb+D03lrP+mmm5kuDiBAjMHJEMN9Nj37qx6zg2bHZlgXqPwOnu
         Mt5C7E+j0W2jmdxi1APcc+hHOQFIpMDEe1//ne/7Qgs4dmDSh0eZO4dHIPZ8FK70kwpg
         MIHA==
X-Forwarded-Encrypted: i=1; AL+hErGUXOePXpzrpeufp4oW0IxsrMxNGOhLY+YVBua/hxXeIbqwjXPdzXbCJpoM+39WeY4CPRr3hSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyaYKgRdeF/XisQWkXHvGuN37jIyCTwYGMzR6Vka0zkHHRg81d
	rjTJJrYXy530slMJwEV9bZnmLvudLESFB5mKS3aQ69flYFduR/Nw+skjn/fu5wsn
X-Gm-Gg: AZFdTZfpm7XaJMwNp6qUYIwHkTMaM0nzajafHcOAKTfKzBOVJStqLz5IvVNrrNrs1Wv
	Gu6b1oGoq7hDbzk67I4+Slp+alta/OTwBFozCRdlyUk9ddQXoka+USquQ1iiWTAK1iLdw9XCNgY
	VK9gN5j3Fg0bJUk7PZiifmp/y+UPBp7Wbv7HFn56sA1IFdVwO/fxEp3aFwVfAUeXLU+GOsoAgRV
	xWX3JkS0CCwX6QR2Nr1wwMLLPQ8DtHbRpIPX+ZeAOn09h0Ui7wgBkuQq6hWWsYQQsxsH2h/COX6
	nupyU2Lnv0sW+Fl1FH4Cm8xj7qloqRj2jCr0FeqVixFu6U8g76pZNk0W3QnnkkadZYiaTwLdj4q
	yVW4S7SYKk/8mhmmrqD0jNeybuV5BNmB/i9NcLSrMfs2XTsPvfDUDo2bNrm/E6uNXYZaABBdjq/
	oCpr6G7+SswU8VTB4KRxMgj4lSxjfd1SgVmiOy5BxTF/XJMla58aOA3O3bdyMlkBXLWUqpD4Vw6
	u0MD8yI7tLJQ9aPi3+RZPlnYm02B9voENiToOM6ixD3Aoif+WNFX49EYIjacqb0pst2ih6sCeMu
	iLliZrsDgPI9cQCL8tl8JDfMoG3g5REN6Ei+XeclaDvaazZvs1DXoH5tXuXf3SF5ypw0OoOXFAC
	2CX/u+tA5CGkmPiyXtwAI5r/X5/mebzinOsasv8WvEVa2uBy+TVKEwUY=
X-Received: by 2002:a05:6300:218f:b0:424:1a72:1e02 with SMTP id adf61e73a8af0-430ddc0bb35mr8326032637.53.1798087255476;
        Wed, 23 Dec 2026 20:40:55 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm13029578a12.21.2026.12.23.20.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:40:55 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v20 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 13:40:44 +0900
Message-ID: <20261224044045.511-1-sid753855@gmail.com>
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

v20:
 - Fix smb_inherit_dacl() UID/GID types: convert kuid_t/kgid_t to
   unsigned int via from_kuid/from_kgid(&init_user_ns, ...).
 - Remove shadowed inode variable; reuse existing declaration.

v19:
 - Pass inode UID/GID through the mount idmap to smb_inherit_dacl()
   instead of raw i_uid_read/i_gid_read.

v18:
 - Preserve DACL_PROTECTED when stripping removes all NFS mode ACEs.
 - Pass inode UID/GID to smb_inherit_dacl() instead of session UID/GID.
 - Updated comments and commit message.

v17:
 - Rewrote the absent-DACL handling as a single early-return block.

v15-v16:
 - Skip ATTR_MODE to preserve S_ISGID.

v12-v14:
 - Incremental fixes for the -ENOENT edge cases.

v9-v11:
 - Replaced posix_open with strip_nfs_mode (Namjae).

v2-v8:
 - Rebased and iterative fixes.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c | 14 +++---
 fs/smb/server/smbacl.c  | 96 +++++++++++++++++++++++++++++++++------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 97 insertions(+), 16 deletions(-)

--
2.53.0
