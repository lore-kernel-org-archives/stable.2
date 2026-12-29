Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534400;
	b=pPKOuOF7Z7Bnfx0SBLtKYEhzt+Zd6gFZGtLfmx5nnpNxad+U1cjeA5dhEYfIPPUorQO2
	 IoiRAmulvii8cM4COkGrfXLm39XqMZTiNr6EAlO3Y6UWGhViecxiuDmfFXHJzK7WHNbUZ
	 BQkGELN0pwfV9M9jHcTeWLEj9G6VaxISTbORpAY4GMnmTrwgvrtvQ9KoTBaeZAgrKaKEn
	 yueA61zz0zWSHvmaB84T03XoOzM7Vp9PxnkR/zD/4lXr7VGWL6zbtStANO/dMmlTmpFQ1
	 KqftTDT/uEusKKNBtpkuXDW6pt+pmKxYLzIZw409oNxcc1Jth3xsHLFvX7P6oEYC0aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534400;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=BUaBxg4K+CBx/PycdcUSh5hBpL8P9cgSb2h+Uedg/A4=;
	b=qH7HNQ6REfHGIEHPGOovCVFtpQKpiJyICJa5Xxqe+jczbii7mQIwiBpmbbm1cL+Sy9Kd
	 wMCyl80dkH6VSTfhgLz2kaavKV1CF/DxYoE+l95yN7BBWhYgW53IVVqozdDq5tmPJ5Yq3
	 /Nn1ux0r4a8Txen/qelneFj73z1SXVEPpa2WW4sOht7FonR4+/DCe23ejNMfsnhdIgKZy
	 sG4cZZs+sPXDssf7KNTIJ8jdSn3UyLdyqA4OE1PLchbvx5x7H+TO/3DKzsKOxVritYF9U
	 VEx2AMcBpjPITC55r5P8m4ZvA0YbsyqO0zS7w15SpQSTolT6lxIVedxPLoyhRG2JegA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TQwBnKYS;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0419606A6AD
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0419606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TQwBnKYS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=BU
	aBxg4K+CBx/PycdcUSh5hBpL8P9cgSb2h+Uedg/A4=; b=TQwBnKYSgbQ15+A1iV
	8BGi97ErmeZBFt1Z2dz5aicok5UTz25ISQb/6+3lw8NIA/WS1Vh88CgkkO0q5yyE
	Cn/uOipNY8V5elxhcBq9VfZ7+dx2fCgpy+R9/u/bHO4m0VCgEYCyPZ43yXppDWTM
	w5Mx7KNzO6U3wcyHDjJ+iSIR4=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnb6vndDNr7u+vRA--.16708S3;
	Tue, 29 Dec 2026 16:52:57 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH 1/2] f2fs: remove file privileges during move range
Date: Tue, 29 Dec 2026 16:52:53 +0800
Message-ID: <20261229085254.3232230-2-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261229085254.3232230-1-foresthhys@163.com>
References: <20261229085254.3232230-1-foresthhys@163.com>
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
X-CM-TRANSID:_____wDnb6vndDNr7u+vRA--.16708S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrykGFW7tr1ktry8CFyDJrb_yoW8Ary8pF
	W5KFZxtrykArWxWr92ka1DXas5KrWIgr47WFykW34kAw1qqw1FgrWSkFy3uF15GFyxXF4Y
	qF1UK34UW3yjvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bbo7NUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzwn+BmszdOlrHgAA3O

F2FS_IOC_MOVE_RANGE changes the contents of both its source and
destination, but updates only their timestamps directly. It never applies
the normal VFS write cleanup, so setuid/setgid bits and file capabilities
survive replacement of executable contents.

Call file_modified() for both files after validating the ranges and while
holding the inode locks. This removes file privileges and updates
timestamps through the normal write path, so the manual timestamp updates
can be removed.

Fixes: 4dd6f977fc77 ("f2fs: support an ioctl to move a range of data blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

 fs/f2fs/file.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cf095978fad4..4d99847e843d 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -3307,6 +3307,16 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 			!IS_ALIGNED(pos_out, F2FS_BLKSIZE(sbi)))
 		goto out_unlock;
 
+	ret = file_modified(file_out);
+	if (ret)
+		goto out_unlock;
+
+	if (src != dst) {
+		ret = file_modified(file_in);
+		if (ret)
+			goto out_unlock;
+	}
+
 	ret = f2fs_convert_inline_inode(src);
 	if (ret)
 		goto out_unlock;
@@ -3355,12 +3365,6 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 	if (ret)
 		goto out_unlock;
 
-	inode_set_mtime_to_ts(src, inode_set_ctime_current(src));
-	f2fs_mark_inode_dirty_sync(src, false);
-	if (src != dst) {
-		inode_set_mtime_to_ts(dst, inode_set_ctime_current(dst));
-		f2fs_mark_inode_dirty_sync(dst, false);
-	}
 	f2fs_update_time(sbi, REQ_TIME);
 
 out_unlock:
-- 
2.45.2

