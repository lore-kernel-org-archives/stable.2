Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080308;
	b=YVP6Nb6r5pwlcCW7UNuEVcxTfe/nwBMqzLsqjagD0s/MG3MYe/BqLpqtdwlo8Se4n3ce
	 8Q6ohRtMvPLqJ3y5+vCfWUOGCNL1eIPWU+oXrz8Zxv6cdq+2hx9+jsne0+VPBJX8EnUph
	 IwiTsBYg8ppfEOPVgD2YN+vP7IbPZnJQDxlt0xPfuIfx8zLHgVd57dfiihr3wF500Tt8g
	 d+0qjwBg6GCoKY4rJFBjqo9JBAZsdEu/u6qrD/daPLL/Bd/Uoga0YzA0tiIBF1Ac4fOqv
	 KM3j91zYk2iCvm68yOwJpkqNS+UHRgpxxp1x9DWeqldvZqJuA3IPqm+9L/9jSJEftkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2PQ8tfHjs10Uue/sM9EpMrGVVm/OFx6fU5CrSuoTMA0=;
	b=JXmT6oxQ0BvKMdxxFhRbPt6UQMHEHr1YGOgA1iN3Z7YhXYxOYQGTzYuEY4YeRKcAAYFY
	 yxBo+0fmUBz1eKjynde3VuEqgcN+pbiA4PvWkxhRMx+c7kOW1Kr/RKTtnXhElYBG5OmjX
	 Q8GLpV3yukNCWxNWUAXsfUtQsK9jK3t6ZO0AIiN4BNo248tFWl6FFpQGxBAjcD7t+8aMo
	 D/BLqmO3RuapVfsnTraKuKUwjRv99yfIIV9qZ8MXdkacYYSeEDdbw71Pq4JywruH/XuMf
	 kHV2uYhxrXuXVtJb/Y14k78qyh69Gp99QSzCb/4UdbN9+CdRzjHQSXaLUusu2pAUSjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDw+g697;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F41B606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 02:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F41B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDw+g697
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1278117a12.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 18:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080307; x=1798685107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PQ8tfHjs10Uue/sM9EpMrGVVm/OFx6fU5CrSuoTMA0=;
        b=mDw+g697qJB2jYfUthkBy91NSAcYF4G0bQNUFNgtRMASJPCJHkSRc3fhpno4mV6Lnb
         r8UK0FkBEADsAN+mf7VQpa4VvRrt2J0mWAGoBK/nqStYyHptpzjjTfceeiauNqoH4Gbk
         MlJp3lSz+G9lqBo8ulll5MltQX3fRZshATPqMUJoh875uUB4LbYJjbypdHxI/hNP7bZI
         SFZdZvQkULJgkt4mAUVe5ycXNsyDmMCYz4yU8pngWDCWKF80y5nhV67lFM07fLASnzAZ
         qsV6rMv9KfKNv4vSqbO6uk7884WJMIsoIK7e7c+ceUBT37OHAPy3UnKT1u6sEyvMg3EX
         NXHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080307; x=1798685107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2PQ8tfHjs10Uue/sM9EpMrGVVm/OFx6fU5CrSuoTMA0=;
        b=2sZ6msu5BBJYXgRYVL4AIbtebYXY/0g75TU/Bc2wYTNhsT1yWjqd0lsZr3z1oXc7/R
         SqPaKsL74Z2HGqjOWgbrgKU1wTAeGtQD5YksI35+dRi98W4tHTiscjlJUyf91wV6n6ij
         Ee4PzC4A6BhKvjgvVF5GUyqJHmkNDFQdPArp3yZqe4pOr36p55+Fbi2OU7I34j8kG3um
         Gqg0FByIGqh9ay7CX9XMxkQD5QH/fw9he7vBEdQQhim5nsQqKmvRYjL7DiNa3noHN+mA
         ETmu1d9mLYDPbYhSiziRnVSderyt6hW1VVg+B0KdLlTFqlSgbYvOrUHuB462sziB8oLq
         Rw8g==
X-Forwarded-Encrypted: i=1; AL+hErGPMG7+kw3RYyC+I8ZDr129ydL9EjfTR4uahLl7tZ+FxHj80bQQNV4Dw0l98f5DuWgdk1lBxMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd1RqyIlIwnOsUz5FWVaQqRHsaXTJZtSQ8HDiVm7CJVjl1Wf/X
	wFMsgBQUHRtsSwEB7WbJdZLPZ7FbmiE1Os9l2MBSsj8eo9jQJq8Thzi4
X-Gm-Gg: AZFdTZfw4XcR9VI7VAVD1YTys51Afo/4UUCz58xsko3l/EGb+Vj5xqe4nGDo5NgWrLC
	nW7vNVP2QMWrmg0d8D7270ssWhtQ5yf1wAQ6tWk5UxvNQMyE0TaHOQbkAgi9FC5E9L2TOewSS8B
	c5gZ5Jle5VDctAAhf6YkcPc5RkB9c/pW1xoqzenkHW8L6uvkH02ATBtmsmPz+ASokVNK3n5xLaH
	BBZzP7UYgJBZPIb5ZpQmLUgnuBFjUsVTOY1B3jSvm5UFqupNO08Q8PH1nwHI1Jt4thTyQ3bbnB5
	UJyrLRUUdr7nm6Sy3M6gPLUfjSviBF5PiHTp3n2S5safBBbTpLr4SUJcucb0734bqVknTj7KPux
	5ceny8M/7+7VtLkYqGkzE8/h4Zv9WsOqYU98kdie9ChePaEeaX6DzmlFhzrQLB3BPGyAUDMk29r
	4nzRC3fsHt50dRnkmMALPLY6+vkrzwL4WDRxo/mht6HZ0pN9PtG8wbJz4dirriVRLhbp2Q9KAMn
	unkuYjF8R91hQBR8rAlp4/qmpI38/cCHddrk02wsAw8M5Bk1JUvdRhQxnF77HOpfV3sb4pdaikp
	JheQn7njrjRySkQubMOg/NlSDuTJkPJqzYVSSgA5GiI86gh5vhSMTfopIBD+BefTR0/1MY16Fpc
	JBvCaTOrVQFWVE90N7zyTLbDI7PzU5OORlK0TSf092MaogRt6NLVnApY=
X-Received: by 2002:a17:90b:2b4f:b0:3bb:719a:c088 with SMTP id 98e67ed59e1d1-3bbbb7d4b43mr5269384a91.40.1798080306899;
        Wed, 23 Dec 2026 18:45:06 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm1220296a91.9.2026.12.23.18.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:45:06 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v15 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 11:44:56 +0900
Message-ID: <20261224024457.515-1-sid753855@gmail.com>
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

v15:
 - Apply owner/group via notify_change() first, then return -ENOENT
   so smb2_open() runs smb_inherit_dacl() and creates security.NTACL.
   This preserves both client-supplied ownership and parent DACL
   inheritance when stripping empties the DACL (Sashiko).
 - The same logic covers CREATE SDs whose DACL was originally absent
   (DACL_PRESENT clear): previously set_info_sec() removed POSIX ACL
   xattrs unconditionally in that case; now it skips removal and
   returns -ENOENT for inheritance, which is the correct behavior.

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
 fs/smb/server/smbacl.c  | 74 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 69 insertions(+), 15 deletions(-)

--
2.53.0
