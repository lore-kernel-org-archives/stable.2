Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647933;
	b=qi3OJoqJIRzoPA5q/NoNT+AmmvwOHIZ2KPhZLrJah6L27pcZs7314gkQ2KFFuoe1ZhP1
	 Bvq7jSK2I89Pm84LTMz3DcF+bHe4tZCsPx1b+nSR0cXZRM721heYH/GzWohTkjkT7TXxC
	 seJYgZisbOldNcZHX9tnQ92Y0jSbi9/2PaSkxBBIAtQPc3egABCrMWp4HipC30OP7D6WQ
	 3KpLNWx/UbvfxN57Yh1c6Amp/8SHJ8ygwoYWqHGlkFnbE4gS5DnHJghHEzfQiJUg7540X
	 DZni++ZSguvSYnlWjXr3qicUeW0ShfhHBYZCbwB1hHf8ArRCQbPKw56vr7DRoWByAqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647933;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dYC9SBEwdoU0xEVEKoB31wo95FH4kncy8MCvQI7bekQ=;
	b=pAN378TY5XkW2el/zDity8FOafHyaDEEs1G0sG+1vaUYC4w3KLTx6TXZQWG5Wo6Qg67k
	 yCej8/4+phCIV8xuAlxAcGiRjYh/tXyEDqWmpSw0g6rhtVmzzgUO65dyH7lkJ2mx/ArUO
	 oVJdceOglQYz0ohq+Ks/uyzJLOvWt9CWbYPvLoJFgmhKiwkjetjrqh8lvUEMwrHTRb+fo
	 dqyMQYibNf3bY63zyc/ZJzMrEK12tn4neM2Aolh7FvT1kz7txstYhvy0Xn2/1wG4OI+Vc
	 xWoWpcFD9V5RJkcs+HGmyJCmKL/4+AnBM4/mVZCOLoQNuJ6dK/njUDCU0GrF8nmMsIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=CxJ8rq6U;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a8lA0oVm;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A905E606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A905E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=CxJ8rq6U;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a8lA0oVm
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A665B1400388
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 11:25:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 30 Dec 2026 11:25:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798647931; x=1798734331; bh=dYC9SBEwdoU0xEVEKoB31
	wo95FH4kncy8MCvQI7bekQ=; b=CxJ8rq6UQ12MAkgaPAfFFG7TiPJ0tmeWY2bX0
	RKMiiB5CAHXNKMpL0wstcacCSgK74wl47YjV/JqvD2hsR/0Cs1eM1vd++ERS9Jot
	Gl9BIwoukpFGy79veBGJ1A4Uh8bvAP8+iZBEiA8XEFrMvQA3lrMVbQ40MZwUN7zT
	K0VAecHDINj76/5Cgd/me9OYmZWJCnei86Ja7qfdbsLMeUZLhnlo6GJxoR6P6PFR
	Y8E/6grmjS0NPzKR1dLwuGcVWx3LerWyQtZQvVKUTrQ8+5Geq9ahVFLBvJTWqbKm
	hCLIpnrx/xe8OX5LxW17zMbrel9O7PxXbas9Psdmwt3zYztMw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798647931; x=1798734331; bh=dYC9SBEwdoU0xEVEKoB31wo95FH4kncy8MC
	vQI7bekQ=; b=a8lA0oVm/06KLNwxp9DD/ZtSFcubln5e+fFVP/IaDFxH2FDQ9Ez
	yXD/DPghaN9/mRHb3yMl/DNd4ti4tlro8FC+o3W5aUu1LPWh7/o5VcnmTA3JbLFh
	cqPyvzQ9/j4LiiHflNSoMGsWJNQCkVa0D7JNMygC1bWIUOnkP6JMdrlrLn+oUykr
	oEcVeVN2bfnB1Xo+/JAjb9xBW22Xfwp2qCnwXHAbSxoHl0x8Yoi7Vf8e0xCMYwMW
	774RGCtDfEQMTSEVetyL4xb5Ib4h2pd/VZcg7SulAWVtg8wz+k0NdNpWOXq7Muq8
	xW312p1iyMgPY3ePalWvF11UCMPqh/bjgwA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798647931; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:h6ILNK1GWoyaEiCnNEMLRrIjfdZK7BY1SF0KyxduKm5ojnt
	m5JTfAtXcvxtSZb2XWBdB3BpH/DqfqjxdQN8YACzfxZmakIuuIBYHtWt1c93Qjx+
	jSb+DvoL3CWpNM1EJE3U5avFy/pMG5XoO7nJ7uQe4vAJSAJ9Sb6khu5Xi4M93hGe
	cFrtKw9Wr0azdXoCsxb9DyvqZUWXINx7Gg6bb7JdEgs1EP0SBCtCVTUT/rutwhKR
	HUq01dy6TuDk2clYXRH14cRBiisTGJod4jCCF8yZtT8AubNDWObDuUWKn/PvkWD8
	nLCURMvOa0ZhFACq27K3wtlJHUZPoBBbKOo5Ttw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:u7um+JBUrI8ARKYyfWyhw+jxh9QiAzWy9l/Ze+idiaU=:2inhlgryBfqM3Ok6iZrMdI4X0cSxSASLwJ8Py+Es6mY=;
X-ME-Sender: <xms:ezA1azL_FZr3pOGlidYlGvA8IM2YTTFa4lentSgV9FLns-MGQjdKow>
    <xme:ezA1a30CbItosQQtrzELBEEBbir0UwpFf2tjDKDs55GmdTj1uNaANvYXCNtSPMWQM
    cHQUPCrWQqGSAkiXHASm1BdNdzkBvdk66BYmuGB3CaaUGH9LHUHXTkS>
X-ME-Received: <xmr:ezA1a54xKmCSyiCt0LDEQDib-1X7eX5mv92VYSoZI9m9dwXU1VZyhy0u_VavsUhz>
X-ME-Proxy-Cause: dmFkZTEQoEe5HIS+eUrp1aRaVuPdCZby28cyxCWREXB5843ZV/96cGCp/ir0GnSjMvyBst
    5XLpTvoY4EPJUpkVIT5De9WjoQ5r3nnU51ywZh/MTM5WRLOmi73L+lp5I4I0V5yoGMqJAk
    H3K4KDup9u8mCnSDAPD5cNbhaSihIHHbJhS42mkyJIWczSdGbFCp/bpRMlUyKTep0A1f9z
    GkCSjYslKpIEmQRAdRWR6qL+buPOr9LkFyPmFEajI+eDvmOt7ogWXlRxnha9mhi5mKRtS0
    prnzi2y3DRF+EwZBVZO87osY5P7N7s5GuLphwl0+2LdgrHjeDoqb4mkh41Og1xxV6j0GN0
    4usp/xvV3tLVO5xCumfC039/+J4zaly/WEhZAfPFr/Y7HEYJ3TFCMycceLlccLnI03btX+
    Ti/zufTpqJ2VMWQbQcM3L1qE4icEK2aGQAgInTN0/oRmfhrqlFNuFrUvsM+R8etXg8s4d4
    5XL9ck71XplZwL4pw5VgVG4XMwNrGQ8g+cNcXkdgKydAZBovCWw9PUuGDf/hCHkQFH7+xc
    8Uv0KjL17Xa/BceM+AhAWoCaOzBq7au0dQztKEorTeCtKS/Px9rsQTv54urNLrH04pOocj
    xZc3w7Z0AEWd51pzihX0eMQlcf9Cjo0TBuA805wqfB10Y+6jm2k/Zq1NjO9g
X-ME-Proxy: <xmx:ezA1aw90gO7Dyj0CjzITjLU3RyGiNqfpDgwokktGxQWX46A6ka42pw>
    <xmx:ezA1awVApWjqI8qWY1wIUaPVxXw7djW1qX2Jih8uN4WWTQiLMAeblQ>
    <xmx:ezA1azq75e47CjHMgKWAt1U3sIb7jSIz_2z5WEnh7vpnM3etxxcy5w>
    <xmx:ezA1a6mRC5dp1D06Mrrqw0ZhMzHhn7QSnP9iBsTFSTQTRD_LvOZm1A>
    <xmx:ezA1axuOI0azOXVLvIeVjFnPRN9AY_3Gt_Lo61ozprZq8vCa6UPC0iqY>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 11:25:30 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: do not open a directory with O_PATH if the client can write
Date: Wed, 30 Dec 2026 10:25:17 -0600
Message-ID: <20261230162517.777920-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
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

smb2_create_open_flags() uses O_PATH if the client only asks for
FILE_READ_ATTRIBUTES. For a directory, the function first removes the
write rights from the request. A client that asks for FILE_WRITE_DATA and
FILE_READ_ATTRIBUTES then gets an O_PATH file, too. Such a file cannot be
synced, and SMB2_FLUSH on the directory or on one of its named streams
fails.

Check for this before the write rights are removed. The directory is then
opened with O_RDONLY. That lets no one in who was refused before, because
smb2_open() already checks for read permission in this case.

Fixes: e2e33caa5dc2 ("ksmbd: discard write access to the directory open")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
 fs/smb/server/smb2pdu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index e84b4374e96..17b5b517580 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3473,6 +3473,7 @@ static int smb2_create_open_flags(bool file_present, __le32 access,
 				  umode_t mode)
 {
 	int oflags = O_NONBLOCK | O_LARGEFILE;
+	bool attrib_only = access == FILE_READ_ATTRIBUTES_LE;
 
 	/*
 	 * DELETE alone needs no read access to the target.
@@ -3501,7 +3502,7 @@ static int smb2_create_open_flags(bool file_present, __le32 access,
 		*may_flags = MAY_OPEN | MAY_READ;
 	}
 
-	if (access == FILE_READ_ATTRIBUTES_LE || S_ISBLK(mode) || S_ISCHR(mode))
+	if (attrib_only || S_ISBLK(mode) || S_ISCHR(mode))
 		oflags |= O_PATH;
 
 	if (file_present) {

base-commit: 34b91770e8859bfec71f2363fba7af4b71728a2f
-- 
2.47.3

