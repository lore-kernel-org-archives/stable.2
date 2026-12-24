Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084609;
	b=g6Nim20/JQ0bspxGe3CySHIJO23Ls60Z9dgMJQYI8cHFUCcQGyF721SzHm8tW1Ahb1TB
	 ymGSplLEgDzSwoSzNWBkC5HbbWLwM6XWNXvOJozlX61H2lsh2C3LvdvBRUzQIQbLp0qwO
	 VHhZf0iZs84DBcIhb5Zom0W4kzPlAM/KGd13GnqiCH3srFVWJLLgGm+82bzmwiaHo2DW1
	 DsKPtAf6To2CxcJYN3HsgMKW433MFYu441rTnRsDJ5oM2txlNSSqQRKS6cdAPhpd2QHAa
	 smjdcfT/xhn7wplKNrkOtxS0GfQ2I9ijtySrI7lytalqVfbWJJ+cFafubCB8bZfXQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=msmg52NfweoM1NtuPN3y+rBSGgaej61XIQC0Z4W4L2k=;
	b=HscZv2xpWNvQ5hEkuTvkfO8Hiv/JT/WcqT0kt4MR6mjNkoinGdvnRIdn8atNifNgeA4L
	 /akAPrSlwrr552yIMK2zq+wJWn7aFVnhSXNx8CkdTG7Ll2+E7/zyWkaKlZi1RyNX2bb7d
	 QGGKWELxUK17BbIXsj7RnY31+7GQjUv0bRwNvUgS5o5d2NWLkjOyvSp36AsXi8nCOUhwQ
	 WERyE5ex9MG4D0Y04jSMUr1/yDSZKnEEOLLgSxoSEERtG1cklcrbGjT1EvfZi1nLGU9s+
	 8cdMHyX+l9zBPVA2ceAawvQywKUM0CgNO2YOWUPmmq/R776l1BpN7QGkxhRNpIAfReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PENeMEnJ;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CF1606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PENeMEnJ
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso1162693a91.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798084609; x=1798689409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=msmg52NfweoM1NtuPN3y+rBSGgaej61XIQC0Z4W4L2k=;
        b=PENeMEnJV9Yw0yf/nB8r1DME3SSwuUo7CYEhH/ANS12HsG2s4UePXsXHcNkt5vmtwL
         Jl17c3vAeD0sZrR9i/3zvMbcds0p4ivF0bgYJuB+TEYrzI/wKv9hlAjqifEb3inQ42Y2
         YXRwokw1c7ldetJ16DdIe0Sc3IeV/7ybJ0uh+hKHsrFSuHm4AJE3pPTht+dsOcig5sUr
         zFyvjFEsosdugpmraToNh14sOxpd6+Q5zvju+twUO3yQ/I5QtZ9eVBYLrIH2jj5jhdYS
         0llYn8VxMW9D7rbMzFVmQ9QQs3897PGs1f45bYcPY1cOeXg+AhNIXxPNPM9qq/UZekaG
         z0HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084609; x=1798689409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=msmg52NfweoM1NtuPN3y+rBSGgaej61XIQC0Z4W4L2k=;
        b=iVzrwACxgQZuiVsC76HsRxiiNn5EUrX33b4VZ4aJMhgA57lDyoqHYIOGMRQ9Q7qElx
         lqYeCGkMdrKr3r16qPQTMOd1/g0Dc16qhrcp5SvYwyBbOTlxqnhpc5jqDx0Gwo6jebZI
         6gOBu/0tAOwAa+nhwBjkRz5hshWFv4NwtLmxU4Asgn/BquAXBbdG3HZKHhIyY6JWv79K
         biaZi+L/fX/dYu7ylLpdAYWMB2Ex1qr0d44+y8NKyy/AUXkklQkPd/zyaVlw861Xenhl
         Lyj6R1xhlDEqBrUn+72cMywn1rsq9sCGANxs2RBY2ICxyJ7Wf0cV8m4/p1IVZ9hjwL99
         G1zA==
X-Forwarded-Encrypted: i=1; AL+hErE9MBd6NQJeCyl1YxM/NbjkcOgEWeQABSKf/sZPcUcP3vy2a78wJz/5i+XjCh4tykagBrLL0wU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuyjnUFYA5iNXj/m6vfTwdzC2KQ2ySEkpXYuRHWEQNtOsaAvOh
	/M7wgMNd1pRG8uTno4G1uzyW3NUhmD8ClpiYPqdB5nHou/E5uhMMvcbH
X-Gm-Gg: AZFdTZdNNozOSUeHWD2+syRnU3LA+cfo+t0R/vzQvj9qYfLB4Rxf8gG2BlrTLRsck1S
	mqX/w+Nalk95BZTe/QuBxZ3zlW01HeHqhC3KvX/V/xGpNAPEZLPiFToo/730Y6C/TCm61CMUSGN
	94HYCaZVp/9Jv2vl196GAP4LvzzZDywfYQC5ilVeECvwF+p8JJCNp/d/uGE0I+rTyiL8KU1jMuK
	N1xUVhVgf4lVubKNP/mremNzmV/wLrSxc9y0yw5P/j9EzDL/I6S/bW2jD1qw1gmuNK5ufx/osvI
	56aJINXRTg6zmiAfhxSPACCT3BM0ZTQLrWWfBHeAwVjBzJ0+1ElkxXgSVIVw55KsgVL0PNs0hJO
	O8OE91jovKS4BtKxfJ7XJDTMX6kQ4WiPnLi0xRJCZrsw6OF/NGJnm/RqNjTq/WxdWSOnpMYdNpv
	LahUWxhuhvkbjgC4//4dwo38mJ3m7QItI7o5VulPdxUVgCZSZbMB2P2APrzbc2T7+6IM9Luopm6
	NWN0wNA8k+cd2wJvKwi/R7r8ZtKuU0jCb8/HPNCboniRXioqPn+HBmi1iaoMmrxG1MnlFD9Ftf8
	Gzw3GVm3544yRgy37e/pD2Lfzbrxg5qSb+w9e2mHOkoUUio9bM19yf4sJUldBrhyOA5NY+7rl9T
	6PJ03jxttPkG7IjYTY5x4DgnbZ61C6XCt1oVi0HC7pYDz79FhlsIgCAo=
X-Received: by 2002:a17:90b:4a89:b0:3b9:be45:8265 with SMTP id 98e67ed59e1d1-3bbbb4a3bdamr6911586a91.35.1798084608598;
        Wed, 23 Dec 2026 19:56:48 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm24253211a91.12.2026.12.23.19.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:56:48 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v18 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 12:56:31 +0900
Message-ID: <20261224035632.501-1-sid753855@gmail.com>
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

v18:
 - Preserve DACL_PROTECTED when stripping removes all NFS mode ACEs:
   keep the DACL present (empty) so the protected SD is stored and
   DACL inheritance is blocked.
 - Pass inode UID/GID (i_uid_read/i_gid_read) to smb_inherit_dacl()
   instead of session UID/GID (sess->user->uid/gid), so inherited
   CREATOR_OWNER and CREATOR_GROUP ACEs use the file owner/group.
 - Updated comment to document behavior for originally absent DACLs
   and stripped-to-absent DACLs.
 - Fixed Fixes trailer to match actual commit title.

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
 - Restored missing files.

v2-v8:
 - Rebased and iterative fixes.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c | 11 +++---
 fs/smb/server/smbacl.c  | 96 +++++++++++++++++++++++++++++++++------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 94 insertions(+), 16 deletions(-)

--
2.53.0
