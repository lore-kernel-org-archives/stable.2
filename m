Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510696;
	b=meDxHHvLVxCs+4CiLQll6cym+fGTxt897q92Wc8WhayOOLL4p1ocsildlYiorkIQ7zBK
	 p9DB5qXJmvW11oJX/Cqep9wkah4xmfI3QT84yUthuZSi1ONXQZ1h5a6I638pU2w7H7Dyw
	 zEImrAjwTd2yNV4mvrfDhKMi0rFNYFHPcMNKUhSO5m+r8Is2JzG++jRd9XIf99JHG7j1i
	 pVVbYUx5CjxaH/YpS+HeNYUSHBmgpy55FmdHS/XmH5Or+kG2pgg/cjVu+Bo56GXAGDvEo
	 PASm/Gk8rri7yZvZVg5sJWAaxhqgA9AeojgSZR0odATt1/OOdk9F9DeUzAfbvXO+8BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jCy/pU2Hf83BgcagJQGRVOLlg5zY6YmTVmwpZzAZoss=;
	b=tJv2ck3mpa30CHGjb+64YyNzv4cytPF0lIkAyAJsXRCnkXwVPWUEn5L5mp4s1H3htT6w
	 A51SRh26uTdEOX09lLMc7NjzEk4Eh+BAfVZPH8Lhdvx/yDv2raDv/y18GJpTX39fRMp4A
	 oIwHKaPmCSogSXj30tTBtfQJQiS8hJP7ggw3WtOCmMzybV9dLxpg/Uq3WZUlYS4/yNWHa
	 99ahJDe5pdE9edR+u7vV5S4QwKoi6T0T2LeX2yFgrniLM+ZuzZ9PN8iE44q6eRDBl6kX3
	 VhbJM96SU2XzvifrJ+S5s21ms6UXzEskQXaM4rasSqxuCPAzi8ztDyt5gIhd/hqx6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iY+bxtXI;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6847606A686
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6847606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iY+bxtXI
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5602618c178so69214841cf.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 18:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510695; x=1799115495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCy/pU2Hf83BgcagJQGRVOLlg5zY6YmTVmwpZzAZoss=;
        b=iY+bxtXIyMFoOTH3Rv54IMJStOD2u4du5EYH2BK/Lk63CYtdlcNMHKDd2sM5MydE/m
         fxXCakKjKwa1N4oUjOSmsXZuYWBnyBkh+Y51+cIA+IM6SI+pmxjJTWkk8G53ssF54SjC
         XNFgCS33FhK935jZjsm2RVd3eOFBjcQhB/3JDiR24NQTVT7DqblXNVYFM+IKL3azpF74
         7xF5z93lM9fEvlXTNFgNzaUMGtuc+5XNBaz7I7mmFB2y+/NjOc9gOmVE2elUHI2jl3Da
         rs5fjpMzfoI2lc9/+sBnKMe9i07TgWGbdhS3zl67pOFXWCqlLASsP7ByZniKSABu5dxl
         hd3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510695; x=1799115495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCy/pU2Hf83BgcagJQGRVOLlg5zY6YmTVmwpZzAZoss=;
        b=OY9ux3ku+tVZ6i/+2qiQmHG41yBD+sQ7oR38DGfZN5NQxSFRWp2zCl8BzsqGCBF9VY
         5yDHezvjZmREDspMfE4YJGMKd0SYV/9E5wAc3CMuQyOJ4pDfJtRKsMkndz8hcpCpmLjv
         myJ3NcD/S4QbZ7k/FumvF2GUVfHmW+jz0/1wvISoJqUp9XXZvXgZR6DAN0IAiOv/WbRq
         rwMU/xGOmclUjrsQWRhBiyWypOKjEb7owtkhvOgntRpqYXhQ657mu+j/miH9wSykh3Na
         474f4khrbhbmLV2qs+2ov9oJHd80Ww4E7MZfqMuR10JSR1U7+HPYe2Kp59IugQJa83XV
         ft4g==
X-Forwarded-Encrypted: i=1; AL+hErFFur9CMuOOVyyU7AT4+OSulL7SQQ076+WN5C5zR00e1LJNAOproAFJkiMolMzGcy1HfeWrBGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwTiWi+ATlWO9hMeaz4/NEfeYavaKKzfsoCUh7qOEItNUlzTAZ
	PelMBeZ5CEB2Z4T41zqAvc7THJAM43c4A6382LyA87Rf+5llQC7PlWIa
X-Gm-Gg: AZFdTZfmz+SE/h/hYsxNlYgVUoVtpBl0tjIoeayBQUUyVrP+Orks5slfryTuf7KoEPr
	VvAt+uXaPOX/r1f3vZJfkgqLDTAfbzyd2kl1JtiEgObu8eF+r1U0tx92DlLDIZrazBp7FyBFq5x
	mAs6sVpLiJXYl+ESzYTV3o/nXp4ti5Cok110g4HvrL+FWq79RRuRUll12jlKQCKcC2/I35iBpSb
	ODkLth2mW3gcJKZluPJ/yyMv3WFoqCcmv+NWv73dCubzslOu0rmR0U0AHEoS1AfHbj3vbxntEKB
	oaECtu0IXBcjBsxmPMHb7T5c8tfMCv/M760XAJ6WCu4KlgPqlGmiYaMNgJkBuD5CTC4Dz+pYrN0
	zanI0nCFSlzs5XuKMHwT5Q7lrQqlfJWCBuhIYmu0P98kT6VOYBaAmydUVI3tAe46XREqWCUtkjb
	KXGgm2Sy11vSkt9ph/R67EGGHHznQBMDVVlT4bH25E3tjiiKBVdWkB3mgftZfGTfQpwhS9UVg3y
	KQOYvN9t1pEng0Czh7M30xnmJ3UaBD/JOG0IE3ncb8hUlZloIa0Lr3GXOYenwxMqvXzjAzEnsEM
	J4WlFMRoqYykxW61Ax6NeQdjOLK0/xD6x3zPlKf9MPBOgObsh4Q/W8/zgVUVsCKPyUtE3fW3u8p
	TUswrZardX+73B4P624mEft8J+8RA7/P0tGwIOzfbXFhP0PmvOYuZloKzG26GgUMZvZFbmCth9p
	aXg0tGuhXeXFAECuuLNf/p
X-Received: by 2002:ac8:5e47:0:b0:560:4aa9:ad41 with SMTP id d75a77b69052e-5608f526058mr365090261cf.65.1798510694904;
        Mon, 28 Dec 2026 18:18:14 -0800 (PST)
Received: from t3-latman-hub.tail9874dc.ts.net (41.114.70.136.bc.googleusercontent.com. [136.70.114.41])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66c3c0sm247700911cf.21.2026.12.28.18.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:18:14 -0800 (PST)
From: Michael Latman <mlatman@gmail.com>
To: ocfs2-devel@lists.linux.dev,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Su Yue <glass.su@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] ocfs2: skip reclaim for discontiguous suballocator groups
Date: Tue, 29 Dec 2026 02:18:12 +0000
Message-ID: <20261229021813.506729-2-mlatman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229021813.506729-1-mlatman@gmail.com>
References: <20261229021813.506729-1-mlatman@gmail.com>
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

_ocfs2_reclaim_suballoc_to_main() returns a single range of clusters
to the global bitmap starting at the group descriptor.  For a
discontiguous group, c_total includes blocks from all its extents.
Reclaim can therefore free live clusters between extents and leave
later extents allocated.  If the range crosses a bitmap group
boundary, the bounds check fails after the group has been detached
and OCFS2 can go read-only.

Skip discontiguous groups in _ocfs2_free_suballoc_bits() so the
suballocator can reuse their free blocks in place.

OpenAI Codex assisted with log analysis, code, testing and the
changelog.

Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim suballocator free bg")
Cc: stable@vger.kernel.org
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
Signed-off-by: Michael Latman <mlatman@gmail.com>
---
 fs/ocfs2/suballoc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 8c7e7b5..00a82bd 100644
--- a/fs/ocfs2/suballoc.c
+++ b/fs/ocfs2/suballoc.c
@@ -3121,9 +3121,10 @@ _ocfs2_free_suballoc_bits()
 
 	/*
 	 * Reclaim suballocator free space.
-	 * Bypass: global_bitmap, non empty rec, first rec in cl_recs[]
+	 * Bypass: global_bitmap, discontig bg, non-empty rec, sole chain rec
 	 */
 	if (ocfs2_is_cluster_bitmap(alloc_inode) ||
+	    ocfs2_gd_is_discontig(group) ||
 	    (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
 	    (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
 		goto bail;
-- 
2.43.0
