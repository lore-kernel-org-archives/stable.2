Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214272;
	b=immJ2q9rwdb6nRjGXD4AFVMnUP1ZVZItt1uVi0JK+goCl09XWER9m4gQsHzEyimqtgwT
	 Jm50Xu2bKQtJCrCkNL5bOIjk8aXnDlGqIyFaT40+crfifg3RuYK9h/EenTdxWz8rFNw2O
	 cDBpt8rpLu1dmMbrcWUrc2UZsMcirHSDNjSxd5jXDu7I0E45T+i0Kwz/jLdiqPkt8y4Cv
	 H/sCNryxh/az2pwzj95hLL52bj/kzsre1XK1KYG6AF2MJrTGT2MOGRw8FbsARK/4UyTmR
	 pJGWIQubpxnvqrgrCycpBn+Kyf9ucnGhaN/3sxOZ1/rciVWOLP0Uh46HbaaHEavX7PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214272;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=1zT8XydnE3wFtOApVXezeLyEWYCsCNVnV1RjC1pl3To=;
	b=QDtGgiAuj1grpWHbCh0Ud04E1MnhjxSfNuqN8o9ufEh53klfrw2W0o5kmK/qGskqFcfq
	 I3SONijC59wHbgd2Rt9U/YTenznYr2l09oNYhiLijixz9C/oY3PEfUmWbJpUX3N7ADsOA
	 jD0ZKPcTuwcrKyJ8a+WUERZefAZ+1S4fujOBXE7rjKVF6+6PFjb4LR5DMoLvfpMBp+wvT
	 eOZO+Zge/o8wNGy3/q8u948KUFae9Jf8VwOfYTIAV2Ul4T2xURwSLaIXqOjEtiJ+k5qy1
	 O3pPH0TOHSBByScLy22bGSe4IYWrr68P8LXbtnGCFeVKO5Y4zV6hXKVF03c97jRS0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=NEb2137D;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECFD606A31D;
	Mon, 14 Dec 2026 02:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EECFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=NEb2137D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797214136;
	bh=1zT8XydnE3wFtOApVXezeLyEWYCsCNVnV1RjC1pl3To=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=NEb2137DokR1zehRU12kNY6rWPDvqK5Uq8MhllSiadjZj08+Md9dTRyKRblAfnbyT
	 khPNd59pIXnWElC3qvdFqRGf7ZALp/E4F4wCEnVKsdQm8tvLBDa7AHa8DCqRH/Ou+d
	 y6Mr+suZPQ8AqFQUDdLYo3F6JUYffGNFQSA3CVJQ=
X-QQ-mid: zesmtpgz5t1797214133t062253d7
X-QQ-Originating-IP: TZmKNr0i1UFSjYLj0CfYcGZQeb0apSqomyMJHpwemZk=
Received: from localhost.localdomain ( [124.126.19.250])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 10:08:51 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 7877641845830892658
From: xuehaolin@uniontech.com
To: aahringo@redhat.com,
	teigland@redhat.com
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/3] dlm: fix out-of-bounds read triggered by short rcom messages
Date: Mon, 14 Dec 2026 10:08:46 +0800
Message-Id: <20261214020849.550590-1-xuehaolin@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261207020409.1423117-1-xuehaolin@uniontech.com>
References: <20261207020409.1423117-1-xuehaolin@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NpfbsqbTlzxUGbYpnrIu/ZpqOg9uQKf3guyMfUho9N+A6T8aFJi7fQTQ
	NEi9OhLBmyJA6U5nDT1m5uxnM9Yqlqkxn2xESh6EgWKFjjQZAM5fYUIjJgiDGugk5vJWeF4
	50v+M9wPoEVqAha5C5hC+XU6yCFeOAdxKIPog+G91A5AJEIW/kGjyK8kwt3XZBpCpHpVyhV
	IXfcoJ4BGR2IGTq3ShOFioJcwIvxyTCiGRQLh30J9FePV+RgK5ekA+qgc4n93DY8TpsqzjR
	DWPpJHofk71A3IQ0BzaL8W9Pc7cQcAgo4zchupx/MRK/hl2BK3sF8oD7mVjlbmgg9HT0+sm
	mLpzlEfNz6frqdZZtgneQtOrPzvWDDlWwV32OezBwP9IVEpszj+GFjbaXuisLXw7OfrncTG
	TT4B0WyzrvxfbH4uvfviJ39KozmuueZcCc/XAG06o+J/scNomEHnwglmQhcyG75Y6n6CN5+
	x0SIBPQ8WEizwAQFKokvNvADBZdKEsGR9G6AN5gQsc65ZoN5884ZgGieQc4h3umZXVUEkL7
	mB6B0ZbnN/CM4P66/8fYrDtXDP20V43ftaaxzKONK1p1HKqocuv+r1cUOT3PNVaI3D8A1R5
	7A3iViwxtTJjlLw6TBy/J7xnvmUbiy8mghWb2hOQA5ddxB0BrhTzH/mz7jSZqtF12vR4TcJ
	WiUxQ58D0vtLTa5OLvx4wB9707CzxMopM2/Cc5bbNyv8juJhGg6dju1CiUtwFy3wlZCAcCp
	IZzpzzNWwYyVyaTz+Azs7Az2cXTRwWhNTIN/nBTMCfYD4YllsAxKJhjNJVE64K0CBhCCuOK
	Ut3nEzXXsW69BIh6cEhZ+fN6nN3u+E3LeQBFk7YfLMCB4uFsMT7r93pyKyWtSmiGDCy4Pf5
	IWwR8xwGp6H70YBto91JCn3XucNpP7tcp//ThN0VnIhjHHRIBpLX6XO+JA7Yjc7NH/QjvaD
	RsTAfwEq1CPu71AeyqD+QDmIYZKS/Yni29CXf81VIFblpUUKiYdFbod4kPBb+CaZEgd2Fu0
	g7JYLSAw==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

From: xuehaolin <xuehaolin@uniontech.com>

This is a respin of the v3 patch split into three separate patches,
as requested by Alexander Aring.

Patch 1 fixes the root cause in midcomms.c: commit 63e711b08160
dropped the sizeof(struct dlm_rcom) length check from the DLM_RCOM
cases of dlm_midcomms_receive_buffer_3_1() and
dlm_midcomms_receive_buffer_3_2() during the midcomms receive path
restructure.  Without it, short rcom messages reach the recovery
layer, where fields beyond the validated 16-byte dlm_header are read,
and in the lockspace not-ready path, echoed back to the peer.

Patch 2 adds a defense-in-depth check at the entry of
dlm_receive_rcom() in rcom.c, covering all rcom entry paths in case
the midcomms layer validation is bypassed.

Patch 3 hardens _dlm_master_lookup() in lock.c by changing the len
parameter to unsigned int, so that a negative length (from a bypassed
or future call path) is automatically caught by the existing
len > DLM_RESNAME_MAXLEN check.

Found by an internal automated security research pipeline (static
analysis scan with automated triage and audit).  The fix was drafted
within the same pipeline and is submitted after review by the human
signer.  Reproduction was confirmed on a test VM with a kernel module
demonstrating the out-of-bounds read.

Changes in v4:
 - split the single patch into three, each with its own Fixes tag
   (requested by Alexander Aring)
 - change _dlm_master_lookup() len parameter to unsigned int instead
   of adding a "len < 0" guard (requested by Alexander Aring)

Changes in v3:
 - also restore the sizeof(struct dlm_rcom) check in the DLM_RCOM case
   of dlm_midcomms_receive_buffer_3_2()
 - drop the stale "length already checked" comment it replaced

Changes in v2:
 - restore the sizeof(struct dlm_rcom) length check in
   dlm_midcomms_receive_buffer_3_1()
 - stop dereferencing rc->rc_type in the short-message rejection path
   of dlm_receive_rcom()
 - point Fixes at 63e711b08160, the commit that dropped the midcomms
   length check

xuehaolin (3):
  dlm: restore rcom length check in midcomms receive path
  dlm: add rcom length check at dlm_receive_rcom() entry
  dlm: change _dlm_master_lookup() len to unsigned int

 fs/dlm/lock.c     |  6 +++---
 fs/dlm/midcomms.c | 15 ++++++++++++---
 fs/dlm/rcom.c     |  6 ++++++
 3 files changed, 21 insertions(+), 6 deletions(-)

--
2.43.0
