Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839586;
	b=L8Ab625R6BLk2956Wnf2P5RYJfu6wsVEOZ1d/6UPdlG5u2Wu5CrsSkWaIqtx3w53nnd7
	 mWGDxDRf6Uu8dqx3t5ZrKNNg60GvUt65mclSlnAYNAMOnzde7ofaF3iIrmcscmeq+DV5z
	 68/qlCoabfkuWrIiYaDc0Q+UD1pwX6yCZKnSgd8ifRwwadIMEgOtT7HSQ6OonrpniXPw1
	 0SQcIugzEmtjFDSfSKHaxgcqe4+T5iuLpxr/BCrLWZUqI0XIKkSm+OQOnfumnZovlpR+J
	 pwfzP9s8z9vyHBHLR4Kx2W4013v+aLxvdd6p4OczBuUNEx09XecEzeJqj/dQaV0jtaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EPC26Ev7woi/kOwhKC6On4dbR4a4O6iIdi9/vyEOQCI=;
	b=oO9wFpZ2hmtG2ans//pnXiSWHgRvUhUdFmG298JnqxFIhndPbwO+bi+PKRINrBSxN9Ww
	 uB7NqQ4ehHrZlLgBm09RgQ+eKuuU5rfmBtyXcGHUiohxQQUdv1qIDmUH0gbwUJwUHDFH6
	 uf1GNX3jJkb7+UeGebSiOUhoblakYJgyNhCm3wn7nBJ27loXGcwX3ICfgaLQqE+e/GbIq
	 LAayE558ZryfDe5qrQT32PGpgMOuw+nBJhgqOMlS2izhSIsDAAp/J62gkizXVmxfA+WD3
	 iksjxGOU5Lbx0j1cgS4RP1hsRDihjjNh57jQGXxuE8KMVUSXbaz+y7/T3JoX595mprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LibwKelf;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3010B606B436
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3010B606B436
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LibwKelf
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so683838f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839585; x=1798444385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPC26Ev7woi/kOwhKC6On4dbR4a4O6iIdi9/vyEOQCI=;
        b=LibwKelfDZC6SSVLFIDKCYKq25ZzZ7+C/9fGDGzAVEe31+TnJr6yyJpkri/0ofXIgZ
         Z7wi6yOSw1Sd6H+1oAbcXY0BpEZCbwvL2sgNWDhS7d96w9V0DQUrrR8X90uqmPjZVn1L
         DsznP4EyQBhoOmS/J20iIiXWjUkHz1RCYS/teNdyTHVuJpvAfZUleEWQVedpa332/nXV
         gatKk91828coAVgOKhSuw6XAx9FXhyDyMU86dIGc1HxUH38o+kMGAJp5R/HZiL/EVF2Y
         A/8Abra7V71tP7jiPPL2kUy5iogbDVoZnl5VnXbFRhSguNUXuRJvvX3lCSu7SvhEEfdp
         U5JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839585; x=1798444385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPC26Ev7woi/kOwhKC6On4dbR4a4O6iIdi9/vyEOQCI=;
        b=coY5OAaaODktMmInHONQtwTkFED3n8lHMC3J4fJsDoeJnfvUTRw2KE7+SPX/+Zwrx/
         R66uiDbOq9saKgLAcdWzKh+iW4DuFWkOwv7mlR0a+G62opeBHOB9laBvUAnbyiPtTVsF
         hfEoQqMRZ4LVtNwp8hsohEGWrTxXY+lVrsNlT/4CKD3mP4aC3Lg7er4RIXDLki20rv2P
         69JIweOhAP8gtx2+qv+klFcwQiLgtcR22sIwgJ3YauEoOaSC//O+83FZBamdVweIpKSd
         9z9lRDQs63CPmJB8LxBxpP0N/EzigruauG+272XabXZCATD7wsXEmd3wyQBtLVByBKl7
         U/xg==
X-Forwarded-Encrypted: i=1; AL+hErHe7V4IPJMNBJ2lys+Yje9S3o5swb7i62SSP8jyNU2CUaOMbwKVTVi6+w/67RrfUMN5ofj/Bf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRTyMp/zqh3QNPPzaZDfdE5igS69YsAyAAM8CzTPG3m/6EeAIh
	Tdp1c+6h9eDmNz3erJYq+wNeoc65UjoMa2X/1DYDItbGzZBAs5BWCgfammcam2cko52qSqy6npE
	NNutiC3s=
X-Gm-Gg: AZFdTZcWgNGZg5ztSjxsogKhxPx01l1MPmAsbL6UjYLbdRMLjkJOjHxrHUifiAlq47e
	JNziW4gJBCk/+mPFSSlzwTT/mI0zTOAAjd1kXNfx7YCycjyrgFlUXvwhpCWiQOXfQNypYGIjJ7W
	e2kE/pYMT3R6+4YpU5bmEmGPhely6W9vpw62s04cBA4tw0Xqxej09QAp2eXZI2Xgg7Sg5i78lJK
	zA5Wzq7GTOLQXZEiGiYApT3ERwHtql87qOS+ZgunLoBk8dOowOTC7/5K3+JXZnc4IbywJwZn+OG
	8h59UkRZKf6OyS0AwOWJc37Owfp48j0xB6vaPYpybToJhlmmwuaJroxQmZgcUMrSMQgYMhNDVkT
	PgZhlFOq1LHhzoHM6c6GpLPYKhXtS5Lbmrbjgp3vttKlYVtOlqAEsjWpZh3iORCfRtdu4+g5hRe
	o9hlvs+YIybbWvPAAwE3LRpcSJJtGHAzCDgIkCX1J4zRnbgQui+8IdkZsQJgMHhueVj/qpLkFKp
	/pSRy0AIB46qUpwTzdNCYc8RVFrTW3kPYkh5YkzpK6BwLMkLwmn1vLx3bqBVwPSagHXPD8pSFn2
	pbqbUSdpwsMvfpTkJbUTVqEwHE7JioMjW6XlLV4oqCaKVRVWSLO7/951eS2TEd8bPxOLwukYG6R
	WKhsApQ4TYMdjXaev9+HOHt+3DdAmBIGhIwGSlyJGzCbrqB47IA==
X-Received: by 2002:a05:6000:40e0:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4eee2c2fdf7mr8631358f8f.26.1797839584647;
        Sun, 20 Dec 2026 23:53:04 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 55/64] ceph: don't open sessions after a forced unmount
Date: Mon, 21 Dec 2026 08:52:00 +0100
Message-ID: <20261221075220.308494-56-max.kellermann@ionos.com>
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

register_session() and __open_session() refuse to open a session if
the client is fenced, but not after a forced unmount, which sets
CEPH_MOUNT_SHUTDOWN (overwriting CEPH_MOUNT_FENCE_IO).  A cap EXPORT,
for example, may then open a session while the sessions are torn down.

Check for both states.

Fixes: 48fec5d0a504 ("ceph: EIO all operations after forced umount")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index dc87f1d2a925..174a30367832 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1140,7 +1140,7 @@ static struct ceph_mds_session *register_session(struct ceph_mds_client *mdsc,
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_session *s;
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO)
+	if (ceph_sessions_torn_down(mdsc->fsc))
 		return ERR_PTR(-EIO);
 
 	if (mds >= mdsc->mdsmap->possible_max_rank)
@@ -1855,7 +1855,7 @@ static int __open_session(struct ceph_mds_client *mdsc,
 	int mstate;
 	int mds = session->s_mds;
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO)
+	if (ceph_sessions_torn_down(mdsc->fsc))
 		return -EIO;
 
 	/* wait for mds to go active? */
-- 
2.53.0

