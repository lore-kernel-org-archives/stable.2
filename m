Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944364;
	b=i1kYoZabwCLoxWBpkOL/YObLZImRRBw+l842U0kPL5SO6nANVh0axs8avnQpJaib0UJP
	 JCnBkBqlVGuVtowfdZJE/US+/2SsjwnR9QWFkkGZwzrWMvWcU/v33rIu4m3LWuRf/trZ3
	 QQi8/53G2QCHTh4U3c7y+cc1zt43U6bVCw8yFGUZSposlaZm2i2c71RcMBPqcKckA8Z4T
	 x6/sZlg9l7G+sVHdlkctXi9kms0UmemkpmFPc2Vd9SmRx67BwEZbAW5RT+3ecrL72522f
	 sm/hlgV1BNXZe8EiQ7V7dOyXXGiq6y37HjTnblHhHCHf6s5U61QQaoHzsDnIRgGxWYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944364;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=osMhXxKiaYOpcnwsaJ49pJZzazrvpqgwXvYl8sjNnXE=;
	b=kUzNl8YaigyuND9cM0s5DvzY5r1eULDsAcyUD5YKTZ+brlLvpEwZkO1h0ZrGLQAZKmRC
	 HVDFIVmfDsj0NKTq4G9tp+gaHVquDc0a0zs/arqpI61PjC8fR/mhcDqg/LL9lzLvYnWjZ
	 YLJtp2q0gEsiyO4rPOJ2wFppozUAowqlFi18VtDIjXx8Nsy5aw6LKJWcB0/E2SUx4PCWx
	 D3LG0XrJWziIeZ6CB5+6mdDUUrynKikbM5/b392cL4L+MRnYd1j0WpFyn8rQNH4Zu3Kn9
	 QND56Y7klZUW6NECJMTW/l/DkMS8DsUcz7SAOUMAF5i8TAXaBOAaCPVqwaXH7KXGqPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTKv6XKR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5451606A692;
	Tue, 22 Dec 2026 12:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTKv6XKR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944364;
	b=J/MZlXd/d07ExFDUaog6u4JWoG+FM34Iiul7VxD137/Q3RT0BPJ9gVhMIO2vC/BlpH15
	 b9fPDqpOGQKO7niNzuJuJYbcXd+lPYoEsfwlqamaQ+fCi7f3tJm2kBWvG34AZU7sLy1ED
	 hxlKgflB55LDUaol52Rf/7XGNlwNowulgDy0AQlLw9lLqXJHIMRexb+I0jXFtdqHzZjdr
	 dvO0Jg8WsY7t3Ftu71ZHFE3Gx70nPmQONF/8Df17alAHRDnZdq2PelmiXGAvdyBFrUiJG
	 WGi0QQ7wR0LkBGNY0e0we7hH0jMy1vKiJc3OcoZdNiVVcOou47D4+d0xrwQczRsioPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944364;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=osMhXxKiaYOpcnwsaJ49pJZzazrvpqgwXvYl8sjNnXE=;
	b=G3r/jk9vnaGkxCiJao1fu2zR7++fVfyFhyZ+rYbXkDF/hRLTA2YX6EmeDYmzxSA6fNWk
	 kM/qEtgnvuQf28iIQGrJlWt+WwdmN0zi7dxjVg6MaWU5Ut2pZXqV6BJVMY1qZ9MBaD6zF
	 UQFCwF1CnnoS7E843dZiQd6asUuMSqS8fRnLjB21uIsu/m9qOprWQR/cE4c+QAyUMX3nD
	 oAbeuMXakjPdELZC9PzFwGPyDoUsz5HpIx8PEqYHvYZhSFSjt3+ZVzUAsPmspbwek0atl
	 LbUOwP5E4cEo1AuhchXmuGJkvneMuxUSeKC5cIx+u0QINAH6cuXQ+zwx/WWa9HFpDVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 482801F008B4;
	Tue, 22 Dec 2026 12:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944364;
	bh=osMhXxKiaYOpcnwsaJ49pJZzazrvpqgwXvYl8sjNnXE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bTKv6XKRx30SMwMB1L49YzKi2d5XQUBmQxvpnO/wDoC6S7hi6R3k2Mp0Z5HvIAD9P
	 DSFZUt71NYhSs5ZsefYcwy3wufwYxcHJv0le78Fhq4zmBynzx2sDaK70KAFWdznoRJ
	 /wekm/qX+BtHxKpMJJyzwn2j9vDEhkIYNjMyH/pRqgqNchD8aq/EYKQNBX18zn4DTY
	 7q6QgBECFAHer6Fsk9bojrcWMo0tq1Ub6xiRxLk+puERw8ZJCHQR3sn8iwbbd0Zzzt
	 aap/Vaw+38Ug8Mg21VEwJWQFfK1mvMGDCY1fmCKD8vcDfwK7ihKRTxqoaWA261uZH3
	 vq56Je9hLFx7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CD431567EC;
	Tue, 22 Dec 2026 12:59:22 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:23 +0100
Subject: [PATCH v7 06/14] ntfs: fix compressed writes past 2 GiB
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
Message-Id: <20261222-b4-ntfs-compress-fix-v7-6-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1669;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=CHZIkaM67zvYtlDK7D6LzRuofT3eoOEGyBYe1KOOCzw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEvVV8zfXe0cGON3fc2riQuc7n+2zJX4aS3ad2rG9V
 m2yucKDjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAExk6SaG/75vznttvrco+Xrh
 jcSq4kAP059p9jf6HkbqnVh26OQBwWiGvwLfXlexlTzs150iZtD91sOh/Ykb55PLy/46v+ZLd1J
 vZQIA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_compress_write() keeps the start of the compression block
in cb_off, which is an int. A position of 2 GiB or more does not fit
in it, so the page index computed from it is wrong. A write that covers
only part of a block then reads other pages instead of the pages
of the block. These lie past the end of the file or belong to another
part of it. ntfs_compress_write() copies the new data into them and
writes the result as the whole block, so the rest of the block is lost.

Reproducer: write 64 KiB of text at 2 GiB into a compressed file,
fsync, then overwrite 100 bytes inside it. With 4 KiB clusters the other
65436 bytes read back as zeroes, and with 512-byte clusters the other
8092 bytes of the 8 KiB block do.

Make cb_off a loff_t.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index bd8dba3f615..94c91dae88a 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1634,8 +1634,9 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	struct folio *folio;
 	struct page **pages = NULL, *page;
 	int pages_per_cb;
-	int cb_size = ni->itype.compressed.block_size, cb_off, err = 0;
+	int cb_size = ni->itype.compressed.block_size, err = 0;
 	int i, ip;
+	loff_t cb_off;
 	size_t written = 0;
 	struct address_space *mapping = VFS_I(ni)->i_mapping;
 

-- 
2.56.1


