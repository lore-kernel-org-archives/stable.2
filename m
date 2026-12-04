Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419888;
	b=5bPlYndua6Xnn5+LNkbjcZjwDVHU79R4NsfoId/qOtyWkkc/tHhnSjuD+4eekjbfIIWN
	 FkcOBK1tB5OHFMWqdV7968lbMNvqY/NWmXn5BQZBE8MLfLRHBbotYynRfuNN70bxwv/Zh
	 AGhQogaMevDJAnG67wvlBbHZEVGqtWF3BLZm3xbvaBydLuV9uIlwmlNqOuS1RbbUEEHSJ
	 /axPejSbjliP/i71u7eVkgRXjgTVsh9bfxhGc7bj+Md4ekECGYJgaK2iTwVLzbRjkkLUM
	 k+YY/Pc4RnVzx/vnMPmMQ6dmPI8yJDbHvHDaf8XcQRgN1SaUnWOwgmSVgY1GJVaAKwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419888;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iIXpFuqiQAPdStK5Ml3iGIknbkD2RAaj7UaP9f0TmBA=;
	b=M7D79loJC0FKDCuHDFuSqbbtllKValuPLwhNWj6eW+rSiSVErH3RLpAMVLtA0clmt5wK
	 KDFRwf3AR0AqHfS7B88jWcApRJ0Sjaj8sauG8GLqI21CV9TILTLUZuFdNnbgTVEs+Z1vU
	 bJ39/SqCArqBlF5tPlGWVRZzwa1SR40v31XFI0ytjyUJskXQ90yumk8Sv5mfADR15gFST
	 nWWHDpCqLqTCYcjlvqCBi+m6AYA7AAnv/lT50npk8/5lKzdlPXbmk+CKvjtUn1ic7NdN1
	 s/eLyKX1MazsDklvrppK+NVH3RJw5Ufkd3wL5DmGkVGsDpweD0ui0nk+E5z5/YOwKCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCOpnWLq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74696606A33A;
	Fri,  4 Dec 2026 21:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCOpnWLq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796419888;
	b=tUcUGPZ+no7U9a+byyYnlKNULAWyQmAmdLzx8fSenhqML+lkB9A64n+L9Abx5zy4owkv
	 MUD9pVbKp9/s2qaCQu+eAlS6AKONMDk9J8g9i0Ydm5HQgUDBoGy2+OhQGtFjsE0ypBhwr
	 oK5UWDX286VMBZaLbovpuDA5QFj2ptku6X84YQtM47xrwQLicTih1P4ori52BapdJiGJz
	 y5YNoBCANo2n9aRtKp/MLGcpeV20ySDjOZsynsDJcXE8/STT2j5PNo5Zn6A0swGDfqvwm
	 7CPUkQtM5abTYpi0sjfgonuBc+5KRGL73or5BQeyIrdZwF2hpS7LotRx0bc7RacPZog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796419888;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iIXpFuqiQAPdStK5Ml3iGIknbkD2RAaj7UaP9f0TmBA=;
	b=JAK8Qh3OpymoDYCefMUUpbKg6so60EZC85AFUcQBeww1q3hx9YYkVXyZO3G2YFLWacVR
	 ddm4BTMTVVAaAtdMc6pQOlnJ2ZhWhsDP9i4DDPNe7Jxh5gcbJhctTVfc7Nf/34cmEroqo
	 51thNa1WRn1ZttccugkkJc4L09JPROGnWj4+fsme4NoEvkfXxWi9GK3l77FqnV/STSEir
	 iGsfQ+x4vy3bmZX/x33f2C70oETR12l55rJfcrg22Rlwt//7gjkBvkjKPxxxNI/jPc+tV
	 oG8wY2QTEK0ewnP7z1tH2DvI9nwx/2NJ9W1wJ5OGu74pT66PZQy02lVqiI2Yruk77Nw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B5291F00A06;
	Fri,  4 Dec 2026 21:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796419888;
	bh=iIXpFuqiQAPdStK5Ml3iGIknbkD2RAaj7UaP9f0TmBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NCOpnWLqJOfS9eXv88Ga9FxOivee6BBx1xDkP17AzDPu5XaFfdmmdOmmK/BfUJXL0
	 JkOPOqnIvEZteqbO1D21YoUflCgSSgukav6hKWA/yuQwe/LmaZf2tAxIX5niPm+vmg
	 /Cn8bCFrFwwO9VroU8WXy/v+V0RQnCcm9P36tw/1DtK+yY7jxX5EoLtQcz+1fz5ekn
	 jP+GkMwMfAlnw39DGnNgsUgAqFdDxy9Hzt78nDsOt+6HLuxT0y7fxYR9uxBzvwhlnE
	 tIWCY2aeVS94SUZGJT8zdGHFU+rGr+qIFP7BTmJgmqIRz4NLDksvlhNf1LUzqiEkl6
	 FHp650ZCBu3kQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD4AA50060;
	Fri,  4 Dec 2026 21:31:26 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 04 Dec 2026 22:31:27 +0100
Subject: [PATCH 2/2] fs/ntfs3: do not require compression unit 0 in later
 attribute segments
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
Message-Id: <20261204-b4-ntfs3-extent-checks-v1-2-646a5fb09b0f@proton.me>
References: <20261204-b4-ntfs3-extent-checks-v1-0-646a5fb09b0f@proton.me>
In-Reply-To: <20261204-b4-ntfs3-extent-checks-v1-0-646a5fb09b0f@proton.me>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2016;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Voe86nfA9H/V5CPd3BrllEekeKf4+QSkOYulfN/DfQ0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxhQ92g+IyP87qvCLoJvFjR3lZa/y3UfZp4YIrRtc6i1
 LSDXh0dpSwMYlwMsmKKLB3/b4T4hHz7tCxOqw9mDisTyBAGLk4BmMiLRQz/Q/7GX7FzKeMXtvyb
 EOKz6k3dAtnu3MvTX7wxv2s5V06Wi5Fh1emSt5sviUbmcn/uXps9Pz/+yN8I9uLm4Mr/VwJ3fiz
 lAgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

mi_enum_attr() requires the compression unit of every non-resident
attribute segment except the first one of a sparse or compressed
attribute to be 0. ntfs-3g (libntfs ntfs_non_resident_attr_record_add())
writes the standard compression unit (4) into every segment of a
compressed attribute, so a compressed file whose runs no longer fit in
one MFT record cannot be read by ntfs3:

  ntfs3(loop0): ino=7011, mi_enum_attr

and every read returns -EINVAL, while ntfs-3g, the ntfs driver and
ntfsck read and check the file fine. Before commit 2afd4d267e6d
("fs/ntfs3: Mark inode as bad as soon as error detected in
mi_enum_attr()") the segment was silently skipped instead.

ntfs3 never uses the compression unit of a later segment.
attr_is_frame_compressed() and the other users take it from the first
segment. Check it only in the first segment of an attribute that is
neither sparse nor compressed.

Reproduced on a 64 MiB volume with 512-byte clusters and fragmented free
space: ntfs-3g writes a 3 MB compressible file into a compressed
directory; its $DATA takes three MFT records, all with compression unit
4.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs3/record.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index 7669db5314..16c22e2bb0 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -381,7 +381,12 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 		if (tot_size > alloc_size)
 			goto out;
 	} else {
-		if (attr->nres.c_unit)
+		/*
+		 * Only the compression unit of the first segment is used.
+		 * ntfs-3g also stores it in the later segments of a compressed
+		 * attribute, so do not insist on 0 there.
+		 */
+		if (!svcn && attr->nres.c_unit)
 			goto out;
 
 		if (alloc_size > mi->sbi->volume.size)

-- 
2.56.1


