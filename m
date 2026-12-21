Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839551;
	b=Emh9IfYLWYZAWCxX5bmaexRq2z9FPvWLL+GwohmfHfvWxkw2T9YzjYvjJ67/A5AmfHRJ
	 rCCrHclF+0cmXptONY63FxsT0CVSVn0aJPDK4DgsUssGphvwq7MeYoBmQ4D6rFhLbkhZy
	 BvmmAVoHsUxdgrrDX6skFlFSfD+WGCyqnvwAJGuy+MJmc9nRRkNk8UNJRYOlW/ukqyOw6
	 5lwjK3wWxVU0aYpUjjext3khwdHNtINFB96ER3E2uxViMGPCjg/L1UJZQ75wyOW7dl0kH
	 DPQcVssOYOKQjwbGdB98yD4jqbAYdN5lXTlVvXe2qmKpqz3ehxyWMuPgKHYwzoTpWvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LAo/2zheMxB88NKIRJIgsgYMJnZKHTKNLOzAOGtFEa8=;
	b=ZWOpmOc8iMqak/JCcRxj9IDwCW759zJkAThowQpWTsgDPcqYCC3xeYSxRIC9nH7tlQkw
	 zZ6yka6gDIf2j1HrVWmoFgBZpb2dsf+7dHv1Fs+WjhfrIsB/2ZveJj35aWDaxr7n3+nYa
	 bEf9klfQAhTMssqoo8gA+EQKi8i+Kfn58d4AdrObhgYN7fQhl0D5051uFbHllnSu3r56u
	 8L/JY9ojjycaJmmbR8EYDHBboxFBjtq1n+fYT08StjK9qL8eaA2SrcIR3Gj2jpSACItyR
	 g6QFVGQ0dkIfj4zMFv9hK6piQszErvsQDYmrtsUVqxx1QjE2s0F3OdR338tpqgOMbjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AwLxjqdU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2014606A688
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2014606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AwLxjqdU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso436769f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839549; x=1798444349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAo/2zheMxB88NKIRJIgsgYMJnZKHTKNLOzAOGtFEa8=;
        b=AwLxjqdUilPEsX4AvHfyN2q/GqNkjwgskxMpq1Czv6MnPgcosm3UooVaNcHxY9mpmt
         3pZ1pU/bz4UU2Ftq3KqiLne4VtsDZ4wkJ5PoVGJkFFkzl2BWCPzELPC4EoLmeukJKNqJ
         tT1QvuCIdmvNWw28BkUXrSQ/oUvpwKhzGgHoZECdkD2/2Ful8ZwwjwQIfjENrNh+unaQ
         Ihp83xBlFMiNc6P6lIjFObPgOAA/nu+TQ+Uzguk+mLWAf3TL3X4B4tRDLo/oiLAnQ6OG
         Tc0pW/nhwdGtRxAVys4PJxHRQjgdAMrwpZXFCqIKwOzIRCW7nZhcFSIZJmw+Liln9vMP
         vZPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839549; x=1798444349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAo/2zheMxB88NKIRJIgsgYMJnZKHTKNLOzAOGtFEa8=;
        b=QekXYDI5Awl4dtKhWlsQgaJD2EGVWvykMYp0/dYlyTF01eOdTH/pt9AGmM2ihzlNdT
         EJbTO4XIqXtQUO9kG4PbwsEL3I61rPCWiGsmIP9LynXvns232XXQal/BDE5py1WsyJ5X
         RoPHh559BLEuVJRbhAbhXM682Xyg+IvsWQ5JStTDLzvuvoawVNu1wqrz2IbxEvieHaRW
         r0l0DU9MDL65i1JWstd/SX8C1/jV9IWX2Ew1IUc9pWTh+u0yvZ/NlQPlGAMlI9stjzWE
         Ti0HkGXham5TtjiclLfTTu9xuTqrcq06N8TmU+I5Lwtq5n2qbbA8OArAeO5y4T6Ga2D2
         gKXg==
X-Forwarded-Encrypted: i=1; AL+hErHTQ/qU4Od1iUT0ARwX+xyaZ6Ik+5o4BLPr1pRfHtxc36V1gCbTiVXqwBnnvxNFtjPhOB+LIsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGamV2pinId1VXqf9WYr9NCGsGlYk3gnnoH9Jlsg+0NoFL4ZqqA
	MeEmXc5VIVN761h2DVKhR6y+sqo1khJbhnQFHa5K2NPUJv81kGvcbXfSYbq1jiiwXnY=
X-Gm-Gg: AZFdTZdN4bXq/ocRsWou7hYnmSYTRbbOt0SySOlvyVjL85whanYGznExSfML6j1ItMW
	tuDHU1teFC3UC7nlQsAvL5xZtCteYjB9cC9BSzvGnRI6WxdK+AsEYpyRYIZ73Ms0Fim7ieDwRPH
	n0pdI76fnMVCTCzlrKHCfone0aOzq0QVSC0Gtlv30++C8gh0cBlXNsDoBrrpS/p9Ed0vlNtFkri
	sIHY4ZDpKrTDE5+ixAiqOZubkkUnQNLRVQnZisnp5TnCfT3a5L3MrNyuG68FpzpBN0gZECDIlsA
	lTM9RemRRwIeB2TPIdSHq+kZ3n84iH2u7O+KUA+hgOO7KJlirIY0dYayIpjXXPYCK+dy8lmkLXu
	x/crvRs1mDtPjAOjk9qU8ZMtRGFxiUoAH0YXiL0g8X0LlVuTisZnqCnHD/x76N4fP52bLnumjnx
	ERrNBRUDImU5OFkK921GfIsuFuW1KeAD1v8XIkOD2L6rsx+OG9/hONpGF6QnQJ7p4k7XTMejpyg
	em1AFk4D7dSLhQO2oPCvuXn8vdj6uJkG5ToFPQrS/Bv3yddD1gn1wSCuNY9Z4tPbJcqF4XJ8cdB
	SWkLyueBvQXQy7zPyLmPl5sBOssRG1e6lDyDIjw0KPub8kfXSHFEwZSgf9XqVfqQswvuYZVAiGm
	HGEDoRGq+nQKZwU6M9tiuqojJpH7DWELLUoFT+MTmAsDoX1RGPg==
X-Received: by 2002:a05:6000:4555:b0:4ef:e7b2:e045 with SMTP id ffacd0b85a97d-4efe7b2f138mr1192544f8f.0.1797839549319;
        Sun, 20 Dec 2026 23:52:29 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:29 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 05/64] ceph: wake unmount when the last request is unregistered
Date: Mon, 21 Dec 2026 08:51:10 +0100
Message-ID: <20261221075220.308494-6-max.kellermann@ionos.com>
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

wait_requests() waits for safe_umount_waiters while requests are
outstanding during unmount, but only handle_reply() completes it, when
a safe reply unregisters the last request.  Requests unregistered in
other ways, e.g. aborted requests that get forwarded, the unsafe
requests of a closed session or requests that fail when they are
kicked, empty the request tree without waking unmount, which then
waits for mount_timeout, or forever with mount_timeout=0.

Complete safe_umount_waiters in __unregister_request() instead.

Fixes: 2a8e5e3637e2 ("ceph: clean up on forwarded aborted mds request")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- Fixes: the commit that unregistered aborted forwarded requests
---
 fs/ceph/mds_client.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index bcce96444cf5..0ec37d065be4 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1370,6 +1370,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4235,10 +4239,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		set_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags);
 		__unregister_request(mdsc, req);
 
-		/* last request during umount? */
-		if (mdsc->stopping && !__get_oldest_req(mdsc))
-			complete_all(&mdsc->safe_umount_waiters);
-
 		if (test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			/*
 			 * We already handled the unsafe response, now do the
-- 
2.53.0

