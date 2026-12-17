Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545975;
	b=nnuEMbzHO+PWi2fR7aqnANd90jUTmBxnjIObbmU2cqgu21vzD+5OIMPN7hMjZqk7UAPI
	 FRc0g+C+mQd2c58alSG3nhL4ITOSlkzDLCQ+MA7qFkmEF5WqN7wGEdpfBhf+YMRHhmw74
	 HldMQHxmoWPhRCgAYsVrPudg0QYwFZkkjDO+a/DJlZ8ib8qic7KvVD1U74KZRo6i2Fj97
	 0XsAzAzH/EVm5XQJzsNS3Y3X/k1kjaz5FVLcm9n41pSZy+T00QxyS/+pWgOQ8/XNz+e8z
	 Pst78bPBvLdrSARB+YbCgvAesv6ErfxnXXfLnO7iY9Gmdaqz1WPwaUMQwet42dN0rsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8uq248haKprGWx7turjy4ywJeJO1wU99DUhz7XkX1t4=;
	b=T+M4rDxJL2FKPc69Zk+5Cy6MIjQDy2wOELk5RWnwW0w3m7Gv6n/Y69rGxOac4HQhY4yV
	 HtZFb57MIv2FB95LfFY1+6201wHmYEGqnJTXE+YKIGwyOycpqKzCy5eAMJUKkaxHNYnSc
	 nTM1evcDI8jIj0kp6BY2WYq6Rxl2kln1fSRj7t5AMhc9RX3u2XhCR/CAtml54H7Zo+TTt
	 Aeq1hhFFguB1TqgKdpSIYxtiQnui01NMAFyNtFdhNNp0HkYs4lIBMhCnPM18om6I934wI
	 MNseGoF5u7xTZZ0Lu1p+3W8Z0ztQ93RnpsDKrwgw15/IyTtYYew0VfImAnsoAo4whRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WL4baipL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05960606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WL4baipL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD5B1F000DA;
	Thu, 17 Dec 2026 22:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797545974;
	bh=8uq248haKprGWx7turjy4ywJeJO1wU99DUhz7XkX1t4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WL4baipLwJi+jzS1Fu6KfvZX5xqhqhk+bgRpqWwb2rsAz8zwQj5SsU/gB2Ih5aiNM
	 Eq6XRadlGXAHoTfCPtZhVkLIygqe4Ih3a96KxqHTqRu/JUSNknF0US8lCxJviVJqG0
	 Tob+HG1gHFQz8wxEwes7IX3+9ytHi5LRnLi8+3atN1zpFflc4YmeMlYtwbNwkGu//2
	 rlrct2FVN1UxQerdfSpNrmuqfuYOstV/vV//m1U/4zlYWisUZY4z5I2ZrE1gE/G3cg
	 C+osA8/vYZ/IlaWkU64Ewj4kpzBYSqXNHqa2efECpV/QiBuUNryRM+/5TpNMtGVlGN
	 VetPwqHzdMP8w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: koraynilay <koray.fra@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/3] ksmbd: fix timestamp corruption on special values
Date: Thu, 17 Dec 2026 17:19:31 -0500
Message-ID: <20261217221920.955567-3-sashal@kernel.org>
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
index 2e0f35e30934a..4ec8eefdee39b 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -6502,6 +6502,7 @@ static int set_file_basic_info(struct ksmbd_file *fp,
 	struct mnt_idmap *idmap;
 	__le32 attrs_mask = FILE_ATTRIBUTE_DIRECTORY_LE |
 		FILE_ATTRIBUTE_COMPRESSED_LE;
+	s64 crtime, time;
 	int rc = 0;
 
 	if (!(fp->daccess & FILE_WRITE_ATTRIBUTES_LE))
@@ -6517,21 +6518,25 @@ static int set_file_basic_info(struct ksmbd_file *fp,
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
@@ -6550,7 +6555,7 @@ static int set_file_basic_info(struct ksmbd_file *fp,
 	}
 
 	if (test_share_config_flag(share, KSMBD_SHARE_FLAG_STORE_DOS_ATTRS) &&
-	    (file_info->CreationTime || file_info->Attributes)) {
+	    (crtime > 0 || file_info->Attributes)) {
 		struct xattr_dos_attrib da = {0};
 
 		da.version = 4;
-- 
2.53.0

