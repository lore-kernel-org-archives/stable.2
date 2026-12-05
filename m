Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796495236;
	b=gznFeHs7QMNubQ/vT9Hp9wHbBZoIvKiAHLZkqhXCTcYGaun4ai/YTtHsKLcKR0JmEBKf
	 e7y5dLi08hufVqPh9OA3MyIvQJgimM3D/OoEy9mtydKgOBUjZSCRf7TxwrTLyXnz4qFN+
	 icqm7YZ1lMLGDhuIXnJniwUgGux69ZdaY03Taqy1k87qpz+ReagjUUw+ax2SQbSD78deH
	 acDWZdu+n/uHthztKB9p5Nnz2ojxG5/sroYJh8Is78138xZA2RZPk588orfd3RhYYgioy
	 DIIpFAlBIdgcRHi8/rTkCoDyUroAhpDWTR42Aufr7de1w/P2E2KriIDw+hRMZ+hs4dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495236;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RfVvQ85LqBYXJO+Ar+J5tstXZ5Er7jN4V3GV2gc+IWo=;
	b=urlNw7EPQjndJiQ7rKfYz1CwB/iQpl8RRz6tSSX1qMSB/vA/Z0A3yLkjZ1ZoL/18x73z
	 ATpE5mzCua0xQ7wzUMf8XanyiDdThof+CP3wAf6OdKIwdm1ZT4wBzzjFE55m31Pn+YE3w
	 g8vgtA3Y+u4upruIt1u0oj2rgtjndzF2igXwEx0Qa+UShDzsOJSamJNcDzw88eG9OUc2b
	 y7iPtvVVb++NOmykl9V4bpjaJC2+RsKbEsch/6jpmTFssmGAySihgwfxTVnZVZtsdvcF+
	 jT3ut3x2ZLAkDkqb4KRCZbQ3Vow+hRxcJKRADpV4zLYzZjFqmNIG9D3pDHZvztX4ElA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8kwsX5+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DF1606A336;
	Sat,  5 Dec 2026 18:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8kwsX5+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796495236;
	b=hG6K6EegBqnOQSaP1OAP82NphP7RtFRrdftDccSW9x76NhNJ/3JDmiZcI6Zf8xB2fsCB
	 R6HNNUpy3IHwda+E/VwEjlpUTVIE+uXfimr3uBob5KEGbJT4a1Kcuqadnu90WVonqe5bA
	 abOHsJiWVE4CY75UgWcWeBDGsVLLAJYzZGKcTcfZi/afdnEtPWxa56Z4lIT3PTPUJ3Om5
	 2g28dFyYj513unPzvVU9pUNLxt25XJ1gR3AmcQMeIYsTfk3cy9PvvECyrCpR8XcVqXuQv
	 QQ4XWNbPWL27QGen2vQ+JLZZShviK5kKNSIyXfKDSzmhY4yxZbMcsDwfyKjdevi28uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796495236;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RfVvQ85LqBYXJO+Ar+J5tstXZ5Er7jN4V3GV2gc+IWo=;
	b=MRKMUcVTzZUjYflQF+DVAwtio96XikEUp1bMVdECQy4+u0fVjU4tpJPPlk5nq2FX11IT
	 wIxOG4RcUsL1//XE/XtqwxJfWT0i3CTw0df8rCs/Zsdr8lv6l+QFqJuz2p+PQ3ZonnM5H
	 mNtfZFfHKmn52Y1SkyrCYQRqCLAJUXcLwRGawuDa/tem9scWi7COKp0JN6lQM1Wq+TH7X
	 CRoQ5/LuQ7z8L8pyYAs1DdD0x6UsSoYpzI6MkBBW3s1NvaxffECtj1Q1cU8AEvtBzaAb6
	 Xc6W7cpPzqrk4pCSJM6fFh9csLszmKhgJ58V/VECSpBCLIdweDCncNXBgkge+oUPlSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C9AD1F00A10;
	Sat,  5 Dec 2026 18:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495236;
	bh=RfVvQ85LqBYXJO+Ar+J5tstXZ5Er7jN4V3GV2gc+IWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c8kwsX5+0xKO6TTonpobQhPti8jJDMgbyJw5ap+vGIjWk7RRkx454/nGft8WDKm/c
	 5kwJm+TL/+b7/7l1IMOWIL1/kNeeHQtkDAeLh8tmG8Z2rWMshIBkoKlUv0EuWp9NUg
	 rSvLsvwhg/cY0H7e6cdFaDjKWgWHXWeQVJBi0vJLLey7UAKbGtLxW/JP+M3+x65k01
	 IJ7K49k5nF0h3eg6iaokh8Blde5zNhKNjDMXyfB8ZZPB4tmiAw9DMlyNWX3t8f9wiQ
	 Ij/amr7Mtme7nComcSi2iB67RYeqSaOjccZLcmQMd42MH9VdZ03ZiEf+aAuo6EVqfJ
	 tSncUacZ2SxtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D1E450431;
	Sat,  5 Dec 2026 18:27:15 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Sat, 05 Dec 2026 19:27:14 +0100
Subject: [PATCH v2 2/3] fs/ntfs3: reject a first attribute segment that
 does not start at vcn 0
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
Message-Id: <20261205-b4-ntfs3-extent-checks-v2-2-dc320696db6a@proton.me>
References: <20261205-b4-ntfs3-extent-checks-v2-0-dc320696db6a@proton.me>
In-Reply-To: <20261205-b4-ntfs3-extent-checks-v2-0-dc320696db6a@proton.me>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2087;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=ampVuI2v9vJHbDoMZ4Pg40HDyMbUFT49qyGmW5io25g=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyR8MaJEtXejj+iwo8uqlD9zTs7TTV4au/z+sy9/3Xjb
 b4z6+p0lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCIzkhgZtqWv+nvih9TEQJ5z
 Qo9ml/ab+Atcv1peq6DcWarG//cLNyND0w3hKKlV+rM/rr6+fr78l57qC4eLREX83b3sAk+HPBf
 gAwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_read_mft() takes the segment that the attribute list names at vcn 0
for the first segment of an attribute, and the attribute of the base
record when there is no attribute list. ni_find_attr() does the same
when there is no attribute list. None of them checks that the segment
itself starts at vcn 0. A crafted record whose first $DATA segment
starts at a later vcn is therefore used as the start of the attribute:
its runlist is unpacked from that vcn on, and fields that only a first
segment has, such as the compressed size of a compressed attribute
(attr_ondisk_size()), are read from a header that may not have room for
them.

On a valid volume the first segment starts at vcn 0. Reject one that
does not when the inode is read, as ntfs_read_mft() does for other
malformed attributes.

The next patch accepts a nonzero compression unit in later segments,
which so far kept such a crafted segment off the compressed read and
write paths when there is no attribute list.

Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs3/inode.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index c31423c4e0c..ba96a32b29b 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -147,6 +147,16 @@ static int ntfs_read_mft(struct inode *inode, const struct cpu_str *name,
 		goto attr_unpack_run;
 	}
 
+	/*
+	 * This is the first segment of the attribute: its attribute list
+	 * entry says vcn 0, or there is no attribute list and it is the only
+	 * one. Its header must start at vcn 0 too, or fields that only a
+	 * first segment has, such as the compressed size, are read from a
+	 * later segment that may not have room for them.
+	 */
+	if (attr->non_res && attr->nres.svcn)
+		goto out;
+
 	roff = attr->non_res ? 0 : le16_to_cpu(attr->res.data_off);
 	rsize = attr->non_res ? 0 : le32_to_cpu(attr->res.data_size);
 	asize = le32_to_cpu(attr->size);

-- 
2.56.1


