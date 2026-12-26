Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281198;
	b=quvN9VwTw9V78/s/S4Ew4fGVVqjSVce9SsFGaqvOITellaOxohWSjZF4DxgPzxTdicxy
	 CshTXkS/eac6DmK3/O7Awg+1oZYk8prRuscf1kBbHR4x3ZvmwM87ZzQw1J2YjZWb/pn8A
	 z+6DfHa+3hm3KbJCQfY1UPgGnEkenKXnu3GNKyoZhKDq+CZQu7pfj2KC2KY9LtQFiTraG
	 J7i6g/4AC5lHvguDGnmFZBC8W1V6uTkcIisFSQliA2aCAQsrgK1jnVX53J5WeO01LlRW4
	 wG+qtMojtSCY5Qu3x0oS1MnFQIWGS8ScpSRUTbXjjSRIm0BLFpxAOrcJH54kQL2bJSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zOZaKJNtzpAKRcvH30im9o5kpRZTsfm1tUzWzQDnB2k=;
	b=Arhb7l+r92InwYo10km10Hu6fFU57KGQ+Bm2Lq4AnhbAP+r1PokN6C/psjN6UyEGx/k0
	 0hsMr1dEJMqEZiG1afD2whEVS2sYtwC64GIEGNYaT/UjhhA+M3IkIf/8kqbN9XVPHi435
	 25GqxSHRPEEFsY9loWPKbP1zivh+jdrmPUzoNIYNVevn1IfjtKjqukNSJ7ozqrO2OeUBv
	 Scm5uQ/WZq8QekgWMKtLosaPsfqptnkav25+YGBDM7wCq/6PzZ85mTNJuxsmuRjTWrDd5
	 5DdKikzrPWY1uFtmIdq/2IExYZUgDHFPbtHjzK4aKyH5vuQqIJBkw/DT59rq/oeP2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUbWjhNu;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EBC606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 10:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EBC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUbWjhNu
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d387cb0a3so492691eec.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 02:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798281197; x=1798885997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zOZaKJNtzpAKRcvH30im9o5kpRZTsfm1tUzWzQDnB2k=;
        b=ZUbWjhNuK/eUPNVmPjuJE2eut6ejMOo0hGoc1DpmfjMWtmGr3tmcmq4Yr0vrDcBqDQ
         v9nr0blTknWebQPLkm0bop/S/lXVIEKGgdNuS19HpPMKr1ptuM4F79CFqDJIo4cVQGsx
         SlJIX2k68JjC0CeUi/faI5CVjRpJuKZ7VhwZq6ZhNbAg1Jum7IajBXPwCJyZu/8x5L1H
         Nqa4uBlNnNxPPbWjpJS9VzNRnBNajXXXHj6LdGuexEeTJmwqy9pHz+udztiSxBVTp1zr
         vl70MP9CGIHkfrRYD5JoIw6zpX1VGXx56Y+Y/kqQusdUnCCZs4WQ1hoBacTb/T9ax2st
         2+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798281197; x=1798885997;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zOZaKJNtzpAKRcvH30im9o5kpRZTsfm1tUzWzQDnB2k=;
        b=BCThoQJ+Si+dL+LdJBj1p+ydHsv6wBc0SiCi9e0qJSRyYKhVPAGVf5jSFQPp+/OFQv
         KGd6VEWzqmgNwYNs7LsfadUzKgoIwxu1Q9aaX1ztO0hF4yh8vXPyrxJoEw5UpnYRH+zB
         DzZiXmENi9Co6zYvHyuiI7S/SBxMj3y3NjiN2hRUTeusC5vB132c/jqiX/CGQ4wf6U2P
         wRgOwgEzLhZMAd+rqLVrekG9vn60Z1mLGSIMdYkOX+F8/NYCvC0ZtwgSEPhOc5Q4C7Dr
         LEuB3iPf2pqi1m/W1R2MXs60g1pY/dNxD9GDsS4cxeqW5D4IRahdqlnSzn1q2x0wasLF
         vM4g==
X-Forwarded-Encrypted: i=1; AL+hErGfQxv9LkqWPlmT+zgB6K+6hZ1almTrMspelJi5RxU27XC5AUQb3hpFHPj20TmgEKBKZSIVekk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+NDVRsoGgidY1BM38aUXe9ITPDqTStVL1xEvqbfuk1lDyvj2w
	ccaXD0zkThsSd5M8b+uyk5KI1R3pZRD7vumz5PjC+EuYocSM2H/DRwlE
X-Gm-Gg: AZFdTZcd0qdXzis0W23xMAF8grIGRb7XtoEelS9/F4ScK5CQkLlq0bmuxTZEvJn4U/M
	99Y4MR4VZt8ZfJk9UOurvMQsAoO8D6c25odn7IrSrBAoEyBOXITGWzVCWUvo7L380adMYIQIu1v
	ztlJXNI8ex0mgx2vqQOyr6v6c0Irp0a6kD9YMPz1Zy4ROAv8JusyOQeN5JR7zxPl9uHn6ef+g6h
	2gPPbPvAJsZherEmiPkYvsHUTF/ORSjgQxhq0wZujvrqDTnCK7Z4qytRuc9/Zm7tl8A+53MIldk
	WhTUrhKeChC5CYbCOtwbFj8m7iurfIh8HNias9CvNNOy2QxJj0/8jrsJhP36G7XfBYUlagrnfs3
	95zIK/2F8QHtwHUp69qk0AEqCuprvYAnJ6h2/leufw28+XVWES+dCJyB1gy6yB45wLvzpWxIthS
	90Cj7xmWPShE0lnj/63fh5h3u3AEAAqBnLykBiMAmvNhD9UZQfFGqSAEzEPRiYEr81H3N3uY30s
	zcw3y6O27LP+d3qOvx8+zn5qbSXI0YH+kzcTv1cKYNNqO2CoDGbtN7XKptEi+ytXT2iEINFMiFl
	/zTC5Ol0rF69Mc+dHw4yv0k4JtLiWrlnqU2yIbSg202PS8DncPuv8d4H1/QkhB+QwcqxMdPiQ+T
	3jG1vrhK281Kf3YF5tlkYT1c=
X-Received: by 2002:a05:7300:f409:b0:38b:7ca7:3a33 with SMTP id 5a478bee46e88-38b7ca7480emr14047833eec.14.1798281196602;
        Sat, 26 Dec 2026 02:33:16 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm16635255eec.9.2026.12.26.02.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:33:16 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-afs@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+c09f7e87f6209a56@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net RESEND] rxrpc: rxgk: Initialize challenge control message
Date: Sat, 26 Dec 2026 02:23:05 -0800
Message-ID: <20261226102304.261699-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

rxgk_challenge_to_recvmsg() copies the complete rxgk_challenge structure
into an RXRPC_CHALLENGED control message.  The pad member of the embedded
rxrpc_challenge is not assigned, so the copy can disclose one byte of
kernel stack memory to userspace.

Initialize the whole structure before filling its meaningful fields so
that the reserved byte is always zero.

Cc: stable@vger.kernel.org
Fixes: 9d1d2b59341f ("rxrpc: rxgk: Implement the yfs-rxgk security class (GSSAPI)")
Reported-by: <co+c09f7e87f6209a56@bugs.sh>
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
Resending rebased onto latest net/main with Simon's Reviewed-by collected
(no code changes). Originally posted in Sep 2026 and currently sitting in
awaiting-upstream:
https://lore.kernel.org/r/20260918145705.1511737-3-bestswngs@gmail.com

 net/rxrpc/rxgk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/rxrpc/rxgk.c b/net/rxrpc/rxgk.c
index 77a67ace1d24..799772b0d847 100644
--- a/net/rxrpc/rxgk.c
+++ b/net/rxrpc/rxgk.c
@@ -756,7 +756,7 @@ static int rxgk_challenge_to_recvmsg(struct rxrpc_connection *conn,
 				     struct sk_buff *challenge,
 				     struct msghdr *msg)
 {
-	struct rxgk_challenge chall;
+	struct rxgk_challenge chall = {};
 
 	chall.base.service_id		= conn->service_id;
 	chall.base.security_index	= conn->security_ix;

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.56.1

