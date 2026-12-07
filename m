Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653986;
	b=RcYl8X8CBuTba9erXl01BlKlDoL56bSrWYg2371ox/9FHmDcxVkwp66BKKciZhPu7ZAV
	 GqzPguOAwxsHMn4EYK55GOr1zxEizTcMiY2Wlkcg43gQ9UnwViIlZoma7rYuJGE4XV/I7
	 Svc6f2rJnyP5Fi+n4zQy+3JZqsQN0Uxw3uF+sWnnvjV7lg04oZLT5M/rnTlNsU4iwVSQ7
	 1WHZik7AxcHYU/Nwi9LKmQFLYgswIGL8QMJQVDnZ3+D8NniCAW+82PRkE4qM5FnMCCQ6m
	 vE1n5Me4hg6qbEoUxVT32TnFRoVaAzNkfeldLxKt6Sb004W99Xvci2EjLg1un+zBwow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=eGXmR8yv/wf3egrGQ6NI+JKBvH+MKIb7TeHawjfan34=;
	b=UEcxBTOw+M/steWm3G+ISaO+FuQoYf5wHngyeVlZhRoAPwa3Zgh6cmEGf5pJAoThHt9Y
	 wI79CxJB3mRg1FW38M3zeLr+V184WntOdQfqSVjK5eFYFALDBjrcMpGzqVy/1xJajM1Xw
	 LOP43/i2JhLQ87461WhS+TupJOm0wAYNFpCTI8yXuisqZUZVhsoFFQG7vewrruwALmyU5
	 EO6wX4EbPdJdhCNrRucArYysVRACYzSxUjF15cXCh77OhBG6lc7AqNsE7CF7xBZP//HJn
	 /RCLxaRFqOMSbGMB4oFuLwb7jTeAhOjztC8Pn5zYBejKpncrmF3bMf77FHlch2//WZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=PknQ5OZh;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BA6606A321;
	Mon,  7 Dec 2026 14:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BA6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=PknQ5OZh
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jjl252Dh1z5BNRx;
	Mon, 07 Dec 2026 22:33:01 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796653981;
	bh=uP5SBA6Nlt63+63TAVVJFhJ8iMYE/+dGMucxWvnywHE=;
	h=Date:From:To:Cc:Subject;
	b=PknQ5OZh79vmKxOBp+w1zy5GKBdxAprqGLhTR+9Bv89vHI6yCD8f18Ogwfvo8a1Nm
	 GhWahj0K17dy83kaAuxMV8eH+Nhop+PC9IMDQh5vrikP+2Go2styFHEFyfRClUWe8N
	 7bXhMz1AyC6g/Gh16natxwKicuj359Ttj/V6xrg9AT3IEtSAC0KLHJS/lxrbdsDHjS
	 IDC5SSmqcMvVREqm99Z/fRc3qJEwaNfXWhczuBx+WV6/NK9qufpilxpkRr3OfkK+YC
	 Q4sC2LAZqKqUT7D1zpQTkFEf58MgtYwtIe/fycPxtgc3eUWT8Ug0Jxq3Az0VeJFSc0
	 Fjd0uWEh+94PA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6B7EWtjj007699;
	Mon, 7 Dec 2026 22:32:55 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 7 Dec 2026 22:32:58 +0800 (CST)
X-Zmail-TransId: 2afc6b16c39acd0-0a1d1
X-Mailer: Zmail v1.0
Message-ID: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
Date: Mon, 7 Dec 2026 22:32:58 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <linux-mtd@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
        <linusw@kernel.org>, <pengpeng@iscas.ac.cn>, <fthain@linux-m68k.org>
Subject: =?UTF-8?B?W1BBVENIIDAvNF0gbXRkOiBmaXggU1NGREMgcHJvYmluZyBhbmQgQUZTL1JlZEJvb3QgcGFydGl0aW9uIHBhcnNpbmc=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B7EWtjj007699
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Mon, 07 Dec 2026 22:33:01 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B16C39D.000/4jjl252Dh1z5BNRx

This series fixes four independent issues in the MTD card-probing and
partition-parsing code.  Each change is self-contained and can be
applied in any order; there are no dependencies between the patches.

Patch 1 restores the bad-block check in the SSFDC CIS probe.  The
negation was lost when the direct block_isbad callback was replaced by
the mtd_block_isbad() wrapper, so the CIS was only read from blocks
reported bad and a healthy card never attached.

Patch 2 rejects an AFS v1 image name that fills the 16-byte field
without a NUL terminator.  The existing bound can never trigger, so
kstrdup() reads past the image information structure.

Patch 3 stops the AFS parser from counting hidden SIB entries as
partitions.  Such an entry is returned with a NULL name, and the core
then aborts the whole registration with -ENOMEM.

Patch 4 reports no partitions for an empty RedBoot FIS table instead of
dereferencing the empty image list when
CONFIG_MTD_REDBOOT_PARTS_UNALLOCATED is enabled.

Testing: each change was exercised on next-20261130 in a QEMU/TCG guest
with a RAM-backed MTD device, against an unpatched and a patched kernel;
the individual patches give the observed values and the test setup.  The
series applies to 253f86660c1f.

Shao Mingyin (4):
  mtd: ssfdc: fix inverted bad block check when probing the CIS
  mtd: afs: reject unterminated v1 image names
  mtd: afs: don't count hidden SIB entries as partitions
  mtd: parsers: redboot: avoid NULL dereference for an empty FIS table

 drivers/mtd/parsers/afs.c     | 13 ++++++++++---
 drivers/mtd/parsers/redboot.c | 10 ++++++++++
 drivers/mtd/ssfdc.c           |  2 +-
 3 files changed, 21 insertions(+), 4 deletions(-)

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
