Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547021;
	b=TrPg8MhjMdj40n/m64tdwsWyhCN3aSOft3t0jqr7n0NLwHGAnbfozImZbbiRMER5opmn
	 y6rStcKy1N/IBA1GOoVYRjT4QZs5cTDOMWm18iVkLUjiTqfzMXtPMtfKhPEe6TpNYySm3
	 I77ctbBeG+7rp+0gB1N0sTyP0bQzaBaGYt9A3ELa5I2vV5s0UHHXRLIT4jrOcSBql5Feq
	 4KN2DGVtTLhhPRI2LwttAYiu6DTpGpvnShQhKn6LkIvQu6XV01M11G9iiCML52/Ee4KGi
	 LJipDBUsUpUsfZvBPeJXO/LS47GyY7MTW2aYIVpUrctsBgau0huVkRtnGS5k6hIVyeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mhi2aQu3bLVSiSfkt8iUvXLF4CNMlGbM30D1Pjg723o=;
	b=hZTuoZNmlAb7alWsRPhgn7kl30Xbv9I4AvrZe0prJB/I0XBCJ6AXopvli6bi+57cKXI1
	 0qgL3iRXxcTg97W6PR8p0l0DAffnFzZUGjvUsGF29c6Al6BxLteA8bYKNIGsrBj+r+HyU
	 NZNuPzKogomZYh1YSOIBnfsnTOBBuVmWHJqjRMtAVVfxUmN+VAEv21EcpVVcmj7vLhTDO
	 ZTGMYTl3xFH/dQr0DjVmWLXj3cNQ58/vQ6MKFYfgzD3W+/TExZjrctOZWMR2Y/SR8adkz
	 XXFCazVeGgkLXItcu3mUVCXWb4L1xMdLHcuXLjSx4wK4mJl9h7ZT6m/8oJYItNj44ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvewyVvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C388606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvewyVvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E9B1F000D9;
	Thu, 17 Dec 2026 22:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547020;
	bh=mhi2aQu3bLVSiSfkt8iUvXLF4CNMlGbM30D1Pjg723o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HvewyVviGH8EyJJ7JL3yYeVPOZt65awEYEJ3rVrvHaVc/0Dwym7ZB7LR4LZjeNfv+
	 FCp0FkmxZFoi8Ff1KT0b+I1u4cO5p6LuF7sLF0NakBS7QyDSSFPcFvA27CD9yqaPME
	 ljtSZzQBSPV1AnDaZdPa/UPvBeTGWVLGxaTdWeHsgUyOt1NtXhgMX/BxNbXVvj3+R5
	 KS1ST6KOlZI0EDksI/MqWtdoD9gFYsV9zQGY9pTyVvOWW8x5/PPoiipICOK2UEjXmM
	 B+yNTT3Y9FA2WFMJceF9rvjSIWPvVLV9T9Z4f37KkZMup8kNJpguO7zwN8Rrn4h0Jr
	 Qix5lLB1HwFyQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ksmbd: ignore the allocation size create context on a read-only share
Date: Thu, 17 Dec 2026 17:36:58 -0500
Message-ID: <20261217223621.1004590-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121605-married-distort-3b4a@gregkh>
References: <2026121605-married-distort-3b4a@gregkh>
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
index 8501df4b0db54..f860cf99a7bda 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3473,7 +3473,8 @@ int smb2_open(struct ksmbd_work *work)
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

