Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957453;
	b=184zjKkdh11lCVaBSNmY3ZtUoQ6gZUfCaehfGbQiBOZN6vAa6cB7a57rYMDLttes4D82
	 JH5JKKIHQGaKRWJRV6P2twZcekfB3ENOoHDgDjH+kV5Lmg0iiTD46nv+Z6Tsn025EQD9S
	 XzGF5hmSTh8K7T6aQsWllw+5JRgqE/v8olsE4j/jTHZWEQ7j2I+WhoHJIANoui6ch/CEF
	 BOqLWAXXY0Is2XH3mszH63bjUBUKj2zO6avSzRY9c49BPhoyTvRi6SAGVSFRmvQemZUPR
	 ziuWm2fRqg+xEiQkk0FyMGvN9TogCMPb8yNEeWNi2SLVruY6pnTAjHvM/CJqHSiFqDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957453;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=osMhXxKiaYOpcnwsaJ49pJZzazrvpqgwXvYl8sjNnXE=;
	b=TRax0V7XnANjKYrThBdvC29KLnyaQ6gw1NhGJtOfQJw/8lTQ6/hkaHPL7kbW7mdk4OIQ
	 gUPoHQdDyjqH/mrZG5W5eRbkNaDLcoek34SP3HfmQs1DBoZajCddbHB2qxE5S6IWjiolB
	 0r4U762lSiFo11lKExHGjA5NkspCrtmS9WrVCOdLY8Sbxu+ofR8VMP6hIpjL4ftC/lBvm
	 nd1mk/cYmJ2mPkmtd66WWGf4zZZ5YhgKw6tkr+uL6WoryU8yO5fJCMxK3obFzAWzvs8xF
	 OK7OJl5Y8KukBwnr6yz+EzTJbalPcB+OYAl4hoRLBkUQ1BNvAVjNlrMhBiMO6O7W3hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YekeYYy5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66A6606A682;
	Tue, 22 Dec 2026 16:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YekeYYy5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957453;
	b=PoC59wb6Wtd5ofDAtFtIDvmpcMetabW4/yGUy8OTd3NO13rY+C/bbPs7OV/oMv8MoLdZ
	 zIZK4uetAG+UCA3my1KOxIW73qTqafTQEEA5lTP+cg7ZB1c0fqjGxuhDpM4+p4FVkUBJW
	 ma1crLJuj176hw3FnUHPtJMwBw+pRlhtjJdl06FtbcekA0fjB1HowiOxjzfNEo6SXHDEb
	 Oh2dvZr7Z6A73Hg3e8iXb/DPYp8ySLdLDWiTEE+1T0JSZVReEc4XUYya52XYeSqOGmW+V
	 dq41PIYnevQTM4MWLEYLlwe9oAKYQIoKk8ZnkLTiVj/rmj5+sfzDwwXzvxtv6cJ5mDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957453;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=osMhXxKiaYOpcnwsaJ49pJZzazrvpqgwXvYl8sjNnXE=;
	b=RDkzZglBkE4Qn183NqgtiWFecvZDWp+04G7c0tri1bl9DQdrF+WIOMtbxTTXhIGqNvJ3
	 Q2PlvN2DG4WaOdptVdRCBXg16097KuZ1fND+gLtac5W6S0hU90r379oNK8OYHceVkHhjj
	 RYBz+uJNbdF8hX3oSIVdeUR7ye+Rw9te+s+ROU2ny564f6/OmUmZGl3/+CImh/r1QHZA4
	 Yu8bnXzz1PN6yMQpeoLJU+2xf15c85NzCGeFMWi7YL85H1UZmpz9E3ehEg5kd5r20JzBD
	 427ZqUB0ljepr8ilROOkWTau4F+g4MWGEtVSjh29Xt6+cxb395wD2tAU89UTBrSmdcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E14F91F000D9;
	Tue, 22 Dec 2026 16:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957453;
	bh=osMhXxKiaYOpcnwsaJ49pJZzazrvpqgwXvYl8sjNnXE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YekeYYy5Fg3JWks1KkbbIdWk+56wZzmUt3lXGQByle7puMq6lRxXdDTeV9AWAB05z
	 4wk2RybSbwwp9B5WtJwHrSUu0T0mUm7UvakVzXSgLaLwatpmO2O1YfYKJQIPYg/F7O
	 0j29hJ6V/BN4cGzlfwTIKVFwOdsa9SpPdkamh7ggMrtIf3+baSQOiUIbKSOcsrnCIR
	 pVKg8BGdYk6XDotcMcCo3zuk4c/QmS16LCh64aLXJW2ES/ljLQSI5BaB6picL+BpyR
	 hUx/YIl//+glZszUEYxG4PoC27uonBDiETf+I0YzproZLxZOn5ugWp1BJmbRGbCh6v
	 Orh+d6PL0YI6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E2A356912;
	Tue, 22 Dec 2026 16:37:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:32 +0100
Subject: [PATCH v8 06/16] ntfs: fix compressed writes past 2 GiB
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-6-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1669;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=CHZIkaM67zvYtlDK7D6LzRuofT3eoOEGyBYe1KOOCzw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5R4bwmdtZRVK/L445eeOBeys8ut7z/oL5nf6T+A9O
 O25iOfRjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEykiY2R4dKl4JOTP+ZzVOxv
 NTN2TL0iVyvqNEGt5MpK7aNzGATTwxn+579aa2DBqSCtHCW8dtq8x9rH4/cbyt1S/Su0hnWFuW0
 bMwA=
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


