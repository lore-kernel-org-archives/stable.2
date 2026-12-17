Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526827;
	b=fRvDDyNcF2s2Qm9UCp0bo5OKwCiRQbgMAGNyQQvcnbiQwuSskMt1I3QSGSQNycIYUyoh
	 k8nvWPTRs6rbWaqzGjAbNHAAQplb0yDb6jDWyinWhbsKlRS02zmKDssVXwH+6QJ1hrtXt
	 JNZuEG6BnYnATdgIK0WVeJ9GvlKsSoY/4efMTh6Hywyxc02xkvBZTYapSyWI94HQ4NPBx
	 KEsAmhanJSjMlXQBBKsd3tX5CgEVvXzt1WjZACYl+a2cKrHDKbxZnn90Pu46O72VkGF3k
	 3KPJifGt1/iBOCHZA8moEWQPBBCvkHLZMBcEU6n0rQcdJnVRZ7s3SXMNzW8ibO5pBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oOyy52AisgdtFaLZJJE9+N8Mf+p86vSFCFC4GRls2bk=;
	b=LstLt5q2GXtqtw5ESXXSCnerEinNpPaR0ENv5KidjhwlIp3P1IyEIE+RaWjGN4IpoT/8
	 lLRiRcxsyQp86Wq9wTrPsmxlDIJwGP6/e+bhuXUDZYImowHNwsAh3UJIJBW40jlcyowel
	 OmkUZsWRVEZ7WRfZFgJe9WoidijYMgu3yEkr1F4Kmsr1c1dFfP6qB+K57OWyO6Qhk1bwp
	 XMhv0bZ/HFceLNzX6uMMEjbqR/MAoa1M3IRkYOTV897keCcu635veqFlkE3pUOJVKKFRy
	 N5wWG5BqMWRnVRDJgk/Lt5r/0aR8nADyvWYV88uG1ep6VgBvcKXU38Vf3S8mgr4xswg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=W5Pf9OwD;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A940D60A2624
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A940D60A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=W5Pf9OwD
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so563064f8f.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526825; x=1798131625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOyy52AisgdtFaLZJJE9+N8Mf+p86vSFCFC4GRls2bk=;
        b=W5Pf9OwDNlyJxw5VMXpQIqbgMHkaR3Lb0Q2v2MGDyrmDE81ujVKamPaa9aqcicWGpV
         S0b0rQ6ijsuRUC3Kc3bqOQmTvZSd8+vnSfJhE+y6G+zasMuU7v7lRhk8HrZBmH/2VgIr
         iZLHBEUgA1DjlJniANhdby8/c+dy+ytYfVsEEb566biRu/m6yES+YurIz2zG3wLeql+l
         q/wE0rW9SQNjBszIx4PP4hIiNjNw8VVX+YmLubPcMR33imVOeP/lQn6o8p+AKd5ajkUm
         aTt8s1XJ1DQYI/IAiwl37ET7Fa0V3Ca0XxUnvCWWEOPVZQUu3NB4SFLbOF3H+b9u2gUI
         k7Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526825; x=1798131625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oOyy52AisgdtFaLZJJE9+N8Mf+p86vSFCFC4GRls2bk=;
        b=C7ljkPBRlylVMykJMo6Q20/LP0vi/YkfbXZvOTtgZQ67r0olnuZ9yf8w68nJHUFYV5
         BGiLaYjoepVpBLs6YWVHDC1zrX9+l6DSPD51NOVBz4pK2PS0j/HPJm0BE2l5Hrw84oYT
         Zxur0ztNMIFfSj+42uGRNZMmoxlBgJmGd2lpzt+ANxTIul6DyvPn1TQJYresA94TC3O+
         DhfFDDupgCtce74mxSZplxmeyvPqvEysZkFTst5OKlxNakrYitYquF8BarwkGBlO/Mrd
         aWqfSbYzhwJntVSGZ2aXGBxe7+dPbkH8yCpJ8mix++6YFPXE7NbxM4rXVpX7G0ADu3q9
         8wvg==
X-Forwarded-Encrypted: i=1; AL+hErHdc8PAIbGQoQO77phhR2M57z682W/ggYHTf9PZZq8UfX1DBFYrNqjgNL5gUiNzA7Ua2RVZYtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW7uVJY94+7Oc/SLUg6AWdSo+jcDZIym9sl1is7VUcQTTJW2id
	NxmQY8OcDxAIuOQZpo/Od4tHwWnrOdbqJWsA3OGmJs04gTX72qamUKec3p4dqU+DuqI=
X-Gm-Gg: AZFdTZet8Xo+YdLkEzf0uZ4nT152sy1M1EbUIsI75nf0hASj0JOUoykkEdse9w69are
	INUL9kZdB1X9siF5YdnebsxWZiuy8qSl7ZBLGyy3728kuBCfH+czL/RCslLXdN05OZ2xYjFtn7W
	MqeTYkfWOzCf3tmBMkM54506QOVLZVG+s3k2T3PMWpn98NEHRO2TkjupO4S6G37V/hlD1HpEilY
	AhfT1aQgjTVwhd+h+CknvwY7PyC9MGsYpQ3as7Rs+B2DhtgRNouE/cDLMdYfY0nh6Ro41kxV/TH
	EJaz772xZ+vR7NT+T5Ko1HVNbLZgKKWgkSu0mYagXq4pzSJP9g4eI/buHPCwbutDav67O4Y7ZET
	RptngkXEVxEyWP0niFOCVF9r7GFUIl5l+ZJFyVGpQBhGYwzcRshgml43vx0rBOELiyEQ2tfLGAk
	F0pYOO7DmH2Zhu5KSMdcfh8LYg/z5WrSY81MCZSvs+/BP9Hbcr/FdtNWxbyew2VA5Fgpujo684C
	fAoxlYR+ruGOCvkpSC3T3dfAzfJZQNLdw3ASAlfKDcb/Ucg5qO/GcdMqToXgaoBUnbAGeO3H24H
	Ye5DmuyiOE/VWQBYbzxCK/npLdQkZj6c2q9hRuJvdONKw51HV5REaOuKWLVdjSJJmWcGPo8aUQk
	SDGpqykmbk/Hkjt8ZuNPtbCbyK1ecJxvBI9HQQ+NO8spHXOFrffmHE0KKgygYS4C7rczvAQi2
X-Received: by 2002:a5d:64c9:0:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4ec1e6125acmr4411359f8f.15.1797526825187;
        Thu, 17 Dec 2026 09:00:25 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:24 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 25/43] ceph: take a reference to the session of an async create
Date: Thu, 17 Dec 2026 17:59:37 +0100
Message-ID: <20261217165956.2732454-26-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

ceph_finish_async_create() passes req->r_session to ceph_fill_inode()
without holding mdsc->mutex.  If the request is forwarded meanwhile,
handle_forward() puts that session and __do_request() replaces it, so
the new cap may be added to NULL or to a session that is gone.

Take a reference to the session under mdsc->mutex.  If the request has
none, it failed already; fail the creation then.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 8823f256da93..f81995ed622d 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -687,6 +687,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_string *pool_ns;
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
+	struct ceph_mds_session *session;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -744,10 +745,22 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		iinfo.pool_ns_data = pool_ns->str;
 	}
 
-	down_read(&mdsc->snap_rwsem);
-	ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, req->r_session,
-			      req->r_fmode, NULL);
-	up_read(&mdsc->snap_rwsem);
+	/* handle_forward() may replace it */
+	mutex_lock(&mdsc->mutex);
+	session = req->r_session;
+	if (session)
+		ceph_get_mds_session(session);
+	mutex_unlock(&mdsc->mutex);
+
+	if (!session) {
+		/* the request failed meanwhile */
+		ret = -EIO;
+	} else {
+		down_read(&mdsc->snap_rwsem);
+		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
+				      req->r_fmode, NULL);
+		up_read(&mdsc->snap_rwsem);
+	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
 		ceph_dir_clear_complete(dir);
@@ -783,6 +796,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
+	ceph_put_mds_session(session);
 
 	if (!ret)
 		ret = finish_open(file, dentry, ceph_open);
-- 
2.53.0

