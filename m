Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.215.233.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525309;
	b=EN8+htRgKwj4vpiWl/wj1fYyK4xUMONKCAwiKorPPeDJrhu2Dc1Q8UC37rtmwkfqPoe/
	 BMJ2KhIV3inH3l8WH8UofnH783ufQL6ZHEYDPPYW7dcwKFgYEck3NjtDKAT4pMqUkIeYp
	 c2WlyWO/zSGhv7WMssFJlf8/+ljS+KtgKEgTKfRKaqDj3N6Es2/ii7184T8HW2YrgvPiE
	 gF5wfI3jUBYOPUBnkxNDE95+mEmeYl4LYlyOr5Al0e3OFGgCpXXJqM0JR11XsfF5LpxCI
	 DyeX5R5fMQJwasq6EVsdC7d5F8ezKJ0+iA3t2xh1xAClHhG7sEoL519P7LzuAq+t6bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525309;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DNJu6/Y8mbubdrGqgKun0/gKU8u9HnNQJNUdDqRa63o=;
	b=GH1vi4oZv7Uu7Oc42POPbgtAAS7msLVR4HIh6AnMax5aO523K/UfEuK3pFe4mn40pplC
	 E5LLGd8TD/fdVRHC4zUM/Cb/cBFc0WF4JPusMqIF8/fQMb3pggh3aOO7PCq6nf6XaYH9s
	 wQKaVPcWG1ca3FBjl0PD1lwzLhDD6SblEwB558afJ92UQc3zBoQQgwFmfd+qywjOW+jZw
	 vcwImAsw65la7wlyUfyEyhY0OvYfhu0TzDF9hsKwHahLirqxFHGZH4kFzPDO1R4Z62XBR
	 eTgQgNXcVhx7r9gz7vODQf9j1emPH12SYUZi3o0X6Ub0MZt5bChTW5lvH/nS6NSU6pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=khymrGJw;
	arc=none smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1DE606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E1DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=khymrGJw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1797525301;
  bh=DNJu6/Y8mbubdrGqgKun0/gKU8u9HnNQJNUdDqRa63o=;
  h=From:To:Cc:Subject:Date;
  b=khymrGJw3EWwpDuolghtay9GSOq22kzNpsIplTObpO/87Z9ck1qz3/8SRoX0ueuT2
  F9ooE5At/z5n0fvaTPZFczMLfHLJ2BuYvLJ/UrgRfuye0Y41DJ2d97VRbA09LPxU/X
  nJ9IV1bA88Fwf5xTp2EtA2fwxKR1ugnsSlvqFel9ZkxMw5hefY3GDcGIk+Qma5he3k
  B7REh8Vepk83VkpJ2+Npq3s7u7ibIOkEmof/Q5BRqa9UTyItE9E580hwcjrjTIrDt3
  I6zEn9HDCXXVKCVtoB3trR5Z+Q9bq7bvJ11ZW9aO02vnzSUNX4K51G/fuJU+ujkuzz
  eHmf1Obw2G/sw==
From: Gary Kim <gakim@janestreet.com>
To: gakim@janestreet.com,
 	Trond Myklebust <trondmy@kernel.org>,
 	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
 	Jeff Layton <jlayton@kernel.org>,
 	Christoph Hellwig <hch@lst.de>,
 	Eric Hagberg <ehagberg@janestreet.com>,
 	stable@vger.kernel.org
Subject: [PATCH] nfs: account for folio support in nfs writeback congestion
Date: Thu, 17 Dec 2026 11:31:04 -0500
Message-ID: <20261217163125.1923680-1-gakim@janestreet.com>
X-Mailer: git-send-email 2.54.1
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

NFS_CONGESTION_ON_THRESH and NFS_CONGESTION_OFF_THRESH are expressed in
pages, but with NFS regular files now using large folios,
nfs_folio_set_writeback() and nfs_folio_end_writeback() adjust
nfss->writeback by one per folio.

This can cause the effective limit on data under writeback to be higher
than intended before setting write_congested. For instance, with 2M
folios and a 4K page size, write_congested requires up to 512x more
pages before triggering (128G instead of 256M). When writing a lot of
files summing up to ~100G, this can delay the flush from a close() and
cause it to block for minutes.

Account for folio_nr_pages() so the threshold works as intended.

Fixes: 49b29a573da8 ("nfs: add support for large folios")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Gary Kim <gakim@janestreet.com>
---
I noticed that this issue is also addressed in Jeff Layton
<jlayton@kernel.org>'s patch series
(https://lore.kernel.org/all/20261211-nfs-write-congestion-v2-6-decc926ca54e@kernel.org/),
but on top of a larger refactor of the write congestion code.

I'm hoping this is a more easily backportable version of the fix for
current stable kernels.

 fs/nfs/write.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 0b42d31f7a75..d583061419d9 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -286,18 +286,21 @@ int nfs_congestion_kb;
 static void nfs_folio_set_writeback(struct folio *folio)
 {
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
+	long nr = folio_nr_pages(folio);
 
 	folio_start_writeback(folio);
-	if (atomic_long_inc_return(&nfss->writeback) > NFS_CONGESTION_ON_THRESH)
+	if (atomic_long_add_return(nr, &nfss->writeback) >
+	    NFS_CONGESTION_ON_THRESH)
 		nfss->write_congested = 1;
 }
 
 static void nfs_folio_end_writeback(struct folio *folio)
 {
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
+	long nr = folio_nr_pages(folio);
 
 	folio_end_writeback_no_dropbehind(folio);
-	if (atomic_long_dec_return(&nfss->writeback) <
+	if (atomic_long_sub_return(nr, &nfss->writeback) <
 	    NFS_CONGESTION_OFF_THRESH) {
 		nfss->write_congested = 0;
 		wake_up_all(&nfss->write_congestion_wait);
-- 
2.54.1

