Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484349;
	b=MAbqxg3eNHpBWwc1SMa9HoZCA7l7lA0xgDQurgXTjQDo9bsX4V/lXCTXe48AqQPELrsU
	 b2kCoQAHzq6hGJj5EKZIcaZMnG4exwhQJy9+/A7uNlZWsM6COPNl3OadZddiLsg/bkkuQ
	 zEHJLxXwDRNpBCOhTMlF63uTfX2AZcxNj82PGH3zs4ESWiUM+E/DRT1uLaqLXV/fySS2J
	 QMsOQKfZ5fdHNJHDHG4iEMvGzig/HUkQiiDlZWEyipDL6rHJt02L013xyWPGunOWTiQgp
	 hYQtIUIEO3C65Tgt1mbSZjm+hMoNi2g7wbEnlTvkezIr8rFqASJ2A9SHuvjHAJz5ijg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=knxPQZAONpdOc8blhXxwaFoUn/05Fv8wiV+/YTH19Zg=;
	b=jHP0BW6Bq/akADEjXpIfN4jL/mp1zOTIX7fjuYnttVSMcNRxTEyd+gtzA0Oa1/DqRnps
	 NyzwtECG1TZUhUhpXOYKMVJiY8FuleZMtA3li+KEafRgBiQbacT3vjJrUj0T1iO+ar5K3
	 5pp5BbgFNxTIh2G67nqSJt/3HUa3G+xRTu/Qol5KHzXg4EsKA6RCUcKmAoVAWGNzl5/uu
	 ImTxmFUCxKCVjIHLod64QZY0cnRBrLkcstHkmljN1VEwzLc0MJTbUuslzfspzavEVYrjX
	 tR78wjcclaZnsmrIqXjfSFbqZqV4zA3FF9HQwNfybMTM1j4bZmqCmcoI3NYrO9oBXFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="rNA/YlB9";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EEC606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EEC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rNA/YlB9
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so277466a12.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797484348; x=1798089148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=knxPQZAONpdOc8blhXxwaFoUn/05Fv8wiV+/YTH19Zg=;
        b=rNA/YlB9guRXICh+QV2sQ0aOAj/9YkQ6eP0yiKhsoAAs7r7JFKjUk/dDcx4tzUCh3N
         eEcq3SWAhp7W2IVBTJYA3M4EOoVas2EwQsYl/Jy1qDb3vZ6mVNV3xlefpUz4M8nOZfzG
         bfasJe49lHkqR7U6HR21d9DyKtuxEdU5ciHmiVTrZN0MYvHNu4MN8z4G+oxx7ju9dB0C
         btBYZmAI/s+xpDjI3AH+Lr4zItzQJEJG5lJz0zLTWS5NUsjehAHWNRl4YPARzkO58mcO
         3lO4t2d7gm7LlxBG5i9uS0tRHzA3Ihe5NxLVc+Oqcqq2UjKk/Zz2HUbI6VYRhYfCRQUC
         MfPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484348; x=1798089148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=knxPQZAONpdOc8blhXxwaFoUn/05Fv8wiV+/YTH19Zg=;
        b=OxiLUdBYDrrNqud50/Nd2nVYhSjB1AHHBD6x3rL7npMHk/fn3zmPpah08wwYhamsOf
         ZfSfGa9zkFXdW3geladAgN6vlbsDW0umZsNB3uQMZAFT4i9ChbsZho6vdrME8PZiqhLE
         JAS+cdYOCrA96VJYxW5Q7IqrhgOTvMFBdaSqkHPWaoi4WvJSClV3Lkzsi8eSTCGefod5
         LIICfu793GFqKWweTR8uTLX1KEaA37gOUrGqLvOsTgmYJAcRV/YXtE/AjburEZ+SkKWZ
         TIR3EKI2e+u+p5mJxrv9wwpg4WrVKT/zAoTz3Nm6deknpKAOXpFnBC5poNfOwwmL++hE
         67JQ==
X-Forwarded-Encrypted: i=1; AL+hErFIx3yy291nSEeDqandVAgHB5JdsR1K+2Mop//PN2uEs09mktMA9QQZYHDTzIWOVggb63ubTfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYgkRrrZ+5Ov9Q8tvQ0PNEM24vdLfS8K7AC6rZm0vIvb9du0Qe
	wIDuRuIMRg9ZaUZTd5yqewyJkPO8advdWz51s8WRGpijzjBm7pCRmDQp09HuXKemFGc=
X-Gm-Gg: AZFdTZf2YLON36yQE35f+Fjk/j9Vzs+c6gxw/4yyiSy7w9wGoexU90bskGYNcQFEnJA
	ONoMBBlOKDdQpxMIW3Nyy6XG2WR4QJohmuG/aEr/GFGW1XK25NZlYddMgLgXPvIbbDNq45I4MPb
	UQbo7sfwIBWZHghBIYK9nPA7Fwpb+SVbFEYfJMDBqwbH2eNBIoKdXOw/JG9ooIVhQnA6vZSTRgQ
	Q62rzQFNZg3JSjZ4NhHxcpvDZ0Yy5DrmVQUcPoDIoi0NZTKiGavxflKmbt6oRmI3sP0e9S7q+56
	k5WBlMN2Lr71hB6M1/C6zQNV+XcfFgwVd/QZ9Up5l/S8MbFd83xFY8X2wAJSt/TdqzWAfjyaSlF
	BcggnALpmbRj2OkAAPamKgTvRGJch4gZQs0FLRi/Mo48ZEKInW1omo5YstO90qqZRDphJhEJC9J
	sXxoY8pvqrN14eRV4BMF6TKWT9zWqvcdgTl6pc7neBGZLAyf7wiD4hMIjX5mKJ57nOS0iOM3re8
	9A8pPp03uUrPesSwNXJ84bm38rqkCSErjGMYQyoJFJ4qpiVH6X9qvy2/mUMPFmr2NT1rqpdQ3qu
	GOsE+/o/tKbzi5FD7xBDc+161E/QuepW4knTtFEG+DGiJbalV8Uoiah7huyWQUEn9vsIZcbfyOC
	417QYe5Bw3P2ruwPAH7MCEA==
X-Received: by 2002:a05:6a20:244e:b0:41d:f8b2:6b1d with SMTP id adf61e73a8af0-429e9384534mr872696637.41.1797484348181;
        Wed, 16 Dec 2026 21:12:28 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm4358631a12.10.2026.12.16.21.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:12:27 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: asmadeus@codewreck.org,
	ericvh@kernel.org,
	lucho@ionkov.net,
	linux_oss@crudebyte.com
Cc: v9fs@lists.linux.dev,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH] 9p: fix use-after-free of cachetag in caches_show()
Date: Thu, 17 Dec 2026 14:12:11 +0900
Message-ID: <20261217051211.288485-2-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217051211.288485-1-choam2426@78researchlab.com>
References: <20261217051211.288485-1-choam2426@78researchlab.com>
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

v9fs_session_close() frees v9ses->cachetag, uname and aname, and only
then takes v9fs_sessionlist_lock to remove the session from
v9fs_sessionlist. caches_show() walks that list under the same lock
and prints each session's cachetag with "%s". A read of
/sys/fs/9p/caches that runs while an fscache mount with a cachetag is
being unmounted can therefore find the session still on the list and
print the freed string:

  BUG: KASAN: slab-use-after-free in string+0x376/0x420
  Read of size 1 at addr ffff888002bdde80 by task f2-repro/89
  Call Trace:
   string+0x376/0x420
   vsnprintf+0x3ad/0x1660
   vscnprintf+0x12/0x30
   sysfs_emit_at+0x129/0x130
   caches_show+0x66/0xc0
   sysfs_kf_seq_show+0x28c/0x490
   seq_read_iter+0x2bc/0x1110
   vfs_read+0x6df/0xa10
   ksys_read+0xf7/0x1c0
  Freed by task 92:
   kfree+0x137/0x320
   v9fs_session_close+0xb4/0x220
   v9fs_kill_super+0x46/0x70
   deactivate_locked_super+0x9f/0x120
   cleanup_mnt+0x9a/0x130

The sysfs file is world readable, so the reader can be any local user.
The free side needs a user that can mount and unmount 9p.

Remove the session from the list before tearing it down, so that
caches_show() can no longer reach a session whose cachetag is about
to be freed. v9fs_session_close() is only called for sessions that
v9fs_session_init() has added to the list, and nothing else in the
function depends on the session being listed.

Tested on current mainline (7.4-rc7+) with KASAN, CONFIG_9P_FSCACHE=y
and QEMU 10.0 virtio-9p shares, with 4 threads mounting and unmounting
cache=fscache,cachetag=... mounts in a loop while 4 uid 1000 processes
read /sys/fs/9p/caches. Without this patch KASAN reported the
use-after-free in 6 out of 6 runs, about one second into each run.
With it, 5 runs of 60 seconds (27,420 mount/umount cycles in total)
reported nothing, and basic read/write on cache=fscache and
cache=none mounts still worked.

The issue was found with an AI-assisted code review, and the analysis,
fix and testing were done with an AI coding assistant.

Fixes: 60e78d2c993e ("9p: Add fscache support to 9p")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
 fs/9p/v9fs.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/fs/9p/v9fs.c b/fs/9p/v9fs.c
index b30ca5145..7b0ef970a 100644
--- a/fs/9p/v9fs.c
+++ b/fs/9p/v9fs.c
@@ -565,6 +565,15 @@ struct p9_fid *v9fs_session_init(struct v9fs_session_info *v9ses,
 
 void v9fs_session_close(struct v9fs_session_info *v9ses)
 {
+	/*
+	 * Unlink the session first: caches_show() walks the list under
+	 * v9fs_sessionlist_lock and prints v9ses->cachetag, which is freed
+	 * below.
+	 */
+	spin_lock(&v9fs_sessionlist_lock);
+	list_del(&v9ses->slist);
+	spin_unlock(&v9fs_sessionlist_lock);
+
 	if (v9ses->clnt) {
 		p9_client_destroy(v9ses->clnt);
 		v9ses->clnt = NULL;
@@ -576,10 +585,6 @@ void v9fs_session_close(struct v9fs_session_info *v9ses)
 #endif
 	kfree(v9ses->uname);
 	kfree(v9ses->aname);
-
-	spin_lock(&v9fs_sessionlist_lock);
-	list_del(&v9ses->slist);
-	spin_unlock(&v9fs_sessionlist_lock);
 }
 
 /**
-- 
2.47.3

