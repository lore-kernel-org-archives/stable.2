Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544936;
	b=CuTw2QKvSawFvo2zViUXWh4rBUM1txCf8J15QN+TjssnHkWfwolvqDxa5m5q8kRhQldy
	 wfIU7Q0vt8M1M3nx1kIi/uYEbTjbcCG2rIpJSfSNYuUDH5QSmuTLgo4ttRKMT5vP6cELT
	 eHDE1Pbkpilwjozq4RtkVCVzuQOtXbwFL18u9jVKO3vuAn1mkk5/VhBEoRa+QiW4boB31
	 6CwXMFQ3H42d4LGD03jmkiue0cb8iohGX16nrgOyCbG6ed79hMKqZmlJoO+XuOrWXQ+zl
	 zipFH6EWAnkUK/fuP8eBWZy2y2WYa9TVMrr5eiFDwZk1NPH1fnlRHcupb35j2sKhrBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4Z1pxPWMaquTQY8GVMsWU+y5TdW7nCZMt3zKa5eDoJ8=;
	b=M+8mhyrvlQUj9TGfN1CnsNBWNyXXMTP/zKwtUIee9Zih9Ca82o4g+ydsrR0ZUH55Nf8B
	 EgFJm4JK0a9TsX4wb6hNf9Yse6xW0S2CUaiDn0NzXfv8Y7Zzf/n6Y58G5UmWZd8EegHcx
	 ZzknbrbVc+wP4UsscThWyNapqAJMagIyVI4SySWybYEpRo1tqgzMZQAVLb+g90uRQdKEL
	 bkvIInKUBjTZ8jiqji3onU9LP0iS2CYviQRKM+rBt2cdHaTx3RKomwTFQSjSI/0UlnQrX
	 +E/EtkEh+R39OtHc7zsXH+A6hv0PPLc6KOBZ8JjfiyqZcNtCTU3cVYLZeUQRrUEbf3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H//yYtnR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7800E606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H//yYtnR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A1B81F000DD;
	Thu, 17 Dec 2026 22:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544936;
	bh=4Z1pxPWMaquTQY8GVMsWU+y5TdW7nCZMt3zKa5eDoJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H//yYtnRriitkg7eRhreQSSAMkJfb1vsHZp+ymVbDzMP5z2FsjRswnZtesW5jubBM
	 F6aHFjd3Vq2sFzNAy1Uzn+WnklmPzauRquIBIm3hrDmFlfMDd+bZYqPHhTB1FhG4Jx
	 PAToDhD+sSpw+W6mRkXUnxoYeUpTph6p3hZCb1EjVwfTDCHsuU94W7PjwpTvlxu7FH
	 raXBrTxj3by/cqaadPr4Suq79UfWKqknk7BqsGoUjWqkQMZ+ExlkeDUhLaFeAhYtn2
	 W9/ROVqcNirc+9Asr8kYg59U1X2j0za7t6jWq2wxy71HCv/QEq5NyncxXJucQ4zKqo
	 ARRb4tdEewBmw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: koraynilay <koray.fra@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] ksmbd: fix timestamp corruption on special values
Date: Thu, 17 Dec 2026 17:02:13 -0500
Message-ID: <20261217220141.863308-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217220141.863308-1-sashal@kernel.org>
References: <2026121651-boxing-ravioli-1507@gregkh>
 <20261217220141.863308-1-sashal@kernel.org>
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

From: koraynilay <koray.fra@gmail.com>

[ Upstream commit e803eb371559d64f337d3078d5e7749716b39160 ]

When a timestamp is being sent with "-1" or "-2" as its value because it
should be ignored, as specified in MS-FSCC 2.4.7 FileBasicInformation,
ksmbd would clobber it in both the xattr and on-disk value by setting it
to -1.

simple reproducer:

echo test > file.txt
smbclient //127.0.0.1/test -U user%pass -c "put file.txt repro.txt"
smbclient //127.0.0.1/test -U user%pass -c "allinfo repro.txt"
smbclient //127.0.0.1/test -U user%pass -c "setmode repro.txt +h"
stat repro.txt # the actual file on disk behind smb
smbclient //127.0.0.1/test -U user%pass -c "allinfo repro.txt"

which would show, respectively:

altname: REPRO~MQ.TXT
create_time:    Wed Nov 11 21:23:16 2026 UTC
access_time:    Wed Nov 11 21:23:16 2026 UTC
write_time:     Wed Nov 11 21:23:16 2026 UTC
change_time:    Wed Nov 11 21:23:16 2026 UTC
attributes: A (20)

  File: /tmp/repro.txt
[...]
Access: 1601-01-01 00:00:00.000000000 +0000
Modify: 2026-11-11 21:58:10.145349236 +0000
Change: 2026-11-11 21:58:10.206350216 +0000
 Birth: 2026-11-11 21:58:10.144349220 +0000

altname: REPRO~MQ.TXT
create_time:    Wed Dec 31 23:59:59 1969 UTC
access_time:    Mon Jan  1 00:00:04 1601 UTC
write_time:     Wed Nov 11 21:23:16 2026 UTC
change_time:    Wed Nov 11 21:23:16 2026 UTC
attributes: HA (22)

This patch also makes the smb2.timestamps.freeze-thaw test from
smbtorture pass.

Cc: stable@vger.kernel.org
Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Link: https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-fscc/16023025-8a78-492f-8b96-c873b042ac50
Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.3
Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/smb2pdu.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index da7b0a6ee29dd..6f00426f559b9 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -6572,6 +6572,7 @@ static int set_file_basic_info(struct ksmbd_file *fp,
 	struct mnt_idmap *idmap;
 	__le32 attrs_mask = FILE_ATTRIBUTE_DIRECTORY_LE |
 		FILE_ATTRIBUTE_COMPRESSED_LE;
+	s64 crtime, time;
 	int rc = 0;
 
 	if (!(fp->daccess & FILE_WRITE_ATTRIBUTES_LE))
@@ -6587,21 +6588,25 @@ static int set_file_basic_info(struct ksmbd_file *fp,
 	    (file_info->Attributes & FILE_ATTRIBUTE_TEMPORARY_LE))
 		return -EINVAL;
 
-	if (file_info->CreationTime)
-		fp->create_time = le64_to_cpu(file_info->CreationTime);
+	crtime = (s64)le64_to_cpu(file_info->CreationTime);
+	if (crtime > 0)
+		fp->create_time = crtime;
 
-	if (file_info->LastAccessTime) {
+	time = (s64)le64_to_cpu(file_info->LastAccessTime);
+	if (time > 0) {
 		attrs.ia_atime = ksmbd_NTtimeToUnix(file_info->LastAccessTime);
 		attrs.ia_valid |= (ATTR_ATIME | ATTR_ATIME_SET);
 	}
 
-	if (file_info->ChangeTime) {
-		fp->change_time = le64_to_cpu(file_info->ChangeTime);
+	time = (s64)le64_to_cpu(file_info->ChangeTime);
+	if (time > 0) {
+		fp->change_time = time;
 		inode_set_ctime_to_ts(inode,
 				ksmbd_NTtimeToUnix(file_info->ChangeTime));
 	}
 
-	if (file_info->LastWriteTime) {
+	time = (s64)le64_to_cpu(file_info->LastWriteTime);
+	if (time > 0) {
 		attrs.ia_mtime = ksmbd_NTtimeToUnix(file_info->LastWriteTime);
 		attrs.ia_valid |= (ATTR_MTIME | ATTR_MTIME_SET | ATTR_CTIME);
 	}
@@ -6620,7 +6625,7 @@ static int set_file_basic_info(struct ksmbd_file *fp,
 	}
 
 	if (test_share_config_flag(share, KSMBD_SHARE_FLAG_STORE_DOS_ATTRS) &&
-	    (file_info->CreationTime || file_info->Attributes)) {
+	    (crtime > 0 || file_info->Attributes)) {
 		struct xattr_dos_attrib da = {0};
 
 		da.version = 4;
-- 
2.53.0

