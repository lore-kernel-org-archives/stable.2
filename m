Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798744894;
	b=aseWnj7MOwmNTx7WtoFhpJ6Cz82KaU6tdyusSFiRTwNKUzSi+yhseRrVZgQuTmFGnt0I
	 nBBK9O6sgZtGW68RIlN5mSxbz69rBMxEGKM6rgGxWiAUmXbJ2pQdyWkafBUNArbJWhORi
	 jEMD2797Ujx/PFMo7FmUcw5LGHV86tSvq2k7HqBw2i2LZxIKH8oWydvOXJ9okKyaLP/qx
	 fWkKaMxmdGF6sfCvACKj5AakItJLajMS/aO3N2GDqkur3FcJyff9vdr0DenFrDUc8zrNT
	 Wj5+k9Eafx5vA0VXAq1xlc+kA7lzS+fqyumdzt4OgFHiL8FKkAoguBxCzaSkXjsdtlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744894;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JIoUiFPusZD9r/Lh1proWwLjfCC91YzFrdHGVP8xfzo=;
	b=D0mLFcEtexW/nkHnyRI9sCyZFv8VNKvvbWJlRih8fxhjkiMkJGW0TAYgqqfJLCNF4IcF
	 qco6O3cO375z0ix4O0zST2H2QogYoRf4vBjZS7GqdWGk0/U8OYftchaaTDRFkuFRwV3i9
	 Qs5fssHitqs2pO+k8/+JWixLuFUOp5+V8UlYIPuLXi7yf0rHas1+yhYHH2caZNsJppLFZ
	 xWbt2MirD2WcZybb9Nd/zTXqkaKSRF+Qw2P1BOvwzdk6h/fr0maz43rZe7s04HIxUJ1pe
	 B9C0nnR2sUCb4q+e+s144fhNiCx2amE5k/xZLqjSt/W23Q0sKzzalgwxnWyvZaUe39A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbOgiTXP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A3D606A686;
	Thu, 31 Dec 2026 19:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbOgiTXP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798744894;
	b=Xt3IVZuMS1Z9iG9QhIvIY0hPkSbnUnNSLb4quld/ZHXgR3rPYl5yTqcSabux6UaIy+Ws
	 poO1yplBH/D7Q8U1/ZAF9C8RIpWygJRQW3l0Z/gRtf+weGwMfJdT1vANACvgduMDO7lD9
	 ZI6VbEqk763blrECNPXUBrRyVUxr6php3sYZ7JggPegbKKLt+WOFWA18CzjSrtPaRlQpv
	 N0qJHaPvm7aUJI4ZaBizqnVb9kwY5bqHmArGWEiuZBcKctNij0gQOoMNED0l77mXMRshi
	 SxC4WFei8ugUuGgTM6nhb4YJbdxftFWS29kQIqzeqJ1e0w99VPQTlbc1H6iYwnJviNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798744894;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JIoUiFPusZD9r/Lh1proWwLjfCC91YzFrdHGVP8xfzo=;
	b=sS34sXPsE8CEcZt5BIisbT8lIjysn4gqL3jWdhm7D0brP466XVxG9XG1myBPUJni0hxT
	 R+kQAba5irimODSuo58+fIC6qG0bv8+/8sJ/Zwihzfzd9U56cNuVyak9DMzDYjHwsI7U+
	 ahfDXcTcbYcX7CLaMBOByqaX37L3RiqZ3w9eBAINla5AhJB8LqcJ4Ru5E3tY8N0flGcPa
	 kACzUdazbXjkB4sT4vSUp+cb3jt5/amW3wjGUZUYm/ZCvQOfZe4p+/08nsyo+FN7/H2oq
	 6CYeOXyXTtHAvZA8hBo34e8KecUuQ1JKcv7l20TxlkUTQIoTQJvkxorUhZIeH9Nc7Qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A297F1F000D1;
	Thu, 31 Dec 2026 19:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744894;
	bh=JIoUiFPusZD9r/Lh1proWwLjfCC91YzFrdHGVP8xfzo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AbOgiTXP9R6tRyM3jEa2y5X64ZRpjr76aTqn4COfIIz/irSAOc0JadYJrYUSfGXJW
	 s7NYrBijTudqMrlrZ/FMpNBDFAy/Uwkdi7QxmB0nTWQm8+CL9suKahfQWos1E5wa37
	 YV9HAmmOvtMWC8e1zU/xkM+DI2q1J+kvsOwfkQjG1WvWtvgNFUD0cDEvUTP4DvAx1s
	 jFRoyJ2RH+O86YzHlm2dj76vqaeimFXwarFI26le1Jm4qWYHg5vHOv9zAarNDiLLyj
	 W8iTw3kK0gr9fG2vRa70g45VzxkvldraY9y8/gMT8RICPU3TMktJs/HfQia64L8t/G
	 lQA/juOQ1tuow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3402E54E6C;
	Thu, 31 Dec 2026 19:21:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 20:21:31 +0100
Subject: [PATCH v8 2/9] ntfs: keep attribute writes out of filesystem
 reclaim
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
Message-Id: <20261231-ntfs-metadata-folio-nofs-v8-2-03cc4734122a@proton.me>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2807;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=3L/IfXdpqC5bzVwzzGrhzsqEXt/EL4tHiQE6NlR140U=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyz1Vb9Wr2r3sn9y9hw97HBng9LPNrS50g+OiPSL6sjW
 K9T//d/RykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbSNZ/hn+bnxZOXuM8yiGxp
 +WOUt23uBZZtMl7rX3+08GjMmf9pZxjDX9maxS3lzrsqF+if2tYTyLlUZ4rFdrbwArHQ7Z9an3b
 eZQIA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_inode_attr_pwrite() allocates page cache folios with __GFP_FS, and
most callers hold an mrec_lock. __ntfs_create() and __ntfs_link(),
for example, hold the directory's mrec_lock while ntfs_ie_add() writes
an index block. Reclaim can then take the mrec_lock of an inode that
it evicts.

Run the write in a memalloc_nofs_save() scope.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Cc: stable@vger.kernel.org
Reported-by: Baolin Liu <liubaolin12138@163.com>
Link: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/inode.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 33b23d66a99..44e4357a78b 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -9,6 +9,7 @@
 #include <linux/writeback.h>
 #include <linux/seq_file.h>
 #include <linux/mm.h>
+#include <linux/sched/mm.h>
 
 #include "lcnalloc.h"
 #include "time.h"
@@ -4166,7 +4167,8 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 	return ret ? ret : written;
 }
 
-s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
+static s64 __ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count,
+				    u8 *buf, bool sync)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *base_ni = ni->ext.base_ntfs_ino;
@@ -4270,6 +4272,34 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 	return ret;
 }
 
+/**
+ * ntfs_inode_attr_pwrite - write to an attribute through its page cache
+ * @vi:		attribute inode to write to
+ * @pos:	byte offset in the attribute
+ * @count:	number of bytes to write
+ * @buf:	data to write
+ * @sync:	write the data of a non-resident attribute back before returning
+ *
+ * Return: the number of bytes written, or a negative error code.
+ */
+s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
+{
+	unsigned int nofs_flags;
+	s64 ret;
+
+	/*
+	 * Callers can hold the mrec_lock of the inode the attribute belongs
+	 * to, for example of a directory while ntfs_ie_add() writes an index
+	 * block. Reclaim takes an mrec_lock when it evicts an inode whose mft
+	 * record is still dirty, so keep the page cache allocations of the
+	 * write out of the filesystem.
+	 */
+	nofs_flags = memalloc_nofs_save();
+	ret = __ntfs_inode_attr_pwrite(vi, pos, count, buf, sync);
+	memalloc_nofs_restore(nofs_flags);
+	return ret;
+}
+
 struct folio *ntfs_get_locked_folio(struct address_space *mapping,
 		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra)
 {

-- 
2.98.0


