Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546623;
	b=a3Fi8AcjagTvopFpsZDc+Iu5kRoVl3gSkwb5/CVC/RTeFs35EIxjGuj0xO8jyh3xdov7
	 H9vL0PgVqB/W23n8CaHpvKwFsnnln9IypLUkAo2P5KzAHSiYnL06PWsRHsl+vzSbO14kH
	 xuZqYt/QYrkLUiLSaJNiHi4Dg76qqmJKWi9QDUXzUTkAN4v5BHDioAFDBDZc9I+qYU1pW
	 1Id1rfu0fDFVgYJFzN0Ps8Wmw5Ch08lUYoMTS+XrCPPAqv0nHZkHpncffhecZuvYTEiLH
	 pSaFzFSVmmBfe82OSa4n/u0vA266fbrJSxjk7ceceVEXCwP52VVXotuOa+MjrygNXdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546623;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W2RmGkYOO53aaJbDP66JRK75M3hxbLAq4I5Q7Xiundg=;
	b=zZtsIVC+jDPawcOdrrYJW/M/rFPmYJ7pJOPD8ZOXkb7pxykqeqinEw3DfLq4WtcVw8pM
	 nQHx7e54NZ9T5lIlu0VuBJAWpXwGVUO3pdlU606ID+Xwnzxq3NXfnpmtBkRDvQh2OiuDt
	 X9qzSWydhzHrn9ENIFwYoEW2IsX6iIoLuSya4wecaV7MJfDaK6iS7fNl4y0QvgNTbaNbr
	 D8clLVJaJ25xlzm/0YnmcG5ivLJndccsB4Cchr6R4CoX2iRWde//xQ8kGpG5XOsjd/A+O
	 LP/ql+nJY3oehm+ZajL2EBMgSli8/Of17JlVE3KQBZGJpFnQCkjtYdlWLW1ZyAixmWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJ0EOdfl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71436606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJ0EOdfl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E4581F000D9;
	Thu, 17 Dec 2026 22:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797546623;
	bh=W2RmGkYOO53aaJbDP66JRK75M3hxbLAq4I5Q7Xiundg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HJ0EOdflCvy2Za/vmlLELvIpZFUvm9zvTkM1FlCr+Tbi/ncZ9Whb5ISnBlPSs8KQk
	 1ikZZgs2bJWVJYZIA7gkxMxy/0glORaOs8+il6hN4NwFwCAJQ9DWQVUv15iF9t3xZT
	 vCr5sD4ksVL53U/dfdDA1deLK1WnERvdlpbUEdBMqo0qg+tTgSiGK2J0vX6pqj2GV6
	 3SilQXiPH5ONYXsVmlmeBLt8sjvKDLM39xSJQoh0CRR720LKf0a0HHBEX3GYbeqh0x
	 6iGf4Fm6ckz76EC6ZcLE+5PEin0DRBrWxrx4x/Spue1LDaFBi4i2VC8VoNSZu6bUPh
	 BcDhXJuRgZBHg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] ksmbd: ignore the allocation size create context on a read-only share
Date: Thu, 17 Dec 2026 17:30:21 -0500
Message-ID: <20261217222946.990319-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121604-dispense-luckily-0277@gregkh>
References: <2026121604-dispense-luckily-0277@gregkh>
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
[ sashal: Adjusted context for the block-scoped alloc_size declaration in smb2_open(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/smb2pdu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index aec95c9990610..ab072cba944ef 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3725,7 +3725,8 @@ int smb2_open(struct ksmbd_work *work)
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

