Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546827;
	b=Oy05ANyFoOWUIomInH+1GVEI6HalMAAMazBooFvOWEYcpbEYreqQbHlXvfleeCnZOtuC
	 AKdxtMs1ONoP19WVfiLsViuX63aYfBlahT5/dvxRdZeg1T7gZNV28dzrE1y1e7YllbQTa
	 +rIVXYcQy0f+upK4sy0in7bwMxqMV+BW7w0ac9Uf+Up1v/0UZq6/v37+AfQPVSE9O9qrP
	 2S4OLIuSmNR1lt85I7hj+tSI+mJq2Vjx2c0VexQGfA6MBGM27FhBv8QMAM2/UismrBknO
	 GnMvLWlSd/tpGzN+NoNGlIFL0OjnEnDdvhdy3yxqhWkx9FDGlYdh14C7WnJ0FdGeHyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=udN2UbnzaC1rD4f6BHhrwL4n09yQOfCGxF/JBnuJNoU=;
	b=pAXwP77I+hT/eyC1hbHAaINiL/ghucnoRGXe3aDFtcmjv6v82Toh3qRN9KJ8C+6mYfyR
	 HzoOqdKTdCm0+Q2+JlsjTZm0S8aUTwqn00bWLYKdaA3csBQ6w9hCUUys1rgKZaxni5MmT
	 58ajbQq+t2up6lvalE0mfxIVzybT0gr3fPRlbHUQFaBOrcrIl8l3rkwE3y1we6OyTaL7H
	 CfMfTF636iII/N7YYqR9GEJXzaJEUZPz8xT8eb8EPhRWUaCqhi68aOEXiZubHs4/wgdia
	 IXy8esuvn+M1OvUTEEHVS36fDRqb/itz5jpj+KRVk8tDJk4/GKbdEJA6dgqbiZWkV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7kbBk+p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D67606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7kbBk+p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB181F000D9;
	Thu, 17 Dec 2026 22:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797546826;
	bh=udN2UbnzaC1rD4f6BHhrwL4n09yQOfCGxF/JBnuJNoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T7kbBk+pasPww7zchixC5CvVYqWYFxXMDHXgQP9Pbb51TEOiqzJt8pCBFmGk0K4X9
	 pZT8ewjNAsd/4PNK+Ms5DYShbZvWYIexGKitB6dtebE+uOrN1fP9YAshVZjsJwauZU
	 q79GqGW+WIqm0CbJcdUBmM6Sw+DTaRmWBekX+UhDmTfzGZI0R8ilLdHeNlExtfKH3H
	 RQSl6X9Zv7sED0GLBeMNiXK7UIK+ERiyD13jjnSij1KOdsMHfFtTa/ZIn2N3wytQzA
	 70qWsyt927VWeZlh10yrHsINFdcFPaO7J7fYXXifBt/aU4/khJMwYUmv7FbhEP6XyF
	 DPKcXzdhzMLFQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ksmbd: ignore the allocation size create context on a read-only share
Date: Thu, 17 Dec 2026 17:33:45 -0500
Message-ID: <20261217223311.1002548-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121604-spinner-vaseline-126e@gregkh>
References: <2026121604-spinner-vaseline-126e@gregkh>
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

From: Ian Bridges <icb@fastmail.org>

[ Upstream commit fecd3599f21255553989b4a4303de77ec05ac556 ]

On a read-only share, ksmbd refuses writes over SMB, even from a user
whose account could write the files in the underlying filesystem. Such
a user can still open an existing file for write on the share, but the
WRITE requests that follow are refused.

If the open carries an SMB2_CREATE_ALLOCATION_SIZE create context,
smb2_open() still calls vfs_fallocate() on the file, and the filesystem
allows it because of the user's write permission. The user can thereby
reserve any amount of disk space through the read-only share, up to
filling the filesystem. The file's size and data do not change.

Ignore the context on read-only shares. It requests space for a file
being created or overwritten, and such a share permits neither.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ sashal: Adjusted context for the existing loff_t alloc_size declaration in smb2_open(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/smb2pdu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index f7f7c653d9d4d..c6823cadd4e73 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3698,7 +3698,8 @@ int smb2_open(struct ksmbd_work *work)
 		if (IS_ERR(az_req)) {
 			rc = PTR_ERR(az_req);
 			goto err_out1;
-		} else if (az_req) {
+		} else if (az_req &&
+			   test_tree_conn_flag(tcon, KSMBD_TREE_CONN_FLAG_WRITABLE)) {
 			loff_t alloc_size;
 			int err;
 
-- 
2.53.0

