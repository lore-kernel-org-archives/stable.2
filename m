Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664219;
	b=kVcywIvttLo/++rwFZebXWJFovsCY4Neprqv8WS4K4GprmZ2DpQW74C1J5qZR2DALFc6
	 VB6Iz5MN0twOF84Z6gMMduH0F6+tqxZSMl9rcMvrGhYghaEgu8uWtCxq31gZ6UlDZRY7w
	 bdDeBxlSWbRuOCsLSjJGSpXYIHInOdYIQ9oxkdWbRVvX2HZ3IvEdyhsEz6FTOBiC9zP6X
	 k31gB4y4DehkJbnnTa/Vn7MnWyoj9Q85BkGzdA6Zr5+tVZ3Hw6+LtmCMh3ZWAciNW9OAg
	 TEzCz+ltuUiJ+Z3QzfBWRobcJwru5bUYGUycigvrfaahmJr/G6XdGBmGToV2NG/VqHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664219;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g+y9NmnJ9eJMyhGoeW4F8Xy8nTHkyEZML+wAeIRdsPY=;
	b=zvLJnlH0cr2F/xrVmhtbl1ENeejMVSyy0w+YbL2CriEuIa+i8MkSgGQxh0Xa0yMiUBpb
	 HxTUDKtQ6UnZiGuJQhCSkZK40YvfsC3HzZIFikcRj71vfJ6x8V1VdAv/ClnvITPjniEKK
	 MxqNpk/J+ePrgoh2vcfO0/m1yfwvjXNviVeJaTUvmo/lm9BRKDmaAV1Yu4nbxheUyQQBS
	 y3wV8j1UysKIfTYSOhHT3k9ns6jF1efYWbEdBgqoLFy/91RdLBYC0pG/DVm+Kgqw8fr7+
	 QN/sX203dlWusoejkUslRZDpmgOywRiU8+E7L1fTMOY6n2is5CFEueToZxZrY5eE9Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=nX19rKi2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="zHe9dWo/";
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4EA606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4EA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=nX19rKi2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zHe9dWo/
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 75EFE14002F3
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:56:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 30 Dec 2026 15:56:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798664217; x=1798750617; bh=g+y9NmnJ9eJMyhGoeW4F8
	Xy8nTHkyEZML+wAeIRdsPY=; b=nX19rKi24UrbSie9vfsXuieUgsWm4sG5EsE3z
	BZx0wZjfojQer2DKRPPO0KOXM9UkUOeXjdItjY/H4Dwxxfy8Z2lYh5Ppy5jRERat
	/pgsR/lOmyxmxPtAIJ9zPsoG2YIskv4sbH7b6qvoC7RQpMqtSdrddvWVJkJ45bMB
	l0Kg+psbUckuCZ3EOMU+uuPlDAHnFV90JZMlr+MW97eMm/e8JhdmIZOM4D2OjcMx
	rP+U+SMeRGBxQwXO65aUUxtfkMH4+RodnckCKa6p6MzJJlA32yINq45/qfMLfoim
	OqEoX05FqB9wOpVcPQVjyLgUtXZE7JWyzpWH/44L9wfmv1OqQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798664217; x=1798750617; bh=g+y9NmnJ9eJMyhGoeW4F8Xy8nTHkyEZML+w
	AeIRdsPY=; b=zHe9dWo/SsSnzTfzxck59DiaXKY86I4Nre0LEx3ZCsIA947dw6Q
	2F4Hi9DYjAx79+XqE1eOQF9hQsV1fxeWkbEncPoI82c9cG+GF5mIM0qOCjvD8uBH
	amKmruYqjPmO/EtUdD2e9KLQcJBiKZgPA3jaxSbYNWz1F8EjAz/KcI9U4rKNgGI+
	ywmlE+10GFaQghkpiMFYNo+0x+dWvtjEhhmSrlbHSBZtmrjYf2NJdjqxz5Qm+LUt
	KIiTj4bKgIqKPHxX9rFJ/nYNlRIhLG6ARMFyplEzYvfCgR9NAzeZbPuyMoLjqNCD
	Yb+XMoooc10lPMYmNGd1fZDfXl94rvyAtUQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798664217; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:KAZOtrj+ikclFXUQ8iSqMYWBPLgPUHCPcazYujDfJbB6oFe
	rpP1LltUYSgJUQKfLF7cQb8Xo96XWOVZxKPVg4cg7R2UBcnNyJEMoGDbBGdaanWn
	A0KyYaVC5fbTqfbe/lVgF7mfdTBBdphgVpWQa4BZEpI+W2hzwjWRk6rYjCMKum8h
	zGF3Wwc0wx4IWpJgeP0PJavjdR1MH7s0sut0UO83YjiPWw76CY0ai+X9wRlT5oTT
	6FR+H7tQvwqu61pec4BO+RNroQcqPHfeu1IVwWBrFng7+c5nWnxo16krr856QtIx
	o90AGd3mftNh2+2RhxAaCqho+lFh3k7lV+w0jPw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:n/q1k4woF6ufrPRoRtDNpgN9ffH82Du6SWtbZhkz0ms=:hNfQOQXmc+EbwDeFzhEbwFm+2Xj5XHJYnCij6m8gtnI=;
X-ME-Sender: <xms:GHA1a8IUfJxdV1DqDmcsdLBptMbcJybxsKPr9XkJk5DbI75x0rJecg>
    <xme:GHA1a82QAgmsvKBFH84yozj1wi1ttf0QiFKVcFA1HEqh8EvUyo5s0s46AMS2L7zO3
    y9udR4S2fVjaspr3KnCuVVxoszVuI3TSvb5Hs4jSV0Sz7ul7sEhYjvm>
X-ME-Received: <xmr:GHA1a66p4K50mGZYcaM7XG5a0nbBuiWaWZFcZpqVLpSMtrHtAMEWbmkrw2qpRY2S>
X-ME-Proxy-Cause: dmFkZTGf6iOGFo3ln1jGd1gjPCvLfr2JwpRgcCnGDkkXq6Ow2fzJV2orP8He1pkj7yredB
    Y6wc9jas1E1XVDSl1otBt9sKPPbG3ZgWLbpNK5bcgUFoUOV5bJZ9a3MtNm3z3y8tLeIzv2
    r0RR+L5WCotpT1K/LSzg1G1b+14CI5/24Grs8NVLWc98Bssbeyy/vuN1trmgfkQWsqvzNk
    F+AdCjfjIc2t3lyq2pwvT+HJCR4zl9p/CWY4E9kQFag2mndxwldP3rLuwLXr1PWDuU8nkc
    SMUEXCsTfdaPRHu7MDeFhEXP6wX6eQ58Ig5dAJDOzrdq1vxqoIU2QtX93vKplbNWKH8OHR
    Nxu9wetOzBp0mr1alCwOu1UeypV+1LvdIH1P8ssWzdbSVEVuIcx4uELmAGnDXmgJn4lICj
    wK/L/y1X9JmaYc5e2Yce7B/i+7gTfw5TdT4jDSn6u+DMzmJd3tTXD8twKczNCHPUEdbn35
    znyKe5AjHuJ4pazAE4DDmk6+jpJPs3YALPpErB1MPTw88SrpnbvTDhkQbbFjxQJc12djAu
    OF1ke0/A+NTUb6GeoevL8fx6lxI5r/SejJPUdCVSIzpml0yHI/PzoDbGVnwjc6UpaEsg2X
    RKUlelRz41eYsAwuwGliVFFvz9uYRo/dBEt3tluTuo6e2NEmDqnHBUIZRRiA
X-ME-Proxy: <xmx:GHA1a9_yz_C0wNiTl9aiC8vHSNSTOmabGkJ5ocEjF2wIhbUXA5BcFg>
    <xmx:GHA1a5UeLRjhh056c48auJw8xcgjFIoH9yhK8rOcwF1WaW3PGpENGw>
    <xmx:GHA1a4redMrnNe0WjnuyLbM_ffSMLRVGxjy9yMbLO8ShRdUn6y76ig>
    <xmx:GHA1a7l6d5pbWiLPMqDvKBzD6YF8RRm1emC-1vthChsI7wIL_DqsCA>
    <xmx:GXA1a2u8h367B-fzx3cKkOhx3q5dpYNWRDvcr6ISWn-YHf3-ECvrHD6J>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 15:56:55 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH v2] ksmbd: do not extend a named stream by a write of no data
Date: Wed, 30 Dec 2026 14:56:49 -0600
Message-ID: <20261230205649.870791-1-icb@fastmail.org>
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

An SMB2 WRITE can have a length of 0. For a named stream,
ksmbd_vfs_stream_write() does not treat this as a special case. It reads
the stream, extends it to the end of the write if that is beyond the end of
the stream, and stores the result. The end of a write of no data is its
offset, so such a write at offset 50 turns a stream of 10 bytes into one of
50 bytes, with zeroes at the end. If the file system cannot store an xattr
of that size, the write fails with STATUS_DISK_FULL. At an offset of 64 KiB
or more, which includes the end of a stream of the maximum size, it fails
with STATUS_INVALID_PARAMETER.

According to MS-FSA 2.1.5.4, a write of no data succeeds before any of this
is looked at, and changes nothing. Handle it at the start of the function,
and only check that the stream still exists. If it was deleted, the write
fails with STATUS_FILE_CLOSED as before, like a write of data.

Fixes: f44158485826 ("cifsd: add file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
v2: Handle a write of no data before the offset is checked, so that it also
    succeeds at 64 KiB or more (Sashiko). It does not change the current
    position any more.
v1: https://lore.kernel.org/linux-cifs/20261230163255.780967-1-icb@fastmail.org/

 fs/smb/server/vfs.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index b700bc6d6ee..788f626c507 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -437,6 +437,20 @@ static int ksmbd_vfs_stream_write(struct ksmbd_file *fp, char *buf, loff_t *pos,
 	ksmbd_debug(VFS, "write stream data pos : %llu, count : %zd\n",
 		    *pos, count);
 
+	/* A write of no data changes nothing, but the stream has to exist */
+	if (!count) {
+		saved_cred = override_creds(fp->filp->f_cred);
+		v_len = ksmbd_vfs_casexattr_len(idmap, fp->filp->f_path.dentry,
+						fp->stream.name,
+						fp->stream.size, NULL);
+		revert_creds(saved_cred);
+		/*
+		 * The length is negative if the stream was deleted or cannot
+		 * be read. An empty stream has the length 0.
+		 */
+		return v_len < 0 ? v_len : 0;
+	}
+
 	if (*pos < 0 || *pos >= XATTR_SIZE_MAX) {
 		pr_err("stream write position %lld is out of bounds\n",	*pos);
 		return -EINVAL;

base-commit: 34b91770e8859bfec71f2363fba7af4b71728a2f
-- 
2.47.3

