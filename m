Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839577;
	b=PfPr/4p2xpZdbGVMuCbbDT0FleHwFhw1riOl8Scp7H90MApbU0RIKL+Jo4+gc7YerZ81
	 ivk2SemkrgidWSej0E4d1UWjENAXP5Y79jUO+1ulB67FiZL28VWy77+wbUT56fFSynMeD
	 7lwFiDvBwDUUnoCDVJHQ3+4mjbeachuQtmCr0dyvsfVILCmogdHUniAIeaq30TQwiNRG4
	 rJU586G6XKHoo7hZdl2iTzf1bVOjgtCyDKeK1guSyP6vhD2VLuThOSiERLugkOmEbEIYA
	 qmodRTFfsgEzqbMxEKzZItlMAci8MfDqc+UUq931HwN0MFT16tYtQS3QmhtKHBSmSVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vs5tipPW4IGYUBCaUa+CjpMnrZBK5TVfGqrPVCLe+1o=;
	b=12k9bAiB9vz8GoiGf14+GkaGss1ezWDXfN7kpnixWYNYJKDljnJ3rkEhON5eHQkDNgIo
	 oCD6aDpRVbHWRwcwLhMeepPlDjxhAL8Shy3qGHr3Ohp3BcK6zQjwygGpSJBE4jVNkLvdU
	 m946nVABDmjcY+n5+vW/ZZl0N+pcxVNWBPwu2qmgl51HDxc5lW9t71MGTA4M6joYTeFnZ
	 GgRoYSdDagA/vLIzwXP+FD/yxy65eRdQo0d2qhoq30AQc4r2rS3w8wkYzcPv98Zd7+urg
	 VO63luNRGbL+4O/Xk3beg6tcsAEPz+MAe4s6d3XHmpTWhuUQqfAbfMxh7zTROZGYXhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DGiyQxJK;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57CC6071C07
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57CC6071C07
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DGiyQxJK
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso61878f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839575; x=1798444375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vs5tipPW4IGYUBCaUa+CjpMnrZBK5TVfGqrPVCLe+1o=;
        b=DGiyQxJKvmFIinwvEtjBP9MDgmTuhe1AoXijgSqpcA8OCrqZQKiUe2pA65GgYkttKl
         vsTnhO3fhFTH1AcsN7NyWoLqVPKcvLasg1JJ0IDFelVX0pN5hshECRCCg/DrsschRmcB
         Hpnh7gdjs5m3Y02QVewgF38zd6ZE3nA/eQOdNF0FpnzAPdNW5Rrkxw8H3XdmvgX/FiNN
         0/fGTzNKFqHfd5Vy2MWfHYMwc5FnY+1gvWxxzJxp8xDjZiDSjcgqtp/xhaUITEl7hwXS
         oFDVF5lQ2XbL62/HPCPmirtotCM45RaGPcMRsQuFXgsdaQ05rRybKEbY/EQWyhY5KPMx
         /gPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839575; x=1798444375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vs5tipPW4IGYUBCaUa+CjpMnrZBK5TVfGqrPVCLe+1o=;
        b=ZPLUv+L9WJhOzx/NsaYrghMviMzOaIqC/XDPX17d3ReeEoRizyKEZGWOyvnx5NmB0C
         WXc0/ugBRAVx/LOoEKSO3X97pWC0+SVDY0+4gHrV04W0/6i6NLz0ewgee35VbJWKhqSL
         Ki6UO+PddJwhY3KhHwGZN+O43+Qnpi53XETJpcFJ2F6LeTfLz4Ad8AVa3hOKpq3fzfUV
         fzsToUuKzXm3Uo6brtgyfNoLW8wK9E5zIb4iKvB8Mu2dfc4rZjynmxblHg4rlWfB9foT
         eD09Kkq0pYQZvgL0+OWtg6yKwCdXF6BQp4f9kl6gJA16gX0widaruJQOfVk2O/pymLRr
         AEyw==
X-Forwarded-Encrypted: i=1; AL+hErGSB0aPPqDi5B80dYXXo+iGPP4fXklAk0Gwrifym/7tbDb19cDuAaMwdZdtMghIK6Wg6++bOps=@vger.kernel.org
X-Gm-Message-State: AB4q+uE50cJK3aQJ3c0uNy+1I7tOh6xuvqHJ/prVKNOJEUDtiUa7NVBW
	153x2NiRZwwC0L1OdO/4grjSW1iDjdR96st5z3ZDhmCl6iHqN0OGPUnB5bXbxF7aqhc=
X-Gm-Gg: AZFdTZfezKV1vuMqiiha9aNOL2qOf4f/IB109ZG5UjRS0XQNcXeHgYH52pCGVPL0Mzk
	TgG/c8aXjqkXAwNfOWNSLsq2FTIbsC3IWdASc19ssxoqR52k3rdNN/SEdMZJJAY7fDeH901XTwl
	gxVo54CkbfrhBTFK9HfGPPrHGQtXFvh5XL/odpuxc0l+4dvuTUOpRrGdwF9awuXPV6gfIqOegaY
	1jNwfaGXqmO2bP1VCbiE0efvayTlVr56htqQ/mdviGo1nttr3gBJcsalmxPXHal/mXgT4ENqj3e
	qNusULgUKKxBWJiQRc9kd0jiyKNpWziGoZlaRqUKGHYfP4I4kDjqoxpt0zKAIT+GpTB638UiKAM
	LmIirkxRbSzPrYiNBbjQaeZ3luQBK0WavfGvorUKi+laBldd835WiOgHdHNBVyTH/2asQPKWmpF
	RvxCqE7m0bndjzelGGulRdBxF9O5xxcrxS3yJQduoA1hqXWH3NiDlTwGUHJJVh81ZZo3QtSg8mp
	IirN0McNY5m7RbbM2Hm+026Y4TdAaTvODesbJeoXTZBy2jGrvEoK24anllLKyzX0O1xEdFQD8uM
	lJO+wuamezPI+5tBDgSMK63GLboxS3XTLg4SWbf6QZ5t4nS5rsh/DInLnYyqWZejYnVgEsKujCE
	Bx+w6vL6aiSvSZDsa5ZCja6gZ+mN1dBAJVG7Ihcve1+2T7Xj+0Q==
X-Received: by 2002:a05:6000:4510:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4eee1322dc6mr6848164f8f.13.1797839575396;
        Sun, 20 Dec 2026 23:52:55 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:55 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 42/64] ceph: don't dereference a cleared snap realm in async creates
Date: Mon, 21 Dec 2026 08:51:47 +0100
Message-ID: <20261221075220.308494-43-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_finish_async_create() reads the snap realm of the parent without
i_ceph_lock.  If the session of the parent's caps is torn down after
the request was submitted, removing the last cap clears i_snap_realm,
which is then dereferenced as NULL.

Read it under i_ceph_lock, and fail the creation if it is gone.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 9c498fba16ec..b8d1b1c4d737 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -688,6 +688,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_session *session;
+	struct ceph_snap_realm *realm;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -712,7 +713,11 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	in.version = cpu_to_le64(1);	// ???
 	in.cap.caps = in.cap.wanted = cpu_to_le32(CEPH_CAP_ALL_FILE);
 	in.cap.cap_id = cpu_to_le64(1);
-	in.cap.realm = cpu_to_le64(ci->i_snap_realm->ino);
+	spin_lock(&ci->i_ceph_lock);
+	realm = ci->i_snap_realm;
+	if (realm)
+		in.cap.realm = cpu_to_le64(realm->ino);
+	spin_unlock(&ci->i_ceph_lock);
 	in.cap.flags = CEPH_CAP_FLAG_AUTH;
 	in.ctime = in.mtime = in.atime = iinfo.btime;
 	in.truncate_seq = cpu_to_le32(1);
@@ -752,8 +757,8 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_get_mds_session(session);
 	mutex_unlock(&mdsc->mutex);
 
-	if (!session) {
-		/* the request failed meanwhile */
+	if (!session || !realm) {
+		/* the request failed or the parent lost its caps meanwhile */
 		ret = -EIO;
 	} else {
 		down_read(&mdsc->snap_rwsem);
-- 
2.53.0

