Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076544;
	b=LBWHYpB9XO0Cu1AwDtGUG/SBil0lFRNxn8uI3CqeA8SoWVSiD/0HTiDF55Pov9IFmo0l
	 hsxPsQzz+hxE7aW60DiCMMEIVSZWc9ObKs5/X5fszFOCA8fPeN/NTLtWneSbkLfaNY4/k
	 WSOAju9o7bh32HLvru0brRjxkRLZIhxpiiVEZJXQjF9xhS6G2NSAaQc+E0jFnrBV6CQOk
	 /Qptg0QWfx6wxJ/esNEtdst05OwSBFbVnregF+Hu9xiH2POMWH89f6Bdi3bHg57jKlGcN
	 YXxTre5s4VQRk4ZmPutRohVGnoqk4PzESaR54SMFckrFqCNIogoUKEryr/vk4fRdzDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pRST2+zARsfFvGm5BVYg+eOqgq0EEnr+0C2Lpcvj3dk=;
	b=xcIVw8tnSGr0rb2ZtkBc4uQ5gqP2sy2aQeFc+qpfXqRZs+fLIuhJ1qyC0ruPolXjHioo
	 HxsGODRQHutHBF3GDMFeG6hMZhDSfl86WwfUEN7j01gV/CGaWHPw0B9rajMPU16Y9b0Tz
	 9qkFeCIA2GXRqRsGx57y2QT9cDFD/s71idwL11iVqm3zEgUfpTD5kmN7FLJ0HzAMQO877
	 uTor0Q7c/puwcJKvg7Y3Qoc77DIyYrR01Hh6AIcDa63lz+QYg1+zxZl0DShFbANO72DAz
	 pEAAJYE8fATiuC0MDBygDSF+lpRkjb8OnzKCaRL+5oxtKtl/5mzctMUBgYQyhsO0d+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3P8VLTL;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AE7606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89AE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3P8VLTL
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1545572b3a.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076543; x=1798681343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRST2+zARsfFvGm5BVYg+eOqgq0EEnr+0C2Lpcvj3dk=;
        b=D3P8VLTL8ccsmsiPmZZgmGdZPTKwLEr5f6yQac1mWBIOBSaLc+K+l0JlJJTZrJBBFK
         h+UJkqQazvMu3R2v4XF2h2onosG7TLdnYcOoRc5QCkXZXIf/spm2812QsCYox62lt995
         KPHnj/FnjK9jwpj2f2Q8CAZRMRv1St3dNOLr0Uiv+6wkyXZuLzbF4YInYHnJwJhboadx
         pncybMRRrzhPoydsJKvI9uEvCuPupQJyKnoJGWcm2VOb1vXK7T7NRx55xh9/m8nOEJQ+
         OK/ulNMez/hSiHW/WASxBhgVl3goJOHIKsE+I4noRry2E75XRmHs/MWn9F/a2+hLbbCg
         Vrhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076543; x=1798681343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pRST2+zARsfFvGm5BVYg+eOqgq0EEnr+0C2Lpcvj3dk=;
        b=iYpbP8nPRwjCbWpzs278E8GrzUvrO260rEh2C28VO6lA1M3eBni7ThnhcMuRfjh9Hb
         T+cxnZK3Y5ohS9a4hRWm1v57gGxQtPM4x4gzwPYL2v8smyjeYyVqOwAHa0DLMgwerL0B
         EPX6m+Nd8nJnXpOLJBexjCURzzf4inUb8vUycGDkvs5YtdyVsQs6IWDVNzSrbmSx4tcS
         +exEhU1lr3hD+aqwe0kXm1mSoG738b3WKBWG71u8BGml1nVW+9s+Ll8B1zP1tiWDeHv5
         sxhPmlLsPVcZTx9Vq0vl/pSl3SgaZAKkD6mlax4qTdMpc+I5SDLVYGw84ykshs0A2rnD
         wvdw==
X-Forwarded-Encrypted: i=1; AL+hErG9hFdsQLX8byiJZ50cSTO9H++7xYuQAMvJjSBVRELnZsBmHtefMVAS+dkjTQwnCrVanj50c6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZsJ5zg8Bjpajtu9wix5sBxtquXPPoKgs2OG6GTHVQBNrxhFgS
	FlsMiYSUuKtT5IB2CJ4xnwiLoGvrPPy4IUECMOBmdcsZXR/EkwS529IM
X-Gm-Gg: AZFdTZes/wT1ZpCo/yw/GhCnrPVG5vGKjXHayRZ2IX5LKE5fzmsuXND0rtLdF09dQpW
	TNSrwUvstJfjsPBIfH9VsyLEDRUmhPvWqFjaDwQWrqChU2IYqYNLRHR7bknmINq4wkGS2ilxm+S
	b6Y7ya76rFe9T72dEwg2DkttuTJVQEWkJcLLPEXpVQ5z78BVBtZzoifLlla9ONWC+Mj5VOt8a5K
	IyoRK23KTSq4LPOquSG4zbU7KpDb+ykyrnizOzErpg18PA6JvWDAzadRI2HqQztY8YTFsnH3W1R
	sBso8zs4r8SBDNn23U7Ekg0DwPr/3q5HOnm1puqYqsm18SM/keZzE2Yd31jLEQ/ceD5D/z7/W2C
	E7pi14gbgPYw9bM54fd/B5l9vz8BUdX4Sj7KPMMDhUq6yuN3swvLD8NJb6Gn2bB4HPM4dSXnOG5
	5KvhpN9Bl00rh7HOBhBeiBEB27ZOYZvn/O5arU3orC1xe8b0784MKxc7uTo3zhFirBPm6VMoMTb
	wUI7DCjaYBR6FR6NTiD0Nk+/kq27qBFPAiw5geydFIAf23yoDaZS5DWH4D15iXZtHKOY2Yy5TiW
	HZpQ6Vs5yuFrS1ujbJhuIah9LJnVTMEx/C+qgF+xgpuroAnDzo0MZE/5Q2sQ9lxh12ELj4rnETR
	8LXwBqZ9DjKet5H0VnKAzTaxrKXKkrYuH7KBlChV5bXzCY/CcOadO0G8=
X-Received: by 2002:a05:6a00:4f8c:b0:8f2:453b:5b4c with SMTP id d2e1a72fcca58-8f274ba7503mr6210456b3a.7.1798076542787;
        Wed, 23 Dec 2026 17:42:22 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm11982284b3a.25.2026.12.23.17.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:42:22 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v12 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 10:40:47 +0900
Message-ID: <20261224014048.500-1-sid753855@gmail.com>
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

v12:
 - When stripping removes every NFS mode ACE on a CREATE
   (type_check && dacl == KSMBD_ACL_ABSENT), return -ENOENT
   before ksmbd_vfs_remove_acl_xattrs() so inherited POSIX ACLs
   are preserved and smb2_open() takes the normal inheritance
   path (Namjae, Sashiko).

v11:
 - Restored smb2pdu.c and smbacl.h changes missing from v10.
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7 (Sashiko).
 - When stripping removes all NFS mode ACEs, mark the DACL absent
   instead of returning -ENOENT from parse_dacl() (Sashiko, Namjae).

v9:
 - Replaced posix_open parameter with strip_nfs_mode, set only when
   type_check && !posix_open (Namjae).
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
 fs/smb/server/smbacl.c  | 64 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 61 insertions(+), 13 deletions(-)

--
2.53.0
