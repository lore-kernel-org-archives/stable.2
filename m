Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544935;
	b=IHykD0e/7SbqhXtHcUCqcR+/alKwgsejl54FA2njwztEc8sCdbJruaFYm9eE3N4iDaMD
	 +FewCC8dVEZZkcaY7CyEzSCwFo7pD0WV/YmwQ8ieRJpra/4WrjWvS7tNHNpdv3P5PLcj2
	 o6nmh/nD152RSXWHYsQs2aabHp0CfABvwgx1wdjSTugAHYe4Yc/ik9Laahq9IfB4pzvjU
	 nQOBuG2nkChb2qkf9MkIX6eFYv4nGxrPZ8Gsuhro2SILl/XZ5l11z1xV6JmsTNr79mBkn
	 b3lgSl9fN7FSNDFT7pARWaXxp5GdMEnpu2nPX+CHQ0HZ0ORBNf9YGm/2GFmihR5+xCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544935;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zONvGLBjUV8hiaaUcvUeXzRibALLKhkxIlo8CXv0suI=;
	b=QtvbNLe2lsOcNZXtw1ZwbVfF1bhQPmmf269TleoNRKjytEFbujQvqKdlzehnv9isx9V9
	 jbE8TJgNTIsFqSYJbUAs8ghHVzqDNm66z+gyx3ZmGMNvCgBEN0Mg47/mG/otbSKRcAkDR
	 gCmRheZKgaMHIVn12ieMbFvhXDCWQ8QzcOHWwkP1YiZrt31qUDjJkC3KVvy730Scp/icp
	 WTjMev5Gvgx63Tw0DXCRkuS6qJksb3tJ7Mo8FP8LDypPWkpQcGk6bjGs6g/OgJOWgj3Dz
	 p6yL5YfO1i0j/mPKNRqDMNnbs7cSmuruDCseskkDtGuEXcW2r6It8qf4ax68Mn+wVzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MUd+v/6x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D931B606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUd+v/6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4CEE1F000DA;
	Thu, 17 Dec 2026 22:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544935;
	bh=zONvGLBjUV8hiaaUcvUeXzRibALLKhkxIlo8CXv0suI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MUd+v/6xJxLMm4o+3+B/IvfTs2RyvoDxxfS82gT72amfKcTwAtBC2HZrxNBfCaRVp
	 +ol++JwUh+w5U9Z5wShlTZJg1A0mvLvnpXopb5hGUsn4WubDsh8ldlv1UIsDnGS7R5
	 5e+EDsvswD1Dz7WGZOam6sASpoTriVXW2617R8PE1F8/eut1gFdZdXmGfNl4tA0foE
	 gwgz8fHJ25mqsFldf3NGMSSgjhHHbKMMw+9PLVgD/iA9DanhBETdSHlJ8WH1o7Q3Hk
	 zoEhBNmpW+ymoGSxqAtKndfScQetinkqA/cQsnIqDeK3yTsjIN20ER1AHRFCjpOvzW
	 8bQ/C7c5tJ5rw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] ksmbd: preserve compression state in set basic info
Date: Thu, 17 Dec 2026 17:02:12 -0500
Message-ID: <20261217220141.863308-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121651-boxing-ravioli-1507@gregkh>
References: <2026121651-boxing-ravioli-1507@gregkh>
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
index 69a3338070db5..da7b0a6ee29dd 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -6570,6 +6570,8 @@ static int set_file_basic_info(struct ksmbd_file *fp,
 	struct file *filp;
 	struct inode *inode;
 	struct mnt_idmap *idmap;
+	__le32 attrs_mask = FILE_ATTRIBUTE_DIRECTORY_LE |
+		FILE_ATTRIBUTE_COMPRESSED_LE;
 	int rc = 0;
 
 	if (!(fp->daccess & FILE_WRITE_ATTRIBUTES_LE))
@@ -6612,8 +6614,9 @@ static int set_file_basic_info(struct ksmbd_file *fp,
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

