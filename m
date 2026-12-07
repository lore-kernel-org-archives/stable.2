Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618938;
	b=OAZjR41FW5rTVap0mV2/DefrTejbMa+zWDWMH/Pu9YAw4ezksmhn2HnBGCxUw1c7PAAm
	 WfzqENIqTDOC1+LDPHWAuh6gkG9+QFK9VdPWO+1CTKFry5tm2VLgnF5JX46lqeKzm70ym
	 caCjZ4uXjTHzmtBZvU+gIo1qiJKzdVcLou1WzFlB5i7EtZJpXpwiuDjV0SPJ5skZ726Ic
	 y1cSM4x1VKo+hnnxY2TCC8IvZK3AJPueqKHELH3XoRY3yhaw+SveeEFnVVXcXO3n7JTEH
	 AkFl0vmerNNZ/TwZQdsCPlasb51Eq+dK1HjXvw1TgggGPIdTd9eYtexNt+kdoTqCY5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/3y2G2MvXoTYBYBVI0bU1DxhZaTy2+WkZUONltJrwyo=;
	b=NEuEZwzxPXsKu/a7pcn6kV/PXR+eaR8AFeItOT1K3PoK4i6QH6PR7iOZCl0dxSRpll4Y
	 4MEz8giBu7T9nD5sE0YPpA1WIaaQOPW1OaadyZJas1u3+3r5ZUpT6qRMcDmZtE2xkK+3I
	 PG1XHxjQ421r4BCjZntTWjSBK6Gaar39lDGfZj0j1YUCvk7ZWHvpcHemTVXCiYN2Gw3Aj
	 SrzbO7MXflolYDwpI/ffaJN8Rxrjuniskqq3Bnab48BSD017cfh4YatymFjRDjFliOkR+
	 sbGcLRjyppf0mDnj10NyA6OhvdNcAazmZItL7044vGJQKiGs+6K/AF8dCOuCvsyu1zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=GnJPAsve;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02B0606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 04:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E02B0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=GnJPAsve
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-679aeeddc6bso2508324d50.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 20:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1796618937; x=1797223737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/3y2G2MvXoTYBYBVI0bU1DxhZaTy2+WkZUONltJrwyo=;
        b=GnJPAsve98qrmNsdwxCiqb3UHs+uzG39z/rzU2vPDNJS0znXftCrYcja8uOcMiBXKc
         rcfyK3PHZ4yJ97geGkHLqID4mI/i8MWNREjKwN15nyv9Pgv/Nmjwnunc4ADEaLJQVLVQ
         BbGkx/TQKIT+xC8OShMAvA6Ss9WOT3DA9wqoFvnruj6MWf/GW1ZenpFCbwOizcXPKFck
         2Hu6V38AVD5uvqRvhUPmM83XoZ09S1oJS2Mc4+RgDl8iurrxTfoFVmYPozuYeL6EGc4G
         VlYQEitGOLg7rZCVv1AerWQ+L2UfOyHLme//aPdGkXeW+6Ihh/mgDniu2ZBEWOgiBvOS
         9zVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618937; x=1797223737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/3y2G2MvXoTYBYBVI0bU1DxhZaTy2+WkZUONltJrwyo=;
        b=I162temyO7+9Rpyw8kNIXQNSh0qASWHsvHj+O/D+EfSHlpcXrhv1HOuOedu06duvVA
         ig0Ia/IyvQuBj4iJ677FbHYpdYWCc2mc+EeXOf8kwd3KuXI4CYtZCiK+aaOCO7ejW+S7
         mi5Pr665AymMvzj9UYujhB1j8YE1nObdnT/SxpkRkw+uityjvDoNWY0EpIai2RXHH+eF
         Bvbi2ZdzAWBGZw6pzOlqmFosKKUT05X0SxFuvzr+n7oUmNOzH1NNy7AXrj1oJDEIi+bf
         V9MA0afwdoH/WajcmTu3cRMois2ZviPPb0QD8EIbJdYZuIP0ltGZZkgG0oFOjFKDyPnM
         M2hA==
X-Forwarded-Encrypted: i=1; AL+hErE02Lkc7ku1qKnM9fiHVe+3+TD3t/bKFTVnkgvztrQCYqYrNlBPC/4HKkiXrLWBXexdZSbS3U4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlsr2+olCfAY06L3pf6W3D2jHnpDp68XoSKUyS1TLaGtoJNBnG
	etP6BEX1hHaK/b/Ka3/71c17BFPey1WQoIg1FnOOjVu0gXUdKjS4m0Kf4T+cz6fmXg==
X-Gm-Gg: AZFdTZdDkMbAqwX9I7xKH2HfYqqUdunsf/hcKyzQKxw5tglx0Ru6RVnKBlmkMFxnAJV
	y60PwXDU/3A17h7JdDt0fUPPDUDVFlwAxHy5TUTCwOGJYicRgyp9dEllLSaC0IG3WLDDrlo9Z4A
	ATxsM6XrQ15905K3AYUs7MUhflZFgxGeCsKCl0FmqkA8WtUds7oT0JUCS9F/xMWGJufa+pSaiVJ
	yOERib/m8Gd5GTRU21JZEbnLemHHg318DGn4CkniAzOgO3iKABaHBgJ9FqtTOhlY/u0VjvzpIV7
	LWF1JDbYN/4njZT3q2a2fWTSYWwgyJ0QNoeJZVsBndc3H1tqV7mdrE47RnPQwT3RNWQ4MBWGWSt
	wZmFAK8lMfTh/P9o7AY1sMGaloKvuowKoaFnSCq23W5WbeITI2pLmfuT7CtmnR7RZYF9hgXOjAQ
	kuvO3+fqQl4lwXeR8a8a38HvCiIGL4IIbdOejkugd4rZd645e+Q/2eT+f03Pc0jedws0q506a2X
	9kmn59PHA0K8RtZU+RxEqKs4KeCnFUXAocK1YR8/zDH69AUirA5V2LeoZghm+5PkTvoQDbXn4fu
	pgbq3k2YlhrD8aFx9A6DbcJcWIh+lxh5BmAlG7SUGY0IOSHZsvLmNK0bRGFpLjHHk+EJejiu
X-Received: by 2002:a05:690e:a47:b0:67d:eb6d:7451 with SMTP id 956f58d0204a3-67f6ec7ac55mr3600257d50.33.1796618937004;
        Sun, 06 Dec 2026 20:48:57 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2afc5sm4107583d50.19.2026.12.06.20.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:48:56 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>
Cc: Yuezhang Mo <yuezhang.mo@sony.com>,
	Ethan Ferguson <ethan.ferguson@zetier.com>,
	exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] exfat: do not change the volume label of a read-only mount
Date: Sun,  6 Dec 2026 23:48:45 -0500
Message-ID: <20261207044845.814798-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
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

Commit d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
added the FS_IOC_SETFSLABEL ioctl to exfat.

However, exfat_ioctl_set_volume_label() does not ask for write access
to the mount. As of now, the ioctl changes the label on disk when the
volume is mounted read-only, and when it is called through a read-only
bind mount.

The issue can be reproduced with:

    mkfs.exfat -L OLD /dev/vda
    mount -o ro /dev/vda /mnt
    xfs_io -r -c "label -s NEW" /mnt
    xfs_io -r -c "label" /mnt

The result is:

    label = "NEW"
    label = "NEW"

On xfs, the same commands give:

    label: Read-only file system
    label = "OLD"

This patch will call mnt_want_write_file() before the label is
written, as FAT_IOCTL_SET_ATTRIBUTES does.

Fixes: d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
Cc: stable@vger.kernel.org # v6.18
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
 fs/exfat/file.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 5b67bbf81186..a4e1ae686d91 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -632,9 +632,9 @@ static int exfat_ioctl_get_volume_label(struct super_block *sb, unsigned long ar
 	return 0;
 }
 
-static int exfat_ioctl_set_volume_label(struct super_block *sb,
-					unsigned long arg)
+static int exfat_ioctl_set_volume_label(struct file *file, unsigned long arg)
 {
+	struct super_block *sb = file_inode(file)->i_sb;
 	int ret = 0, lossy, label_len;
 	char label[FSLABEL_MAX] = {0};
 	struct exfat_uni_name uniname;
@@ -658,7 +658,13 @@ static int exfat_ioctl_set_volume_label(struct super_block *sb,
 
 	uniname.name_len = ret;
 
-	return exfat_write_volume_label(sb, &uniname);
+	ret = mnt_want_write_file(file);
+	if (ret)
+		return ret;
+
+	ret = exfat_write_volume_label(sb, &uniname);
+	mnt_drop_write_file(file);
+	return ret;
 }
 
 long exfat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
@@ -678,7 +684,7 @@ long exfat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 	case FS_IOC_GETFSLABEL:
 		return exfat_ioctl_get_volume_label(inode->i_sb, arg);
 	case FS_IOC_SETFSLABEL:
-		return exfat_ioctl_set_volume_label(inode->i_sb, arg);
+		return exfat_ioctl_set_volume_label(filp, arg);
 	default:
 		return -ENOTTY;
 	}

base-commit: bed2920b29eb46b884f8b8330e3e903a218ee672
-- 
2.53.0

