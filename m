Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946801;
	b=ivGTBNFh85GXvTa3ssIG4cAJOljnIjh2pbEzAzJmCI5sSHNonRwcN0YORObNhYT58Fc5
	 /8IGthGxHYBE1JFIO9C0ajtiKb9zoQMtu/jI55nrjU1LetzWRGe9xn+pNZgyfLmWXhlhH
	 98pikppA3qLpSxExVssxapVQ0LcwIyQ1Fmo3yQd8d7OPAggcvFWmHTWv4pFTt1o1iNFCw
	 V8A2ZZevsO3QFiiYc1t4/NY67Eh8B77G6h4oIGARb8gm70XvqhkvDRrk6v1zS8d5yVVDW
	 tG6lt/XmSYfGZGieLG8qUiiT7hDIy5ZYx+bSgQK+fvTSjJnJ/t4SH55vHh/n8gftSeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KoTSDcWeHV3W2/3thF+FOgZD3W6t0gu8t829iwfP0uk=;
	b=P+ARQF2sqdeyi68Kh+PFGiVV+vOUyD2Ldh+9r+Hf/HZfXorCfa3vcH7qGJlUB09DLn90
	 I81iZfPVzSlZ6k4EDkJ1lBFiFUkdDNElaqduvK6zFr7G5dvTAttmlOriIq0GZtXE8bGQG
	 HhldX5WnheekA4EHpWlTdi2UxuYJ+r0NGPiXfZGuSzghjOg5SGvT/p92gSbv2QGLhzn7F
	 JimU7BGB+G7cgyeaBJYaPnO6FqSNvr6Yfq6+UZXANFsSWEoJuOWnSvzSXJUl4kBL0MGri
	 3cPqE6mH0AyN9Y+OMOoceyzg548FJYukzkF/N+1ETxqUuj13+V1EPMPs8YV3ItYvZJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SO78KsKb;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3D6606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D3D6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SO78KsKb
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso375931a91.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797946799; x=1798551599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KoTSDcWeHV3W2/3thF+FOgZD3W6t0gu8t829iwfP0uk=;
        b=SO78KsKbLCx4WREbIEO4UzNe6eG2Z9AzYAX5a1sRDZkugpS4FnTnTuHr466ImKmfGn
         yMGCuChIoKOWb/Lgdzz6rsk1ppCE0Y+i6N0NyY6GKXPDyfWna8I3Pdv8tVdBE3QeIZ/1
         kTvzM8XBG0szPxIvcX7Aq2DivQyttMqpZ30zHQoOjuBg+Jkfy/MwNz7CL6KC3RL1o5wg
         /aTgECOi0LTefW+cKgJG5l3gPuG4j+aU8TaGrBEFVT2U4WFv+BzwQTkjZuqn5mrLAWLT
         I/xDiN1Xsi+0NR6p7iEWxN/ZH9ttc42+HjEL1HDOTnqQEFquGAmFmI6M/te+EiC3admA
         mYfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946799; x=1798551599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KoTSDcWeHV3W2/3thF+FOgZD3W6t0gu8t829iwfP0uk=;
        b=styaxoWlTD3Q2AkLEHxFf3eYeQY35kfvagnP0tdg1J4SoSqxEgKqelKKTEyxDCtLd1
         pPAw3+GdvQcwdDH7JHAuv1eYNrQCXQ8UisVPJyluF53EH16y34dFaoo9SEg/gxJTYOg3
         H4N4VfnrVXs2zEJMzru9lyx1CBRH17s2MXv5Ju6ehRWfbraZ4cVH8getE/4RlxX8y9ri
         Ehqau2kNemLIsgRFVoTfVwLwENwq3AsitRJ1xX1TULWHjaNhorUIwLM3AgPd62DKveGi
         R0uDQMXSVLr+aljqxugeYhZBZPo7225wi9O6fqC2L1XoAszzTsqMrPNtxv7ZAfQ6QQfe
         difw==
X-Forwarded-Encrypted: i=1; AL+hErHGDGV7D10Ic0DLCGRmEEfua2hrL3xKu5Qa1NT6HbcKkOPuHK/8LLhq01vobbPFs6ZnsJJQCT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/aLcO42AnzbYGtX8aUwDGvpOgorljef3qaJ4h5a9hcy6XSX0R
	eFUBXzJE6oTm9OK5lTbffVrNKHF7G1vX5cbzGg6zN8WvMA6uic3m3guW
X-Gm-Gg: AZFdTZfwzA7hTBniryLl/58YVyryhPTOHS3PxXTF0zz/VJIhj/bk21/X/LpbN85SxKM
	9Ch6HMvCF4Y+5Nd7K2Ba85fI1sX0VeMPfiTS7MaeHRZwwHiM9O4OY9sawazT4FfEGju8OsYBAu5
	8/w43MZmgQjWqz1GMRWqZqRcH8VlGv9GvCuzAjHy3m5tzT9AHEw9ga0eJBUHyc2VHjxK3RYF3Qv
	iOTKhO6s/ANyNFBpZ8IZEp7bHmWMG4TpZKtz27rqb3nB1OvLNnzTjaSz80Udi/rtbrt9HRtCNKx
	yTbknMkZ6WBoSP4TfkCzLH2Tk2ZE5jkeLKi1MjzzIhSnZQbytZOLDVJR5oF++pHqr1YOkkn3Glh
	7v4CP2gir5mGx3eK379SdUbJgBQS8qusqT3tUyd2t/yagfc6Tm/C+meuwakbjgt1qJ2MySxlOZ4
	rUbDbqaL2eya7P1/p2e0ThbBO7H5JfnxU9pKw5BQRivm2CXCUViY4KHXWcPpMuDijMADPqX49pY
	lVwYZMeKRHWhm6wZeAxPcVZ7LluINfUlaw5oFkaajeL4PccOL+dHkppsIxqqq8dsUI6pyZDhrt/
	rBSboOyNcRNkiVnuEal7ZppfusBSY6YOKe7AEL6L/M2aqMIcDbFOC1uXTN7dWMxb1KeDg4Ftxiz
	Mkg4NGdjCihlexUrNMN683eNewkfPJaG2MA3BcB6WhxKDJ99lHLuWPRo=
X-Received: by 2002:a17:90b:1fc7:b0:3bb:8c11:c7ad with SMTP id 98e67ed59e1d1-3bbbbbcb534mr1832951a91.63.1797946799337;
        Tue, 22 Dec 2026 05:39:59 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm4907118a12.26.2026.12.22.05.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:39:59 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v9 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 22:39:35 +0900
Message-ID: <20261222133936.487-1-sid753855@gmail.com>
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

v9:
 - Replaced posix_open parameter in parse_dacl() with a dedicated
   strip_nfs_mode flag, set only when type_check && !posix_open,
   so stripping is limited to non-POSIX CREATE and does not affect
   the SET_INFO path.  (Namjae Jeon)
 - When stripping removes all ACEs, return -ENOENT instead of setting
   sd->dacl = KSMBD_ACL_ABSENT, so smb2_open() takes the usual
   inheritance path.  (Namjae Jeon)
 - On non-POSIX CREATE, the !posix_open + type_check path now clears
   cf_posix_mode so that cf_acls/cf_dacls from subsequent Windows
   ACEs are not installed when DACL_SECINFO was not requested.
   (Namjae Jeon)

v8:
 - Reverted to the original ACE-matching criteria
   (ACCESS_ALLOWED + num_subauth == 3).  v7 widened the match to
   any ACE type and num_subauth >= 3, which broke modefromsid
   compatibility.

v7:
 - Widen strip to match any ACE type, not only ACCESS_ALLOWED.
   (Reverted in v8.)

v6:
 - Strip NFS mode ACEs from sd->aces[] before ksmbd_sd_encode()
   so they are not persisted in security.NTACL on non-POSIX creates.
 - Thread posix_open into parse_dacl() and parse_sec_desc().

v5:
 - Ignore NFS mode ACE in parse_dacl() when !posix_open instead of
   masking in set_info_sec().  This avoids the early return that
   skipped all subsequent Windows ACEs.

v4:
 - Squash both patches into one; mask SUID/SGID bits in
   set_info_sec() when !posix_open instead of returning -EOPNOTSUPP.

v3:
 - On non-POSIX creates with NFS mode ACEs, clear cf_posix_mode and
   continue instead of returning -EOPNOTSUPP (which left orphaned
   files).

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), allowing any authenticated SMB2 client to inject
SUID/SGID/sticky bits on newly created files via the SD_BUFFER
create context, even without negotiating POSIX extensions.

Tested on kernel.org ksmbd-for-next (commit 14be9d75aaad):
 - Without POSIX extensions: SUID bits applied (vulnerable)
 - With patch: SUID bits rejected for non-POSIX sessions

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++---
 fs/smb/server/smbacl.c  | 57 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 53 insertions(+), 14 deletions(-)

-- 
2.53.0

