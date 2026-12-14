Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267791;
	b=jkZWN5xASGgIStzi1hRPXMaDksBqjLLBKZG5gQq/19gdZ+wPA13G2mz6yTtPv/kjsv+W
	 a5pUwOeTgQflRMVoe63AoTGNrbuZVHD8TLn5ghQFq8vufatR1aLD+cXzK58gN9jdwoZh9
	 XgP923+koPUKdY/wZNFmHDOoRiRhwtGmLcVF/ZQoAlWZC3xtg0BaNFCC432FuHtJ7nxRN
	 zCqbjt135bUGxV+TwRj2Hp4HCUuRJ9VEQHQOk7nv6VXHQj+eVstSjRx0QNxyufUM5LHLV
	 /i94l4pzpQwK9bBwmFrVkOZ6Y6euktSbEWaZVoV8OpB4QeEVkzlnDkcY1zLSHlY37BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eVVIMi1OP7TrA9VP04Fu0obU3zh4RybT7HOo/ovzYHk=;
	b=apuT6Jlgnsqbr60n4oQQP84ZDfI2fJ/Asm1tqkoqG4qIGwa6JEqP/FLdo2TlYucDE7Ms
	 dva6nrLOIoFXF6OpYzLcE6rJB81UZWqpJEqouMI9Wq8QM3WU445qa+PxTeTcAZk4TmG03
	 qUGdod2U1Yda3Ikf7y1N5mCIljkfvRzp/uPaDTkKmk9P+CgvJWmPNYEm6LrMen0muwEYr
	 UzTfjjQf57UAYS1d2wJ9Fb0FE6B1sbjP7gywK+XGVxUXfPolUF6mA7EnB3hR4B2LC4bT9
	 dXHOZNG//slNLG1rauwo6k7dvB1HwJSghLOJPr+BQrCWVvJ4djsczAmICHadjYQ+Jeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0VckHo9;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B065606A334
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B065606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0VckHo9
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f19b5ddf98so149564e0c.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267790; x=1797872590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eVVIMi1OP7TrA9VP04Fu0obU3zh4RybT7HOo/ovzYHk=;
        b=s0VckHo9WvqGccmjiVcbxcvoOb0cSJeF9D6dpta9fJaYRJVAVFI3Oj2cccGmcm9Slz
         zZUkQvZemRfIxcuh30IWZXdpnIj4ipEDGY0QTeCAbzqFGofvnyRPqPS0OydVWTIdsD6i
         mi6V+K7Wdub/HYnMDFEltR4rHn5cFKB1483VID9zI+zkQhRm+gSPcwYEUakJEXQR+OzT
         YlZeoxwJvdlxWV8Gyady4KZNxNsXOPC21lfhKDJrfik1oX2Lc9FgttFWG3V9uh0o0HFD
         PO31Pk9j/+1IzJsAaZN0lRLJz0qOhpoX4ajx8v/yEuVzpfMMzxez3wXJnyxS4pkEHpUK
         Nckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267790; x=1797872590;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eVVIMi1OP7TrA9VP04Fu0obU3zh4RybT7HOo/ovzYHk=;
        b=rTYDGgbTnaoqEeQl/7f25aEYDgXqlKeRrtn6ZDS6OMWb+/CtvMYkq8g+b0QIsJcMAw
         eTfUju19mw4vu3yT6fr/faNL4V+nVLT2BtKiqMWDCLys+4Gk0DDZy9jEfs1g1oSlgqnH
         J41+/lVjBn6l91ovZxjMxGVdOVuXfCk+Uf++Kcr2tbBsZvMFO+8p9hDjxhnXtYu/kxEK
         js0krmA3gqwlIQJallkpGJq/BatDWnYd/RWdeDKqjK/VSQzxttrfI5Xej9Az1xzzQXxI
         flfUm1mAaZU89klw/UszVsduiv06jS6e4xNF5cUGtAUtOwW0SjxSwzvobuNmJk2T+3YX
         hVgg==
X-Forwarded-Encrypted: i=1; AL+hErEkZ+nhfhpeDPYW7aR7SCjvcN3DiZ5NllICEpJ+FtcDZSaYKdzJOkUhgBiOs3Ls4BIOgg26I9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4QgXdt6rhinF8T0mxC2MAk0tbYPQG1pn1qFwVapmN/xPj6mhN
	WHha4ROIkQu0K12qK9i9JywtMcB/rnoBiEBwL8UOtaibs8qIL0hbGDAJ
X-Gm-Gg: AZFdTZedFC0EXJNIFllWbmGCv3Gt9blCb7TFsJXaG2ckrn+L/BG24RE4ak/I2X2BeAT
	bPRIfX42RD8lfVjMOzpiKqZ/F03QNZWuY69Jye0QQjoMlvNwzhwTrlTf/aZedJa1pHlTr9x8MCd
	z0RnCZQD3ojcI7ME+durQaCLBx5FqrrM0GcbhHVoxzco300TTHWEzsy3d7eHCoDSWVpqdt65eXa
	xtgNtnB7XJaZvM3BwMnaGEC8sc3HK8a6YA0OL8Fop5U4FGfqBzTF3w0gz9n8D67iShX2LscnoYh
	KmXQXqxONiY6/6n9/GHLLwIdNUkumDZnzmMGcu0+7r9ZGL4AA51VGidObeEJRpN6d/xPIJZvEem
	+PM/C3utlqnyxdYDIyKidHSbhOzuFQDRSqZxFSRcln+LgGJUGQM7ticxjJZ9z5jJjVxoLL40OnH
	atXcuEFpaV6BgMUESr25UG6eEd5Dwfh3UqQyfmQao+ETQGt4tcYPPbm6n9TD6Q3xC/7YlnTHM/C
	mIHu++/L4xXrVYnMfsgpmB0bAPf1pSUn0lt+SAMyRU0Z4TrIDQgUlSRGYI8SqLtQZ9E9z6uKSTp
	QFUw3ks9jilqBjduZnrEDf0xfO8Fcy1sd5k=
X-Received: by 2002:a05:6122:630d:20b0:5f0:42dd:c464 with SMTP id 71dfb90a1353d-5f19ee60b7emr227753e0c.2.1797267789075;
        Mon, 14 Dec 2026 09:03:09 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id a1e0cc1a2514c-9a147993861sm2264120241.4.2026.12.14.09.03.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:03:08 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Gao Xiang" <xiang@kernel.org>, "Chao Yu" <chao@kernel.org>
Cc: "Yue Hu" <zbestahu@gmail.com>, "Jingbo Xu" <jefflexu@163.com>,
 "Sandeep Dhavale" <dhavale@google.com>, "Hongbo Li" <hongbohbli@tencent.com>,
 "Chunhai Guo" <guochunhai@vivo.com>, <linux-erofs@lists.ozlabs.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH] erofs: keep the current DAX mode on remount
Date: Mon, 14 Dec 2026 10:48:20 -0500
Message-ID: <20261214154820.44712be10df586d7@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remounting an EROFS filesystem with dax=always on a device without DAX
support makes reads of uncompressed, non-inline regular files that were
not yet cached fail with -EOPNOTSUPP, and their mmap faults raise SIGBUS.
mount(8) does this when it reapplies dax=always from /etc/fstab after the
initial mount turned DAX off. erofs_fc_reconfigure() copies new_sbi->opt
into sbi->opt without the mount-time DAX checks (a DAX-capable device, a
block size equal to PAGE_SIZE and no inode_share), so DAX_ALWAYS is set
even when sbi->dif0.dax_dev is NULL. Keep the mounted DAX mode on remount
and log an info message when a remount asks to change it, as is already
done for domain_id.

Fixes: 06252e9ce05b ("erofs: dax support for non-tailpacking regular file")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested on v7.4-rc7 in arm64 QEMU with an fstab dax=always remount
through mount(8), remount,dax=always, remount,dax=never, remount,ro,
nouser_xattr and a file-backed mount. Applies to erofs/dev and linux-next.
A minimal reproducer is available privately to maintainers on request.
 fs/erofs/super.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index e550d00bc..178a608ba 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -917,6 +917,16 @@ static int erofs_fc_reconfigure(struct fs_context *fc)
 	if (new_sbi->domain_id)
 		erofs_info(sb, "ignoring reconfiguration for domain_id.");
 
+	/* The DAX mode is decided when the filesystem is mounted. */
+	if ((new_sbi->opt.mount_opt ^ sbi->opt.mount_opt) &
+	    (EROFS_MOUNT_DAX_ALWAYS | EROFS_MOUNT_DAX_NEVER)) {
+		erofs_info(sb, "ignoring reconfiguration for dax.");
+		new_sbi->opt.mount_opt &= ~(EROFS_MOUNT_DAX_ALWAYS |
+					    EROFS_MOUNT_DAX_NEVER);
+		new_sbi->opt.mount_opt |= sbi->opt.mount_opt &
+			(EROFS_MOUNT_DAX_ALWAYS | EROFS_MOUNT_DAX_NEVER);
+	}
+
 	if (test_opt(&new_sbi->opt, POSIX_ACL))
 		fc->sb_flags |= SB_POSIXACL;
 	else
-- 
2.53.0

