Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546352;
	b=eQxziTfE4R+lCzn0mJZaB0KIvbVUXLCBhTapEjOLTH4VNd1ui+vYq0+87ilfkVdE7/wB
	 TEhPw1wPgKC7JEyTfJNGinNlzChM+WwSLdZ2Obc2KRP3DZ+4DDOaUetQInSVEDoXoUZrB
	 XKMaNsUlYfTOENNwVldNfS7yMgzi5VWcHSHwxVelHiIH6zK5s3WofY4bA+WOenHvUeysC
	 ETsQOCy5GfSylm71GmbXquJYERB5AWQibrkxDycd/+pyZtSFv0PYjU4hm7afeekYbPscS
	 ytGp3Zf2Va4P1Vsbg2aR2K04lF+Homzaa4SnPGysiOqxEyKIZrEeDXSTIrg4E29K96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ae9a+VYar5EUrkaasPFzBh5UlH21+nT2Fw/CZDwGxKU=;
	b=2E9xkmzBmUnlWd4mETAhqOBgiTW+Prlm56lFyf3GCx4NX7A9LpL5NMPSYVUxYJdeY1wM
	 vveocc3YjtG1YFe/ZTQDUGUXeqWErUsCYDUAEpCcjd3FkJurJ/M8PFd2yKVOBE/ik9W5Q
	 FQhkzFE2YlyhVZkPyVZxIqgoQQoj/may1nzU4Eny2auQXL9nVK2DCoRWc/WY0PIUuYEE3
	 4TcCeE23N7P+KSVBG/CendLLBhGzGUGIovIXw0ZMUYNNZR7I5nRqF8RrMg06fG1pjKx32
	 s+qEnaCg6Cnww/DtARONDH4t/VbLqGmx6087C2JCoZEBqKbjDVQsNERj9r0Hov+gepg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnnAySZ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A95C606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnnAySZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ECBE1F000D9;
	Thu, 17 Dec 2026 22:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797546351;
	bh=Ae9a+VYar5EUrkaasPFzBh5UlH21+nT2Fw/CZDwGxKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FnnAySZ0Nlyx61V/U/Neli5/ZKsZQ9Nwwzr5MDfyiywz9FmOuBXi0+6yumhlZQCUK
	 3Q0PC0oZzUiCBLBfbf3D1eWM5xpKtCHt3GJiZXG+XfUG9IYiSS8TrYjkTO/WIzewtL
	 rRHG/O4GEwcQpjqROHjvFwjUYtDNkoSUtiuMkOY0lfzEEG+OIlDJt3qm91WldlxJBc
	 I+Ill9PPC6DvV+oWV6P5ZKG/fQ01rBodutFdvb4HnWiEEux9/EECPEgmpd4EyHYHfk
	 9hkCjllv02wn7vmiggQaNPtCFmlUZfQdOOelKK9t1Bk5iMhd+XynLPDmS4CsZN8DCf
	 rz/kbYg3qrKTg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: koraynilay <koray.fra@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ksmbd: fix timestamp corruption on special values
Date: Thu, 17 Dec 2026 17:25:50 -0500
Message-ID: <20261217222528.970629-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121654-gazing-rosy-6bd6@gregkh>
References: <2026121654-gazing-rosy-6bd6@gregkh>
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
[ sashal: Omitted the fp->change_time assignment because change time is read directly from the inode. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/smb2pdu.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 8501df4b0db54..144cb8005799d 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -6057,6 +6057,7 @@ static int set_file_basic_info(struct ksmbd_file *fp,
 	struct file *filp;
 	struct inode *inode;
 	struct user_namespace *user_ns;
+	s64 crtime, time;
 	int rc = 0;
 
 	if (!(fp->daccess & FILE_WRITE_ATTRIBUTES_LE))
@@ -6072,19 +6073,23 @@ static int set_file_basic_info(struct ksmbd_file *fp,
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
 
-	if (file_info->ChangeTime)
+	time = (s64)le64_to_cpu(file_info->ChangeTime);
+	if (time > 0)
 		inode_set_ctime_to_ts(inode,
 				ksmbd_NTtimeToUnix(file_info->ChangeTime));
 
-	if (file_info->LastWriteTime) {
+	time = (s64)le64_to_cpu(file_info->LastWriteTime);
+	if (time > 0) {
 		attrs.ia_mtime = ksmbd_NTtimeToUnix(file_info->LastWriteTime);
 		attrs.ia_valid |= (ATTR_MTIME | ATTR_MTIME_SET | ATTR_CTIME);
 	}
@@ -6102,7 +6107,7 @@ static int set_file_basic_info(struct ksmbd_file *fp,
 	}
 
 	if (test_share_config_flag(share, KSMBD_SHARE_FLAG_STORE_DOS_ATTRS) &&
-	    (file_info->CreationTime || file_info->Attributes)) {
+	    (crtime > 0 || file_info->Attributes)) {
 		struct xattr_dos_attrib da = {0};
 
 		da.version = 4;
-- 
2.53.0

