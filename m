Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012915;
	b=XHZ6G9UJlw2semqmRbxzjRnwSTuadbmkJ9JFiL0eKWrpq7+B9fbngticC4v2viiA/L8H
	 yBHVMbEtV0fxtbmuS7e+KoOc5cArRxofdyJLDmZZYNc+8+KMPNGF0W/bWnMcCa99FGPd+
	 gbN9LuCKUFTu8moRocfhSOwkl0usQLphF6Ks6ZuHfn5Dcs4je3mYeV6xO/dW2LKieTlcb
	 rx/Bn0ph8OWqrN4axEha18DdlrMsMGd0QXa0h5uewqUPp5K+xR/vv0qiQTrbOooTvQYb0
	 yGjzN3G3xrXgWa7PYTilUhRrQJNDCA9pysBKGrnWnm7IP0fm7AtIK+8WY41YU0u+yUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8XNae21dH+QNL8VOry9JvO9s/QNObDlaY5MDivRJQGw=;
	b=wl1XexD3aQlt5JY2A9b+PEjYJfEhVhAmlQkP/eROlYg8MZ2BViAmEyZhOCss/Qrvabnr
	 FO7OEmFlxaFcuFtZ5Rcl5oZy6zgD9s7x6QCdCrHaIG75FymTBg+/6sbbEougbg13kbNR0
	 Iua+3BUwCKXwXs282DKvgoXmibUaMhJtfLcgZvS08zcVrsd8Jl6ZZ9Qad5ybamW9gLpI4
	 QNfcfb6k4YdJqs/LhbBevLkm/5wdEhBr3Tpv4OmsmWyCIpvxUG11NUCQHx/z02ckLLrRw
	 9qSlysvMew/xHti4s6dfC1Dz+OMTPFdUB5NsjzzcsNqwNZmSCNJIu04we9kn9diV+Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tDj36yoW;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1479606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 08:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1479606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tDj36yoW
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so2020954c88.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 00:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798012914; x=1798617714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8XNae21dH+QNL8VOry9JvO9s/QNObDlaY5MDivRJQGw=;
        b=tDj36yoWSirWWwzx1OcKopH1Rx6Pt9jAI01+NJj0WWSdTgjLnWP389EhALE48LaRa3
         SLvomg98jAqAbVmYbXv904oqxCizAa4RFjXyhNwhUA2KvML+fi8ierqHlOK2izK0EgL3
         7Jz2cSHwyeOtn8eHH6EmN5dUeCoinKNLZAzIPQvyrwuv9q+cGAmTrV4BDeBLpqT993tC
         L0KlRF/Is8ySE9GijjVivMw4kMRUR5OX4jl5Bc6X9OPE3qN28+D3C1d3yNdNdukqD90c
         rGZAVSTdoqJve30hkFtSkey70OeSQ4K+gj80jq31siRoA47tkY6QLqrS3D3f+ERrEztJ
         5rIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012914; x=1798617714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8XNae21dH+QNL8VOry9JvO9s/QNObDlaY5MDivRJQGw=;
        b=ubQRV3Qttxwbt7GqHLqBKOkEtcmYvR4ieJnt5nC2rSi0AO01LZ/l8KY98yzcPgrgPD
         WXNFKiG/JgjcxiGClmCTOp88yG3mWCFQChIbtkcJU2CNbqaaT3/fXlhTu3tspCU8ivEq
         pVIcic3+lcPjXAkzop2l4s/lpSBeoyF7TdbEea5e/mKDONKs/UtiXW6GAUg8gVUW1Xbd
         oEx+nq2G7n+C2iUIff/yGsmWNakqeqZ7jaNuq08LSax74uO2h5jCQrcvkuvaFh2qSR7s
         LQVsTBXW6SLk1QT5oKdsDRyUnSsM7Fk0rgwR5LW2i9a7M6t/f/0wd7Oavx7bjh3binBo
         efnQ==
X-Forwarded-Encrypted: i=1; AL+hErGLbMWDj0z1txqXqBM0pEFyoccAlFRPbXstr8VFQEd7Q3k9dfmC4vRRGGXXfx7KuRkyaML8jp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnzL8uqX0Zl1VGDJXPKMPEBuc3NMQc8iEGPkzL1B5iLhH5zWTv
	lrYnQVuo9bO5lFq/S+Ol5qoHm/3GAVb+fKk/mxGFu456yKH6d10kymc4R7UsMbtiThU=
X-Gm-Gg: AZFdTZdJAeZpe6pa90phiYYFTlvyWfUNiqYn7oxXhS08Aj6sCBq9vpSaiU37I1la15h
	DiSUuiTsZ0KHu0RWlVPCB1QalMQVyFb9zDkFC6D/S2TPoo1Yosru/J2k/vVgBrpenmd+92g/Vih
	5kZhmmpK5eLKTS4comZMTtaVBGF6vTeohTq+DUt6rt0TzyDhHTyd1HAEjTln2tq0LTadeRA9yjZ
	fjDbxTkw0vTRDh/fp4Jk/uh/tAPPW0gknppbYE29d/IanOT+RVZUXYU4xU2Kkrg633cKTWAgVk6
	Z+oRLetNyP5YBoJGFAjlSIEPj+uvX7UTZiJdMzoXXGbzQCjVyJr+MljJ9IOBtrx+0AF4SaO3107
	TUF3it/xZ+Uem6aJtWmdYg16eLf5mYCiFHtRKyn+8cIIEwGnvFJoqGGr/+XwNtGssRLKbsr71yn
	bWa6pEONKhr7+oJfWU4e5/GKtAPuPYQ2u1InsoOexfM6yX3V6YVO1Tc/GQT+gthCJYIDQwYDCN/
	nQgkHCTf8Ibgw3OjZ8inGCZW2OkFpGu+7txaQMAyv9Q2jI8PNYEc/gfjcrreHcCNnaKCcnhthjJ
	FMGmDk3jQh2srlkhYoDpEPLKV1yjptJj9sypuFJmESIJrJMb4TDuE/s1WLaaLTdx9ptCTgmcvpo
	NjHLJhHsmt/a8KyLFUn7QBkw=
X-Received: by 2002:a05:701b:4519:10b0:1c6:f29b:c3c with SMTP id a92af1059eb24-1c9b731bc18mr4159549c88.14.1798012913972;
        Wed, 23 Dec 2026 00:01:53 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm38210115c88.9.2026.12.23.00.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:01:53 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] ksmbd: keep the file position when clearing sparse
Date: Wed, 23 Dec 2026 17:01:35 +0900
Message-ID: <20261223080136.18925-2-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223080136.18925-1-choam2426@78researchlab.com>
References: <20261223080136.18925-1-choam2426@78researchlab.com>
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

ksmbd_vfs_zero_holes() looks up the holes of the file with vfs_llseek()
on the struct file of the handle, and vfs_llseek() moves f_pos. ksmbd
uses f_pos as the CurrentByteOffset of the handle: READ and WRITE leave
it after the data they transfer, FilePositionInformation sets it, and
FilePositionInformation and FileAllInformation report it. So clearing
the sparse attribute moves the position the client sees. Afterwards,
FilePositionInformation reports the file size instead of the position
set before, both for a file with a hole and for a file without holes.

The following change refuses the request for an open without
FILE_WRITE_DATA once a hole is found. Left where the lookup stopped,
f_pos would then show that hole's offset through
FilePositionInformation to an open for FILE_WRITE_ATTRIBUTES only,
which FSCTL_QUERY_ALLOCATED_RANGES refuses.

Save f_pos before the first lookup and restore it on every exit.

This patch was written and tested with the help of an AI assistant.

Fixes: 25e414db7033 ("ksmbd: report holes in allocated range queries")
Cc: stable@vger.kernel.org # 7.3+
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
New in v2, after Sashiko's review of v1:
https://lore.kernel.org/linux-cifs/sashiko-outbox-285232@kernel.org/

Tested in QEMU with KASAN (ext4, raw SMB2 client) on mainline
204d9a62039b, 5 runs per case, comparing 204d9a62039b alone, with v1,
with this patch only and with this series. Position after clearing
the attribute (the 16 MiB hole starts at 65536 and ends at 16842752;
the file size is 16908288):

- open with FILE_WRITE_DATA, position set to 4096, file with a hole:
  16908288 alone and with v1, 4096 with this patch and the series
- attribute-only open, position 4096, file without holes: the file
  size (131072) alone and with v1, 4096 with this patch and the series
- attribute-only open, position 0, file with a hole: refused by v1
  and the series; 16842752 with v1, 0 with the series. The same open
  got STATUS_ACCESS_DENIED for FSCTL_QUERY_ALLOCATED_RANGES. Same on
  an acl_xattr share for a user whose DACL grants attribute rights
  only.

ksmbd does not serialize f_pos between requests on one handle (READ,
WRITE and FilePositionInformation set it unlocked), and this patch
keeps that: a READ on the same handle that completes while the holes
are filled loses its position update (before this patch, only one
completing during the final file_write_and_wait() kept it). A
concurrent FilePositionInformation query can still see the
intermediate position, and a second SET_SPARSE(0) on that handle can
save it and restore it last, leaving it in place (not tested).
Restoring f_pos before the final writeback keeps the READ case as
before; I can send that if you prefer.

ksmbd_vfs_query_allocated_ranges() moves f_pos the same way; it needs
FILE_READ_DATA and is left as is.

Cc stable because 2/2 depends on this patch. Both apply to v7.3.10
with git am (not built or tested there).

 fs/smb/server/vfs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3be2..36363aa3dbb0 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1125,7 +1125,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 {
 	struct file *f = fp->filp;
 	const struct cred *saved_cred;
-	loff_t size, pos = 0;
+	loff_t size, pos = 0, saved_pos;
 	char *zero_buf;
 	int err;
 
@@ -1137,6 +1137,9 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	if (!size)
 		return 0;
 
+	/* f_pos is the CurrentByteOffset that clients query and set. */
+	saved_pos = f->f_pos;
+
 	/*
 	 * FALLOC_FL_ZERO_RANGE may leave unwritten extents, which SEEK_DATA
 	 * reports as holes. Write zeroes into each hole so that clearing the
@@ -1190,6 +1193,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	err = file_write_and_wait(f);
 out:
 	revert_creds(saved_cred);
+	f->f_pos = saved_pos;
 	kvfree(zero_buf);
 	return err;
 }
-- 
2.47.3

