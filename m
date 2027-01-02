Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798865784;
	b=YsOl6DWdlLChaNV/J4KfWGqFINMhJgZw0CZXRajnSNxMZ4Ju0dnBukXCe97z2GEeyDeG
	 yEjLJxlGfGpFS+ZBGWs16AMl1A90d3CL5RHgWEPkOiEyAlYL2gl93b126r6N86xRWsyap
	 vYX6NiPL8XqIUxZezALb4xSxo71kU68cbjyoUbdQs87zeT43kbIHxzE6bUhqQQcYEE3eU
	 W119/Z9VB8bpr0d4UVn14lIMlfUZ94hnJL66Xy+FvZVX81W60wmTbOVFkTjikZ8t7rXVP
	 59fDuR8HoBdP3ExuMk37oOiwR8kiOh3YHARjizvSVjajGEfHsBA4D6WoZIJ1rtgfdVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798865784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jV0NYJE2Z4qg2q6bYjVCF4ZS+Ge8rTIv8u3Gn2KAg8M=;
	b=zV8mrnaPksr9sh8gXRgK9UE4opFWxS+G/SjXeUds245TyXDayyeNz7E/VLdPqzxYQZjr
	 qv4X6zE1hQMoAQbe2VwDFkVAdQ+B1tVkbvqOJw6DHB1IIl/uE9SWXkDCI5cThsM41JEXQ
	 NLjUsKzvtIWv8HX5iAJxSfmS8r717yyELbaML8+XP+nqvSyynuRh+vGtgOV61hRsfgR3z
	 ZyN2B0JKFpzcoLTDZoJTry6Zo89oMTxdT89wTQhEx7g9T1f0ZWwhnBLPxmaVJMHHQJydw
	 LyjVmA4RoznTA14olhkx6s/LRRL71Di/sbwYIr7KVMJ9tkNt1gzIKAYu1hghBgCX18Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f+6/g5e8";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9081B606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 04:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9081B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+6/g5e8
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so464468c88.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 20:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798865783; x=1799470583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jV0NYJE2Z4qg2q6bYjVCF4ZS+Ge8rTIv8u3Gn2KAg8M=;
        b=f+6/g5e8UDuP/YrQXZCsHK3y/VYWFu+mfv/D+DWrbhJ/RZjNaTeKDMoWLPWKx8qepY
         HPHWzVTFkrtiQIOuSaeCupbXyXC/tKgQOt9BkNfGt0vbQhV0L87b4TU7nQK8okQ9Q4uk
         ce02KRqnVODrH3/0wB+aMBny1jr3GwYJl69qQ4P9J9rV3dgA76+8M42uG8626h5E3uUW
         gkKP9OGuO9z33Lf+LBMcudaRhpKZyEVMlbx09V5/Pq9xOYeTblkLmMe9r/gcH/9Le0F5
         MJBpgdz+8Tf8PIH0tWzCcd1ZaIwHjsDg6QCA9e2rUL6Vc41O57qjHfYB1K03dOTH//yb
         qqMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798865783; x=1799470583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jV0NYJE2Z4qg2q6bYjVCF4ZS+Ge8rTIv8u3Gn2KAg8M=;
        b=wUtILCLj2nPaK3vln5c73XmWNWzilj/2bfyznT1+GdGIPJG8CnTFoGOVvS65n/Ze1q
         e7oaOQfsGiuShyMGG5sGyvwLg6DJiaGcjiW4C7SKUiRjLP41iGUsDx5UG28iqgV347Gp
         UgO9yoaalhZ8HVnuGDOK5L/mb3EGhfHAISUxFf27ETkV8qGLCAx1w/K5hrk/861aQIsR
         YJX0r60bemHAJfF55zlFuXt0ieNwyETd439L1RsC33qX4dOcEamkIGE7kFHD5B+KzNKJ
         ZrL/04d1/R431VLcb/73yKnPoCADHVZE4qBzYorGv+SMKkn2E2PN2ao1bdniv/IjkVdP
         v+GQ==
X-Forwarded-Encrypted: i=1; AL+hErEWsjGuyxacDe5F3ODEsLwNqC8kzi3rYEPbycc4X6PVALx3SO1fs5PM53S4JzK5go4ymcy0DII=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhgAyCVpJFWXvTv4OCV4GO4ZNe/7Eo/dmxKc6fxdCLwbdP7qQ2
	TJh9ajRkPDoWYjq6a40/6+ZmIG1/k5wo8R0cBQM06/OeTb1mmVU649nmjqGzhHGAykw=
X-Gm-Gg: AZFdTZcvZedD8u5AUVb0Kqq8svV8ltKs3OU1vYMdqjJzuH4aLYcK7DAQgZW3W0FM5ge
	UfUENNjxaVWHl6Sq/WtvmtCPAE9cXzzv1MmFW116iEEKMLzeAY8lrM+G+o6xkIWTEhu85Okeu3P
	ACvocw16lmo7Ts2ohSBB7SYn+Hx7iuHXo5kmBZQgi590HpCof6SpXFI5RuLdqA1NZau37afRVr2
	/m0dacmhd2fEdlhyOxd+zvL2w98KGGCCoySRQeiaJxwOkOwFybl9yF7RIlQ/7y3+i2u5jVCWjmR
	7lIj0Vg+Ehyg05xZXh6nztEfxBjGQejCZhsk8qTvAm9kXWfG5K99LQSgGAiaAxTHAkhoEaPctX1
	ZkEwGMEsX9aLG+shMKdLhd/awiVrCjpRZ+LHPkHqL9tIISEv+Az06CPbPS6eZSZf0rBxpeHspEr
	0sWtNh3ej/LpGvrbIsPKUruLTavG1EgIR/wRjwbSSwtOkA9J13yO+9/K4bILfS1log+L7UodiVg
	E9W0fX/lxUhleqNKMLcz3HPAxueE24O32Y7xOAh/ROl68gtuFpLvzX117ayFfZQ2qiQ5RCbOmFv
	zLcpqQzbokCW7Pjf4rwuVBeg4sAiCcjbmhwYG6UwBnoxLhg0foMwoPcidKJCiWn3DKKFyvUSVFF
	erXJmmy2/bHiAb/w4Cb44iFZA3qkk+UsRiHMKiTC7TgPbzyEtkZA=
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id 5a478bee46e88-38b27893b4fmr52623442eec.14.1798865782475;
        Fri, 01 Jan 2027 20:56:22 -0800 (PST)
Received: from DESKTOP-2E8F1OB ([2804:1830:35e:8200:2965:cbfb:57d0:4ce0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm88858511eec.8.2027.01.01.20.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 20:56:22 -0800 (PST)
From: Davy Felipe <davyfelipe34@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] hfsplus: release allocated blocks when extending a file fails
Date: Sat,  2 Jan 2027 01:56:01 -0300
Message-ID: <20270102045607.696-1-davyfelipe34@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

hfsplus_file_extend() reserves blocks in the allocation file before the
new extent is recorded anywhere. Three error paths return without
releasing them, so they stay marked as used and belong to no file, and
each further attempt to extend the file leaks more:

 - sb_issue_zeroout() fails on the new blocks.

 - hfsplus_add_extent() returns -EIO when the offset does not match the
   end of any extent in the record. Only -ENOSPC is handled.

 - On the insert_extent path, hfsplus_ext_write_extent_locked() fails
   while writing back the cached extent record.

Nothing refers to the new blocks in any of these cases, so free them
before returning the error.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
Signed-off-by: Davy Felipe <davyfelipe34@gmail.com>
---
Hi Slava,

you asked whether HFS+ needs the same fix as HFS. It does, and there is
one more path there, the zeroout one, which was added by commit
2cd282a1bc6b ("hfsplus: fix "unused node is not erased" error").

Tested on UML on top of mainline (4282ca8931bb), with temporary module
parameters forcing -EIO in place of each of the three calls, on a 100 MB
HFS+ image. For add_extent and write_extent, two files are extended in
turn and then removed. For zeroout, empty files are created until the
catalog file needs to grow, and then removed. Free blocks, starting from
24997:

                  add_extent   write_extent   zeroout
  without patch        23717          23717     20997
  with patch           24997          24997     24997

fsck.hfsplus reports an invalid free block count in all three cases
without the patch, and says that the volume is OK with it. Without
forced errors, the file test ends at 24997 both with and without the
patch.

I did not run xfstests, did not test on for-next and did not test with a
real failing disk. I used an AI assistant to help find, fix and test
this.

PS: I was supposed to be resting, but I couldn't stand the anxiety and
ended up doing this patch in the small hours of Saturday, Brazil time.
So much for the holiday. :)

Thanks,
Davy

 fs/hfsplus/extents.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
index 73c4107f8204..7a864187dd7a 100644
--- a/fs/hfsplus/extents.c
+++ b/fs/hfsplus/extents.c
@@ -590,7 +590,7 @@ int hfsplus_file_extend(struct inode *inode, bool zeroout)
 	if (zeroout) {
 		res = sb_issue_zeroout(sb, start, len, GFP_NOFS);
 		if (res)
-			goto out;
+			goto free_blocks;
 	}
 
 	hfs_dbg("ino %llu, start %u, len %u\n", inode->i_ino, start, len);
@@ -626,6 +626,8 @@ int hfsplus_file_extend(struct inode *inode, bool zeroout)
 		} else if (res == -ENOSPC)
 			goto insert_extent;
 	}
+	if (res)
+		goto free_blocks;
 out:
 	if (!res) {
 		hip->alloc_blocks += len;
@@ -642,7 +644,7 @@ int hfsplus_file_extend(struct inode *inode, bool zeroout)
 	hfs_dbg("insert new extent\n");
 	res = hfsplus_ext_write_extent_locked(inode);
 	if (res)
-		goto out;
+		goto free_blocks;
 
 	memset(hip->cached_extents, 0, sizeof(hfsplus_extent_rec));
 	hip->cached_extents[0].start_block = cpu_to_be32(start);
@@ -654,6 +656,10 @@ int hfsplus_file_extend(struct inode *inode, bool zeroout)
 
 	res = 0;
 	goto out;
+
+free_blocks:
+	hfsplus_block_free(sb, start, len);
+	goto out;
 }
 
 void hfsplus_file_truncate(struct inode *inode)

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0

