Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949856;
	b=iFV++jS6uDFEUsYeEu3qhgLC9Iey7d+JjOsHNF/POKnnxKNrugloiWoHs2laPfxA0Vcn
	 fL0b6XZYChZl+uTBn5uESwYLzppYebdvmPeVI0zOyJzboboFElri3gyWC671I2eo9tQvf
	 b9pTuV5EYoXz+vae6GMMODKvuoFGHoJNJ27Ej60vU9FI8o5Eo4UXqiG66XbQbzRAd4VW8
	 OD0PhN8NPpnqGyJEQt8MJ6IvsefIkyY1HKAeKHJ7f/uYH6cvXftHtm2xI23V83gnNdoVr
	 qdPbULc27KNE9gKIs+x/ozxw9x9iHJtu5ZI4KWCqFmjPQERnXgOIhGgIaGua5nR/b4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4baAiiJnvd6YMDCliTSWgIRBZJw02fWHyiOd54f7KbA=;
	b=EN+RsCwxa1F0tWxvpyEh8Y0xfORPP3gMtk2UgATBCLJzhc0mUep/gRTltUVAlgieThCc
	 j8HW7plRNdCuAsLz29Miyfyb8N9ckGEHD90LWJfsFep1mTwzwd7YDgVXLadIsgpZaA114
	 39e0sJv6kDQ9cfaHK7WNDkySV0iZSq3UOmD5SDKUAsg+AGsp75HF6E/a4/VrVbQVT0eFE
	 ZLzFx/vnLlw9IGagFRW2dpFW3Z4wuwD++FPZNSlRURoVth/wQQOG6Xz6wLXFN7q2Q45xR
	 wxlHEzvk/RMCe7JkILx5I2Z94MaZauPM9Ds7WieJceQJhctr3zFVuyJwdLgSOZiaopQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSxAgYoW;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C468606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 14:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C468606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSxAgYoW
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so366424a91.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797949856; x=1798554656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4baAiiJnvd6YMDCliTSWgIRBZJw02fWHyiOd54f7KbA=;
        b=dSxAgYoWYd29UHN9+3TB9PgZlQbdQ1egXELhNcrO3VZEXTS46V9Hqilqv8Z9lNVLTh
         eRujE+yBRARU3oamlt9Vn2lQZQZBwvwU0R1IZEAcYaEFirsbwPqTLR8Ay90Me/AUGq5Z
         frSK94DPwMOumV6rZ47/jBHB9nVlgSEHeaxk82ZCsOCikEN0Il433lTpJtuRMzOliyzS
         6u+k2dPJpzHozKU3nMxnw6CBbAzSOBnCuOcVJjKUUQbNS86xHOB0WjZF9E5EMiSgngEj
         hFrpynIE0dmpbENfVdNbFJXlFCVAT8I94XmNkDwqyDSgVuWjsJfiIonQsHqBKJH2o0Ut
         vvwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949856; x=1798554656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4baAiiJnvd6YMDCliTSWgIRBZJw02fWHyiOd54f7KbA=;
        b=pioOWIR/mFcPlQb+8BcT5Jpn6wzbpzCcHJfKfYE2a6+rcmOrZ3GT+iasqnm2W18a9G
         vCPPgRE+d8eUwTNRC4oszanb03wi6J93q4nJB70Xx+cWELuHHNtUH8z5S0axXqE3lPK3
         O0F48KDmzCUx/v+F9/krP/AN0IKWVUnSYEWBTC19k0fNjcE2+El3N2RLhU6arzV2y8FW
         GWSEGeN5hRkzYflwzVrI0WYlD47ly6ULEXs9ENiyH6vGeH946fF/M7OUwgqysjzOyLYm
         qDW75G8j9LlhfDwRVDzWCgEIapalyY9GPTfY4ANywkrDXeY+w9gHrgwV78VjrJnGlgKB
         4NzA==
X-Forwarded-Encrypted: i=1; AL+hErHR5hOFjWYqsNfIfi7rbPXr6KTkh+l41RNANtWfZcBTDdrP9vXeG+z6TjzSII6LnUbbTeYHn+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTdBu2HQBEw/HOnAHW/RkVBnCzYV/x0rai6uSDngeqYorsJbvF
	DaC+FisiHMz9zIrYE2H8vaYKSK/MOMnxqAH8nQ3If/FK0YekjgQLUlDQ
X-Gm-Gg: AZFdTZdVqR5RNXFe8aykNBSp/b42/LH+s+SdKceB3ccZ1F32d1ph8hx+Fi9D7i/SRpf
	A5kveajpZi2LfTk8AkUtZI4nPs+P4p1PkE7Wc0A9jqifvfC/75ncZv8i8hWNPfYd6mz8kLtKCxp
	S9C1ziFnhl0+tqSDmfGNNR7nYEaQM8vWWIAzmipqIqcvvpowE7SLQwe93V1Dq1dvSidWoDCguSh
	Wo0vVKnCj07WBDB4cuXkSItDjRU93gk+gUK7g1cQ/3VgeQEhzK3m7EaDm0JZBYDt3qFlvrV5zUI
	PXBtVS49jalk9ZOYmpN0/h6mMC5mgWvenDp9gsbF+QSIofFcXmovPcpQQ98IRvnO6Fad6fjs+1p
	7lxnLkHhy33wstaBYQjd8u+r+Kll5LLCm8+fhvoflBuwOCNGtteiIzkRanddXn61F/h3CQ1dub1
	OqBRWqTQmztZlRw+sz/PwVdrCJRU1vYSuFvExJzP/92fMa3lPJwQ0uzCp6p7CvzeVOaZs0BgiWc
	EagHUdJCVM48AYHx52jXtmAyO5kO4+4WUcscb2EKDkWJosDnosI/bmlhV4uVrvArDx1NLoHzEpT
	g2brCDhmZULNt2Gp2qY+vMDZI6zh/TtOJZEc42a/xAWfVuW18iq8XzGsEsMKslm6qJZz8ZHJe8I
	mVFgEdTU2pL3bqUm5joCDM5FDFMamaMMkNpefJahpf/xUNDBqW/m++FE=
X-Received: by 2002:a17:90b:2781:b0:3b9:9380:7b5f with SMTP id 98e67ed59e1d1-3bbbb48b384mr1990140a91.16.1797949855396;
        Tue, 22 Dec 2026 06:30:55 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm1116229a91.13.2026.12.22.06.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:30:55 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v10 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 23:30:47 +0900
Message-ID: <20261222143048.508-1-sid753855@gmail.com>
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

v10:
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7.
 - When stripping removes all NFS mode ACEs, mark the DACL absent
   instead of returning -ENOENT from parse_dacl().  This lets
   set_info_sec() proceed and apply the owner/group the client
   requested via notify_change(), while set_info_sec() already
   skips storing the SD when type_check && dacl == KSMBD_ACL_ABSENT.

v9:
 - Replaced posix_open parameter with strip_nfs_mode, set only when
   type_check && !posix_open (non-POSIX CREATE), so the SET_INFO
   path is not affected.
 - When stripping removed all ACEs, returned -ENOENT so smb2_open()
   would take the inheritance path.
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
