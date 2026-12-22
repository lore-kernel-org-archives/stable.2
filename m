Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906868;
	b=CgBTc7HHxQhl0aBIHbyVZkBEP7DrNS+6xwOE9kCHItkEnkLHh1o3b0pUQaDbPSeahKCp
	 FAl+AIIRLq2nAIa3/ETJIXDiXoKU2yJqQEwYT4izKr4hexUKRtMo8zc1NZuApIZubYf1f
	 uJ+PQJdtGf/+wOKaLpspVIDkEWBIUVjSIDZVRM6r9OXAy94d4zJdy0UEtEIvl2qlKr/82
	 IFf2MsDSs/GpSWFRdZCzCpAwFaMnUjmCWbWT2m1cazIXauNlE0sbJ3r7EpttmLFyt1OlA
	 lrdpeHEt9pa+Co2znZiodZdGNQIlHobhJIveJpMO7tUzlGl/EEkNeLYiAJiBl1muVlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=966z5AgaxYBOiReioA/YVh+TkpCX6NCEM69ZRzHUXBc=;
	b=3BMWCycH4HJipHm9tOzaWDy7lAuisz+58iWuzCUxGIw2Q8jjZW5xMznx/AiiOWMBu7OI
	 K+FkEPsrHFhMzuPiJJ6ZjxVHw67bc+gZZn/yaOZ7kK+U9mjFvEF6SQ01YJ3Bs32IeuLrW
	 JUMHEmCw9ipy1R/oWcqiNRbThKq7QFcNjdijcKhZ2o0aRl9aZ5v5zXLAUezVV8qxPlWNj
	 LcPSK1uUh08qq7M8Mw8TYzG0r/XuTpWeJg8Y/pms3/VM9v96suHmJ+yU7EdqThsPy9hnl
	 xFHT/2VjrPoOo99kO8VPx91nVx6fQ+ZzIrOTzwwgWkx3objekbmBGQMAjZnUoXTXt1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bygOZ7qa;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D36606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09D36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bygOZ7qa
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f738ca2b60so1931965ad.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 18:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906867; x=1798511667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=966z5AgaxYBOiReioA/YVh+TkpCX6NCEM69ZRzHUXBc=;
        b=bygOZ7qajPEIs/UFtaA2LrRwyw0dMGmgde4KsXjWdAIaOshJepaXKQfTihGwZ3dVmm
         2u85u3m5xpI4Gibe/oWkIBxSRBinPLsZ9QJdJWGGE+PL4Vlug2U0UDtBD486DTrUzC1E
         6c/KQwsLTmzJ/EC4P+ssgW06mSa+v0lhRKTKrsyhJie7MH/C8zqMNggxHbzRhuerDbZL
         a0Ngc+C3i/fYzqURWy8gnjmCclVJbCoRjTjULjKNmm0KszINavLsBjXRSFcq6I7AAzWn
         xQt94/CCueKjH5y2jMSXfGe8T3iB0l+N+LhwUmpwMgyN1ckRcn/fNpuFd9E60na+dpLQ
         XXFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906867; x=1798511667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=966z5AgaxYBOiReioA/YVh+TkpCX6NCEM69ZRzHUXBc=;
        b=BAUOCXNcrif7pMst3pxUzle5QB0KsQpHgPX9aIiY4D8tQUQLEVTYkuPbaXSXrj7Zqz
         uXbTdZoj3htPPz4TVgqhrTklB4borvl/G8paiO4HXy09wDFzXwvP61+4RTF3eNxxsIgW
         7tx93ACELv9bJOR1ovlQdW9TVXlRBR23Z8sqbYmg7wR7qRd0otO1CuCoyDlGwUTNf1TW
         /NBouhTrJnmP2CcgVIq8wuMVjVOqAicvVNBE8wOCXhEmkKfJcee0ElOtHY+knI+Faz8b
         3sgekcl3VD8cFJkfkIah1H9CIFfbwjp9CsFrO10LBJWv6TxOIQbuVo5nlTVpVq9YMtsq
         boRw==
X-Forwarded-Encrypted: i=1; AL+hErG10VjARaYkyGSi6TXyBbQWbeEitz/a+R8Fi0r+kOvQraN69uvIv6CDl2lSiP1PbeFT7vnYmE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOWDAyj4kWEkmbuDFSlUzzpGTy30tvEmX/eWwlJL7RUekTT4po
	y+qO22tWtbpBrBs/jKO46TChG7lkX2JkLuOS1RxpsEvBYsztzlTjTX5x
X-Gm-Gg: AZFdTZf1VBdIZa72qf7pMonJG+cZPPM1vcXU5NmoL+EULWu0DZBGV/rsIFu9kKCb/wO
	7n/JrdaEwYtWUwkeqld8Xl4/SPwB/TbMhaksiFcLQgetCOPu7MyMDGM/7T8Qoy7IqzKegaTaO1n
	VNyfBLY1lJo8trEbasXaGI36866CCLPYnODFU4bN85caM487u2ytnSidqEXlgGVVUdk7Glwf5Rb
	CLzobB9POcYcjLm4mBTrt7nCgsGyWS5sxs43uSaernwhoV6iTggoQv0sR6DZqF8a2dy/kO8CP4D
	ixjtdYCG2FXls9KurjyXPIlwN9ZtMZr/X0ZApUWc+91xg48bmlkEkvxbyhdTRXpoU3/hKAz8IoT
	0JtbOEaVhg8x8cnkjEY6Szd4eTTgPmiL2ezLdEUDkCd+93dG+EaVS3frTuIZpafB8Ado5pD7/gk
	nztc3TZFp0PUcC+skPtQueYYxwR4tm1nTCqD0OZNCOJv7VOgHeMA/+SorxI7B8IKyulMCtA7esl
	YMIsD13I/M1B71smGKzBVOem6QpNjmf3kH2IWWH+/62WH1tOl21+OZZrSWpDqgQOC3JhW6HYqsb
	+1D48M/7OD4uUpS5uZ3uNDfpIjKHU9eLkT3iZ2tqip1Z0ipwukvR2ie8+2rEudOZ/4dVGVli2W6
	x2D/WroWcvB5Rxlbj8O6q2/Mfs5X/mF4oOQtTMJAhQdsh3KwtZRI9hJTgjc1ORjjd5qKcpvihP6
	VP
X-Received: by 2002:a17:903:234e:b0:2f3:fc8e:25ba with SMTP id d9443c01a7336-2f7723f3afemr4143505ad.71.1797906867421;
        Mon, 21 Dec 2026 18:34:27 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50dc98sm56246305ad.42.2026.12.21.18.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:34:27 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/1] ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
Date: Tue, 22 Dec 2026 11:34:09 +0900
Message-ID: <20261222023409.496-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222023409.496-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222023409.496-1-sid753855@gmail.com>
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

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), which allows any authenticated SMB2 client to set
SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
context, even without negotiating POSIX extensions.

When posix_open is true, set_info_sec() applies the full 07777 mask
(including S_ISUID/S_ISGID/S_ISVTX) from NFS mode ACEs.  This should
only be allowed when POSIX extensions are genuinely active.

Thread the actual posix_ctxt from the POSIX extensions negotiation
through smb2_create_sd_buffer() to set_info_sec(), so the 07777 mask
is used only when the client has negotiated POSIX extensions.

For creates (type_check path), when a non-POSIX request carries NFS
mode ACEs, clear cf_posix_mode and mask the mode to 0777 instead of
returning -EOPNOTSUPP.  Returning an error after the inode has already
been created would leave an orphaned file with default permissions.
The SET_INFO path (type_check=false) keeps the existing -EOPNOTSUPP
behavior because it was an intentional guard from cb19d0ef4513.

Tested on ksmbd-for-next at kernel.org
(commit 14be9d75aaad ("ksmbd: do not overwrite a delivered ipc response")).

Cc: stable@vger.kernel.org
Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c | 7 ++++---
 fs/smb/server/smbacl.c  | 8 ++++++--
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955cc29..9a3f673200c 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4128,7 +4128,8 @@ static int smb2_creat(struct ksmbd_work *work,
 
 static int smb2_create_sd_buffer(struct ksmbd_work *work,
 				 struct smb2_create_req *req,
-				 const struct path *path)
+				 const struct path *path,
+				 bool posix_open)
 {
 	struct create_context *context;
 	struct smb_ntsd *pntsd;
@@ -4148,7 +4149,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work *work,
 	/* parse_sec_desc() refuses a length shorter than the SD header */
 	pntsd = smb2_context_data(context);
 	return set_info_sec(work->conn, work->tcon, path, pntsd,
-			    le32_to_cpu(context->DataLength), true, true, true);
+			    le32_to_cpu(context->DataLength), true, posix_open, true);
 }
 
 static int ksmbd_acls_fattr(struct smb_fattr *fattr,
@@ -5480,7 +5481,7 @@ int smb2_open(struct ksmbd_work *work)
 		if (posix_acl_rc)
 			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
 
-		rc = smb2_create_sd_buffer(work, req, &path);
+		rc = smb2_create_sd_buffer(work, req, &path, posix_ctxt);
 		if (rc && rc != -ENOENT)
 			goto err_out;
 
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e66..47ba692d31e 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1486,8 +1486,12 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		fattr.cf_mode = inode->i_mode;
 	}
 	if (fattr.cf_posix_mode && !posix_open) {
-		rc = -EOPNOTSUPP;
-		goto out;
+		if (!type_check) {
+			rc = -EOPNOTSUPP;
+			goto out;
+		}
+		fattr.cf_posix_mode = false;
+		fattr.cf_mode &= 0777;
 	}
 
 	/*
-- 
2.53.0

