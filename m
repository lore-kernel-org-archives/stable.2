Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839573;
	b=ocn7qHYE7P/TtB85VwcrehF6KrgIPP515vP7xw5FXHJd3MIwxI2zdLNgNks/nNfjNfhl
	 Lwu/HyGee9V3qwYV/crAWlLagTRC/JuvPV+3cZXHM4bw1q+Uu5+izOZWH+0DZjzAfgGfv
	 ZAVMFAaJcO0zRGwjHAIUj1aQEGUeBzKsHNhRS3pwiabmsYuTV7Ty0Nh0dP0ox14rUcCpp
	 cBAglSTfMxCmqk9DCyrrCUWR2L0+Gcgdl4e7oWm29haf6vDaKI8+W70GyvtH3mrvsrztZ
	 LG/qsMKtXoqY2k3lZLJApgWCVHO1frV8MeH31pTxGDZBPP8AmfWrCKKFJaeyEVUxRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OgvuZSUzQlVlZC1WyAcwT6PTfe9X0oYMsfmh3st96vE=;
	b=nAk6K5H9cKpC3C8D+w1PoDAXPloT/XRcnpi/waz0IjQn4xWWzfO63rWI9OwHBJRUDhao
	 xAWHcOiSDRfUIuy/7w6Weq1tU9BhkDLwk3FgL7EOtNZwVods04QWSI7DkArsQPi4QoSpm
	 g/ZpUxsdu6f4DGATNX+0L4N2YEK3G1H7IWSxjduuCNkqTZBxHsLUPeSN8P3+dIS7f3vZZ
	 bcilrAB07RmWp+xgwSL/ek1EKKR8fqTZTP/vRjdxTMrQki4PGWPlw5QBeEbqbqy/LpGft
	 Nxk2K07ds7R452Q2lgAKEzS0wSPco96KNc2IXzYXEH3sPOuwfCLdKu62Vf44WrU8NOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ve1f9GGY;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2E460704C1
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD2E460704C1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ve1f9GGY
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1008278f8f.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839571; x=1798444371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OgvuZSUzQlVlZC1WyAcwT6PTfe9X0oYMsfmh3st96vE=;
        b=Ve1f9GGYjO0nuw39HE5kSzyfLrfVr5LxcY+7lOYdwz5V6kbNdZSVy6HRyXmyTy7EcX
         7aClBgAcmaDOxymPHkzfmqBBMnE4HyEg5J2epK4fUHPrg/fPGhlYrmKytC1KOQPfFeqc
         hl/21gELI5lkOuJ63bYgJo0QdCuV+D5rWKWG+e5z6b8Ie98Pqmwy8RJWSf+wypih2Bp6
         fe2qo9nS7pZ5fDLYivScHH5k44TxTFSC4m7kbMTJvvvskJDU1kaoLjFUFZrifwxcTkhK
         Gp356X6vXoayxpgBEhEOqtswTUSZ9nx4gyrmhGLR8SNdUezGKirBhx5K3KbDZ3j7/wXB
         rnTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839571; x=1798444371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OgvuZSUzQlVlZC1WyAcwT6PTfe9X0oYMsfmh3st96vE=;
        b=wpZhfgD4JagC2kbb2yOXxQzxvGftUM3wGl4G1xg+o5IoOI1E5HCHfvAjU1+17pIgh0
         95O94GLbc1VEeSu0dj6+GkED4Exx3rlZH2aQxAnkxVnUaZl4MH7ijdrdm2qRz4lPTVhP
         slCUveQCx4/dozO4x4bdVGhLg8o5AD9Xay9rcRsOjjLZuCFDXKQUsHz/FOVartRVHFGW
         EMZR9OuGReD0XplbhWe5RPlvNk76K+IN+bdRRe2wUlcfKyG2tsX+AYYUpegVnxr9EbSk
         dr/t8qqkeXfBuFDfzsXCMz2sik3jfH9IBuvkQoAKTH013p0LAgdiaiprsAP0quYFG9IJ
         xk9w==
X-Forwarded-Encrypted: i=1; AL+hErFFmhZzEOetOcGSUdSjomP2xaiIEYX14EShpd7lnMtJ13/Ntv3PFU9jf/VZvPCGUq+N5Ymk328=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfxH998ue3Y5a6xkcd2YqsEGCueAZ1n59cZguUBmCwR+0yB4/4
	pcxUOy9No6EwzQWS5vqxR+WCZspTj/V3kXbgod/7Icf6vl28ddxMqglsUkv8Qr2ONU8=
X-Gm-Gg: AZFdTZepSIblUsTiN8ceo1XvvNOW+Fq9HpUP3iTSn2sPgF2LQRVdUdMfX8OrjB8G/nD
	tR9MH6vdQzXdNSDpfPbqV54cF8s4CJWHBOMjFpP3ym859eYFznp5Ue4hZaKSt7K99K3O2C9KSII
	leA1buVzbvckpJciTdHn+wJuWxkJ1AqS3q+R++8ZveUeyjrJ2CgGx1o/BO0OZs27C45D6zaxppY
	zULro6PEf0Wqx+1K6gsA5eGIdMx6+5rhBmNdUzK104qFiAsZclbagv536S7hA9Mp2cGoO4szto5
	C9/GHrzH6ixAcKP0CbbCsUEyq/fLC73RhMYBX77+ZShVKS88n07Mk8d3eQfFpZqXYxpUWsG1CQD
	M8reEKLcCuY3HWiR19WO0kJHVuN2R8us6X50Mfa1XytR/6U6qPiwaviIURyVvRSvQrtjvsIoQIo
	69BMJ/Dri5f7G60cd67US2VnHeB2x1PTdfNZCtO1n/1uwUH7LSk9TRjHWFZu2+PZaNTwLSBUiYZ
	tCkdD54gLPgsYA7CW+6rq8QL8yun0Nb6j5Kca51CPKoZfRPOcUiOJT4jXBxk52nppUIFRVwjyD5
	0y4UCP7kVDmsCUnMaAcTH+CanoNTXwc516niTDc1GwO2NY/xt6fh1K/VZ193UyL96EK8eHBoj5T
	c6FFaobFVe5yvEyfxK1n0dM55ibWGzo6BwFIKHapMChSX5SXrNKA=
X-Received: by 2002:a05:6000:460f:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4eff30f31acmr133727f8f.26.1797839571255;
        Sun, 20 Dec 2026 23:52:51 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:51 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 36/64] ceph: mark a session hung only if it is still open
Date: Mon, 21 Dec 2026 08:51:41 +0100
Message-ID: <20261221075220.308494-37-max.kellermann@ionos.com>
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

check_session_state() marks an OPEN session HUNG once its TTL has
expired.  It runs under mdsc->mutex or with no lock at all (metrics
worker), while teardowns such as a forced unmount or a CLOSE from the
MDS change the state under s_mutex only.  If a teardown runs after
check_session_state() has read OPEN, the torn-down session becomes
HUNG: __do_request() sends requests to it again and may move the cap
of a forwarded async create to it.

Change the state with cmpxchg(), only if it is still OPEN.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index dedfe575486d..8aeab0d2550b 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6492,10 +6492,11 @@ bool check_session_state(struct ceph_mds_session *s)
 
 	switch (s->s_state) {
 	case CEPH_MDS_SESSION_OPEN:
-		if (s->s_ttl && time_after(jiffies, s->s_ttl)) {
-			s->s_state = CEPH_MDS_SESSION_HUNG;
+		/* not after a teardown changed it meanwhile */
+		if (s->s_ttl && time_after(jiffies, s->s_ttl) &&
+		    cmpxchg(&s->s_state, CEPH_MDS_SESSION_OPEN,
+			    CEPH_MDS_SESSION_HUNG) == CEPH_MDS_SESSION_OPEN)
 			pr_info_client(cl, "mds%d hung\n", s->s_mds);
-		}
 		break;
 	case CEPH_MDS_SESSION_CLOSING:
 	case CEPH_MDS_SESSION_NEW:
-- 
2.53.0

