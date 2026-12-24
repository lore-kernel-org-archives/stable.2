Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083294;
	b=mhnODpKYFtqjsljUKRgsq7ZmdoOSE888dmFaeYukOiKJo/uxwxI5lq9Hp2VF8uAVqbDn
	 UQTsqiwjZHWqsJD0qO3lECc+4accYvjjS5qHcP8UUVxnziF5LKVkaqV837LkOcGVqaU1O
	 QFr3RlAAgXddH2sBwA+ovAEFryhfx6Lb9w8XWVE10apGiWtNDWw8bnHm/QXF1Rq68xr/8
	 HZAVR7prSoAensBEHNd/AJpu4AxSuj4yTMgHDz/ej1pIwO5LE8qDXKppv6ki96FYrlqd1
	 LGs1pa+9+oD1oV6rZhyvsXSx2aIDH2cRDov8h/1o0xQUxL62LI4Q9c1YEMP9qxXopJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SykJe88oN7ufMvhGtY9z/fEbWtUNtrkUperewZs1VcA=;
	b=CE5E6BP5MxrSyyd2vfoxP2avsVK5XqukBGaYKVq2gpfzRsne9cIjmA/CnqTLKnOoHX5C
	 +xcMlmLOoNY6RJLw467CSY4qjTjC6Lpa5xHUh6izXM3RG9g2sCyhju3DdK06rQ9iWQ4Qw
	 FMEhCs9bO04xJXuuhUEJkxkp4mijyJHWL6/8omgPJXO/twXjqK6rEVaKEbMZX2JrMJ6mV
	 e11R+qd3x7GTKPKUrxvdwcP1Xdl0zkWGSH08mEkwdCaloiBd2fQOe8NJC+PVSBVcMf+RF
	 EewqyYWeFe2BKrY4v9uM6wYg/o9YqQu8dPZivcZilNGBoXtWVmVMPbr93s0kDJCn1ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMoU0Vdm;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE2C606A336
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE2C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMoU0Vdm
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1242975b3a.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798083293; x=1798688093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SykJe88oN7ufMvhGtY9z/fEbWtUNtrkUperewZs1VcA=;
        b=oMoU0VdmCcOaiU7y95HN2JVIhjIZmFrH5b6yg70tR4vHkRm2rt3m46HbG1N/ETvsCB
         UNmIrjMsm4HarB/FjdhcUYFf02ySgqbmre06ye18IXipeWoza9P/E11DDWinZ6H7Yigg
         tTGe3uyuWzxkK4HurisauA3AzdfVP+SmPpJ+vdKQwjOWbcHu7PvG65t3ghZTMvClZ0QB
         h9obqMv3aGs/gKn42jSACIx3EtRpyI+2CGt4e2mD99HPu6LLOJFfMvjPtoKU/q6eIdhh
         CTpqJA+Qu6gETjG8lbhO3eGb7qH2CRfHrMK5ns25Dr7CoHUX93qb0KXdXAB8Ar5Iz0GX
         RtRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083293; x=1798688093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SykJe88oN7ufMvhGtY9z/fEbWtUNtrkUperewZs1VcA=;
        b=s16AImTWQVD7y19CvBondJ1ZdtuJEdJZ0qndHy296CwvIQlkP/Txaa2JhFXsS/EiwW
         /E44icxRk/5BQWIpq77cg1bsE7VENDjmBt6w2iB53eQccOv1IeY8xwHTU4c5Jw77K2Tr
         0jHXcFSe/faBbix5JOpZ6BRf+mSkiNQIo68iAQ5IlyPGPU6nkh6BXy3z7tKlubWahGgk
         ryqWmJN3mE16wzHn6lLkZwsJiZJQomYg/oQp1oHT/Cq9gp1L+6+HmNVNIZ/cHVd6FN3o
         KypOyYTmNcq5o9qoE6O4xkjheQonMd87ER0t2L4VjHvt+PcrsFny262zzADquELKzO1B
         m/7A==
X-Forwarded-Encrypted: i=1; AL+hErEzYq/Oc4Xm/ugosBLK2b8nrBKA79/w/4eFaIQG0IHauDhkYqzURMxjMqwEY+s11VTznOzPdtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOiM5c3kpVExAMZOSJdDjrxEepR1eSIky57GEV65HiQENcw3Bw
	1eLuOuGQ86lWon62W80HhHF/V2IcyyMj6myPsxf7N1VD/xqA0cCH2WHC
X-Gm-Gg: AZFdTZfdq+dfVoIhCDBpG2pwxJE+9rWhYkibS4rHaVPRtnpNmGFJkLAty9P7kgMQT/8
	MHyLhGRnYgyNO2NnG0p2Dx9y6N2HhNPFdTfOnQfSKQvn6GzZM1Xp3wQSjBdUdYRF1rFxve+0Jq1
	OU6WLv+6rKDTgQTw4DY6HktI9MUw3jHQ8fJQ1iqY+DseI//wAQnE6wiShnad4zA6bD3u3bTGSyY
	7Mpz/OMQavd/PzeU24lTMmHpKIGSUai8VFVXKIgRX6DKyQdNFnUG3v3rY7MxSgxPvEkqRthaoy9
	j+BLZ1Qd4HBXSH6poYdumbnUFk4A6ThnAO6s7xALp6X9mZCl2lOFgRBzggpf8KcxrNU341xk/Ab
	BOeVbdfObwb1SMfraHCRHflkFlB2yqib57cza5PDR5RYzydr/Ql6amIR1APeMJWqD5uqS/9qGzE
	7dyXFwBiMCkzIL1IdSrjrTbVQ0RtjGMS1j/dIH0QaEE7VVvRvBK0Q1RQql6H1vVsvrjqMs81k7l
	xbwx5WXHQNcsMeJ39qkk9+HnJ01FOzoKAuzh797zR4xGLuqiF3KmO9Z7DyjHIABY4Z+k3KwSaxs
	sqRYPb7eZ31axQsI3dEnBON2/vtkqWwUgU8rJKEHBqsYDWkkFc8IpEqSehhUPNw2U7azqI31Sju
	d7oSIgHMOH+t/k571rJryQ3U04NWyRhsMXrm/EtESjS3W5sCMgHV5qd4=
X-Received: by 2002:a05:6a00:b41:b0:8f2:283c:92db with SMTP id d2e1a72fcca58-8f274e3543fmr5887511b3a.59.1798083293459;
        Wed, 23 Dec 2026 19:34:53 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm11955325b3a.41.2026.12.23.19.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:34:53 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v17 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 12:34:39 +0900
Message-ID: <20261224033440.507-1-sid753855@gmail.com>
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

v17:
 - Rewrote the absent-DACL handling as a single early-return block
   that is completely separate from the normal set_info_sec() path.
   When type_check && sd->dacl == KSMBD_ACL_ABSENT (either because
   stripping removed every NFS mode ACE, or because DACL_PRESENT was
   originally clear):
     * Apply only client-supplied owner/group via notify_change().
     * Skip ACL removal, mode changes, and SD storage entirely.
     * Return -ENOENT so smb2_open() runs DACL inheritance.
   This preserves inherited POSIX ACLs and S_ISGID, and leaves the
   normal code path completely untouched (Namjae, Sashiko).

v15-v16:
 - Incremental fixes: return -ENOENT after notify_change(), skip
   ATTR_MODE to preserve S_ISGID.

v12-v14:
 - Incremental fixes for the -ENOENT vs skip trade-off.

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
 fs/smb/server/smbacl.c  | 89 +++++++++++++++++++++++++++++++++------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 85 insertions(+), 14 deletions(-)

--
2.53.0
