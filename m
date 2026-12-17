Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545974;
	b=VI8HAy37tDRe3pWMWhI8fjFIUYkMSvRqSOLyXnXI6BDS+uMLdcikphflQVP7E2cGMRA9
	 jiaqZIL1CKVv4TaAoNq9Wkb1WsJvQKkM5IQlmubFjhCC6A5NROFbEsfUJwKoZ9dsINquT
	 11aSSiYuz5hz7xcV2vhvAuRwk+TIhCipOMMolXiRmJa5XpzZ/1JkFGbwuzRPgYJWSoVFq
	 Bfp68IxQzea5V9G3teds5dJsMvgNXQv7XaQzorU9Yl2rYpUdCjI8s/oVxGktun/yPSQig
	 WLtNfV+7zqK7LwTrB8UeV0Z2+y8R+E5cbhTPw7u80k3tpLRU7WmdeScUF7AjCEe3zHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=emtVT4gIzlUELUXUb5bHTJXoyg4hNk9X4SWxUt56Kms=;
	b=e12VnvluuKDWAp7ZghFTfZIUd1C8yirHf+eFOBnjrmuaV/KsvI8hyWIFr4zny5vJi1Gm
	 cv8RPRnA5sDC8Ex/bItKJ5gXU2EXp1bmjb9eJFQb/ZXhPH/KNziWdkrHvjzy5ZgrhRT66
	 aLW0PeNerbUcm8ncDbuwHH6TrLiIB8jKI0AmdwwjOtso5tZJ1VLiwx1vO0411pbD3pKVR
	 du09XlIacWcmHWlLpG8zGWzt8o8ogmszhqCT+HP17YMC6Xv+fyDiUh+o3aEilz8IclFY9
	 fQzrR/r/OBegRzyGLB+dvpRuuD7dD/xNhQOL/mtzUa69tmedONNEKlfIZO+FsLnJ6Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3FPXjok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27EB606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3FPXjok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6871A1F000DB;
	Thu, 17 Dec 2026 22:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797545973;
	bh=emtVT4gIzlUELUXUb5bHTJXoyg4hNk9X4SWxUt56Kms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j3FPXjoksY/yQcpZXsTtGNtF5nWN9o0rHr83Uny83iKaroPa2osgOT2P4MwhpfUzZ
	 LTsqLC2m9dafSCjzDCIwixRPaRNKabUsV+wNz/fSEltshEiZ90J8oxJ4wnNCPcMfAq
	 K6RZNQyC4qvdpbjwucqI/1R84FsZUanOZXxWhs8hrN3aSW1YL4MWerjaCNPDv/sRMT
	 Ii9IJWya856AUAeeoBNuQ0NXhqntYpleDkas8+uETgpZA+o9DyX4MPMIEHpS+aXvtm
	 lyoalhZXWS1QGvBd+EnWkzzApdNrMDlP2qIR7r0wVl3uzd877k9WfD1y8ZEOW2s0KH
	 vzAtZLC9oopUQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/3] ksmbd: preserve compression state in set basic info
Date: Thu, 17 Dec 2026 17:19:30 -0500
Message-ID: <20261217221920.955567-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217221920.955567-1-sashal@kernel.org>
References: <2026121653-unhinge-liable-0d73@gregkh>
 <20261217221920.955567-1-sashal@kernel.org>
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
index 77c105dd0296e..2e0f35e30934a 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -6500,6 +6500,8 @@ static int set_file_basic_info(struct ksmbd_file *fp,
 	struct file *filp;
 	struct inode *inode;
 	struct mnt_idmap *idmap;
+	__le32 attrs_mask = FILE_ATTRIBUTE_DIRECTORY_LE |
+		FILE_ATTRIBUTE_COMPRESSED_LE;
 	int rc = 0;
 
 	if (!(fp->daccess & FILE_WRITE_ATTRIBUTES_LE))
@@ -6542,8 +6544,9 @@ static int set_file_basic_info(struct ksmbd_file *fp,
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

