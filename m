Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419888;
	b=hOrRTdIMNerZo3Dzb0MajrWfT6iWD95/l4OqqTmD86wivSJZmZEJN2vZ3ctDgWYZgYGp
	 GSs/dQe3ksRZ8WHEOAPDEIiezRhhGz5JBvYHUWAvUa7vvTthrNkFxATdZyHnh3PTu/fIE
	 6v32l3n7FfZ9B0iGZpX8K1Fb0AKXfZ/nJBLJSTkJph6+ibg2JcP36AoDjIhJEt38uDVQ9
	 qcuTkJds5m8cQcutI2U87OxUdAiFibl6DtRX64K9sps6bsIhSEpdJyRgXasshQQq3PCJv
	 9z8IHm5gGcvZL2RQqo+5Bw52CIt1tw0ONXcb4rEkTXkpoMUMWxZ+XTvC31Z/v52xdDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419888;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hHJuje8TOlvCLnTX0+wzpbWflaG/y1OiFYHZZVNCvkk=;
	b=XiWEoRYUTIdEckjXl1/PLreFoB29L9iHd7i9HAHICWPGOZe10a5IGz6SNAX+JkruamS9
	 FwaUokq1U1bEunP4+TJM8lQnaFH4wEeXX09J/PeskzqsWPhBOrxUKEsD219VAc8OewGMl
	 bggl2qjJArUe3WO990hfY55mTCMh8NTZbzeyezXW1TgS2NSriBSPhDlzUyNxE4D2CApX5
	 ZLravFCcLB1Mf7Oki6fVw3OnW4DL43pfFCt3+hOZ4KtAz72rSGhYRmZwTY4LkKSvht1aU
	 drWzjDIBRTxQgi6QU1CKe+pksZSsk0T3xB1Uv38dpE0sk9XjLPW6YgWGJDamPdTYC3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAUb8kNv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA0B606A330;
	Fri,  4 Dec 2026 21:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAUb8kNv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796419887;
	b=q5I29tQfkqw6KeO+JY2F1oXnhNEwMbG4F16ehiUZqdVnqmPXQoLreF6SUXbL80GHhjah
	 s22VCZPJyp1pkV4m+FbImzAo99jKywOZKuV2RLSkNn8TUIlY27/5MUVbULEq4StfbwmkC
	 ITWFpPbSVOr6+r257g9fqsjFAfru4KeHANVvPP/Ka5rHdJ9rNcJ+W23cSwpN1JMV3jyBu
	 5U3uPz6839jSy63P6HI0TZFkxV/kiQfXZDMdS9MxdMJhAatzFERRiHK+wrcTPo3nTfFUo
	 j5EtEQgabZotTy4SuTO86LjK9n5is3x3igf4wuFWhLe1AJNXcWt87Hg65CAdg/tU/Cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796419887;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hHJuje8TOlvCLnTX0+wzpbWflaG/y1OiFYHZZVNCvkk=;
	b=e86RUYFVv1g1nc+maVir7sQmkW2Yc5UncBEezm+DAPdr0UgZLgEP6/qHDRCu8xbCH563
	 YXtKr7wlK9oDz6E72Fd/O+GpEzPzywwe9HN100EAlFMogRiFROd+vEHvaOrL3nPzpgu6s
	 ynxyg9z36F3ZiJoh78RZlqsSyFMjzhy+jP2r1ubvrw3lC91Nlo2/afoBEuy38VkYnq2tV
	 75vzzVvLpyrlMIzko2qumFiwaZGDQWN0VKhwFMZIzkH9rcJVZeMGcQdw+U5svRntwlFN4
	 rb8ZzehjM3L03CR5dGyhLCo/XQaR8nrusjXKYnKGMjWq6PIoatJ3xnTMnlaxYduSk8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2EECA1F00936;
	Fri,  4 Dec 2026 21:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796419887;
	bh=hHJuje8TOlvCLnTX0+wzpbWflaG/y1OiFYHZZVNCvkk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FAUb8kNv3Ad1dwwvYLwOQGTET43A2V7xtRD7d/loOET6olD7UTaW4J5nGd2sYP6Ok
	 +eHJFdlsXqj9Z6im/5/pYtwMMmoagwLD2xyNnn2TMyc+LkQLDOAzGRSafXrWgQpLzX
	 cHc+RN0EirfDZBCG96uzv0gduzAh2slSvZyzjd/Bfzsr2y3sz7rysKuWbfuaI+0nvS
	 Y1fzkmHfaC65xZQh3O9ohJuJrjth3Lj3BuFFEttPaPb0zlfxLsMxjdNsRF03G7oAAI
	 e7uiSsEpcTqvfrW/85pSMfiPZimnnw+zWATo88MzR61lKBJD/GD6efZvy8UT5wzdq/
	 PwmvFpQqrLFKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 86FC25005C;
	Fri,  4 Dec 2026 21:31:26 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH 0/2] fs/ntfs3: accept later attribute segments written by
 ntfs-3g and ntfs
Date: Fri, 04 Dec 2026 22:31:25 +0100
Message-Id: <20261204-b4-ntfs3-extent-checks-v1-0-646a5fb09b0f@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw7CMAwFr1J5jQVJoXyugljExiUBEVAcqkpV7
 96kLOfpzUygkoIoXJoJkgxBwycWMJsG2Lv4EAz3wmB3tjPGGqQ9xtxrizJmiRnZC78U2Z7sgY7
 n1nUERf4m6cO4hq+3P+uPnsK51uqDnApScpF9ndbo9u00S4J5XgDxnlDNmQAAAA==
X-Change-ID: 20261121-b4-ntfs3-extent-checks-c2825b793a6b
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2253;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=CpGQ8GMcacg0eAnJ040Owj4y2zJNlAPIdYr8nHf7diw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxhQ92mxH8c3+fZm9x/IP/09IQy+V5jsW2H38jOz70qN
 e38+48nOkpZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjAR6zMM/5Sdbxb/KY28evBy
 vJXjo79z664sOCO5Zvd85a3e2/KCc10YGaZZ1U4Xu24l3JWW8GyBjnpTldoHk5NlVlv6Nn4/+fr
 +DwYA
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
   file (patch 2).

Both are reproduced on a fragmented 64 MiB volume with 512-byte clusters
in QEMU. With the series applied, ntfs3 reads all test files with the
expected contents, the sanitizers stay quiet and the remaining checks
still bound every segment.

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
Ernest Borowski (2):
      fs/ntfs3: do not bound the vcns of later attribute segments by the volume
      fs/ntfs3: do not require compression unit 0 in later attribute segments

 fs/ntfs3/record.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)
---
base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
change-id: 20261121-b4-ntfs3-extent-checks-c2825b793a6b

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


