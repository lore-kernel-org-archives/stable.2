Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326003;
	b=Us0f5FtZSfs5nA6O4I5VCfRuZMWkYwKkPgI2lhl6olXdHpVNVnlO1kbCdE9bvJqwOZUn
	 J3P3cXDrs1L+nKKKkuFzKUjp1g9ySRIKyg70mewHUUtd9jrqHuaY8WkyClg1GH5Ai6L/w
	 Dd26VT4KEvlPUhpSErvwKXBG+gswy8yM+8c3Vn+FvunjHw3ejs807DSOlxE3DCwsTIkGj
	 u5J3daCWGmk/IF1cl/F00vCGBNWcTq7wjz79LK8HL29OyDyzh445Wgxkn/ZdJ3tpZxsBl
	 iSwsCmMAv/jj6AF2T1bR3JIEOpci5TbH4f6JhSFb8MRu6ZZmbGkuCGQzeN2vwKMRXrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326003;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:X-Original-From:X-Mailer:
	 Subject:Mime-Version:Cc:Date:X-Lms-Return-Path:To:
	 Content-Transfer-Encoding:Content-Type;
	bh=7tAhFrdOkI+6pQBRM5R+e/ZrKK726/7qGr6OhHoFZ5Q=;
	b=o3BchlTVnmpmBkXOBoorqRSPtk00TSTS9sh6T58ZOsot+hfDgSWyjOOfZ+b+9BtmVPPG
	 DhkZXSWZaBgxO+v7b9xNEJCrpxR4hs/YaJ9DwDbpGRENqSFBnJlr0ZXSXi+LNdQD0LSm7
	 MhlUI5vr+V9IbR0HmutrY+PXsxPwEUmNW2uOF0BVFWcswyGopfCe5Jb22lX4BtU2zEAoJ
	 Fs5kSg3cA2rN2EuKiSjrd+rDIR84MksaGLgvW2875xd3tFN5vQZW+yVkZGc0MlAbsX4og
	 UfF19QiNt2GdwleB1j7BaWVxrYoUmLmqsMihm4tPVumb/z50PoApjxrF1sC5s1mi05w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=jTbA8juG;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED5D606A332
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 09:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED5D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=jTbA8juG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797325997; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=7tAhFrdOkI+6pQBRM5R+e/ZrKK726/7qGr6OhHoFZ5Q=;
 b=jTbA8juGvFudPSxLmQizmSAWJZIjPmu9fqbXi+OSbPskwkDEt/XLqWI0zlkRpmTLZTmeBV
 cb1GRaWrc2ay8yo2fgkTlxxOYv+EoPP/wOxELIkd5n0nejFyU5D502LDcraKIryoHedAdd
 +B4J0z40aVYrJ4Yv349nktwtqUjrdxCE3kALUkvl5ybehIWKAWo/jg/ycWtgU+vKF32DKU
 89K2xfAzlbQk3yYMlntqJgOE87sLxJol6Kx1aYy2yJDhtgDP4lH3VrUpIwIbsSnJjxlRyc
 JBY5C0slvFXEepqDIyksGryU0UHTd+we26JLPZw0lRJLOXY/K8/2Jfsfgv9cSQ==
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
Message-Id: <20261215091259.17445-1-jiacheng.98@bytedance.com>
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Subject: [PATCH] md/raid5: reject zero chunk size when resuming reshape
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, "Song Liu" <song@kernel.org>, 
	"Yu Kuai" <yukuai@fygo.io>, "Li Nan" <magiclinan@didiglobal.com>, 
	"Xiao Ni" <xiao@kernel.org>, <stable@vger.kernel.org>
Date: Tue, 15 Dec 2026 17:12:59 +0800
X-Lms-Return-Path: <lba+26b2104ab+015714+vger.kernel.org+jiacheng.98@bytedance.com>
To: <linux-raid@vger.kernel.org>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8

raid5_run() resumes an interrupted reshape before setup_conf() is
called, so the chunk size has not been validated yet. The resume path
calculates here_new and divides it by
max(chunk_sectors, new_chunk_sectors) * new_data_disks. Both chunk
fields can be zero when SET_ARRAY_INFO supplies a chunk size below 512
bytes, or when chunk_size and reshape_position are written through
sysfs while the personality is not attached. max() then returns zero
and sector_div() is passed a zero divisor.

Reject a zero chunk size in the resume path before the division. The
check in setup_conf() runs too late, and commit a41bb2ee1aca4
("md/raid5: reject zero-sector reshape chunks") only covers
check_reshape() and raid5_start_reshape(), not this array-start resume
path.

Fixes: f67055780caa ("[PATCH] md: Checkpoint and allow restart of raid5 reshape")
Cc: stable@vger.kernel.org
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>
---
 drivers/md/raid5.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index b91545ce090de..64ed926540d86 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -8070,6 +8070,11 @@ static int raid5_run(struct mddev *mddev)
 		 */
 		here_new = mddev->reshape_position;
 		chunk_sectors = max(mddev->chunk_sectors, mddev->new_chunk_sectors);
+		if (!chunk_sectors) {
+			pr_warn("md/raid:%s: invalid chunk size 0, cannot resume reshape\n",
+				mdname(mddev));
+			return -EINVAL;
+		}
 		new_data_disks = mddev->raid_disks - max_degraded;
 		if (sector_div(here_new, chunk_sectors * new_data_disks)) {
 			pr_warn("md/raid:%s: reshape_position not on a stripe boundary\n",

-- 
2.39.5
