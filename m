Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951200;
	b=yh/pYs2IIGmucHJlNIGtMdmNJSwPsbKHX454gln8TB8Pk35VvH3sFLIRkRSW6H9Xqwto
	 Q52aeUPYr+zZsxNXJQ5uzA/cDjTjBmO0qVGUGgxIEV6obvfht9WEA6yHF9GPsMjvltMp/
	 VraUjSd1ZtpcRyP7KU6p1QWRzM83MftCnDQDeB7lHFOxpW1mcYrW+gDp7LzCnMTv5mmEK
	 T3nJNRmZ7OiEtkKsj0zoJ9iXiXDd+irgR+CkQ3sRu9TfbVothqdOwLsyvEat/Gdlb5B5y
	 DSGekIiNsxkziaq5pOfOfRMwjvbepehta1HM+MNuWfNxOXS0YJEjiVbT0uqrSXncBCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XtKh7ngnwocMiO5H2X8sY1dkMzNt8tMUUsJGeLXEHqs=;
	b=yoKN7SvnqNk4nT3cmsJZ8aThNuWpDYXTJNChZ59poUsoYE5CIX0oKSp5v0Uc8vM+67Bk
	 +U89RZJNtkGV7Ea14WyizzvpL2Blp37TJ1AMAsAnVOFvPE/L15kSss/Mk8+S6KqH64bW8
	 Zo+uaeTdcyB1SE/YaCNGL5chY1RIJM6Kom9JWVb0S5gqow9slSN3VHRaLgs60qEJL3+d7
	 YGE1mHTOT0OHqzrzPWKQeUvCBzgd+ca5mEfHGoDY5K0eLu9uiAVyHdvXV91Fd86Jj+vBN
	 bvTy64aX+LUmd2F+3j0elNCpD0+nPuvEjj2RXmtt76MajZQN631Zm7EgImInQDfjztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3nBMQnv;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BF0606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 14:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BF0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3nBMQnv
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so781339a12.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951199; x=1798555999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtKh7ngnwocMiO5H2X8sY1dkMzNt8tMUUsJGeLXEHqs=;
        b=S3nBMQnvaQw4yXGygc62YaiDWMsjlZDYG9srklYjbv8gCORlOUOXbgtIos+A5hucOz
         xFfYauM3dUC8lzvTkIjtp9KWjhkrCAytYCy+pvFB6usMDFYlzvL2VpredKvQU1DpKuyG
         fb1wGSxo6UEnJ7jO0hqgj67ObPDvxWNqKL0EVOH0eCdgXipOvIBOL6QpM9WQMMPapcUO
         AZuJjv8+Rxfee6168Qd770NpoIRvNFBgrDq+D3vPE0sAIq7hek9ITrwvAQ0psoWZCBH6
         W7m9bQaEfHy7oQJEgUcxsXfO6XChB0BkiLLLgC/A/BukiEROKFSmMJIapLSZHHSipHXg
         5ikg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951199; x=1798555999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtKh7ngnwocMiO5H2X8sY1dkMzNt8tMUUsJGeLXEHqs=;
        b=MFXziicbVjVb0MBSTGynUjWTspTkvr04CEpcJL9SFD1rDkPaXAmcOpPKOl/w9mpK3o
         I2xH3LAzhQwKKt0ZOFmNIvR2H6a/nb7YGcJV7xowp6hgOE+9ozn16sektI6EepY+tEzm
         6Sp4oFnjZofkzkOf6WGRGKo2xDiG2ZqVN6ebteM+Y/Aja9/J/rtPXhcdnhT73Cte3qlp
         cFXKkB8QHNElAPF2OcUX2zGraosZbPWYwIF3BFnhj5Q2GZqhB0eSnKuDWWEHNoh2qVI2
         TVtstM2dmyg/972PA172G9ix1GujmUHOU1krFpliLWlgkKF37kLHK51UXLfzPQXM1cDf
         vXog==
X-Forwarded-Encrypted: i=1; AL+hErEl0QOE2xw3RxOX5vJkvI3JdjOpS+slZopFHJbCqdZpc5MqnwqHawitu5Z/8g1wbH8A9ZCFpvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyTNo6GCSMO22oCFEwBXF8jhgSLOlUH+D2AJ77NM+Cy9RcNwXL
	+o5+jC1j4cPiNlbNhpV5xPOcRVQwn2mUY/V87/R1lVZxYJPeyKbdrsuSamWS6OIoEDE=
X-Gm-Gg: AZFdTZcQBZGJlS5wIOfD1dUjE0qdA0IfSPv9b1bmwVLiZQ41ZgpfxCDN9NaThjH5nSy
	ZFWcoXrV7sUVsp1XPtDrw1V46OYuw+XAT55YyKLHSHMTXNQhYiGEsBVSosNyn/yjvshOm8w2ir/
	9jpFVdV4LgBWTEqeItR0J378+bgAAwyo9zMNz+pHHluSWRW/oMorEV3Bz2MkcUsvRwhk2kGspa3
	wAe+ErP7GG8cCxbvq7DTe08JzPTDyqI6+SVfWE7AjwZZ25KbWVE9257/AALQ9b+YqsrV4lkRxrH
	rb0sHg70f+VZn1x6ZkgSlowwUrvnya1LuIvwdtk5Bnt+Qve9ZULdLWkhTkYZrFEEkjEE8C9+Ppq
	ddIqHqG1yh8IGLDk5lBEMSuUi6Us/aUVWQj4dqqu1fqqzWAjipwnZ+yRun5oNk8G0WOfJjlw0Ap
	sxQoWUSAW+KGTSB+5m+asxt9RCSOSQsmhknJJUGqmx62By/Ztdsj1esYNjo9KvYvL9k4W583ZuR
	xgecMRAnDSIgEQukGWk9mE6sobnmig1En3CKDUH0xBLwbOaZkGKoCMc6iJVvLXN1TdcwCuAOcVQ
	ncCp1b6vjxOXzZmJwYOIEYZJd7B5G8OaIhxBX6Aa4FouIjfv5utBKEiPT8GzdBPI8dcakbBrsxY
	C8c6SAvTwQvWGXh9tHfQkXd+iC/BqYqcv3fzbiYdhoHghW12P7j3rFcV1asPEST/NcBcMPDTqff
	wd
X-Received: by 2002:a05:6a20:e211:b0:42d:e5f6:571f with SMTP id adf61e73a8af0-430d7d4b1admr2447923637.0.1797951199022;
        Tue, 22 Dec 2026 06:53:19 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm9173083a12.30.2026.12.22.06.53.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:18 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v11 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 23:53:08 +0900
Message-ID: <20261222145309.519-1-sid753855@gmail.com>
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

v11:
 - Restored smb2pdu.c and smbacl.h changes missing from v10.
   v10 included only smbacl.c due to a rebase error, leaving
   strip_nfs_mode as dead code (Sashiko).
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7 (Sashiko).
 - When stripping removes all NFS mode ACEs, mark the DACL absent
   instead of returning -ENOENT from parse_dacl().  This lets
   set_info_sec() proceed and apply the owner/group the client
   requested via notify_change(), while set_info_sec() already
   skips storing the SD when type_check && dacl == KSMBD_ACL_ABSENT
   (Sashiko, Namjae).

v9:
 - Replaced posix_open parameter with strip_nfs_mode, set only when
   type_check && !posix_open (non-POSIX CREATE), so the SET_INFO
   path is not affected (Namjae).
 - When stripping removed all ACEs, returned -ENOENT so smb2_open()
   would take the inheritance path (Namjae).
 - Changed early-return guard from cf_posix_mode to nfs_mode_found.

v8:
 - Reverted to the original ACE-matching criteria
   (ACCESS_ALLOWED + num_subauth == 3).
 - Moved the stripping pass after the ACE loop.

v3-v7:
 - Iterative fixes for edge cases in parse_dacl() and
   set_info_sec().

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++---
 fs/smb/server/smbacl.c  | 56 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 52 insertions(+), 14 deletions(-)

--
2.53.0
