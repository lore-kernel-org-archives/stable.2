Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545626;
	b=URSiweJ3i9O6O9BOIksjYwBiEgTN1gC0j2eiZJjjUkq6yP0Ghp3Lakx6sdc7Zgs0mIxN
	 j7eDMHZSlC/mRcjZR+IptS5yuLSEIOwUqtaIsm0CedzPuitGO1e43qbWJxmdUcSqTj598
	 KqjsRWRjr+BBooivl1LSmtniDzW9JWnHazjNIgA7JFzhTO/vEDHrtDKwAx/6m8gpSTfti
	 HjkN6do6mOSSRh2T/jTn6nwySVS6mNXiTlNSbTxttbxgra4lRbrWo+Xk1jbY/ozDJ3MKN
	 XFsyDDwes1WVEzfbKHphNnEHVbTU33IZb7fWLtpdEpG26jicqDBFsEeabaW33r5N0xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4WM5eNDP1oNFP9D4016Me91EH5yUYwAikVc6Kg5mK2g=;
	b=YpE+uOVMxaEsNTA78YiqV61WJxe0BazFnW2E02GHWdsZqifCnhUhMWCX96oDc9EsKK5t
	 Q2xwsW32bNddqT2YqrKOxKcA1/GnS/wChIwrNwnRG5jKqcZ5HItNkmuTpe9j+iB8X0TR2
	 8gYIDEeX8UUKAsvyPn2IG1QdSMk6FYnZjRnSOkyjOBJVkz2Egv4k2mLWqbLLQWDfILwyP
	 SI/5nw2RmtGDC6nCiHW6/IrJBK91m90JarGWgmq+xmhmK/WvPCty+6GI+HLfHAaQ0BgNx
	 9hKIihnu69Alb/ZPFG2qllVRTfFUDpq/nmzatHfYMKrSuh4piMVydDrnF8OGjv/Aekw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etPBA87s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95612606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etPBA87s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D161F000DC;
	Thu, 17 Dec 2026 22:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797545626;
	bh=4WM5eNDP1oNFP9D4016Me91EH5yUYwAikVc6Kg5mK2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=etPBA87sAPdL+g5J8WYrqwbIwHPpfTMYEbi2B4enDrMVEVJZEV3fenci9xSWqki+4
	 xKF/ovDrpO8zhuYdLZGsvogOhWhB0tYWpYfHe8UxCdgz6ZVXrAGrAHjb8QaZ9CfBO+
	 mu8mtqHhfZeBfiluV2Id8qynW0aS1KkUiuI+HrXY5XRtf4QO1gCDyzhe7kp3PCI5GH
	 FXz+I13sNOKwy85QlpnG2pqcnJ+8pHmTVps5dza12ljqMbli/hIXc/X/VH8HarGB/Z
	 ewBIGIHeQzQKiuEj0ZM3pZaXWfj3Fk7yu1x52DJZnQfY4kxh7D+LJ+kyQWZnfkYMSQ
	 yKvXDttiyG/8w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/3] ksmbd: preserve compression state in set basic info
Date: Thu, 17 Dec 2026 17:13:42 -0500
Message-ID: <20261217221252.894281-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217221252.894281-1-sashal@kernel.org>
References: <2026121652-tapering-outward-7325@gregkh>
 <20261217221252.894281-1-sashal@kernel.org>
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

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit bea20b65163500b2192fa10933fbf3a7edd5044a ]

FILE_ATTRIBUTE_COMPRESSED is controlled by FSCTL_SET_COMPRESSION and should
not be set directly through FileBasicInformation.  Keep the existing
compression state when updating basic attributes and ignore the compressed
bit supplied by the client in the basic information request.

Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Stable-dep-of: e803eb371559 ("ksmbd: fix timestamp corruption on special values")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/smb2pdu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index fd4a043226463..c10089cf2f1a4 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -6528,6 +6528,8 @@ static int set_file_basic_info(struct ksmbd_file *fp,
 	struct file *filp;
 	struct inode *inode;
 	struct mnt_idmap *idmap;
+	__le32 attrs_mask = FILE_ATTRIBUTE_DIRECTORY_LE |
+		FILE_ATTRIBUTE_COMPRESSED_LE;
 	int rc = 0;
 
 	if (!(fp->daccess & FILE_WRITE_ATTRIBUTES_LE))
@@ -6570,8 +6572,9 @@ static int set_file_basic_info(struct ksmbd_file *fp,
 		}
 
 		if (!(S_ISDIR(inode->i_mode) && file_info->Attributes == FILE_ATTRIBUTE_NORMAL_LE))
-			fp->f_ci->m_fattr = file_info->Attributes |
-				(fp->f_ci->m_fattr & FILE_ATTRIBUTE_DIRECTORY_LE);
+			fp->f_ci->m_fattr =
+				(file_info->Attributes & ~FILE_ATTRIBUTE_COMPRESSED_LE) |
+				(fp->f_ci->m_fattr & attrs_mask);
 	}
 
 	if (test_share_config_flag(share, KSMBD_SHARE_FLAG_STORE_DOS_ATTRS) &&
-- 
2.53.0

