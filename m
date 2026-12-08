Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772753;
	b=0oJQjEh/hM6u+zqGYuBauUi4Q0QeOR0TODiaiIB+wZ35w7VUyuxoXny+l4l1E+K2yila
	 7wOi3oceX06Z3s35uV3e8Lr+LTuRkFoFPitaSpx7//hobSn7c3gxTSOK6JKuhfWt34bQv
	 DJRBUNpbCnSIlBy6dlbe+S2TNb4wkmqCmPFzOriCr4ZPoyjpbZzEUSUr1OoI8PMORjtnO
	 2yRYLvMaDHahw5R9uy69kGtaPDRkm7gJOTujLvvKrdYiVjRU8PppkUSlKOu8jFCyUTdiA
	 bJuW+ra7F4b/Ky7AmiNjciPDI72Q1mg3CIjcDhlQTsVNvtO8Wp+PFQaqkZ8pj1IU1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EOfY/oyQVO3eMcDfMLDoRlQ/7orTjHXg1FZf56NCpVA=;
	b=R44ahidpMiLAiFHRGAwb+816we4NyR+nHnQ7azV4T0e14gtk2KMkVyhnJSavkH03+ozy
	 Bi6A+XQ0C798Ra2n6VemtyzR1r0FMT373yZuaHwnBZ91+mWVlyqV+U4peqSH9yiQbW3Vj
	 pLm4O0MSo36TbFv/cH5wQJkBRJNndrgDFLfl7dRpTQkGvpuag0aigWUHGpAk5huJrH2ku
	 thCJtwpM8ILru/6dpPaHBCOOWFummH4KV12iO2bGE6rcI6gqzYkUIOmVYEmPfj9QQduRF
	 vrns7a+lXvZ+uEfd9Y63EM6ipiSlh6ZMlZE8dbbZbJvtxGtvHlXEmPh8CBUPfl4iWSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eeAuxZaU;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BA4606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BA4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eeAuxZaU
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso490414eec.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772752; x=1797377552; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOfY/oyQVO3eMcDfMLDoRlQ/7orTjHXg1FZf56NCpVA=;
        b=eeAuxZaUoSiiSCHwgRhzZeYoHIhPAxCM5pQUt4x3px38uSjCMrQ5thzd/p19yLVrCO
         V/S3K1jDt/xS+0XqjoqCjPY2Kxu5zFUQkWyaFapbX5nWAUBKeQgg1Mz64UZtrVqm8EmE
         mqk5u9hJ2XRg491/5qsYiXMkjYt8qJvGSngz7WjylQ1el5OYuYLzoMoMkYhKJC8X7Bst
         oIkOktVNB+cFvmtchsQicJDFbymQqLurmu3NQVyHLP5Q/kY5GwidbxkbCBwS681cnMcV
         QFN7jsTr8MiVa90hbORK7nv6ukI01BwqklJCAgjY7wdZL84PPn2/TXYmA09MHxTW70r+
         OcoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772752; x=1797377552;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOfY/oyQVO3eMcDfMLDoRlQ/7orTjHXg1FZf56NCpVA=;
        b=uycys1KZAPR5HVApO+lZAL2NUa9qhpQmaUfIKKgyNid5v8e8/qRNTdiFixF91ujGmK
         7ROFmvHOCZLYCy3Ssd0I9d40Sjm6WcXfl7WbcKafjt/ZB84RG5kufJboLQ0dauMOwC9g
         V7QS82zlRatf1NaY39t+Dl+5k35kz6UboTiWCI0MVGAal70zVXsjsqOjRj5XdK7rxxVt
         9jCx2f4f6cn42r/dQKDUHvGqxa7KV+5cvA4YyOw7I3hl1gPVF3A+kU1NNXib+Yr2nQfP
         lxsTFTYYKHvmtiaoWKWLsH/JiEDzL1frmgJD5L1DTR+MNQ2VQ2u8lsCin6wtd4QIXCTV
         /veA==
X-Forwarded-Encrypted: i=1; AL+hErF2Ogk7sRGX2F1c9l10XIvv3eE2MW3q9jwWXe51GeM4KVkNDzKPccmUT5Qy97i5QPSJj2LP2FU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkyxaw3KtdpP0ujEZDVOs0ELSeoW/rNcn7A3P74H1cUkq3Fql+
	kXdpqGemWsoABl2qCCVRZdFQt2N3cbYBSksC59fBqUotgskApgTl7kqOvZxBK7yg4dLCBOZuxaU
	DXg==
X-Received: from dybts3.prod.google.com ([2002:a05:7300:f583:b0:387:491a:9d74])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:220a:b0:386:b351:d5eb
 with SMTP id 5a478bee46e88-389bc55fad8mr1297070eec.7.1796772751434; Tue, 08
 Dec 2026 15:32:31 -0800 (PST)
Date: Tue,  8 Dec 2026 23:21:56 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208232156.1868706-1-elkin@google.com>
Subject: [PATCH] affs: preserve error code on write failure in affs_write_end_ofs()
From: Elkin Cruz <elkin@google.com>
To: David Sterba <dsterba@suse.com>
Cc: linux-fsdevel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When affs_getemptyblk_ino() or affs_bread_ino() returns an ERR_PTR in bh
and jumps to err_bh:, bh = prev_bh currently executes before
if (!written) written = PTR_ERR(bh);. When written == 0, prev_bh is either:
- NULL (when boff == 0 && bidx == 0), causing affs_write_end_ofs() to
  return 0 instead of the negative error code, which leaves
  generic_perform_write() retrying the same zero-progress write in an
  infinite livelock; or
- a valid buffer_head from affs_bread_ino(inode, bidx - 1, 0) (when
  boff == 0 && bidx > 0), causing PTR_ERR(prev_bh) to truncate a kernel
  pointer into int written and return a bogus value to
  generic_perform_write() (underflowing iov_iter_revert() or advancing
  file position past the copy length).

Swap the order at err_bh: so that the error code is extracted from bh
before restoring bh = prev_bh.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 fs/affs/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/affs/file.c b/fs/affs/file.c
index 23e088a7ed4f..22f7ce88bf69 100644
--- a/fs/affs/file.c
+++ b/fs/affs/file.c
@@ -831,9 +831,9 @@ static int affs_write_end_ofs(const struct kiocb *iocb,
 	return written;
 
 err_bh:
-	bh = prev_bh;
 	if (!written)
 		written = PTR_ERR(bh);
+	bh = prev_bh;
 	goto done;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

