Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196303;
	b=SUYMGMJAFq10mZnGjnsKtxx9osnQttOm8feEwqjeDojJWa14t7jjY1R4x4H0OHuoPbE6
	 2uef52rGxAkBiasy6PJmKXHssxaROsaiAsvrJgPy2GYZ1K76bw05wPeBBy9sVnAG+IMMV
	 RoVAPY9pgfgWejN3BJBpOLxV8UdIAZntRXBCVi/dFaiPd4o/KSZglZvCNwxdD2mNFm1MW
	 LxoWCrnhVypnoQotf/Kf79h51Wl/WZuMAXdY8MC6Rrby2vId61yNaqFdOjp7iGaaA1cdV
	 RI/xkPeGXS3JR2xsAFpZTQ4TckRJajwx5QP44uAJ1QIAfzC3wySr6IZd1rnpbfj6ShA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xn60fILwOAIYsqxEST0alZZGot57VPSfEBRFu8DdfQY=;
	b=QJ9GV8ej26Lu5VDrJmbpNnXek0VI+UDyllTqEx3Mg3wrGk9auZRyBx5we3TJCbrBi4j8
	 VwV9xCo8aCODm7wjlFaqoyjKRLX9JBnI6WmfLgr57ICm/ZyUAC9hEl0YydX7x965EzZ1i
	 rjQLusIf1YUfHtGHu7HAaKVoRyWTOCLPqKwzxa/bpPfmHZY72oJO76vIzIafa6271MVb/
	 g2x5jF8O+A54Al1YHY0F3ZdstoWn0c+meRARF+TsiOBpqaZwljh2696zdu9ZwOWp6HXKh
	 RcwVNKYy/M8xFU7hhvLH6pjjkVwJawCiwyLkbvcGsOT+1t0l0Ol4qe74psl/26UGkbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+FSIkzj;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746E960A260F
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746E960A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+FSIkzj
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55eafee7931so13860521cf.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196302; x=1797801102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xn60fILwOAIYsqxEST0alZZGot57VPSfEBRFu8DdfQY=;
        b=n+FSIkzje56MBrvgbBd+1Y5cPgeZxd/CXkxN+mfju0oJo1hlU2/Lq4hPopK32bmNwh
         M765llbEzpuvfrhH9deUPirqWk5F/nJ4W/tLnrXTg74DVCTeSECqzMIs2pjKdqxdqBh+
         RJWQWfUt7Vh73k2y2y9r/WNb+L214MRhXI0pXIeSKvuM1tgXSwmEE0eZLoys3Z3qglKY
         /iSzNbmODBM44Q9olZ1t7M0tSarOxP1uBWPKxLJ7OQyxSzIhSQi9v59py0tDe0wxA03L
         ZF2fYrgbO3PhcI6j65THofc1TMcGVop1cMtmG9GGQNy4eDQ+GGf/Y/Q2dUic0KW4coYG
         GQYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196302; x=1797801102;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xn60fILwOAIYsqxEST0alZZGot57VPSfEBRFu8DdfQY=;
        b=O0Yki/0e+srU/MvhJXVvLpa+ogYM8CEMyBEQFmagumCLlVwDVm+GNWUwuoToRznAXj
         2hCFJuV3ktatjmteSnhTdrpuB4do2uSOOLpKtc4hserx5ob2zlCca/gK+QJ7JaiHVdcj
         +JXsrJDq20JsuEF7wHFe9/knoitSg3itIdn6axigghTVuGp6yqI/sjZGUe4xs73DfJoS
         URNtrp8J52Cr5FdPmMuzcaBUT2oXLxyQ9J6cWjH0qHV6GbfIn14bGgwiQFQpK/rhu3nG
         4cTOe02JPQhVhtQCCfq8RNvshBle6MOxi6bgRakvO9e8KwvNFxpM8Dp5hWlTIPwRcgyB
         PL/w==
X-Forwarded-Encrypted: i=1; AL+hErGwA2fVNH8R/Y9FB2jtY4BZe6vbb4VrWtUqDad2BwjQ5ZW/O+K5pKNwIsCP3OBoo9TqnswTz+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/znEe7ndKhNIcnBCzl6UDVzGXMMp1yTxgXWuValTcY/wACYWPj
	nsy/pxzYGsmArHfuy1haHC/O9UCLjSJHBW3u97GFAKNzAE9VG3k3gR5wbU9DZUb7NWw=
X-Gm-Gg: AZFdTZc7iOjn51BxvD1rrSW9CpMMVWsmmJVx7sY8OuK/4hyGxhd8gn0zA5qilBefoxK
	taACjEQVtfdTRXpi7Wow8pbmedVZ6j5xgg8dPX+z+S4B0SZcRUXj5d8eaVc36z3K408vU0pU/qB
	5mkmfXddwgWbaTdMNhGxdCqK1bQstp4KG1Dy1VdVpsQjeCVV2PWaBcm//Pt2W75r5DqUJ/5Hw27
	HZjwtx6neUYUDmA1F8ELnlCd/uH+otDQMulGNGIQ7eJUmyRj1lAEbqZGLUtARx3R0e44I9yRkjt
	WTg4ipOxA+4DLrgjNiGX0vQhSoWEFacpsVoPnPfipyst+Bqv1g1692LO3CBrLuOWBVObWAfNZrw
	LHAXUPg2zE9UaALGxRVLdyq27fTzdCUehCShD0abk/MDrPj1CnFzLUe154jjYY8PAPzmK5X9/Xj
	/FMag3bqdd8UuI5ONT9s/cbWRihY0Npyi+SNuLtq6nS2q+LLwFSgsrr59fKRldf5RFEeVDOT1F1
	J37s7Cycle4SOWh8fXlJr3W+vy0v0BU1iIuIls2VjPyMhVjCy7DbzkpkgalKdZl88haNm3GDpXP
	JTDbyPufVh8q7wTXWcSKUXVpR26XemLCI/4=
X-Received: by 2002:a05:622a:3c7:b0:535:942:4e0 with SMTP id d75a77b69052e-55eab5836ccmr91625501cf.12.1797196302199;
        Sun, 13 Dec 2026 13:11:42 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2fd875fesm24151561cf.26.2026.12.13.13.11.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:11:41 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v2 1/3] smb: client: flush dirty pages on writable handle release
Date: Sun, 13 Dec 2026 16:08:26 -0500
Message-ID: <20261213210826.0845c072c1ea52d5@gmail.com>
In-Reply-To: <20261213210826.8512c0d642c0a504@gmail.com>
References: <20261213210826.8512c0d642c0a504@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a writable file is closed while MAP_SHARED pages are still dirty,
later writeback finds no writable handle and fails with -EBADF, so the
data is lost on munmap, process exit or unmount. Flush and wait for
writeback in cifs_close() before the writable handle is released or
deferred. The wait is killable and skipped when a fatal signal is
pending, as in cifs_flush(), so a task killed on a hard mount to an
unreachable server does not hang in D state. From a kernel thread such
as delayed_fput_work, only start writeback with filemap_flush(), so a
hung hard mount cannot stall the global delayed fput work. That flush
is best effort and can miss pages if writeback is already in flight.

Found, written, and tested with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/file.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 0e96ed8801..ecec1a7a3b 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -44,6 +44,8 @@
 
 static int cifs_reopen_file(struct cifsFileInfo *cfile, bool can_flush,
 			    unsigned int flags);
+static int cifs_wait_writeback_killable(struct address_space *mapping,
+					loff_t start, loff_t end);
 
 bool cifs_io_stopped(struct cifs_io_subrequest *subreq)
 {
@@ -2032,6 +2034,18 @@ int cifs_close(struct inode *inode, struct file *file)
 	struct cifs_deferred_close *dclose;
 	struct cifs_tcon *tcon;
 
+	if (file->private_data && (file->f_mode & FMODE_WRITE) &&
+	    !fatal_signal_pending(current) &&
+	    filemap_range_needs_writeback(inode->i_mapping, 0, LLONG_MAX)) {
+		if (current->flags & PF_KTHREAD) {
+			filemap_flush(inode->i_mapping);
+		} else {
+			filemap_fdatawrite(inode->i_mapping);
+			cifs_wait_writeback_killable(inode->i_mapping, 0,
+						     LLONG_MAX);
+		}
+	}
+
 	cifs_fscache_unuse_inode_cookie(inode, file->f_mode & FMODE_WRITE);
 
 	if (file->private_data != NULL) {
-- 
2.53.0
