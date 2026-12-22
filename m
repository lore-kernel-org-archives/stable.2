Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797942604;
	b=tBTSnt2L/Swtt2OpZ9m6ou9vTWs0/ZMvvRKYyvZoZzYXV7alfkgpbMLk+Iw0wLiIUZOz
	 XljAUQRzn04VefsmTijem3KXKViSv0Pj5LUEFmYRhtq0tK5G1smZV8oq0kkgaMMtHtS4V
	 4Xl1bFLdNGOwPSL5Z4uvXOoZ0DhBcGNN7xIJambXCaN5cp5hKgmC0tOKOtBJo5aaeEWGs
	 uMjc1Hm2nS0fS4g2CBrznQwiYPerBN/Bdi8ISFE8zsHWhrLt9kFQs4iBSuiqdAMgaoFig
	 66BjAIU72yxkzLdvUVqXoZQ7VzdcLCuvLw/6a1c60iag/7Lj9htm7TwcIre8fNorFRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942604;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R4Yq0X8ZLhnRICMeH75eQ6YIjziE8jlPeTA/soMXdWg=;
	b=Boq9giEC6Z2hX3nofDQZraf5qtczXlGTV5g5avGD7mjheBNVnULmPi0lMcHzQJEBH2xL
	 tvr7vxfD3yONaPfZ090g4uyiBJRMd3esTESLUZAjgMC73kk/CY+cOyeUiFwUTbJY3pZY6
	 Dx1Vl7Yy1SUNyKsmQoPvBg2TmI7z2M0OyWDLAd3DIVIMiqaBe7kKJY18YfokRpEGiHKBD
	 9UuLBXdqvSlkYCGZMt7nzVoZguurRlbzjDv9nVljPlNyD85SfBPZWfyywdH1Wt67O+Fx0
	 8f1zxo7TBq0E0UpYfXcgNgbyysp6S7DtZHwfDV7fSC+CTAP8nDpQuPLQXAdy8h81JQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWp2ff0s;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFAD606A684;
	Tue, 22 Dec 2026 12:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWp2ff0s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797942604;
	b=AO8Xs77K6oLeZ42f0FhKFBfwur+IkzzorusyZ/FRtCojDvNXpB/CQfydMoDcC5o48RoS
	 JS2YJtstMmaZQDqNqym4NK+hfUKFnsbW23DdVgag+TGgQio4JQ4OezuKIGVbnUt71FMnO
	 FphKK7Rn6EDQVT18Cf1OiAH6/P7gGR0nBASu6ll4dIWq4i6V1rchuwPWsdLzL5RpOQsXZ
	 kRdipPQMdO7VZFMAYEpSbCr+5zaFCAktjyeNi7JS1AxKJ+CEfdFdk+Cve8rYq86VtooDC
	 yIiKGWCxM6dFNZk+ca0nHUu2bcntWZ+PqrhOwaPr6dZiXdxqyI8KTGwfAnDBfZSudzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797942604;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R4Yq0X8ZLhnRICMeH75eQ6YIjziE8jlPeTA/soMXdWg=;
	b=Jo369Qp2J8jrYvhHgBDZpWU4ovmJ0C386OEB3KSWteNQnQ/OFvYXuJRxvuP/zANklTJK
	 tyWO7lmElWlDEtLLWoP6A8KwFppStpKHG7Se3ZiJuqheTwcjzfX0LecTzYvVJ65xjOW9v
	 jwTvL+1PJINn/P1dj58JakLP2g8sPw/CkWWM2vxsNfj0NC8lHFcTQ7Z4w/G5LpIi93BXo
	 gWYOVyw0XG7yxWwPPc4L3gOQsjjKOpB2jQzpU1KRyBqn9mdM8X74+phFYdHFRau+Kbwy5
	 6UGjEpVRRiMRTl78BZ0fjZ+4UpG9cGkzjCc/EutI1UgWsNhJP1S1z+2obsddXfhIlkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A20DE1F000DB;
	Tue, 22 Dec 2026 12:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942604;
	bh=R4Yq0X8ZLhnRICMeH75eQ6YIjziE8jlPeTA/soMXdWg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NWp2ff0siBia9tEcnrjs+vZklbmFhkR7tyzOxpJneJRF5qp5sP1H0gdDE61ddCZEm
	 b3SgbpdNkAi9uhnIeGWWmwczqV7g+k6PmktCsuD/e09QCW+prlkBREZeSNm9KcISfi
	 JXvvgIaJVHSqQLgtrjOpt4UD+z4LUpZbgoiCKwv3wAuXqhb7vcqUJwIv/Lz/FNC0ql
	 rM4sxarljBCPpDe4JoDKKcwRBinwLG63B0cghlGlHInqd6foov3SDfOpBix48Akz+B
	 MmbiwYQBf0f21GPREqM2aOXmcPQqoGmk38n6OvUS429XaPePE3cGAnlEeK2sz8gYdF
	 7+/u+uF8BrJCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E0D65678D;
	Tue, 22 Dec 2026 12:30:03 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:30:03 +0100
Subject: [PATCH v3 2/3] fs/ntfs3: reject a first attribute segment that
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
Message-Id: <20261222-b4-ntfs3-extent-checks-v3-2-8e0b50817fc2@proton.me>
References: <20261222-b4-ntfs3-extent-checks-v3-0-8e0b50817fc2@proton.me>
In-Reply-To: <20261222-b4-ntfs3-extent-checks-v3-0-8e0b50817fc2@proton.me>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3515;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=+3T66iqa/kioPhsFfTZx3DZVh9mkmSB3QgF5FNbPNDI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytXE+pLt4NW+sTHtksUDvyavKyplzX3cZTOl5bJN/2X
 x5kq3W0o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABPpYGFkWLNm9toJE7cU5z29
 rLYwsGrRdPY/sWedFlUGsV3MVrnbEcjI8FNJRZUtzP1P939F10/3G7xLv30rmrR457RpEZNNL7m
 cZgQA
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

Such a segment can also become the first one later. An attribute list
whose entries all name the base record is removed when the inode
is written, also when one of them is a later segment. Keep the list
then, and check the segment in ni_find_attr() as well.

The next patch accepts a nonzero compression unit in later segments,
which so far kept such a crafted segment off the compressed read and
write paths when there is no attribute list.

Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs3/frecord.c | 13 +++++++++----
 fs/ntfs3/inode.c   | 10 ++++++++++
 2 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index 5e744b994e7..7a5c6a7e91c 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -216,8 +216,12 @@ struct ATTRIB *ni_find_attr(struct ntfs_inode *ni, struct ATTRIB *attr,
 			*mi = &ni->mi;
 
 		/* Look for required attribute in primary record. */
-		return mi_find_attr(ni, &ni->mi, attr, type, name, name_len,
+		attr = mi_find_attr(ni, &ni->mi, attr, type, name, name_len,
 				    NULL);
+		/* A later segment needs an attribute list. */
+		if (attr && attr->non_res && attr->nres.svcn)
+			goto out;
+		return attr;
 	}
 
 	/* First look for list entry of required type. */
@@ -654,12 +658,13 @@ static int ni_try_remove_attr_list(struct ntfs_inode *ni)
 
 	le = NULL;
 	while ((le = al_enumerate(ni, le))) {
-		if (!memcmp(&le->ref, &ref, sizeof(ref)))
-			continue;
-
+		/* Without the list, a later segment would look like the first. */
 		if (le->vcn)
 			return 0;
 
+		if (!memcmp(&le->ref, &ref, sizeof(ref)))
+			continue;
+
 		mi = ni_find_mi(ni, ino_get(&le->ref));
 		if (!mi)
 			return 0;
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


