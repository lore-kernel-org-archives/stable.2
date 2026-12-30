Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640532;
	b=0LBA+/4KB4wcEqLdRKlkF4hJy9oLwlYzZE3MyyFAfFuoyfJYowugxmnJxfpvNSMsqjfE
	 Pm0aRZAuQzQWhfAlpBVwHHysJ/yekMXd0VjUO8dCsBhFLCnG7pB3CrTSbxuTQvxaUJae8
	 QbomwVQaLvuGGuTuyGTb5CWzpJVKrH9ZYhV/HGR+gbut3hB5Ya3JT/Q+4+Y8+TAAs7/m6
	 u412giUb+rPAh8VzofIfq1sdb3+6z7HWydzhbUoj+oSBF52Hpir2wX8hTlCZzoVFxeqCi
	 OvMA0XxTvj1cR1W5tDIXmmDsZN8Ug3MJykQupbLgHxC1bpyI+pD6hTg9JzRjgivkWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PWFBQluyrt0RbSleAkwI2PdOhKJDnzd5hxaAlXZVUw4=;
	b=XJN4JkwnA781J5Jlzhv2Ki2E4hPldjT+0eND54ZoRQ3zovBVwUXv+IKR8OL08q135zMp
	 E+oAyJz+DoOszfpE9cDczMQYfF0ZxSIy2/h9w1cMUPS/X5vXHfu3ibEIDFJZmKdUyND5i
	 25V09byMJKCp2YuqAI1qLinxTVXnvikcrGsfZJYo8x53DlP6aYfPAZAPMikDaMKIjCogK
	 SeP5XnNaC8tcK8m9YoYNkN0f7x4Osm1lwdZ0oSOIM3AqNfepet2rOs3wi6LO8RO1RHBQZ
	 S6Krk2Wni0uT0XipmZSOhsN4DORIyLBBHJGUYMm4BWaglnl3RTWstrsD/Sy1ofdt9sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lwh6t6Ov;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25D0606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 14:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lwh6t6Ov
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so6380887a12.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640531; x=1799245331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PWFBQluyrt0RbSleAkwI2PdOhKJDnzd5hxaAlXZVUw4=;
        b=Lwh6t6Ovj5mM2WvoKW/9xbFLsBOK8DFzHU60yRfuc31A/g5sxzO/3WVDblgi9WiB6q
         BBxcFmRDB/EcWkLg30gfBahlmnHlePk3L8WGCGEckmPiQfPSh7utyyeQJLpBZxQ1eN2O
         IfdRjkbP/135ApXW98IGDt0DqXhqFfu1rQUosTWpbWCLnp9RwiZQm++wGfFv+zYlFp2D
         TFFA3RW687dpwSQibBY9ORKodLWBPVbVk4ErX+9pauSnojZerQaeDHQiR45hv/nza4z4
         WGPaQp0hhZJydCqXLN68HSy9eUOcGURt8pg/DG083CjRufaOvDKxtiufqHKmdotLcUqo
         NDUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640531; x=1799245331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PWFBQluyrt0RbSleAkwI2PdOhKJDnzd5hxaAlXZVUw4=;
        b=qacZZV0gtoF0svjK6a8RzYW5aUBSzvMXIsLpoCoR7vu4sG9nPmrBX+zQU7pRLLDvx/
         Oa9807vXOoQ52YLFuLPAxjU31Isf/XoftQ6MlAsYx9UcKhAF7fT8dMZYUHllBF/iQ6kG
         mjwcfMPBnUYeKphtXDRv3Uoe2a0zHtWy0v8zWmMPtDHIj3hLgCmw2i+jLI4Q4Dr/1ex1
         GNbcJaotiJ0b3GyuPujhBm7RYi2KsBt9tWqd9gCcdDWwAPXC41iS2MqMYmfikbKPas+G
         x1EyejgP1XndE8+gWCG+qqh+fptYOfNt0BuBB90JKRWoWpi7Ed4W3S40WRZQ5aAQYyAl
         dtyQ==
X-Forwarded-Encrypted: i=1; AL+hErEpA/wPr8oShB+JvLDxAjFvt4RAvsQfKBaqZ6JCM2FAvgbUseUaUbcnvyCIVTOj8dxXRpqt2xE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa17znolQSXcWZHU0fqRWxYpcZMhKA78MfTNbnJhGWpQTVIKIn
	WzljgCM/pemevjFG4jLpv39TraC/+ItJXLk0vqUEC9cYwCQEWU/8IqSB
X-Gm-Gg: AZFdTZftZasVfLF93yFoRQX7AT88xMuX4HEv0U3hhU3XOMTJEManIl68KKdNgLonwgR
	lgNEyh6D4WHTIFjzvaw/05tvrwYUs/osh/cvbJoCn6cShNq1/siIXkb98CFKKspBQF5El150WzV
	U0Z50VGZL2A/8DTdTiZH73vIu2hYX/VKuc1xwrATZQt2iRsUPpIoAZyk6pLNb+4Q2x2ZJRY+2m+
	+wlswCKOuF+Dvy8T6UN8SBKnLwGoG3P6IzPjKTggGkEJZvqqXVDOOS1bACHjoCJuJ8nCfUopJZ2
	ceOHPsj4qQ92uSUVXZKJN8IUscPuV9U+v+eXDuonVfCrRmop7ROrnx2TqG5C6SdyrOsT+umcsat
	YsnnLoi6gJcAMWGNL0BPeW8Pvs2gEEkkRpfJr/CsHc5ow/0hmbW2CFVhJSMFA2QumNL/TJNnxek
	EE32JowbofOeUJlXrhN+WfM2IIh9DP7FETFWwtXKZ+y/Am9cnq1Fo27y+b7TnozzQ+2h/gNbD09
	tuyxgW2Tz8k6vicVap96Y0WSDILYkihj07Xy+JxjcSaKCqw/VAeUKfU5FB8+LkjilgtA3AqLN1j
	QO7D6jxiBNngYYrXOV7fS/MMzx+f+I3WuYPxahMtgtSfFKRAIo4mJwQbG/s=
X-Received: by 2002:a05:6a21:8a84:b0:42e:7dd0:12d2 with SMTP id adf61e73a8af0-430daddbcccmr29855529637.8.1798640530817;
        Wed, 30 Dec 2026 06:22:10 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bfeacbf6sm361103a12.24.2026.12.30.06.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:22:10 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] gfs2: Fix invalid private_data access in glockfd
Date: Wed, 30 Dec 2026 22:22:05 +0800
Message-Id: <20261230142205.647388-1-xyangxi5@gmail.com>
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

gfs2_glockfd_next_file() matches any open file on the GFS2 superblock,
including O_PATH files, FIFOs, and device nodes. For those files,
file->private_data is NULL or does not point to a struct gfs2_file,
which can cause an oops in gfs2_glockfd_seq_show_flock():

  BUG: KASAN: null-ptr-deref in gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
  Read of size 8 at addr 0000000000000098 by task repro/73
  Call Trace:
   <TASK>
   dump_stack_lvl+0x66/0xa0
   kasan_report+0xe4/0x120
   gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
   seq_read_iter+0x29d/0x790
   seq_read+0x20a/0x280
   full_proxy_read+0x9e/0xd0
   vfs_read+0x141/0x570
   ksys_read+0xd2/0x170
   do_syscall_64+0x10b/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

Check file->f_op before accessing file->private_data in
gfs2_glockfd_seq_show_flock().

Fixes: 56535dc695f8 ("gfs2: Add flocks to glockfd debugfs file")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 fs/gfs2/glock.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
index d22a088..eb44110 100644
--- a/fs/gfs2/glock.c
+++ b/fs/gfs2/glock.c
@@ -2584,10 +2584,17 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
 static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
 					struct gfs2_glockfd_iter *i)
 {
-	struct gfs2_file *fp = i->file->private_data;
-	struct gfs2_holder *fl_gh = &fp->f_fl_gh;
+	struct gfs2_file *fp;
+	struct gfs2_holder *fl_gh;
 	struct lm_lockname gl_name = { .ln_type = LM_TYPE_RESERVED };
 
+	if (i->file->f_op != &gfs2_file_fops &&
+	    i->file->f_op != &gfs2_dir_fops)
+		return;
+
+	fp = i->file->private_data;
+	fl_gh = &fp->f_fl_gh;
+
 	if (!READ_ONCE(fl_gh->gh_gl))
 		return;
 
-- 
2.34.1


