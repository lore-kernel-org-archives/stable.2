Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737103;
	b=b/byxcJkFQBvADXx3zGza32pScweA7ijelq30FrJykkqdH1yYxf6ZIu2ZaOX/vMVX22e
	 B0FKdUvozw9xP+pNKaaMifk1rxqQtfLu7lf4Za+XtGKVL3gkLd7YKtFZtVxiW6VZf+ST1
	 uOjRG0ufd0qo0d8m3ya8eIoHWtu8d9pzAnzAQd8BV5L0L2UFpkeGt9M3NedJDUf9OL3jt
	 /Fb8WmjIGoJjQU+kgfpxf2FX5Se43LSBg64Ro3A3C9CXfMwiAMTAfR5hklrm8S0LdbYpK
	 nFSEoU7JRRv2R2kaJ7ceB173A4qxeJOTfs1P8Heb48jbeiPRCssXAEj0OLvK9iyqSSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0NarbTcg/3/ipxmi5GQ/rUZbqvhgGAgDplZqlGagXDQ=;
	b=ICAoktIR7Osh7Z5KwpiwLY7KWeRFtMdkqTiSRn8iACBWJMSGCwYtYnzdN7UJhYb+LD21
	 IX+Pkc13zuCyfz4mMieHx3Wo4P/yoo7H8Zx19hYkD6W6u2nlTuIxcsCwlsuFSZyo6m22Q
	 zuzbUFW9W4WDDcwMSDLjuCAp9hJpVpEeYPLQ5dzFm/DTb0C38UFMVnXhiujE4z3LltlNo
	 juyXe3/9PXIqpA2ryi/YFLU2jg3qhNXYk7ORiPugyv/kr4o5TW7OSdV/EM52QH3MkCq85
	 QxM2V2G3VOJ5o3QN+lKpVYkYtz7HNuawPUJpcXg79X0xEnzGXb3zaOD+1PCKn2t9aFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRDZg6pk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA14D606A687;
	Thu, 31 Dec 2026 17:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRDZg6pk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737103;
	b=tSI62NvF13EzLfZhPwKiZifhuTMo4ENMw/DbzSHp/NNpLP/gOWeExjS/eBAvFP3NdEW5
	 JMomL7AWEi/Rvwn1fkTc7pJyBofjg87qSqruUHL7NYMjrWGIG/CEyFd6XZrAcAsICymVy
	 WBoA7iO7kz45bjdFezpI+ItJFW2Fszv/4nLbqFXVa7Qx5mUXngnZo7ZBCte5RVxpol0N0
	 82ys2iPtDGeh+hrgs7zXk80QJv1H0oJyaz3AeA/9K/HTt134GQuAgwUpLrCHa3Vsx5qQ9
	 jy7EEBgbVLMpeszCUocYsMMy10T3YLnaR9uV84micZwQ4QOZuvpsSVndkkqhVa0F8aA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737103;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0NarbTcg/3/ipxmi5GQ/rUZbqvhgGAgDplZqlGagXDQ=;
	b=Ly/9ThwMclVB2WdO0sgsqnkjDPPYRDEOQTXK9TM4sdF3bzsHXLFRu/ALbp/hrMJniSN4
	 WIdJkDkZl8rgF6PVV/uUfNFn4I/QlCo3ZqICXNKbjo5oa31qMfcyiQCBoElKmW/Z1iy5O
	 P2aM9I+rorJwVRny2gnGSep5X/ANAWpm2JElgS9JV2o6rUKxgc+LYoKNTIsxM0G2cyWdV
	 8qrlduUQ2896AeAdeNt8kOQ/hijVItkAUIoNtUqzhpUp2vW5KA9l4jTsgrqZM0plbcx+3
	 Zl57l7ouE3woiZe8oBJWtLpX5RIVdqdtvtFGZjy1nyR6pn8bkVI5I4u8MdUVdEKv3tQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 341EC1F000C4;
	Thu, 31 Dec 2026 17:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737103;
	bh=0NarbTcg/3/ipxmi5GQ/rUZbqvhgGAgDplZqlGagXDQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QRDZg6pkYgrL5iCbPT14K7q03p41tD1vM9m7N8VPPKcSPmu+pJlrOawk1bHQMe+Vt
	 OGZTgtRuOVpRdb5CSKlr0pi15BQ9qNHmh2l9BGYY0RtnTTfgWsqPQCZcvcJ25nldIb
	 gOVn6A5dEP0di+zOHAr5F7H0vougnxMbwleCzZsg6Ev+8qIvywV/PTtM0UmEz47xOK
	 S6TXcfegA9TbDvdAIEM0pZMaL19p6oMAU08NDNjQyxkqRl1ANp3oJhuQqbtzPD9Sp5
	 ADOSfM83yLou6VtcJmQ55/ZYJOMdOBnIOvtU31BlY7PlSQOCbXRgTcXZyJyQOy5Rfa
	 BRgYTISw7JiGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8EFC54E37;
	Thu, 31 Dec 2026 17:11:42 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:48 +0100
Subject: [PATCH v9 16/16] ntfs: keep attributes resident that must be,
 whatever $AttrDef says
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
Message-Id: <20261231-b4-ntfs-compress-fix-v9-16-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1425;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=7clA2ynRtI3Ml8gj0HVdBSI/rF3Q23ghb9+zKg0ZtsM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznuN39KI+FO7fWFW3SUZxTtGS39n9fnlvhdZ9r4i6e
 fV43tEpHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZjIhRaGX8w2kQJ/nd9q9bUd
 n2g6tbBdgON0eP8xqbuWf2xNmZvztzMynGyrXFl2TKk4a22MbJrO37x3173mTOC8uHGG6waX9af
 XcQIA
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
of the non-resident attribute as a resident one. Other types, such
as $FILE_NAME, are refused by the driver itself when it reads them
the next time.

Always refuse the types that ntfs_attr_type_is_resident_only() lists.
Since compressed directories can grow their index root, they get here
as well.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c9cdc2951e3..34e3eec90bb 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1844,6 +1844,9 @@ static int ntfs_attr_can_be_non_resident(const struct ntfs_volume *vol,
 {
 	struct attr_def *ad;
 
+	/* Whatever $AttrDef says: the driver does not read them otherwise. */
+	if (ntfs_attr_type_is_resident_only(type))
+		return -EPERM;
 	/* Find the attribute definition record in $AttrDef. */
 	ad = ntfs_attr_find_in_attrdef(vol, type);
 	if (unlikely(!ad))

-- 
2.98.0


