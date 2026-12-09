Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841584;
	b=pnMVBaB7KORPRDtOV+E/H4S/sFHKa4eckaUwsXLiNI1FYaKQXY/sJt85MeJg/HXnVmgg
	 lZNRCkypxHa51bPO8xs0YhKH4BS0+SrRE39Jbmd/uPpIrXeBE8MYSs/bfvY5edxHyqVDj
	 Yj/oVMVKtYgAc4UFLtR29TXfXQJSlarSJPMCMmdlrAC7XrEcPDQqFpF88U5+KGtpJ7dKA
	 Juz6BdtmyukIRZIpgyGuDOexfK7t07MyMBzOsSW7Rvgha+IC/Kr0JolyVrbUSBBujmNjc
	 jj1SOBqwBZjxg03NdvmmAzZc8iMTjE4T07WkQ/+mTAt9uFPPSTvNA1ZNDp8ugJ1Ztxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841584;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vewXkYh73IaNREB5XrfjgScPmIE27G1sc0u3KxihXb4=;
	b=cJR9dpQtDHx6lLpK8rFiH3rviY5bGCZlj7v8gxCbyz+vspDcgq8oRCARpXA2Els68Ek4
	 LaFPhjG0huzeFRAoWEPWkMACngnjR/uC1TCszlKgBelSWVT7Q2Bqc+4OzSpb/ij9QAHk5
	 my2xUMDblgQOAHvo2VlfKRb4ilOJTfS5sPlf7isrzUzqL7klqfs35J52tdLrvcEi5Pa/9
	 Poxxb9nY8ZZ0J/e/I3sM1fhm46pMHkbBejoe2bhARGdXSnFU4cWMZYbaxXb4ScjIFtrxU
	 7NZRwGiJP3veXpWXppi2DjgZb9crQFm9DPNuVubgkfR4JXmK/rk7j5ZfB/fHM96NdLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIt0xgKV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F985606A31A;
	Wed,  9 Dec 2026 18:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIt0xgKV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796841584;
	b=ENtU5YrrVVqaD7q0lx6IJpK4qzsG2Mx8bSU6S/a6JwoHoQMjzrrEkjl1gta3jl2ePkD7
	 mr7CMDx7PEqt++Gd7pPDR9B/jOa69PAkybnayexRh2TB8Ey6ibw5x246HrdJqO2sED1/E
	 Lr8zTTakXPu6jJUn8J0nJt1x8zP90EQKjcsojzvliChvxosaoqVElRttVH1rvOS8YJUU8
	 dG9k9zjw6xvY2/WVmeUThQaxZmfe5qHNUP59PIV83slKWDh3ehPcgrb1MjmSpFbz3mXwL
	 df7VfjK82e7Qxwb/a3Q98npjNQO7ggh6aPWuNffEiqlMeGxsljmxyDzgAITY6t9SN4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796841584;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vewXkYh73IaNREB5XrfjgScPmIE27G1sc0u3KxihXb4=;
	b=XifZ66hEsuPEMizkWiMYQxAJVOt1BOIzBQ5rH8pMW0d1xN76cffxhA4F0zuV8fnaskB9
	 v5hFDWdfYwapSW5HlgWrrEvvPPZoOaaQ+75HzSu+dwMhLcXCng56zrTMN0AlwJO81qgvc
	 cazaA8Ta07PYdiys3gNBKNmrLdkUD+rTdRUAjO+sqgxjhveXYbOFVmUfEW/7SzBdRSSg9
	 wqUv1SIKZw2MQ4iC7j7USwVTBQ6hWk7L7bjtZFryE35z/YbnjXTvIXhR7Maw+utByC/8O
	 +e6Z2LRM46lQWxtx+MJCG4NDWjyXRHzeOQLK62zsF1QdR8069UMKeFKVh3f6Xw/zAnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A92831F0092B;
	Wed,  9 Dec 2026 18:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841584;
	bh=vewXkYh73IaNREB5XrfjgScPmIE27G1sc0u3KxihXb4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dIt0xgKVUo74JN1bqjt4oiPxmu7fmP5W1dxw9zRzR2MZBnwIYz4/UUOyNanHWxIwC
	 IOIZSMGkqi040bp6QLGW+7011v2u8ews0+tlFCx68xJhGcI1aTME6rZrtQWC6gJAej
	 oB/pfzct2LGxRwEtfS+iQZBbg63RHQqEUczbGRDxHnO/XkVXJWsVU7dU2Qz+qt72sI
	 bYyaQur+gv+cPUbJid/FFi9kfG/SlMwi5zURtf1APvZ0rE7KMitHPJdy91r65z3Cop
	 6QBHWxNS/hi0gJtappJfkd8DZ58Gw4zHxrJ6kCiU3SBeKisA8K2FZNNygv1Evv8khE
	 sYO6QIfMjG7Tg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D78151AD2;
	Wed,  9 Dec 2026 18:39:43 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Wed, 09 Dec 2026 19:39:43 +0100
Subject: [PATCH] ntfs: write-protect the end-of-file page when a write
 extends the file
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
Message-Id: <20261209-ntfs-write-pagecache-extend-v1-1-d637b8a31106@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNwQ7CIAzG8VdZeraRcWCbr2I8ACujHuoCqEuWv
 bswj/8vza87ZEpMGW7dDok+nPklNfpLBz5aWQh5rg1aadNrNaKUkPGbuBCudiFvfSSkrZDMOOj
 RTGoyQx8CVGFNFHg79fvj3/ntnuRLI9uFs5nQJSs+tqnh1/ODVBKO4we9mig0oAAAAA==
X-Change-ID: 20261208-ntfs-write-pagecache-extend-7286909671ff
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2172;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=VKtqvWl/hdeEWKJAat0PhjMjzf+34gNZiloulgISsVE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzJBXmf9HWYlJZtP7REp35ix7f5XXVVGeEzHAUn7fz38
 doS0WnpHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiIoxsjw3On1b9zWUyatCY9
 t8wVebHRJ81/S76d2n6r/lImtQr5lQx/hRo+vVkVtVT9KvcTyUCr2827DkQs6TtUGXW0LEt1gns
 tCwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_expand_for_write() raises i_size through ntfs_attr_expand() before
the write copies its data, but does not call ntfs_pagecache_extend()
as an extending truncate and fallocate do. The page that held the old
end of file can then keep a writable PTE, so a store through a shared
mapping into that page past the old end of file does not go through
->page_mkwrite(). With 512-byte clusters the stored byte reads back
as zero after a remount.

Call ntfs_pagecache_extend() once the size is raised.

Fixes: fbd74e665e18 ("ntfs: file extension before write submission")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
The reproducer is tests/mmap_store_after_extend.py
in https://github.com/xerrni/linux-ntfs

On ntfs-next it loses the store in six cases at 512-byte clusters, and
with this patch all 95 checks pass. The patch also applies on top
of v7 of the delalloc fixes, with the same results.
---
 fs/ntfs/file.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 31ff35176e0..d52ad509e99 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -827,6 +827,7 @@ static int ntfs_expand_for_write(struct ntfs_inode *ni, loff_t end)
 {
 	struct ntfs_volume *vol = ni->vol;
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
+	loff_t old_size = i_size_read(VFS_I(ni));
 	loff_t prealloc_size = 0;
 	int err;
 
@@ -845,6 +846,14 @@ static int ntfs_expand_for_write(struct ntfs_inode *ni, loff_t end)
 	mutex_lock(&mrec_ni->mrec_lock);
 	err = ntfs_attr_expand(ni, end, prealloc_size);
 	mutex_unlock(&mrec_ni->mrec_lock);
+	/*
+	 * Write-protect the page that held the old end of file, so that the
+	 * next store to it through a shared mapping goes through
+	 * ->page_mkwrite(), as after truncate up and fallocate.
+	 */
+	if (!err)
+		ntfs_pagecache_extend(VFS_I(ni), old_size,
+				      i_size_read(VFS_I(ni)));
 
 	return err;
 }

---
base-commit: dfefdcb22d581ba4606caf43720efbca72d6dd59
change-id: 20261208-ntfs-write-pagecache-extend-7286909671ff

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


