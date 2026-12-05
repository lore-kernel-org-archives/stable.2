Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495236;
	b=wbKePnrPl5MVj5A6qSg1gfVXTyQVbj3uRvEiNui7HaArTOzt69o9IU6IiNUIktg/ojP9
	 WHpBY8rn2UJTIsmtButAlgVQm0I0YjiHG/kDlB7bFvCacIJzuY+wpg6C8boCKd4V776X2
	 NSJa4+X6IdCvXKnfxx1o2Z2IunhEy3YAcQicJECA2m9Ukf6QUbyJk4LtV0NGHhE7EaITR
	 Do418+2yWnsL2UqHhFlNXl8xnvtRdfLqzyhLSq9Z3XqsnH/gm3z2RO9KvaaUk77yjP6Ob
	 2bLVgDmCL7T923USqnFqJWRApUVL97W6E/PUS6ckXKB78qb46xu2AoWP9i2Mz0X5BxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495236;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=M+i/xbmQ2ITjbErwxqKpXNA/ZR+sF/kBvH/ulq+BdBs=;
	b=4NyTZiz3/HRygR+RA+c8eGWzT3xd3RzPxWg5DwqetaBRNXmRhmBl7s7RO9IaLNX9iQdq
	 /q8JEMFT4p1zRX8TLJrO2+Sv13XIhnYJFdjNbElplZk9NRpHxsWuJhSwVYGx65VIemjEl
	 3EqB7Ai0immU+QR/aJkm7VpHDY2ewIuQL7GYSf3RPjII9M63ZPislvEULHVe9Cxrxfkx9
	 2v4ktlcFN3WGbwaecgG7JqfZ/pSEeNls8oig54EYOJbvWYFnRPOE8kP82Tm5vq3Qs3vSA
	 wjSKfSOLzxANfDeJxt4cbD8qe7/bxs3HAkdOVW2++fGlDlaz2ghliKbVZ/VahQLpGlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUzcB2MH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384A6606A31F;
	Sat,  5 Dec 2026 18:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUzcB2MH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796495235;
	b=PJvm6K2oUdnbg4h7eZTPpnL0UAGmfUUigkGd6ULq77tkYSZ0rGYKUpG/O+fmAEROqcI+
	 6K5sXPNQWk08PdoPtjt/jiAc0McnYLCqhf5tiYVXlGDypO7ZqroSUIqclM1hTeBt7NNFq
	 y3UtFaXUZU4MhhIqS0wAmlMuR+3ezyemGZd2I4gt7nbcE9N/P34FAL1N6nCmekt1Zz1Q6
	 CN5v/ssVQM95iB5jiuFE+kvn4sIwi2AhE5SRtBXdNOXCAy7WUsICwChvDqh08osLJ9O9c
	 aZ8EdThp9sILMX3I0XHOC4Ws4ySWJL+fqpwl6OX7I6R57jFrBaIxYo0b+En3sPG4chQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796495235;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=M+i/xbmQ2ITjbErwxqKpXNA/ZR+sF/kBvH/ulq+BdBs=;
	b=WAEeK25g7aPr3KNJdLPNdyuyqZj8J5Mk760ZyuSyXYSlWXgF6b/33Som/AySj6kZF3G2
	 PpT9vkLMKO+1TyUGoMdZJhW4vXMIjlFN27dV3zUBmXwLHP4WKLrFY9WpfhWLr9wto1Vp3
	 drt+H/6ch1edDpfHA78L1oWG4YQxNnH8B0moOObhkpvmgBl66SubrcgWghoNh95AvFUiH
	 QFkDOGWQuN8f65ZGocAJgxjh1Qx2OHS4VvjUYsFX66e86xqOSmRvFL9Lj4OiWsn7+TfLo
	 uaVsp9XsNgIJiw3lCAoXh4gHZ67VxPGOt3Ex9vzVmL06zi2+2TTkk+koEM2iCRFsERQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3244E1F00936;
	Sat,  5 Dec 2026 18:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495235;
	bh=M+i/xbmQ2ITjbErwxqKpXNA/ZR+sF/kBvH/ulq+BdBs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nUzcB2MHy4ejgjQj7Y+VAAWhYaBicWaH41bKlm1oYFgVezKpcGlnY841TMfdprnIa
	 JfPHMxsi3FtcBrcKyRr3LHkgVfdqcCiXXgIHb/0rF8UXxJM9BQ1RP1Ii7pZ9m//oQW
	 OnFLwTFZeGDe6WQb+vIDMTa3UtsI+vtiD+GC8l/8C/XL8pS2O8kGdsK/yvbnZpc+E3
	 356Qx0+isZyHGkxo15GMj6HVanjHW38wwTeSJMJXfLUtpUFN8gaDaGTEHIn0CXXscU
	 mJeblWGps4I2jbkpY8AuCVs4ENMASgQkAzEg2v6U8uCpu2LPjQaiAxy0egakYSSRDC
	 Gbk0cUPbXFUsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A6C55042D;
	Sat,  5 Dec 2026 18:27:14 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v2 0/3] fs/ntfs3: accept later attribute segments written
 by ntfs-3g and ntfs
Date: Sat, 05 Dec 2026 19:27:12 +0100
Message-Id: <20261205-b4-ntfs3-extent-checks-v2-0-dc320696db6a@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOSw6CMBBAr0K6drQtH8WV9zAs2jpINbSkUwmGc
 HcprF2++by8mREGi8Su2cwCjpasdyvIQ8ZMp9wTwT5WZpLLSggpQBfgYks54BTRRTAdmjeBkRd
 Z6nOdq0qz9XkI2NppE9+bnemjX2hisqULrQhBB+VMl0ab9NQrihjSurMUffhuYaNImr1B8uJfw
 yiAQ1VUqmw1rzVvb0Pw0btjj6xZluUHU08+2+0AAAA=
X-Change-ID: 20261121-b4-ntfs3-extent-checks-c2825b793a6b
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3512;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=iBBr4AGvpltNeuGG/Gko0hJCVWVYdIVEn07XyujO+ro=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyR8MbZ/zPZzhwJLMw8olFXu5P3kACnibwRw/KJd/+I/
 imeea6po5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABMxfsjIcFV+5vTe39mX7ypM
 kVK4d22mQ/qz8/+OCD3rDlq8v71DR4fhn+Eh3o+tsRxrTOzf1inteLSn5fh2R9emfU1fvLKW79/
 ygR8A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

mi_enum_attr() checks every attribute segment on its own, but two of its
checks assume that a later segment (svcn != 0) carries the same flags and
compression unit as the first one, or none at all. Files written by
ntfs-3g and by the ntfs driver do not always match that, and ntfs3 marks
them bad although ntfs-3g, ntfs and ntfsck read and check them fine:

 - a sparse file whose later segments were created before it became
   sparse keeps those segments flagged as normal, and their vcns may lie
   past the end of the volume (patch 1, a regression in v7.3);
 - ntfs-3g stores the compression unit in every segment of a compressed
   file (patch 3).

Patch 2 closes a hole that patch 3 would otherwise open: ntfs3 never
checks that the segment it takes for the first one starts at vcn 0. In
a record without an attribute list, a crafted $DATA segment that starts
at a later vcn is used as the start of the attribute. A nonzero
compression unit kept such a segment off the compressed paths so far.

The two cases above are reproduced on a fragmented 64 MiB volume with
512-byte clusters in QEMU. With the series applied, ntfs3 reads all test
files with the expected contents, the sanitizers stay quiet and the
remaining checks still bound every segment. For patch 2, ntfs-3g writes
a plain and a compressed file, and their $DATA segment is then moved to
start at vcn 16. Without the series ntfs3 loads the plain file, with v1
it loads both, and with v2 it refuses both.

Zhan Xusheng's "fs/ntfs3: accept $Bad covering the last partial
cluster" [1] relaxes the same evcn check for the first segment of
$BadClus:$Bad. The two accept different cases, but they edit the same
comment and lines, so whichever is applied second needs a small manual
merge.

Joas Antonio dos Santos's "ntfs3: reject on-disk c_unit values that
cause shift overflow" [2] adds a bound on c_unit two lines above the
check that patch 2 changes. The two do not conflict in meaning, but the
one applied second needs its context adjusted.

The series is based on the master branch of the ntfs3 tree,
https://github.com/Paragon-Software-Group/linux-ntfs3.git (6ad211033e3e).

[1] https://lore.kernel.org/all/20261119070319.3803611-1-zhanxusheng1024@gmail.com/
[2] https://lore.kernel.org/all/20261108-ntfs3-cunit-fix-v1-1-fb8d02b3f8a2@gmail.com/

---
Changes in v2:
- Patch 1 bounds the end vcn of a later segment by sb->s_maxbytes
  instead of sbi->maxbytes_sparse, which is 16 clusters short of the
  largest file with 32-bit cluster numbers.
- New patch 2: reject a first segment that does not start at vcn 0. v1
  let a crafted compressed segment through in a record without an
  attribute list.
- Patch 3 (patch 2 in v1): commit message says why patch 2 makes the
  relaxed check safe.
- Link to v1: https://patch.msgid.link/20261204-b4-ntfs3-extent-checks-v1-0-646a5fb09b0f@proton.me

---
Ernest Borowski (3):
      fs/ntfs3: do not bound the vcns of later attribute segments by the volume
      fs/ntfs3: reject a first attribute segment that does not start at vcn 0
      fs/ntfs3: do not require compression unit 0 in later attribute segments

 fs/ntfs3/inode.c  | 10 ++++++++++
 fs/ntfs3/record.c | 27 +++++++++++++++++++++++----
 2 files changed, 33 insertions(+), 4 deletions(-)
---
base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
change-id: 20261121-b4-ntfs3-extent-checks-c2825b793a6b

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


