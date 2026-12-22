Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942603;
	b=MLahbomclcoFr4+DyNn3Cl7eCkU+U1torrzHQsRVPIWUSWzT+vyvuxU+pK9L8Wlw3d7m
	 UVolHqrPi6mzM++1/AA+IiHPEqeS32IDcVb1XRl73F6tI90YmM5Vhxk3Y4E7hv83GuSfu
	 T6m3L10KaTCW7eFajFVsJhpADPxgdJd9TheDQD8Rbs+dJ/aST4QDMpVN2l2g8Aab+aIFB
	 MdaXK+2b9l5p4ElXNOwpQMcso4LAQJ1nJMtCntg+Mh7Cdjchrw3c0+ZOgKV82XHh/3rzC
	 D7iD3pLJN8LlHirLb5SrqH0r4eyViCD2lPMPN4vxoi8FXl4GSVAIFElMz365J2+F78g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942603;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ZpG4wqHxn1/5DJyU7Fw0qpYTR5mfNbeG+XyRep86vBQ=;
	b=ueTX05A9vSsvNU/umVjF9YE6N16vnY2EMkXvAaa36jH9hdDKZHK676lJQD3dJktMloIx
	 WftYDAOiMeMIoeavhRgHw6TJsrAbuLi5RcD/yP/oCL8h6xFxV96HtrQAoAN3lIZjZx8Iw
	 ojyqzK/jnNg0oRAMSSTU+BD8LutBT04mXvBjn4eRjJax6bGL/0cw0TIMKgWFpmtg2RnvR
	 yXxApY3gIjuFbQnJy5bqpirSc4cKumWR4yVkFcXePWwDtuMzESQemigUJVJNwSBAl46DT
	 8srhJkB5MJzjbfgzRKzxVMKur4A+8xZDLEDwwa0Iu8PE/A0jUlpBPEJ24MTukXqjh4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=or5lGHqV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D993F606A31A;
	Tue, 22 Dec 2026 12:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=or5lGHqV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797942603;
	b=Aa7wX2fEJhKX9Vbx+eaujn5MQdMqJ27ybWnVxpNsDQL71F8xOLjnCGmuO1gjWOcj8GTr
	 PjhZ9um1aHvU9HRPTCbTcX0qwF1kBmNB1zS6Y+qKYoOksuLF2Q+6tuIHqIFM1IscAHAO5
	 hugrp3G8nVfaMeC0mafh4FZS1eFPtqO3jK5RHVhHZdirdf7UkgjNg2DORu4C32aF/YHHQ
	 uP4QIPOS/aIouObHOyNy6Z+R/oXEj0Y9cJeo9AmLbiZg8JiDmJyyr9Je1CRqfJ+pzKeMG
	 Pinl+/l7ggMuRW5YLLbcparobEXeZS7XAFM2euGIOFARspAIwCLM4sUedzvv/mi/ZOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797942603;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZpG4wqHxn1/5DJyU7Fw0qpYTR5mfNbeG+XyRep86vBQ=;
	b=sbkSjupxXhf5Z012XvOreamwd9o/3g6vVROsii0VgTusW0H4U6VkmpgfpYZXJNnxsb1c
	 PeWmOWZN/+PKtlimyGw+XrD57Rjed4+8YfohVKVGh0j9i6yLYaH2XtwSizHyGm3a7H7hC
	 sFeEIFLtxQJxVhHwRmBI1gmBJn5w+sVo5OlEg+4i2OuT7s2eBQkNYH0EbmuVkbsTJ3BXy
	 avdYBD7gn8ySQsQkeRksNki8PycpA6fCl0q5uOyFam8VTdrrUOFGup2zynyDDwUIwXbqK
	 trGLQuLcN9zdho9fUUyczeTjfhiJ7pEYd7PS0ewGtRuQoUIbOpx5Jy6Z6tQ4lfWteJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 156C81F000D9;
	Tue, 22 Dec 2026 12:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942603;
	bh=ZpG4wqHxn1/5DJyU7Fw0qpYTR5mfNbeG+XyRep86vBQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=or5lGHqVlnE2GTGqS6GOm/V28Ju8fiQsXIi1yYsNPaxkCXqk+BK96doY0qFjLOZxQ
	 2PLINM6sC7VfTA3WKy/o+MHwn7e6nusGNlfpiNUXke0yvrJce0yEHBrst9x9dPQfHi
	 W+l9QlOtvBR6ZgV15sUxFkEmxygNTBkLNR0HhA2NewcF5HWeYW0aTYBwH5GpEvZWMR
	 1dmkxb/N7h3Z0v0Q1TQGhO0lDunIjca3T988vtSir47BbCjL70iLqUmdyjWy9GE8b9
	 fZrb3H8x3rLy7VI5MNOT3v0gloYsEgEFivaGZWU6HmWH61KkUtVSweUdVopBPN7OQH
	 TrmCIUCL7yfeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 97DA156785;
	Tue, 22 Dec 2026 12:30:02 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v3 0/3] fs/ntfs3: accept later attribute segments written
 by ntfs-3g and ntfs
Date: Tue, 22 Dec 2026 13:30:01 +0100
Message-Id: <20261222-b4-ntfs3-extent-checks-v3-0-8e0b50817fc2@proton.me>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOTW7CMBAF4KsgrxlqTxKXsOIeVRceZ0IMwkEeE
 1Gh3L1x2LBh+ebn03sq4RRY1GHzVImnIGGMS6i2G+UHF08MoVuyQo3WGDRANcTcSwX8yBwz+IH
 9RcDjHhv6bitnSS3Pt8R9eKzwz+8ry53O7HPRygU5YaDkoh/KaEW/rk4yp7IeguQx/a3FJlOYV
 wfU9acOkwENtrau6Um3pPvjLY15jLsrq9Jhwnem+cjgwnS+Qm1b25F178w8z/9Xu3PkNAEAAA=
 =
X-Change-ID: 20261121-b4-ntfs3-extent-checks-c2825b793a6b
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3315;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=bjAQ5di8gaEEH7UZJ9iOBLWodozIWunyx7hQ3S4ePgs=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytXM93F+su6L7YFnslOGtHxSFP7nmaf9ZPVL3AHGbMv
 ywyySW+o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABN5rMXIcOdq49kppZUv+kz6
 42puirBF37x1OLzuyqftPNcXcbCyVjMy9Mh+0dP7eNz1bMbpLXZp6hY1PtfktLaf/aocMouTU4+
 VDwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

mi_enum_attr() checks every attribute segment on its own, but two
of its checks assume that a later segment (svcn != 0) carries the same
flags and compression unit as the first one, or none at all. Files
written by ntfs-3g and by the ntfs driver do not always match that, and
ntfs3 marks them bad although ntfs-3g, ntfs and ntfsck read and check
them fine:

 - a sparse file whose later segments were created before it became
   sparse keeps those segments flagged as normal, and their vcns may lie
   past the end of the volume (patch 1, a regression in v7.3);
 - ntfs-3g stores the compression unit in every segment of a compressed
   file (patch 3).

Patch 2 closes a hole that patch 3 would otherwise open: ntfs3 never
checks that the segment it takes for the first one starts at vcn 0.
In a record without an attribute list, a crafted $DATA segment that
starts at a later vcn is used as the start of the attribute. A nonzero
compression unit kept such a segment off the compressed paths so far.

The two cases above are reproduced on a fragmented 64 MiB volume with
512-byte clusters in QEMU. With the series applied, ntfs3 reads all test
files with the expected contents, and the remaining checks still bound
every segment. For patch 2, ntfs-3g writes a plain and a compressed
file, and their $DATA segment is then moved to start at vcn 16. Without
the series ntfs3 loads the plain file, with v1 it loads both, and with
v2 it refuses both.

Zhan Xusheng's "fs/ntfs3: accept $Bad covering the last partial
cluster" [1] relaxes the same evcn check for the first segment
of $BadClus:$Bad. The two accept different cases, but they edit the same
comment and lines, so whichever is applied second needs a small manual
merge.

Joas Antonio dos Santos's "ntfs3: reject on-disk c_unit values that
cause shift overflow" [2] adds a bound on c_unit two lines above
the check that patch 2 changes. The two do not conflict in meaning, but
the one applied second needs its context adjusted.

The series is based on the master branch of the ntfs3 tree,
https://github.com/Paragon-Software-Group/linux-ntfs3.git (6ad211033e3e).

[1] https://lore.kernel.org/all/20261119070319.3803611-1-zhanxusheng1024@gmail.com/
[2] https://lore.kernel.org/all/20261108-ntfs3-cunit-fix-v1-1-fb8d02b3f8a2@gmail.com/

---
Changes in v3:
- Patch 2: also keep the attribute list while it names a later segment,
  and check the segment in ni_find_attr(). Otherwise, removing the list
  could make a later segment of a crafted file look like the first one.
- Link to v2: https://patch.msgid.link/20261205-b4-ntfs3-extent-checks-v2-0-dc320696db6a@proton.me

---
Ernest Borowski (3):
      fs/ntfs3: do not bound the vcns of later attribute segments by the volume
      fs/ntfs3: reject a first attribute segment that does not start at vcn 0
      fs/ntfs3: do not require compression unit 0 in later attribute segments

 fs/ntfs3/frecord.c | 13 +++++++++----
 fs/ntfs3/inode.c   | 10 ++++++++++
 fs/ntfs3/record.c  | 27 +++++++++++++++++++++++----
 3 files changed, 42 insertions(+), 8 deletions(-)
---
base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
change-id: 20261121-b4-ntfs3-extent-checks-c2825b793a6b

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


