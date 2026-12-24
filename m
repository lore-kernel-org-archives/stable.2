Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077801;
	b=OZ2PnEzx95TsvwWdEcpRO1niXz6uyOPcqZ/AQ0ukhQapU0t806j27Xwv5jMz0eV51bwf
	 hKZlhR322yGG47FVdB0SHyMJk2/eCia9yRUi0fIgFfg0VKE+/Wdfy9zfiyIFZ5USWEPQ2
	 JxNpPserqEdezJWQ9K/g+tpG0TUn6LaHJBf3J41JTI3u9qgPzhAEP+2stLenGQKBs/FVs
	 DO6gtUvw04VPTIA4BsDez49LkN7XUqskJ+hLtD/h0apXGoeV+qh1AKLfTVzHQoO9Nz/wl
	 QWlS+6+It6iT8V7cP/u+syecOfOqfQbgUgIoGJdNpu4QDuOa5CX7Z7s3mnHw+Io5Lzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GCe7l7IpCdXjzh7JkU1m+b5nYzn2vCk33yEqa6eo4oA=;
	b=GY7cuH36NjpF03BBYpdhGr8H+QU/1ypZ+whU6Mrn73U/3DZ4MCdAa0ZoJ4Cqn7kNXnYL
	 uONwn4onVyKs0BJzkSk21z2JGnhvSjeT86eLTdVf3TQ4s9Hy3hUmBwSdqf9xzAN92cpUg
	 XwBUM+TwwAmxyl/W+ONXvOSKf5WPKEMaajgsJ2xyGlEJdi1aDqGvwWcZJehh2MXAOGM0n
	 Ct6A1j7qCNQVXvvDHD6vL6LLKPp5/jzleShanMeXzm2lva/aFWsOuwmy0g+/1hKlgWn4R
	 dHze52BOkwk10Ss7yWzOyVekgb8X1WZcQrb5pOgdTnfDgWsmtryjwBUbuP23JgYyLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A52MCUXP;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5A5606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 02:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA5A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A52MCUXP
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f7470ce351so23806895ad.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 18:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798077800; x=1798682600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCe7l7IpCdXjzh7JkU1m+b5nYzn2vCk33yEqa6eo4oA=;
        b=A52MCUXPOAOKWpWsMvrcVP/zU4RbaCUGERnsmIdg2ObGFi0rwoG0A9n2d+sjCEzTGO
         cyrqEC/nendd93ji2w8LP+3C75xjjA07yQRIin/Q3WLpJjMwMMvaMYiNhAFHOSePJ+FB
         qfcmbWJ4Dj5U7OP4uh2heqE5pPPRDvS+StAPQwxIqjctsKCTwTuMZJZtxS1sIFuKt+O5
         Ea0D8JMMXrebsnz31Uy+GPhNosdrIMenWP22AALnYbKueBk/MWnSoOKj71lYBWOWXvEW
         auxsgitZhMX9ozkTqd1yeRPEIBcpNqtsnclusnLoVU/DsjpBBjO7RB/jvQ7N2lSZTKR0
         vXRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077800; x=1798682600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GCe7l7IpCdXjzh7JkU1m+b5nYzn2vCk33yEqa6eo4oA=;
        b=aGvkBgEfiKWpe8KxMj3CAct3qNR584C79UkzQMVhwWIZ+INLlmg/WsnrfLu5xvMdHg
         ONi/JPMQ2B93dMORT+Tq8U3BldH6DUX1YCf3PpInfk1sXJQON4vGinfGpSFA/vy5yg+v
         GzHs5XSlE5fnjIMUNQJ7ArUUBZJHlISvp+rz0fPPYdG+z637lwTnAqIq8/bBGX0E9R22
         G+fkkmlob7hrdA5muTagXZ7kbiCAl1QZOXB+OTX4ZlLQgY4Hh0M4znAV/znGBJuAZS+J
         6GDF5oZ70QxfgJofwEx1FHvcinE/rGUccsbkwKWXEsPaVlyj7Mw+4QhIYFtMGjylkojJ
         SM7w==
X-Forwarded-Encrypted: i=1; AL+hErEsUE34bbbZhYMWqxqzCPtcz1NLJA3jj5PIZTsLzCDC8PccIzIUO+7Mz9ryC/CrP7AJdhXST9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtn02TjFHRsFHF8z/77ZAoH36FYVJhAElqO73npxdmmgYMCRJE
	ScO3QbR7+zWdoM98L1+U/vJchHK7prZdqjfkkQE+K3GmMhSK/6HwL9jh
X-Gm-Gg: AZFdTZcszHmJ9Riu25Jv0+85VGE9PgrUMagDNiHo5bdKssk7x8UCCqZoFC9vDPCt4s4
	4fyUkCgcGDDU1kOSM4A09exgnx01dMOB9ZbOO3MD1rMdYg14wpE5HOTPwdBbBdVdpziFOz/gtOu
	BGp3URJYOGhLY3u69lNif3gMK9BSNXmxOjKD85WkWvGkOuhrcCzHV2vpzU0GYhILTsvYnwqiUuL
	JUCknYROB/zLc+w83cVR2oEOnFdz2+eNLDWAtxuEXax3stnpSVsmGg4w6UCMWrysAPz3kllnyZi
	dW5UEbagh8mjufhAQaESueqQDyj+6Y3txhT7ShaETb3FY2lml2EVBWlf/ckiO9xJeXd6bUHqO2i
	EF063iCqu7MOSDL3IzoA4TElk0IVXfIf6DZ2JYc9mCKk4ccMgwsGZnc3x9Md3ZBClTBht0rsLPZ
	01GVik6cXGC4rUXtEKR+u35exF/9yMupd4a4u8qhGokwbWSE2MypqSYCxblCTgJ2QbiDYPaHYcA
	G44a80u47lhf5mscAWGJMdC1PZy7j8cR3sB84hUX5F8OVsFAAKKu6CD3ibegjxHvfR51zK15Y/w
	XG1FwnwT8Lqt+++m57m0JJT6TGDL5SuRqaXD2JNR08hvtkRhvgiPyp9381iA334YBw6YA3dQzW0
	05tiJCoa6C+j38Qu0/ROrQdRwZmXpOka38qxTIIYCcjCWZLdCb+sT64w=
X-Received: by 2002:a17:902:f686:b0:2f7:2a74:5f65 with SMTP id d9443c01a7336-2f77233aff6mr66298935ad.22.1798077799928;
        Wed, 23 Dec 2026 18:03:19 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm73605945ad.56.2026.12.23.18.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:03:19 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v13 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 11:03:08 +0900
Message-ID: <20261224020309.500-1-sid753855@gmail.com>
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

v13:
 - Replaced the early -ENOENT return (which dropped owner, group,
   and DACL_PROTECTED) with a conditional skip of
   ksmbd_vfs_remove_acl_xattrs().  notify_change() now always runs
   so owner/group changes are preserved.  smb2_create_sd_buffer()
   returns 0, keeping the existing behavior for SDs without
   DACL_PRESENT (Sashiko).

v12:
 - When stripping removes every NFS mode ACE on a CREATE
   (type_check && dacl == KSMBD_ACL_ABSENT), return -ENOENT
   before ksmbd_vfs_remove_acl_xattrs() so inherited POSIX ACLs
   are preserved (Namjae, Sashiko).

v11:
 - Restored smb2pdu.c and smbacl.h changes missing from v10.
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7.
 - When stripping removes all NFS mode ACEs, mark the DACL absent
   instead of returning -ENOENT from parse_dacl().

v9:
 - Replaced posix_open parameter with strip_nfs_mode, set only when
   type_check && !posix_open (Namjae).

v8:
 - Reverted to the original ACE-matching criteria
   (ACCESS_ALLOWED + num_subauth == 3).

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
 3 files changed, 59 insertions(+), 15 deletions(-)

--
2.53.0
