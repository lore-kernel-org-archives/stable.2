Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243842;
	b=eAUoZ4w2qmrOKGgqZTNy1Do/x5qr3itQmNeJ2HeC3STdzo/NKJclCYuZvZQ+k3KRyyIF
	 MPYqh3tH/uIeCueCzPTFLAnVfnZ0UDIAa6Y6KcF1bjjRbBR2kbh5stRGorSgdqMXXprjl
	 iJEPMryYjaursp/rBOUhU87DAaGOBsI1jcQb2hJjYQ2XhnoesImpC0s88QnogVBpolGTM
	 bb1jQm/pJbR3hgGRmwT2OjklaHMs4sjqeNVwaP5Kc/sLDiqj4vHQGjzhN36vBQ9lNVRxt
	 Bib5Pvrt98HLsUlWSGUkF0QgyN1jdNySSZSYbN3Y9XrN4Bat14Xn2h8iMzrFwdf1T7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ySdCu0B1IPip4DCnDSxRSwqRlRZn/DIorMSNhCEMO4=;
	b=yrIyfpIhInDQvsnO9VAkK79SfFC16b9Ylv7mxrJ7HCnnEnT1KRpZSLBkKuVHNEIg45yB
	 O/r+mEJnYSYqoylpkQmQ465pAy7Djdl975b1DUUP5lGHsbzRERmO0nMs9g/YZTEwF/IaR
	 iTmwKfS2N4QcFwht+u5uqyTjJ1gh6R4Or7NNsRvsnsL4rqOWPkyRqcvuIsaEL94+Qwj6t
	 OOpXBM5cxrlkQTSql7tE5k9+aw/Z62vFBSUWQK5MYy7mdtkxXo665jXrTgtq5AmVhMJyZ
	 8bPfpRIvgM+VbxsA9KoJiqcnpwJgo+bcIaFB8w/7DQAEcoeLfdqX6uHrdWwyKyGhwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ficfY5y5;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3A4606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3A4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ficfY5y5
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1760267f8f.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243840; x=1797848640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ySdCu0B1IPip4DCnDSxRSwqRlRZn/DIorMSNhCEMO4=;
        b=ficfY5y5SLtuoVNd7yl37GU+Lbgg5YZK66PQviJG8r0wI8EBi8QY4lixR2/qF4GnBK
         MpE3j56kVBDn5qd4HRC8iwjPW5HGeXHSfAcfvu3pzlPQNc/MB3bFrLeTiOUgdwg9E+f5
         4Cpr1G6DFJNBidpYbu9Y58IquVMdvcp58THjSeCQBcy0vFs0Jop6Hz8DgTaSWdR+Xw+/
         EGIhzUcxqb/bDX02PdiyNusX5ESXPjUxKXfrkzmh099kSYodtV9LXo8FAcYTlYwW1+19
         qzZmYlOIH8bSXVnW3N6iuVSjNkbalKxpXV9UUri9x037wZGgYdykPvFKb+IzF7MgnRWP
         MVSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243840; x=1797848640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ySdCu0B1IPip4DCnDSxRSwqRlRZn/DIorMSNhCEMO4=;
        b=XGOaByZUqclQs6ndob9dKXdybxPPF3rpy4aF198XZnATNbL9DBUbkiX2Rc178nd0js
         7qm9Qo7bTCkIquP3ogn5GFYOSdfGuUj6oB/DsvUyFpbwBI0vQ41QudQtVbwbBD0LVgZ9
         GOw9Z2LGfwIuoXJIUdUMi9Ni/1HTSil0/asO/BD7dToP46Rx1SKauekYvFVV4+48aZoA
         LkqXENBWeBgG2S1KWKGWLn5mn4YhEcszgIcSYXGfvyXkAOZfb/FWS3/QGQznMz+0Ah4/
         CsPWlXGk2TLkeHqcm1SfvF9UNKHU9sc3BKPHr8hqa+nfNT2lVf3PW5EkD79vJt5oq/ak
         UBrw==
X-Forwarded-Encrypted: i=1; AL+hErHmKPZlE7myizYJQXGOBQGhiWELNTDJeZeexoiiMyXiDLT5XyBDUlbFfsps+7YID71MVTTX4TQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bFYbknhBD0bhHoNzON3YKQqkMfrzuSL6lNLpIDDEYSxshv/Um
	8J0r5U0f0k7NumNWWm1LF+jWMds2mpQwnOMt/0Un0BcvleLS/xwWfo8J
X-Gm-Gg: AZFdTZdIET6aGGK0jbKf8h6vPSIRYd6jfOESifa6bUxan1wPv4w/NlapW9VRpJ0ulfZ
	G8m9bGtdtPEy7L+fXPwIGUhEwvB5LbwS/NxTboe69UxDXp9hqIV53vaXbbIET5RJ2irVzsWW8ce
	2T0clrO+/MSpFTbRuloLXPO3C1eRxSc50AZvUpej23QnAYXS4+CHn/AgQoe4l2zmXD8CHIt5FvE
	sTvur/EXs0G8nuCJezd0TojWrN65kemCi+Vx72xqbSBXUEAkFTRUFpOuFtwKNNgD7wjZZbK21S4
	3gCyS6B/x4UVb3ZeBgMuBNtQzljV/cSmxJR7yK/y4Ugl3UwVpONKfBCgtdzVrjGCbKkV3lExfrU
	eweVadnzgKNjL0ERcBZxF3Qr9fdCBj43OHe5usqtbSLgiApV7qR96IRKKcqPPKZukBkxa7CTBGk
	x48dKvAIrQbtNXf6MdFyHNCoSP+ccFahxpBUYXUA48zRM9QmgNnRkggSS9jQ4Iq3prMHKV6FT9H
	kYvIJEa3W2MiAnIXvBw9X5Tp0oLDhgveucptPnQTNzO3tNl61anyHxSEWd/9ejRXTVABUR9itum
	1C7hd0Z1QeN8/0oqcxIQEHafhiTht+jRxTI1Vu6eep25punCbirVidOjRvC5L87SrUWmzNQhZpt
	JBbMl
X-Received: by 2002:a05:600c:19c9:b0:4bd:812a:58d with SMTP id 5b1f17b1804b1-4bd82464e47mr41535235e9.8.1797243839899;
        Mon, 14 Dec 2026 02:23:59 -0800 (PST)
Received: from SurHub.localdomain ([196.188.113.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm302308485e9.3.2026.12.14.02.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:23:59 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: linux-cifs@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>,
	Steve French <smfrench@gmail.com>,
	stable@vger.kernel.org,
	Abdifatah Suruur <suruurism@gmail.com>
Subject: [PATCH 2/3] smb: client: bound SMB1 TRANS2 data area in Unix symlink query
Date: Mon, 14 Dec 2026 13:23:51 +0300
Message-ID: <20261214102352.73068-2-suruurism@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214102352.73068-1-suruurism@gmail.com>
References: <20261214102352.73068-1-suruurism@gmail.com>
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

CIFSSMBUnixQuerySymLink() trusts the TRANS2 DataOffset and DataCount
fields.  validate_t2() caps DataOffset at 1024 and requires
ParameterCount + DataCount to fit in BCC, but nothing checks that
DataOffset + DataCount stays inside the response that was actually
received.  cifs_strndup_from_utf16() then walks DataCount bytes from
DataOffset, so a malicious server can make it read up to ~850 bytes past
the cifs_request allocation.

Bound the data area against smbCalcSize(), as the POSIX lock path in the
same file already does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>
---
 fs/smb/client/cifssmb.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 2936b38de98f9..ccda0cefc1022 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -2954,20 +2954,28 @@ CIFSSMBUnixQuerySymLink(const unsigned int xid, struct cifs_tcon *tcon,
 		else {
 			bool is_unicode;
 			u16 count = le16_to_cpu(pSMBr->t2.DataCount);
+			u16 data_offset = le16_to_cpu(pSMBr->t2.DataOffset);
+			unsigned int rsp_len = smbCalcSize(&pSMBr->hdr);
 
-			data_start = ((char *) &pSMBr->hdr.Protocol) +
-					   le16_to_cpu(pSMBr->t2.DataOffset);
+			data_start = ((char *) &pSMBr->hdr.Protocol) + data_offset;
 
-			if (pSMBr->hdr.Flags2 & SMBFLG2_UNICODE)
-				is_unicode = true;
-			else
-				is_unicode = false;
-
-			/* BB FIXME investigate remapping reserved chars here */
-			*symlinkinfo = cifs_strndup_from_utf16(data_start,
-					count, is_unicode, nls_codepage);
-			if (!*symlinkinfo)
-				rc = -ENOMEM;
+			if (data_offset > rsp_len ||
+			    count > rsp_len - data_offset) {
+				cifs_dbg(VFS, "%s: data area offset %u count %u past response length %u\n",
+					 __func__, data_offset, count, rsp_len);
+				rc = -EINVAL;
+			} else {
+				if (pSMBr->hdr.Flags2 & SMBFLG2_UNICODE)
+					is_unicode = true;
+				else
+					is_unicode = false;
+
+				/* BB FIXME investigate remapping reserved chars here */
+				*symlinkinfo = cifs_strndup_from_utf16(data_start,
+						count, is_unicode, nls_codepage);
+				if (!*symlinkinfo)
+					rc = -ENOMEM;
+			}
 		}
 	}
 	cifs_buf_release(pSMB);
