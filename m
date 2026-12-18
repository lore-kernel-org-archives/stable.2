Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582660;
	b=d1qFpk4kQLx9G/rF2DRCOfVweuGzgYZAIiJoG5+piMV2HexdVJ8VM2EYDkBcPBvkDrB3
	 h+gj8hAFxv9cyYMO2+kwk+ndtE6LIKFe8Y4l61MoFPBAbhkdpgLXSeFhUxcajNTTOAv3i
	 tsbSjw2CZH05WaRrOvYDysutWRh/3Wm1TsNmlqj+W9oWfsXmOcZKqX0zdqaTEsTTjDJyd
	 yZxMjI6xjJdzx/HlTyuyQVCUBk4vhq0E4xtMWcfD0VkQRtAUqSS81t7sRQUFK1bU80HXr
	 9AFNn18nTD+eJvh+k40QSSqk1FrDLMKuhWbaHFItCVMHFDRRb5VEymoxN0rHk+Vgn/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=CwS11rmU7TKzpGBSjhX027EDD0g/i6Cz4qSAUo1uF08=;
	b=aO+1cmaFgeASkSfW6KEiyBQzKVLUyplcxin4JZizMI5ttwj0oAfIdfH/DTXNFfULu4jY
	 Ziqfn6x0Mn2JA5VMBOJiHfCMIlWNVTsCX+XwQGy1J7AMi6ztJICURDU7GJQA2l8LuSLar
	 CE3Cy3PnVS47s8fyUqrP7bBnFSbOAAy65AniReWFLRYzzHBRSjOh6hekL4y8bLvdUiTXg
	 VcD5LpmEmX6RASEel2Zcpv++GTZ2UGUzLqfUSgPyqR1rtwZFM6UGGi2IsjJZDYwMN6FxC
	 JDlvXjG1ny0HXhP3f6xM+CfmmxNMEy/zg1Pjy7TJb7NDdwTExV178hBZj0tHO6+jXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfOQfvwM;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203C2606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfOQfvwM
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so109707b3a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:31:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582659; x=1798187459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CwS11rmU7TKzpGBSjhX027EDD0g/i6Cz4qSAUo1uF08=;
        b=UfOQfvwMKNqBW+ljlhdqISuquA6qoKiO3a1xWx+FywM1uQG/HoeR1SJV5RYinE+ZNy
         zrlgmEcL5/jvsUaustkMcblymHG2O8fX4IV8f10UhYuvXsdrmku/LQePc4JgRpAqQ9va
         Dy3qo026IqUaDxcoyjPjKXzHpwWny1j50hQqMmDJXYd55ra/3R5HU835BYbEsYygbzPz
         LZluWbTrw5HQkYdwZIwJH37soj22Y4uP4RaUhAah4GpqWeZHZvQDM28oFnoZWuGUMakG
         fJ/vhngl9twfoXoP4ID5kTE/DXY1YU9J8JnI1I6/ouRDuU9wnN3diKA0FdaCF0D2oSyP
         YGLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582659; x=1798187459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CwS11rmU7TKzpGBSjhX027EDD0g/i6Cz4qSAUo1uF08=;
        b=josuR/jLa8PHBybjVEatOtMx9UEvdHYsWDasQ49hCsOW3tWRAsQY0TPyWx6bL11cFW
         +TpiP8dG8FhcQLCLtbnXtlW3aAe66yXd8tDjUMuwrjpzbEjU6jRHZJscq2q31vuZKYaS
         8sgZVzNYDzwnVpNHiyU2R0YXpiPKH2zKKWKU9oLUnzT3AnPXertbuLqyes7uRRgxQVJx
         eYj8sI2jcxsFq1mQGW/j/NNiQcRxd1b31oFD2iVRTqv2PzIGbdm9LR3L+JmiIPRvV+Iv
         F2whRahSNTGaTfnHpMlmCBsNYbrOfr0V0c9DpG57Qdjs09jaMoR+JADPEsI+el6DIJUH
         t+1A==
X-Forwarded-Encrypted: i=1; AL+hErFghoVt0WzHCizbdoBngGlmsJSk8VeKPFpqAmahLTCdKHHeewEO2kJTrtKYaCrINXsEa1gouvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOBYX3mAZsPM9SjTS3rmZkoxW3zcRZsj6DyWhLpRUBMIc90Gh7
	csqeRDDM/NvBX773V/3tHjcL891U1NraQZA13nAf9+UzSkpaeot3NWJP
X-Gm-Gg: AZFdTZe2x+QlbNySoNBvgwcJ/G0uxmQ8ZA7EpKHjVA2Wt0+sRS5XSVyxwDVZ102QSax
	AstiD8K3kz7Gf+KabVnGSn5tn5lcm1ac1/RiM6AJO9vZpg8vGQLisMYtXEo1Tq5q8OowTtvmqMv
	eVUhz6XIIKlLiDrQ/j1tC+tby73jbauYwbR2T7n+p4aIq/vodErUMv4HFOCMKq/l947qEBop+9q
	9Sh/k8v1O8j3k5HUkYa4J1Uc/IFO4LqjmsA1k0Zs4gR0Y602BL1x4lL4NBoA2XJ0Qt21NiZURTe
	viQf7F9//Q9I+Oo53uLkcLN6kmbGltVRQ/TC1Vn4iFoRvLUJLEDcXQXHFpmM7OhDWV6Kh4GH1gp
	b/De2AO+MPIu4MYoe7JTB0Lne19V09Lc4gqvpb//YkTv9VUlxiigtFT++Zrz0TQCdxBLiemEop8
	rKQ1JlmZ66NwWihEw5NQ9Mhlxw8APy6P+tjAhA2U0hXsK4T5vjZvUtyYZA5JnfCIVq3yZ6KOGds
	Yxle17Ht5ODL1UPcbtuxE6ZPXqW9LfY0pQNeTGeT1EdJIIyl/GVnNOK1CVBSqNh9kwrmsnpbjX7
	imzrppmfCYjJL8pDx2DmBV5xpAmrTSofPRowMEPxX3DK9WDaXC5OLyn1+HDuSVTp5pn0w1/7KpX
	DZirZ6hsraDBpS9GYW+Nlzk/bUnGm8WJy4KWed2g/Kyk1u/s=
X-Received: by 2002:a17:90b:4984:b0:3b8:6cd4:b060 with SMTP id 98e67ed59e1d1-3b98f6f4dabmr1310442a91.64.1797582659319;
        Fri, 18 Dec 2026 00:30:59 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm20085767a91.3.2026.12.18.00.30.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:30:58 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Fri, 18 Dec 2026 16:29:34 +0800
Message-ID: <20261218-binder-batch3-2-functional-v1-20261212-v3-1-512a2b726c6b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
References: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Rust Binder registers its filesystem as "binder", but sets s_magic to
RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
Consequently, statfs() and fstatfs() return an unexpected f_type for a
Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
recognize it.

Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
The source already includes linux/magic.h.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/rust_binder_internal.h | 2 --
 drivers/android/binder/rust_binderfs.c        | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/android/binder/rust_binder_internal.h b/drivers/android/binder/rust_binder_internal.h
index 50a50df14c77..6128cc61035d 100644
--- a/drivers/android/binder/rust_binder_internal.h
+++ b/drivers/android/binder/rust_binder_internal.h
@@ -14,8 +14,6 @@
 #ifndef _LINUX_RUST_BINDER_INTERNAL_H
 #define _LINUX_RUST_BINDER_INTERNAL_H
 
-#define RUST_BINDERFS_SUPER_MAGIC	0x6c6f6f71
-
 #include <linux/seq_file.h>
 #include <uapi/linux/android/binder.h>
 #include <uapi/linux/android/binderfs.h>
diff --git a/drivers/android/binder/rust_binderfs.c b/drivers/android/binder/rust_binderfs.c
index 5f020226720d..0e5db7bb7a28 100644
--- a/drivers/android/binder/rust_binderfs.c
+++ b/drivers/android/binder/rust_binderfs.c
@@ -668,7 +668,7 @@ static int binderfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	 */
 	sb->s_iflags &= ~SB_I_NODEV;
 	sb->s_iflags |= SB_I_NOEXEC;
-	sb->s_magic = RUST_BINDERFS_SUPER_MAGIC;
+	sb->s_magic = BINDERFS_SUPER_MAGIC;
 	sb->s_op = &binderfs_super_ops;
 	sb->s_time_gran = 1;
 

-- 
2.43.0

