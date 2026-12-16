Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383579;
	b=yEh1aps6CUpVazribiNjZbhbR1uaYoKWtvCTgFyz/8+g5YITy8XfinYykg9K80eG0Od3
	 OocuZ5Tcv1dJIGfNPSatSnRf43tC6gLVgyh0UzGBYZE/dQ7viw4mLDLxSBter1uO48VJq
	 EFkqpS10PGslNqHXZ51oDXf3D3xy6PrL6/zQ6MijhDEQ1Im2DjfUv7SsTUNW+bocnIxsM
	 aLNwCSXOqZoHHyAJs6vcqyZsotnoMRwhSHPycEmkhY0JTqYsYZGiRxi9A9wCzuABaW+s4
	 MCpihuJi8fGSvfvBVGHrAjf4xUQa9TTeElO6RuXIk6ypTNh330m2Wp//f42M3ptrdyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/5pXurwhNQQLcQiB1zw5hyGGThkXGh6W5H8s/bWgr1A=;
	b=vtQsKXbn//VTNjmDCxXsvvBhJCPjs1xR8ePPvFOA5Q4xukXWwuoO3FW2XwFAkTd9GTbV
	 mppR1x7b13SLY59tlNPR7jfy7MrZvWtEqaeqnE6mDpqUrZKxX9PU15X1Pyylr3sq33YFr
	 IWpFy85fI2BwI2robOra4LwUVFaBzfsXCEyqbx6RcWQjdd6X6HXo6yIunpzGbDLj2Y94g
	 9r4JX2vT3jnjdYa6Dfcu7buCR9xyKqSFF6h17nRlZfv0qQdjC0XFgR65Cnkw9qEc+WfKa
	 yI1KAMcb0v6yf5PF2Gaul+OjRlcPmHR9SDV/vaf1aln6A+vfLYWwDDrYgUFgwrMVuvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwVfmOoL;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA28606A32D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA28606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwVfmOoL
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e62bd929acso705449b3a.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383578; x=1797988378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/5pXurwhNQQLcQiB1zw5hyGGThkXGh6W5H8s/bWgr1A=;
        b=dwVfmOoLPFX/CCB/maRIkuZ4nYcF3AAmHoPiuNctAxeVIqhd3KVJClenj/EMj7f5bN
         1V4VJx8IAChQwx5/UiAJvrkDJDSqsUQye5KmP3jqDP9WiCmj3ZNbdVr4aGzifRYz0Zth
         4a2kMgswwSGLvTncpwhDfrqISYTgx/fNcpsFfXHZo/07HWgO/2erhmz4RTlx9hJt6Tmt
         QWrZfZ3fpETRhNYCv8vfcM91Wk4Euqh3USsHgh9vsbwaKFGKm/D1eS6CIFfZ+WwxjqeG
         o10NtXbPoDTZn+vPzdrr2rTCJFZN5RlXfQd80LSKQKQpfe86RLruim56kZwrWo+2Geot
         tVTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383578; x=1797988378;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5pXurwhNQQLcQiB1zw5hyGGThkXGh6W5H8s/bWgr1A=;
        b=2Fd1ti1CmwUK6Jgpgl2nvKAVSWNd9egZJxYNh7yRY95XoEJjYqoIJX1InWBS7DZ6ML
         rbvZ8xcqfeTHRXtZvlQaFVjVhxCuzQdGmpkwSMJfNi3q1BUAN7Jr19+/C6v9SMi3mgzX
         AoXeoamfR0gljyT4IafRwbUHryKZhe8MT15YSFuQlGMVQc1PUSWx4oPPw0Tnft6vIIH+
         cB7EDah+91jZkINpyu/6FntDCUcDXCp1yb/WLbVREjdDQXaPD/1eOmh1AadWLX9wWk3/
         0hC0D2xqVlpKtybjrjONx2k/1IFRf/4SRrPMyhS9d9QoDsSycJoNzm9YXxiB2q7/3UIn
         dPpg==
X-Forwarded-Encrypted: i=1; AL+hErF4bzGqEbKFRB2NlA9fb1OM4ISjuZfeNV9VR5QUrlfkQDaEhA8aIFSJm45kw4W/OzCrgxSh428=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY8ztqyBn+qMNy1jHQEeQb9qj870GItgSXtts6IocdASQGwjO/
	sGXciOyqj8tLIrLvLJGP4ItjBAw2EjsL4PZq1aK/Dgfx3E1ucdwlx2Ez
X-Gm-Gg: AZFdTZdBTL6duSRn0uuY2jYR3Q87jv7SFmDnmQY/dicYnh3/j75r7lOwqF/Md438/7F
	y7Uo84g+sJaWzp4ZgYz4LNGAzCmjLtZmoRUoYRjqaaxaFIHWh/uuPh8V3Cw8/S/E3RuU/4Pbg8O
	DTKjeciVOufSlhXD9Wgf4s8ZKGUqAL5eUEPO7Wsi64x0J7psuHWJGTKLJBtWpx9YaJkoWJkvAIl
	1AjsLWmWEyWsEZpoAsp8TRWXy73WEuZEEurz7tqF3iLHhsZ1yacTN3mG2U8YllXN1msM61fEFXk
	1EDtVgEvtFFIepaHfdEVVjXiRdi7I8cqdWeQD9XyIw9YKOw/Bdo0+knIc8eWut5kmS9RVFF1NBc
	x5nf2S9efuREcpfDxRx7S9UHpkku13VDyQ2PIhy/mmBt9enueb8W2MlRRJxKeP0n9r9cUAKFFSm
	02Khj24jUsVWKw9cTW+lMbQtBXqvfMoZCdaRY7lAFHQFrIo+xGarT7hJLSHACidnWC/u8LGMkfQ
	QskqtOSQHlOpZ57LRrEqwsrKC82iHEAMQhRj8l6DrjfEink32K7kFPzgGVsWqdmylZ2Ri5Wtwqg
	2JRFjlscmtRgEd3u0HXpUjg7iyZw72BrDB7NxYxanUzE/X+nrQGN2wzPzIZUWLRvAaFNSW3HdDj
	4aMc579lZa+iXHTVYVvcFEFHNQLv8Mx392g==
X-Received: by 2002:a17:90b:4b0c:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b94c8e97bcmr320544a91.10.1797383577863;
        Tue, 15 Dec 2026 17:12:57 -0800 (PST)
Received: from hyunchul-PC01.tail461a24.ts.net ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm7922241a91.9.2026.12.15.17.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:57 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: preserve write bits when the read-only attribute is unchanged
Date: Wed, 16 Dec 2026 10:12:43 +0900
Message-ID: <20261216011243.1293773-1-hyc.lee@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Changing an unrelated DOS or NTFS file attribute such as the archive
bit can make a file with mode 0644 writable by everyone. ntfs_setxattr()
updates all three write bits whenever any file attribute changes.

Compare FILE_ATTR_READONLY in the old and new flags before replacing
ni->flags. Update the write bits only when FILE_ATTR_READONLY changes.

Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/ea.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 64c9f81b7c11..1349b988e8d6 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -967,12 +967,14 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
 		if (err)
 			goto out;
 
-		if (ni->flags != fattr) {
-			ni->flags = fattr;
+		if ((ni->flags ^ fattr) & FILE_ATTR_READONLY) {
 			if (fattr & FILE_ATTR_READONLY)
 				inode->i_mode &= ~0222;
 			else
 				inode->i_mode |= 0222;
+		}
+		if (ni->flags != fattr) {
+			ni->flags = fattr;
 			NInoSetFileNameDirty(ni);
 			mark_inode_dirty(inode);
 		}
-- 
2.43.0

