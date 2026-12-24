Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081809;
	b=fnsBsQg5PvTniEV6KJk6xh0K5bqpjYgqJhWE88Cz7x0yrjK80WYfTVka5mLWWvc2fG9W
	 I2+0Kt8nX/Qajk6m3DPmL09pKuL0TEBdD578HNLDX3kdlgP+Z7HZyTtv2n9q4el0eTTzm
	 D05y7bbURwRwGsyXj+3/A0cHN4THpiqCfOvbZyWKxSuTsGFrgQ8jM9Hav8fM71hH7j76T
	 vpPgonGupHHxVinrRXPJvrxwaSQneOk01WhZ4sp0jYNkGbU/LBy1fq/PHNP3jPtmlwyez
	 DmdggNHNMfE0Wyhqknc351p+5RjdEzS5PSV7/qbsXRDt66XG3RgVD5eEDfkWjIkZlbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HZL6vIQINNsq1DRHxayASnS9lMC82P6psOLqyhSNaX0=;
	b=jL3aWlP+ibrpdedh+ZzCMKApEkcDNHGAYu8Z8h3lOO4CqwOxF4XqNKSTy52Tmu9RilIa
	 /31p8t4fXI4Sc7pjKDU8YqtbR6d3/fkbX/ALw9U0XUczd3MCjGHRrllaY3mPZBO419S2r
	 udZZlxrkHuwlm2ELb6bhXEoEpSAmgb5AlRYotWDcjxMJj27lnExdC4Y7EAyV1sa4yB9an
	 mK0+fcgKlHFG75FORz0URzo3qrNlKs7/f2Vci1ShRiQnS5XSPo6/Ujf5Kx+zjUPFifMB+
	 cpIGgKdY6iZUYTUhoOpjhi/GATt/99qlh+Sm9ix/xMN4D2MTBgga9GmWpi2rt+C9ieg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRJr8bCC;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F09606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F09606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRJr8bCC
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1457643a12.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081808; x=1798686608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HZL6vIQINNsq1DRHxayASnS9lMC82P6psOLqyhSNaX0=;
        b=gRJr8bCC6irfH74nH/r1TKfS1nNGAddwza1KDKpWx2HLFZLkEyW8di6+bth+OcaoLl
         t51MPmzDKEHbjYr13VbHkBjXAhuLblmhl7V3ZGJ59wsgk7Em0eCceKNzMEnnzyqeEAdY
         AC42QaVKGzZKd6GJ/7+uEiIoIhX1qDqYUKHtOoI6belgh43FnATTEUU5oIOl2tDuHY7n
         wL7Qs4nAPGltfrq6YYoWYWx/k5LudzOm1bGi8wIuT0GQaYZIOLT3UvcXftEiVMimrQvw
         OTmEg/GNUI9i0f1WSnWcIvaZmRc62LZsDKfhsE+z1rHnAYjikM3OcLji+ibXGPu8hJ8K
         IuVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081808; x=1798686608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HZL6vIQINNsq1DRHxayASnS9lMC82P6psOLqyhSNaX0=;
        b=XfVxlwEX0FXJzzEFhbLP+3tl99CoUvxh5T2Uxa8zw+y4NOQaHY6Jmi74Bb4so2MukQ
         WAmsuFEhR2nhMNCHpnJuWYnpN939G5mqUPSU75evGbCLi9zOhtClV2c7PVc8MIuslrXJ
         jNB4qnwNpQ/cw1WUE8gmtK1Q++YIop2YAk26w82Lm8zQVxvkICkcAXuXP1BJwpoI4bT/
         SrslwaFfDLI4Koa+8F5myoyg5DGgt9cSgxCOLX+byVjmrrHm9yEySNxuvFQyOQc811qm
         p9VhxA3APvfPPqT49+Hh91lVzuWE0qJb1Qjufurd2pFUYl4R2zi73Y3Y2OpmvN5Il29U
         TPYg==
X-Forwarded-Encrypted: i=1; AL+hErEiy201BzixWYWCvFP6qtToj/nNqze8jYLJE8yiUjUU3pgd64C+NYJ6QKZelDS1wj+z+7OXXhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpcGqTVpIQrG5WrXZ8vhwDycfRxZFNb91MlaUqxEKIWwOixNmE
	OX4aa2ljGdDkMV77kvMqHSIicYybuja6qumxLxNPGsCNna/gcG9ez7YB
X-Gm-Gg: AZFdTZfyFbX9ZgYX7IlYfNyj7MQx+fvqVAzw3WAZ3D/FhY+xVmdeJFMg3Mcjyy5jGc2
	s7UNL/1mGvSlJm06BEzK/48jSuefNolk//x6DaM73L2YMQB6C+xQuR4u4SR2mM+t00PqbCB1TRc
	Kdh4rP7yKrhur2zIhXyBNIMpYZKhfOpQCULYt256rRTZtnyqqpsSPXhDEgw/E6WcY8nTyPNRR4v
	znCl6u/D8GHmUI/5SWm779VaZxc0An+WM2PezDGSpTQE0WR8Cd0KABdCpyEZeg9vYCNmPLDG1vi
	x4pQbu6FiYIg0Tm9HhhiCEetjlb8BbLCTYDg/Ej8QDZPyD3c43ebRllwi77iZM44oR4hVn1V4Bt
	BPFH+FDpNt6KLCtkteLANxbATTqjd0gEb1EJAqvD6jT+pm01xHfGFXdtc5cq2oK48jENeX1uWnM
	V1xew4MgNKs06K3it7L6dkeTKEiHZeAyWfOKv+BSe6wLDmB1dxn2Jytfzvtq3DlRH/YXUvHqpyD
	VIyoZvawFYkezvSkWkwWSsUPlj2yLAQM2HFJVmXG8Qrkznbr40r8+1SS2H1QN0htqoNAdfAAL7Q
	gaJoZwdJUufEbXo6i/pPf9F5TA/qzON4gvjQjPxHVUvJ6GUhGj4M1K4DDq0ywC1W8dLOHiKpnKO
	1F1XKvqxG6JHFekMCliqTAkkZFr2XKud91GgTGAllxEzpum55+fJTz8M=
X-Received: by 2002:a17:90b:6c8:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3bbbbbc88a4mr6137588a91.61.1798081808159;
        Wed, 23 Dec 2026 19:10:08 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm12190783a91.4.2026.12.23.19.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:10:07 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v16 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 12:09:53 +0900
Message-ID: <20261224030954.506-1-sid753855@gmail.com>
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

v16:
 - Skip ATTR_MODE when type_check && sd->dacl == KSMBD_ACL_ABSENT so
   notify_change() does not clear an inherited S_ISGID bit (Sashiko).
 - Fixed comments: owner/group apply only when explicitly supplied by
   the client; the absent-DACL path now also covers SDs whose DACL was
   originally absent (DACL_PRESENT clear), not just stripped ones.

v15:
 - Apply owner/group via notify_change() first, then return -ENOENT
   so smb2_open() runs DACL inheritance (Sashiko).

v13-v14:
 - Incremental fixes for the -ENOENT vs skip trade-off.

v12:
 - Added early -ENOENT return before ksmbd_vfs_remove_acl_xattrs()
   when stripping empties the DACL (Namjae, Sashiko).

v11:
 - Restored smb2pdu.c and smbacl.h changes missing from v10.
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7.

v9:
 - Replaced posix_open parameter with strip_nfs_mode (Namjae).

v8:
 - Reverted to original ACE-matching criteria.

v3-v7:
 - Iterative fixes for parse_dacl() and set_info_sec().

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++---
 fs/smb/server/smbacl.c  | 93 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 80 insertions(+), 23 deletions(-)

--
2.53.0
