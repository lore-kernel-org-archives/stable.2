Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296417;
	b=K70jcn+OjwArv+IlGyvWt4p5jGLc46eVlqLViqHFrvkcGurngLAToL2Ty7Ov2Eu2wLJ5
	 56kMgfJqqDtMM8qgH4LBxe3IGo6MJM6bl6oqCIdNZbArL2BN6jrkC6is7tmVkpMHvZaHr
	 qIWHzfgqRHZmMPGOt1A3xfsR3SNFL5/X7TECxPeeuANQe2YoczeyhFF20a4eUNsQ8UhMD
	 cbPh7eMXsD+KbrsEZUCTMkpLlrTh07X8H52LHenSeQr7+ydPIm81z62kbTDeDfJfSnBRb
	 4fJin8t/OriR0jqJM/x/CildWCAZSdz6RSqKTPnis7tDrdyGlq0fXlXmnWLLGND6Gng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296417;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=k6Y71DntPY1tk57t9DTDEP1dh/h/22KzPqn3G50BNjI=;
	b=hq4kDushtaaefa82+xOBM/FJk5XKyfOXASSrvoPWJXlePl+VCi7N3ev5V7aaXYdhPe76
	 s/0lcGe4MoKkCnKyfgKhtv1OAnzwwwkxBX8yR6Rfwm+JhfKVSgl8qT/tjNEoxkmRD83u/
	 aPh7LtPHYzjy5mMj3+fAmtl5FU0fK4qSWCQe8HmH7Rjs9EAvh02LKCYGZR0i6snM/5J2W
	 ivmMYoVVsNN2RRoxhBqK3MyWM2k/AEJ+v63js2hH/55+8XmWA/lCrNBQ5mmv3JEtjoFeg
	 wRg6gnHmMjNcRe4ab5xUkbEbNFtL0EuX85I1YLVIGy1lvW8eIAkMn/IyJ80nQQkuK5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nVRqueui;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CA8606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2CA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nVRqueui
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797296416; x=1828832416;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=k6Y71DntPY1tk57t9DTDEP1dh/h/22KzPqn3G50BNjI=;
  b=nVRqueuibkg4nxw/NC1ur5kVRtq85iIO2kZtOTmH62w0IOhMu8Iha2aU
   b5V9FvClLAeACjgu2eihASR7RQ5u27wtzgtfUOPJ5XQE8tAQwhayoKEgH
   Pr0qX0D4dGkK/dTNP8xYXIKogjUFBO5kjK2z8V4lw9x8bacZGY6EPeryp
   Iq2cFmKT2krUl3pOWWOG3PeWXIXcLpIc3C4NBABfRzph9S6bIdbzi5x6+
   hCaYgPhfXFckJmdycOEZhxGkvLOt/eJIqpN3WumqVz/0+5itZkB7Bot57
   vImtYAsxa2FaDidOKRDUGPDU3Or97K4wtIfLE63jiRfv3hzcl4LRDElQY
   Q==;
X-CSE-ConnectionGUID: H1sEZw2iQuuOir/NmglBgQ==
X-CSE-MsgGUID: 07ds4WBlSUSPB8gJeJbA7Q==
X-IronPort-AV: E=Sophos;i="6.29,101,1794873600"; 
   d="scan'208";a="36966604"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 01:00:16 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:15070]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id df1b1cc8-7767-4b6c-aa23-67a0b2891751; Tue, 15 Dec 2026 01:00:16 +0000 (UTC)
X-Farcaster-Flow-ID: df1b1cc8-7767-4b6c-aa23-67a0b2891751
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 01:00:15 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 01:00:15 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: =?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>, "Xin
 Long" <lucien.xin@gmail.com>, Jakub Kicinski <kuba@kernel.org>, Mark
 Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.1.y] sctp: validate cookie AUTH state before use
Date: Tue, 15 Dec 2026 01:00:10 +0000
Message-ID: <20261215005936.476323-1-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>

[ Upstream commit 3dbb44d88b1e94dd31fe43588af7437b34b44d56 ]

When cookie authentication is disabled, COOKIE_ECHO restores fixed-size
AUTH fields directly from peer-controlled cookie bytes.  A forged RANDOM
length, HMAC list, or CHUNKS list can then reach association consumers
with lengths or identifiers that were never validated against the local
backing arrays.

A forged RANDOM length can cause out-of-bounds reads during key-vector
construction.  A forged HMAC identifier also caused a 32-byte write past
a zero-length AUTH chunk, providing a primitive for a local privilege
escalation chain.

Validate the cookie's RANDOM, HMACS, and CHUNKS parameters at the cookie
trust boundary before copying them into the association.  Reject invalid
types, malformed lengths, unsupported HMAC identifiers, HMAC lists
without SHA1, and forbidden chunk ids.

Fixes: bbd0d59809f9 ("[SCTP]: Implement the receive and verification of AUTH chunk")
Fixes: 1f485649f529 ("[SCTP]: Implement SCTP-AUTH internals")
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Acked-by: Xin Long <lucien.xin@gmail.com>
Link: https://patch.msgid.link/20260804200042.2412009-1-Jeremy.Jean@oss.cyber.gouv.fr
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ - bf40785fa437 ("sctp: Use HMAC-SHA1 and HMAC-SHA256 library for chunk
    authentication") is not backported because it moves SCTP-AUTH from
    crypto_shash to the HMAC library in 9 files, so the ID is checked
    against SCTP_AUTH_NUM_HMACS and sctp_hmac_list.
  - 2f3dd6ec901f ("sctp: Convert cookie authentication to use
    HMAC-SHA256") is not backported because it switches cookie
    authentication to HMAC-SHA256 with a new Kconfig, so a NULL
    sctp_sk()->hmac means cookie authentication is disabled.
  - Context differs due to commit: 6.1 abe7fd5461f1 ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 include/net/sctp/auth.h  |  3 ++
 net/sctp/auth.c          | 76 ++++++++++++++++++++++++++++++++++++++++
 net/sctp/sm_make_chunk.c |  3 ++
 3 files changed, 82 insertions(+)

diff --git a/include/net/sctp/auth.h b/include/net/sctp/auth.h
index d4b3b2dcd15b..c2399fb17889 100644
--- a/include/net/sctp/auth.h
+++ b/include/net/sctp/auth.h
@@ -23,6 +23,7 @@ struct sctp_association;
 struct sctp_authkey;
 struct sctp_hmacalgo;
 struct crypto_shash;
+struct sctp_cookie;
 
 /*
  * Define a generic struct that will hold all the info
@@ -77,6 +78,8 @@ struct sctp_shared_key *sctp_auth_get_shkey(
 int sctp_auth_asoc_copy_shkeys(const struct sctp_endpoint *ep,
 				struct sctp_association *asoc,
 				gfp_t gfp);
+bool sctp_auth_verify_cookie_params(const struct sctp_endpoint *ep,
+				    const struct sctp_cookie *cookie);
 int sctp_auth_init_hmacs(struct sctp_endpoint *ep, gfp_t gfp);
 void sctp_auth_destroy_hmacs(struct crypto_shash *auth_hmacs[]);
 struct sctp_hmac *sctp_auth_get_hmac(__u16 hmac_id);
diff --git a/net/sctp/auth.c b/net/sctp/auth.c
index a983f96bb0c3..e6445aece76f 100644
--- a/net/sctp/auth.c
+++ b/net/sctp/auth.c
@@ -376,6 +376,82 @@ int sctp_auth_asoc_copy_shkeys(const struct sctp_endpoint *ep,
 	return -ENOMEM;
 }
 
+static bool sctp_auth_chunk_id_forbidden(__u8 chunk_id)
+{
+	switch (chunk_id) {
+	case SCTP_CID_INIT:
+	case SCTP_CID_INIT_ACK:
+	case SCTP_CID_SHUTDOWN_COMPLETE:
+	case SCTP_CID_AUTH:
+		return true;
+	default:
+		return false;
+	}
+}
+
+/* Verify AUTH parameters copied from a state cookie before they are restored
+ * into an association.  When cookie authentication is disabled these fields
+ * are peer-controlled, so they must satisfy the same constraints as locally
+ * generated AUTH parameters.
+ */
+bool sctp_auth_verify_cookie_params(const struct sctp_endpoint *ep,
+				    const struct sctp_cookie *cookie)
+{
+	const struct sctp_paramhdr *random;
+	const struct sctp_hmac_algo_param *hmacs;
+	const struct sctp_chunks_param *chunks;
+	u16 hmacs_len, chunks_len;
+	u16 n_hmacs, n_chunks, i;
+	bool has_sha1 = false;
+
+	if (sctp_sk(ep->base.sk)->hmac || !ep->auth_enable)
+		return true;
+
+	random = (const struct sctp_paramhdr *)cookie->auth_random;
+	if (random->type != SCTP_PARAM_RANDOM ||
+	    ntohs(random->length) != sizeof(*random) + SCTP_AUTH_RANDOM_LENGTH)
+		return false;
+
+	hmacs = (const struct sctp_hmac_algo_param *)cookie->auth_hmacs;
+	hmacs_len = ntohs(hmacs->param_hdr.length);
+	if (hmacs->param_hdr.type != SCTP_PARAM_HMAC_ALGO ||
+	    hmacs_len < sizeof(struct sctp_paramhdr) +
+			sizeof(hmacs->hmac_ids[0]) ||
+	    hmacs_len > sizeof(cookie->auth_hmacs) ||
+	    (hmacs_len - sizeof(struct sctp_paramhdr)) %
+			sizeof(hmacs->hmac_ids[0]))
+		return false;
+
+	n_hmacs = (hmacs_len - sizeof(struct sctp_paramhdr)) /
+		  sizeof(hmacs->hmac_ids[0]);
+	for (i = 0; i < n_hmacs; i++) {
+		u16 hmac_id = ntohs(hmacs->hmac_ids[i]);
+
+		if (hmac_id >= SCTP_AUTH_NUM_HMACS ||
+		    !sctp_hmac_list[hmac_id].hmac_name)
+			return false;
+		if (hmac_id == SCTP_AUTH_HMAC_ID_SHA1)
+			has_sha1 = true;
+	}
+	if (!has_sha1)
+		return false;
+
+	chunks = (const struct sctp_chunks_param *)cookie->auth_chunks;
+	chunks_len = ntohs(chunks->param_hdr.length);
+	if (chunks->param_hdr.type != SCTP_PARAM_CHUNKS ||
+	    chunks_len < sizeof(struct sctp_paramhdr) ||
+	    chunks_len > sizeof(cookie->auth_chunks))
+		return false;
+
+	n_chunks = chunks_len - sizeof(struct sctp_paramhdr);
+	for (i = 0; i < n_chunks; i++) {
+		if (sctp_auth_chunk_id_forbidden(chunks->chunks[i]))
+			return false;
+	}
+
+	return true;
+}
+
 
 /* Public interface to create the association shared key.
  * See code above for the algorithm.
diff --git a/net/sctp/sm_make_chunk.c b/net/sctp/sm_make_chunk.c
index 35a2bbcdf5fd..98ebcf0f6541 100644
--- a/net/sctp/sm_make_chunk.c
+++ b/net/sctp/sm_make_chunk.c
@@ -1898,6 +1898,9 @@ struct sctp_association *sctp_unpack_cookie(
 	/* Set up our peer's port number.  */
 	retval->peer.port = ntohs(chunk->sctp_hdr->source);
 
+	if (!sctp_auth_verify_cookie_params(ep, bear_cookie))
+		goto malformed;
+
 	/* Populate the association from the cookie.  */
 	memcpy(&retval->c, bear_cookie, sizeof(*bear_cookie));
 	retval->c.peer_addr = paddr;

base-commit: 69b5e7ce35d05db6f1ce2d86e6aa3251eef12e96
-- 
2.50.1

