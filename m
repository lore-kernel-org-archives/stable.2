Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638375;
	b=wPTwFzCL/mPX0e/DHg133FYPSEipKVkqc+qk73BXkNMPNWT7JU0Jb4XY8SfrQkOtWmJN
	 8ZG86qtFulnuAO0A1hSZ35CHYx/biCa3xUf1xCjTra4c86lk6AuHBZLAnTXUGxWRtt5Hg
	 TA7gqHvx0nmH/BtAeEp0VJ3iZPQq6tkoG14FZ+6E9/NYlMQXCCKn4iFs4KUx17hZ+zksc
	 U6iKGwTiDf7aSuNBYjgjEHEO0A/irdkpCCempoR3F9/hS7MgGSFvO3JLuOEGVqYiN9RFL
	 N5U/nc1nQ8A5S0f5OXDauiPa+8e22jNMEGcHDjbTn3RuTLH9d1bCR64/QGHlJT4ZdYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2hSz4zXPgrb3+uYRb91Zg9RJgU0kpBc28eMuHaPSVtk=;
	b=d3s9hL9IMH352Qg93RmSz8eIffWBdTU7pPKo0ahfRBk+t3KSLuFYsWAbh1Nnkr1w0kdD
	 F/GvGEp3tBjFuEcsC/jrJhk7k719L/gcWIs7GbbfYlguDKaPHbs8KKiOf8C2ksvCQ7Kva
	 0d3zU4/Tx51lpmGLqXgOvFHhehgJHcejmveCi/QL8QTHNMfBcRvjEnEE3E29pcm/k7KhB
	 zJCydbVxIKdnLdKL18Ct4cCVFVGIRscZ40JwwMJdBwe6FmqfalS+fSCanXUCVfb/FoTBl
	 CdbdXDsDREJygTRDaPWZr/NYDI+vLWWEBWic/V87s/P995Vin2LeTckWzMe8CRV9g/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHThKED8;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1A9606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 23:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA1A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHThKED8
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1794140f8f.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638373; x=1798243173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2hSz4zXPgrb3+uYRb91Zg9RJgU0kpBc28eMuHaPSVtk=;
        b=mHThKED8lKEz78X8CvJ/UMy+q/v+qk82Z6MQaQ5nTbNuD7hOmqWFxnrr80Htc3TW4o
         SElSdzhjCz6ejR6ug8oApEdNbuvFrdZTkgX6yKXbKtpVpqLgMUZDhEjQ8HwYE6DpvMfC
         n6mizM/ckgVzokQ1LMmNGpxYyUsqCzU+EyDXAh/Fv4SHhFcIOzoqABmCUGx8OpYC0PM3
         3qZgCTY5Rlx/2rz7qgf7JFAqQMkj6ANmNImH7bDKrcQcF7shk41R98o47Pm8NjA7dkGc
         pp+j5WL0zgzraMoDE/pNN3+qW48XWYQQxISax1BKVA8CJHC+j6mN4uFY9xZM+BST3xOf
         rJrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638373; x=1798243173;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2hSz4zXPgrb3+uYRb91Zg9RJgU0kpBc28eMuHaPSVtk=;
        b=mpWhhw5+eCmY03uXywD+zxZqzFzV0x4vjrCpy8qkslGITS6SX8/qfIiIPw7HCxaJ0Q
         D8pwwBjRpDLP9dzY9frGx39faJoK1YjRYQOSylehTcDC4oXvkSyRD+mmDKldM5+osZ+s
         3cbcPnfZwlnLS5B9Ww5HIPpp5jMfI0MGgfs7MBwz2JTjzXtH3sAJvwboUBPV4UUpTVWi
         n/Mlx8ubSVtXdYMnCSFbVaGJGkEfz4uj/oTIq6hGB0WxpDaTPZXJU4nksNeYSpXz8yeq
         iP2BLMNDJ5et0TanHV9sq3TwWPzWvgekoq/F1PjlQ4vPbZsVTq2nlB552TSY+hKafAWB
         Qj6Q==
X-Gm-Message-State: AB4q+uEFussD4sIXkAKTsCqPjHORvPUYoijnCcpGwpITkloIsF5yO6g3
	8DWMkTdMEgIFdeYAnR+1O74dy/n5dclvQoPKM/mu5e7uN4gOWmchAgYAOIyl8A==
X-Gm-Gg: AZFdTZdlspq91kHAgF00kvIofkTCxcwrnNb1JIPWf+570o/O2WlPSZdcDtJ5nAk639J
	BPYt4xNhxIG1x5hRiXpWHTHqnlzkoBo4sJPZ65WXOtOFg7CYGkZxa4HzH8x4oVgu+rhZ4+He/rU
	M93zSnduRQbYNrMp87VAodGl2Rd70PEXJAQZK5M2h6o6rXcKm4nC6O7EPby/hCmlIk4r1HTn28H
	+OvHz9VEF5UF/oJ0oG4AGu+d1qEIIsXTJTp5ODVHU7DDKnrBseAOvA6Kh2BixbbWN82bJDDAcEp
	jlqkLMEji5zx8VmreqCs7Escygjhb/y/ODS0ETlU3vvy7/yFP8wuxIGp7PWK49J7vL/q0Qan9ON
	PMV/O+/rOFjBZeGYkn8OZ42OEjvMN9ajCp/vJBvrlSdH9xb9YMGUC2BDMTWRP8whtiE2aH40RFw
	22n2ortQtHYuvEAwiRcqXdM14FqGcxkjPVl8F6/kbH4dsdj+Sc3CqijniyA+POxM+3hmEg7BE7O
	uvoBo4SxHBln4UrG4ddJZGeq9H3z1KWN3V5BmDfcYjEFnpGuASnFRjyGheYZ3F+RQXICFsOjkbw
	/7kXuhHZDlvGkOr7wnUACJPz2mOVSxpf2t2MjGDv2teAhQoX6y6FLhGEKmrFMG5OcVFdeqsQd9r
	crLnW2n5ggr/oSfkCoZ24piyLQEIhjLuIsFGjVSZYHm7h5oQCbPLmTYiB+LNJM1GwCgi8+fsVfU
	agE24tV9JwtHx39agkR1iICBQxPM1VSFmr5do+I8uRNQGMPrBUBfEy5Q+4nXQaIUpJEdykd2sWx
	B8=
X-Received: by 2002:a05:6000:2887:b0:4a7:9630:7b5c with SMTP id ffacd0b85a97d-4ec1fa549acmr12158066f8f.29.1797638373067;
        Fri, 18 Dec 2026 15:59:33 -0800 (PST)
Received: from wael-Vivobook-ASUSLaptop-M1502IA-M1502IA.. ([2c0f:f3a0:12c:c344:2215:e5ac:1715:304d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm49271f8f.8.2026.12.18.15.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:59:32 -0800 (PST)
From: Wael Hechmi <waelhechmi100@gmail.com>
To: waelhechmi100@gmail.com
Cc: stable@vger.kernel.org
Subject: [PATCH] most: configfs: reject link names that do not fit in mdev_link->name
Date: Sat, 19 Dec 2026 00:59:08 +0100
Message-Id: <20261218235908.52936-1-waelhechmi100@gmail.com>
X-Mailer: git-send-email 2.34.1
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

most_common_make_item() and most_snd_grp_make_item() copy the configfs
item name into the fixed 80-byte mdev_link->name buffer with strcpy().
The name comes straight from mkdir(2) and may be up to NAME_MAX (255)
characters long, and its length is never checked. Any name of 80
characters or more therefore overflows the buffer and corrupts the
following fields of struct mdev_link (device, channel, comp, ...).

With CONFIG_FORTIFY_SOURCE=y the overflow is caught at runtime and the
mkdir() call ends in a kernel BUG:

  # mkdir /sys/kernel/config/most_cdev/$(printf 'c%.0s' $(seq 80))
  strcpy: detected buffer overflow: 81 byte write of buffer size 80
  kernel BUG at lib/string_helpers.c:1044!
  Oops: invalid opcode: 0000 [#1]
  Call Trace:
   __fortify_panic+0xd/0xf
   most_common_make_item+0xe1/0xfc
   configfs_mkdir+0x126/0x264
   vfs_mkdir+0x73/0xb3
   filename_mkdirat+0x76/0xb2
   __x64_sys_mkdir+0x26/0x36
   do_syscall_64+0x6d/0x1ab

Reject names that do not fit with -ENAMETOOLONG before allocating
anything, and use strscpy() for the copy so the destination stays
bounded.

The other strcpy() calls in this file copy either short string literals
or input that has already been validated against a fixed list of
values, so they are left unchanged.

This bug was found and the fix was written with the help of an AI
coding assistant (Claude, by Anthropic), while reviewing the remaining
strcpy() users listed in KSPP issue #88. The assistant reproduced the
overflow under QEMU on x86_64 with a minimal kernel
(CONFIG_MOST_CDEV=y, CONFIG_FORTIFY_SOURCE=y) before and after the
change. I reviewed the change and re-ran the same reproducer myself:
without the patch, mkdir with an 80-character name triggers the BUG
above; with it, mkdir fails cleanly with -ENAMETOOLONG and shorter
names still work. The most_snd_grp_make_item() path is only
compile-tested.

Fixes: 2bfde348879a ("staging: most: add new file configfs.c")
Cc: stable@vger.kernel.org
Signed-off-by: Wael Hechmi <waelhechmi100@gmail.com>
---
 drivers/most/configfs.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/most/configfs.c b/drivers/most/configfs.c
index 8f5158d95..45012f285 100644
--- a/drivers/most/configfs.c
+++ b/drivers/most/configfs.c
@@ -426,6 +426,9 @@ static struct config_item *most_common_make_item(struct config_group *group,
 	struct mdev_link *mdev_link;
 	struct most_common *mc = to_most_common(group->cg_subsys);
 
+	if (strlen(name) >= MAX_STRING_SIZE)
+		return ERR_PTR(-ENAMETOOLONG);
+
 	mdev_link = kzalloc_obj(*mdev_link);
 	if (!mdev_link)
 		return ERR_PTR(-ENOMEM);
@@ -443,7 +446,7 @@ static struct config_item *most_common_make_item(struct config_group *group,
 		strcpy(mdev_link->comp, "net");
 	else if (!strcmp(group->cg_item.ci_namebuf, "most_video"))
 		strcpy(mdev_link->comp, "video");
-	strcpy(mdev_link->name, name);
+	strscpy(mdev_link->name, name);
 	return &mdev_link->item;
 }
 
@@ -526,13 +529,16 @@ static struct config_item *most_snd_grp_make_item(struct config_group *group,
 {
 	struct mdev_link *mdev_link;
 
+	if (strlen(name) >= MAX_STRING_SIZE)
+		return ERR_PTR(-ENAMETOOLONG);
+
 	mdev_link = kzalloc_obj(*mdev_link);
 	if (!mdev_link)
 		return ERR_PTR(-ENOMEM);
 
 	config_item_init_type_name(&mdev_link->item, name, &mdev_link_type);
 	mdev_link->create_link = false;
-	strcpy(mdev_link->name, name);
+	strscpy(mdev_link->name, name);
 	strcpy(mdev_link->comp, "sound");
 	return &mdev_link->item;
 }
-- 
2.34.1

