Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798268130;
	b=iLJdTwIeWlWnopMD62jq7qZWlUFacWdImUr66j98xXJLOyODC65WvrbaFfBsySVCEtuH
	 PGoJdiwhdU9axNQSnTKam35eML5kXbGdGlXSGM3WojdnrsJhmYZkd1zfjZp54pmlDJ701
	 /lnfjOuinGx0edVSFXaBMfzzZ1ofoAlrl9lafWOTyLa453pOEoMujLtw27JPRLOhqZDOl
	 irfbekZ37KxUSbJJzpWpEZ8ccDeub4cBMYstfghKRWzvp23g8wZxpD3H6xHMlqAyfkvxi
	 dh2kLGzTjuCI83ixAmwwJUUB9Ywo0SYDRv3GrbUovuf1wmbIezlpOnSyWY0cYMnZ26A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798268130;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8BrtY7aqlipPffnEhV7ZKNRoJPTewdTH6/KLM+Apkuk=;
	b=211jZHEAdk6LJl49Ilt8NeR36boSviaeSl237k9HhXW8f6YqjVqKHxyCQ1g97kWu+24o
	 Dx6oeOF8VJINzdE+2uU62tsX/PyHfUkEhjHpoSKUIfjU2ajMUl8wbH8DQdC9Uggs+Hptb
	 1F4fq5M9iO7cjJXOCwF0qW5AxDm0dwu4JZmSnzA8S+hSkBf+UJlJkVrMm5GyHB84N6OgQ
	 ulC0Y4QqUm3juV5KYbgjBWmxWdRXtbdqll+HIkIUpvWB+7iO3qgnJGA6DWbgnziTSh6Xz
	 Hcgr6zKC0fZQi4lm6GE8FCRVnGkRlJmy01DF9uram95oAdzNZ7w4FCablVl3n4sDM6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fX2xqViV;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA32606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 06:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fX2xqViV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8B
	rtY7aqlipPffnEhV7ZKNRoJPTewdTH6/KLM+Apkuk=; b=fX2xqViVzzvYTPmXQI
	psX4Ty/DQWigRaafwJQa3zHRJt7mTCIogeH6s04QL8QXbmzg6gCHwbvTfsjdCXYJ
	U8OKNY4WPg1vY6LSuA30pdkMcQyPIxqSvLVvhNYFHPNBr/aL/Bh45I1o8KB1oRMW
	608W8h0TVIG+oTm8GCWH2DwdY=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3f0bAZC9rV3S1Rg--.57842S2;
	Sat, 26 Dec 2026 14:54:57 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: linux-afs@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] fs/afs: fix uninitialized count in get-capabilities delivery
Date: Sat, 26 Dec 2026 14:54:56 +0800
Message-ID: <20261226065456.35-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD3f0bAZC9rV3S1Rg--.57842S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr45WF1xZF1fAFy5KF15urg_yoW8CF1Dpr
	yakw45Ga1rXF92kwsrt3y2y3WY9rWxAry7Kw18Gws5Aay3WF1aka90kw1UKFyUWFZ7JF1j
	g3yqgFWjya1DAwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jY1v3UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QHvLmsvZMGgCAAA3k

afs_deliver_fs_get_capabilities() keeps the capability word count in a
local variable in addition to call->count.  If afs_extract_data() returns
-EAGAIN in case 2, case 2 is re-entered on a later delivery, but the local
count is not initialized in that fresh stack frame.  It is then used to
compute the discard length, which programs call->iov_len.

Use call->count consistently, which persists across -EAGAIN retries, and
drop the shadow local variable.  This also matches the idiom used by other
handlers in this file.

Fixes: b537a3c21775 ("afs: Fix corruption in reads at fpos 2G-4G from an OpenAFS server")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 fs/afs/fsclient.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/fs/afs/fsclient.c b/fs/afs/fsclient.c
index 1a3f186..c3f822a 100644
--- a/fs/afs/fsclient.c
+++ b/fs/afs/fsclient.c
@@ -1671,7 +1671,6 @@ int afs_fs_give_up_all_callbacks(struct afs_net *net, struct afs_server *server,
  */
 static int afs_deliver_fs_get_capabilities(struct afs_call *call)
 {
-	u32 count;
 	int ret;
 
 	_enter("{%u,%zu}", call->unmarshall, iov_iter_count(call->iter));
@@ -1688,10 +1687,9 @@ static int afs_deliver_fs_get_capabilities(struct afs_call *call)
 		if (ret < 0)
 			return ret;
 
-		count = ntohl(call->tmp);
-		call->count = count;
-		call->count2 = count;
-		if (count == 0) {
+		call->count = ntohl(call->tmp);
+		call->count2 = call->count;
+		if (call->count == 0) {
 			call->unmarshall = 4;
 			call->tmp = 0;
 			break;
@@ -1707,7 +1705,7 @@ static int afs_deliver_fs_get_capabilities(struct afs_call *call)
 		if (ret < 0)
 			return ret;
 
-		afs_extract_discard(call, (count - 1) * sizeof(__be32));
+		afs_extract_discard(call, (call->count - 1) * sizeof(__be32));
 		call->unmarshall++;
 		fallthrough;
 
-- 
2.53.0

