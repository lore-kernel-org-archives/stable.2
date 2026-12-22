Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957456;
	b=AfiGRwsjhTifXaOcAWddSZQlb4AEuBqUkbNmYgyKaFwx8Q6b+dzDvy82FDTxirqzJ83c
	 4AMJqLAAVJAOZegRu1l9VRpVVx/lTrNGLJ4WCuCL6V0Mz2uLVagTLvafwRt1j2wxUcy3f
	 k5nyPFgXKFIfexaetW7LAYFnj8EXBOtIhQv2z+O0sH4N+gYu7/U4uXQedIq2MPm9z4yXb
	 48syUli52j0La9Fm13NCHFxPk3VVr/J86CP3jfo7DRkqJxLQUZMsvpttOm3AeysCsWFxY
	 fVcDWHjAV8yOONp99XklE+bk2jjzfY9MeRFLb5yDlVGu4FQJvyoAO3v4ZD67muxf2SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957456;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RA+4m6SbT5yYtmwQiKrKl9Xgtx9cqWusS8VJl7jo/DA=;
	b=2hF21NGhX6HkZnbmceT06GZT0qM8rmk+xhC/Lwwx0kM09QhjII0qKL4DcIILwvrY2aQ7
	 9V25mKkf3EeA+jB169ntV1fUuJ/katturMDzXm8dttz47LGGslTs0g1dy4wpf8N9St//D
	 WoqT6XkGkCDReIJ+VoplaeH0gMOOc1l+8n+PtdbG7bgksGJQ5JVFPCIYIw+TqU8g6uS9h
	 ZgB4EVONE5ealBgnEhUB7LNTemmK5i9/8+6n+BtR21t0zb9K6inddLDxydn9eFiIaUp64
	 DOAqqq8CtcNZRLe7HLpvtIhXCtjqaAGYcYa62dNS2nITLydMs1iuSv5o4zBRHPZNhkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuBDOpR3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2482A606A687;
	Tue, 22 Dec 2026 16:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuBDOpR3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957456;
	b=Mn//G6LfRDPWDexZKo7RwoBv2lo7q8xq60JHKOqSWzGBue2qOk9iXcXWhA2ITA7uh2e6
	 E0QSwLkQJdsKe/IoxLbUD9p5ANhn7KTH0dchDstpZqhcVZsTlKkHcv7RWZPZD/w7ycDaX
	 H4W6Lqec+VJXXlT6qfAv3H+APb7mbtK7oaOJP5kOyk4zUAT6OsTMC+zv92flpOokqzagO
	 FG4lFUmzJFWMeARYXdgpyBYZZT546ytIMprpLpFa6DtBYR5jvRp4Y1edHkC8/zBpS+W1D
	 9XjCYbhAbGBtwAQyMWSkHM8nOamyfOzOr1ecaqvYgnNOkL+90rw3USz5xxiZmctJHqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957456;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RA+4m6SbT5yYtmwQiKrKl9Xgtx9cqWusS8VJl7jo/DA=;
	b=Q1dEQupR2g0IYp/wvKUWZcqBHtVjt6tjWTOnbZhAy6VNmWF5Z7OMJ6ObxmTcOx8Nqwcg
	 evwunkv8+ZyGdI5/SnNUQiEuM09X7mtBjRoEyeoDSlWdAMFjm1DCQzEpACR0WPNV1msZt
	 bfpbXIiAVY45HS+//jVs1YDBQF/Yd4bQD07KsM246lrvdLjtn5E7mS2xNSCBdsGRPTSyv
	 NqWLIKfdoSHMufgM666S31jE3BdNle2p1C7uKbKiA9RUr82raWgv3j1ABJe/6/kOQKmQo
	 D8sEFIOl8jG3RnBg+76t+uNT6XRTpTTA/kz4SbEsL8sm8GRafM3LI0AF+yhRaNW/PXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74F311F000DA;
	Tue, 22 Dec 2026 16:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957456;
	bh=RA+4m6SbT5yYtmwQiKrKl9Xgtx9cqWusS8VJl7jo/DA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZuBDOpR3HSjle9hVbaCcIc5973EZj8vqqNYmf2KQbU9Mp1N9nS9HH/fKgJhiVAfWQ
	 vVBzWFRQ4Cn5KcY8amlOrdyD7Yn8Eadsn9wiFE+SH3iH82oE683fRKEQyxbwFIdrLi
	 j6gTAU/BXvB3edTBCxJafAXpyHixx4Ug2I43oiHHyYsFtSnTwrDSPs/tIF3ZY3xi65
	 YPUYNkKdi8gPt6RiKk5walvvChEQavmaUKE50krY4DIXMdeK+BZkXI5l0Gmm+uHtrA
	 RcnM5T9Nw8WqsCl/wow5VR2PCsVTigPRw9QYPRxE0qxfu3SMVUVY9k+3Fz63vfN5wj
	 xBk7AKgi0HUwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 037CF56932;
	Tue, 22 Dec 2026 16:37:35 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:42 +0100
Subject: [PATCH v8 16/16] ntfs: keep $INDEX_ROOT resident whatever $AttrDef
 says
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-16-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1256;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=YMI8Ym9M1hM+Y4yfVOd892+DCuqF4ZLTCWsLBgU+Rhs=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5Z53cmfY+yzqSxGeuu3fra1N++7dfWetu/TY0YuZI
 f8WqjpO7ChlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEtu5mZFjlmKd+2jfGQXyD
 glG7lGLolNQyf9GezoI/F3e41C1h/crw34Nf391vscsN2QvnqrgPyfYf17zkF/9oqcraXu6p199
 qsQMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_attr_can_be_non_resident() looks the attribute type up in $AttrDef
of the volume. On a crafted volume, that file can allow a non-resident
$INDEX_ROOT. When the index root grows, __ntfs_attr_make_non_resident()
then converts it and stores the compressed sizes over the index geometry
of the directory inode, and the directory code reads the header
of the non-resident attribute as a resident one.

Always refuse it. Since compressed directories can grow their index
root, they get here as well.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index d29bef47862..9eb1bbe9d37 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1844,6 +1844,9 @@ static int ntfs_attr_can_be_non_resident(const struct ntfs_volume *vol,
 {
 	struct attr_def *ad;
 
+	/* Whatever $AttrDef says: directory code reads it in the MFT record. */
+	if (type == AT_INDEX_ROOT)
+		return -EPERM;
 	/* Find the attribute definition record in $AttrDef. */
 	ad = ntfs_attr_find_in_attrdef(vol, type);
 	if (unlikely(!ad))

-- 
2.56.1


