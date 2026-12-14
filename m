Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246026;
	b=n9wGpBbbdAvQLXiA7WaCMz6B4NPauMevCIVXabJR92jbINr/3v/mUXeW6TBcS9ubsVhy
	 mHsMqKtrfjJfea/x765qBLA5E31+zTli2lC1MESwUre3dsvgQZ0GG3+4GVXx07Mrn2yzJ
	 dl/PWnQB580ub9FRpB+8+WxtKTQRozyXx3lg6/9AZ1p9dy0E4gbGLkutblvVVP2PmV13b
	 CQH6cmFdD8GC0LGgGDQfQX1P9d0wAiHIXRESkvGrN9tRJGEhmv5m9dDiwizEkuwOvL3Tl
	 Rqr/1mmXWT0aGebVOc1S0gsvmyE7qhhls1afIuDGzQL8O+B5uTv9dh1hNcXnHRft9Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OwZBfBc+CLiEFI6my3idQe/dlJmOiRKzYPfkDBRuUBg=;
	b=4BIGR73wl0f68rSpnS6+ZduuhndGKjNIVqFIP6EmzwiKWiWcahwS+gGtNYGi5GkEyDiY
	 E2we2qPKVU9PMYO80w2lOSfKmf19UTpGanVQL/dlh+xnHkRzkDKDuksR4Q9TaOF0goAO1
	 zExBWLfClLphhph6CQ6oZdh/In48lQYIkMBszk1VRLbErqkLQFRPzE2NLqMFrFow656JA
	 7Oo0K7AG+ZaeuHJxBrgMIqiMtZLAlwPXxqMmkB+sMi22nxgFF3p2pp0coMdUIEj7YzHsm
	 APHmMYXfTItd0KnlvrG7s+un1X2rIPv0r1I2rIfYdi3ZDB1eVCfaTe7+DX79AUQcWJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwKGGZb0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B051606A32F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B051606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwKGGZb0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so5622705e9.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797246024; x=1797850824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OwZBfBc+CLiEFI6my3idQe/dlJmOiRKzYPfkDBRuUBg=;
        b=wwKGGZb0GBRTKZoO4syMj5++kNFlKnC7D2A+w/BEP6+mZCDr0vgXm0J5QqxLZKz7r6
         ALKIWecXhTz4BoHOTqoCrrkgIdGHDmN8xnL29dwXX6NcaKk4SHRhzuHU0PINp5pcY2b8
         e6CszNks5WVjBT7NY4oGhn+APrPcINjRvTjKkWCT2zpdGgUHqmV46uozCCuUsHGtyfJl
         BBsinBjdHnCJ1lurfHPcH1+vc/i1DUXgqwXwu+InwW73i+E6yrtNsCWwdsCMTQl/zXh3
         7cuQADK7tyrgbmPL8lpNiRXAGyJ+0OyLTSQx72Qk1ijRTgVcy958YJqdjtBoJLYE6BqN
         yqnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246024; x=1797850824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OwZBfBc+CLiEFI6my3idQe/dlJmOiRKzYPfkDBRuUBg=;
        b=gAJIRUNqQgV/Z/qD6nMYx+NPmy/nBaFHFxE0jkZ5oeDBW5GNbqoced7tiXwYwQ4u/d
         IzMwmNm9TZMH3az+LPkphx6QuS+yDeGvtOQgv2rDN/g/q32cI9AUC22PRfydFzxl1PjA
         nTwiaus8gw0Ixy03EHFYm2cZ++TPLNaXhJZGd7JSxszNF9LIqTjaA50FdVusfy9onj+K
         mkTLGu4cNjt+ceSO7EFwHrVjzu4b+KIIT6R9ofZiEw0OqeDWd5fIkeiXkKooDfIcL0SU
         qdYLMqLkJVbGjhEMwzgUNGb/ZwLdErCLbN5M+wNTZy5yLIXgzbMuDLn4NK7acTuXmUz5
         D80w==
X-Forwarded-Encrypted: i=1; AL+hErE1sKnJlXkyXcknIEtSOkJXFfR7kKhrA1OHo4lW9Z3rLFmsbpyhavtLg73+W/ddAdSDW9GbJxw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+u7Zoy379KscuTMmEIftJAjPW8D0cyRgoKhY1r/r7vvv0feHuR
	59nLIORLlPsuG2rUJYz+ANpYLXKSTCLBvw9TZ9FJ1jlj4x0jX2OMkNHn
X-Gm-Gg: AZFdTZce9szn7ULTtote4iqJh2EZq2BctMJnyZZIb9evhxgpz+9upk4mxqNg2jYGx6f
	6O4koKPerryS+Ic4zbphKZMKGZBzVOfzA5sY4m/cc0omU7NpK5HpwLJGpI+H+YM5rqkuRGeOsG3
	k2WuzLNqcioYWHt969nDg2fJfXBG1XzGs+3uU2rd6EHOn04vs+9AJ3XJnmutOhoIu4TDpZ6+yYf
	1Uk/B+VuPPbBP5IT2elOpEStWUwz5g7l7Pm3L+tXl+7nMgY6vcUZWNBIbJgaC6ezKg1pfg8cZBY
	qr/kZMTmlreoWdKs0K84iroXbOTdovRLqRLA8VXUS8hivF5DX8ACbgy6UUf2yoYnPJ+Q4oeNIK0
	Y2lHs36TRBWRBftPvgRwTB1xx4G5vQEJJtB0aeGvlEjJO74W4A7iy1PCsnMWw4GCpi78qgnc8Cs
	NtdfX12gwxZZqIUAL1EJLzjQIq+Lyn+8HFMyWP7scFWuGyMqzFpV8Wj74L/js3AT26fRBQ29E1M
	KASP/+CV394FbPKYokaqJ74Pw2RSBx7chM4TGuupO/v5Udp/uiG1DBvEsywQLS7Yns0cFvC+smt
	MGpe0K6G7LCBY+j2vql5oyWhA8QXL55lPhqm23NG2qZL0mEw4DnMkUk7PODflK/kpkRkoRdgeg/
	DyXLQ
X-Received: by 2002:a05:600c:a00d:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bd813f587emr49743325e9.21.1797246022533;
        Mon, 14 Dec 2026 03:00:22 -0800 (PST)
Received: from SurHub.localdomain ([196.188.113.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e876376e9esm247281f8f.1.2026.12.14.03.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:00:22 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: linux-cifs@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>,
	Steve French <smfrench@gmail.com>,
	stable@vger.kernel.org,
	Abdifatah Suruur <suruurism@gmail.com>
Subject: [PATCH v2] smb: client: clamp SMB1 reparse point buffer to the response length
Date: Mon, 14 Dec 2026 14:00:14 +0300
Message-ID: <20261214110014.89427-1-suruurism@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-268318@kernel.org>
References: <sashiko-outbox-268318@kernel.org>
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

cifs_get_reparse_point_buffer() takes the buffer start from the
server-provided DataOffset and the buffer length from ByteCount.  The
only bounds check in cifs_query_reparse_point() is that the fixed 8-byte
reparse header fits between DataOffset and the end of the response, and
that end is derived from the fixed response layout.  WordCount is
server-controlled, so &io_rsp->ByteCount + 2 + BCC can point past the
bytes actually received; DataOffset can then be up to 512 and ByteCount
up to 65535.  parse_reparse_point(), and the NFS/WSL parsers which use
ReparseDataLength and never receive plen, can read past the response and
past the cifs_request allocation.

Use the received length (io_rsp_len) as the end of the response, clamp
ByteCount to what is available after DataOffset, and validate
ReparseDataLength against that clamped length.  Also return a zero
length from cifs_get_reparse_point_buffer() when DataOffset is already
outside the response.

This completes the validation started by 56e84c64fc25 ("cifs: Fix
validation of SMB1 query reparse point response") and the subsequent
CVE-2026-98168 fix (5f0306e731e2), which only checked the 8-byte header.

Fixes: ed3e0a149b58 ("smb: client: implement ->query_reparse_point() for SMB1")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>
---
 fs/smb/client/cifssmb.c | 15 ++++++++++++++-
 fs/smb/client/smb1ops.c | 17 ++++++++++++++---
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 2936b38de98f9..fed000e06e672 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3075,7 +3075,12 @@ int cifs_query_reparse_point(const unsigned int xid,
 		goto error;
 	}
 
-	end = 2 + get_bcc(&io_rsp->hdr) + (__u8 *)&io_rsp->ByteCount;
+	/*
+	 * Use the length actually received rather than the length implied by
+	 * the fixed response layout: WordCount is server-controlled, so
+	 * &io_rsp->ByteCount + 2 + BCC can point past the response.
+	 */
+	end = (__u8 *)io_rsp + io_rsp_len;
 	start = (__u8 *)&io_rsp->hdr.Protocol + data_offset;
 	if (start >= end || (size_t)(end - start) < sizeof(*buf)) {
 		rc = smb_EIO2(smb_eio_trace_qreparse_data_area,
@@ -3084,7 +3089,15 @@ int cifs_query_reparse_point(const unsigned int xid,
 		goto error;
 	}
 
+	/*
+	 * ByteCount covers the data area including padding, so clamp it to
+	 * what is actually available.  ReparseDataLength is then bounded by
+	 * this length, which matters for the NFS and WSL parsers that do not
+	 * receive @len themselves.
+	 */
 	data_count = le16_to_cpu(io_rsp->ByteCount);
+	if (data_count > end - start)
+		data_count = end - start;
 	buf = (struct reparse_data_buffer *)start;
 	len = sizeof(*buf);
 	if (data_count < len ||
diff --git a/fs/smb/client/smb1ops.c b/fs/smb/client/smb1ops.c
index c0d0eb0cdd2c5..07e6d104cc5b4 100644
--- a/fs/smb/client/smb1ops.c
+++ b/fs/smb/client/smb1ops.c
@@ -1256,9 +1256,20 @@ static struct reparse_data_buffer *cifs_get_reparse_point_buffer(const struct kv
 								 u32 *plen)
 {
 	TRANSACT_IOCTL_RSP *io = rsp_iov->iov_base;
-	*plen = le16_to_cpu(io->ByteCount);
-	return (struct reparse_data_buffer *)((__u8 *)&io->hdr.Protocol +
-					      le32_to_cpu(io->DataOffset));
+	u32 offset = le32_to_cpu(io->DataOffset);
+	u32 len = le16_to_cpu(io->ByteCount);
+
+	/*
+	 * ByteCount covers the data area including any padding, so it can be
+	 * larger than what is left after DataOffset in the received response.
+	 * Clamp it so the reparse parser cannot read beyond the response.
+	 */
+	if (offset >= rsp_iov->iov_len)
+		len = 0;
+	else if (len > rsp_iov->iov_len - offset)
+		len = rsp_iov->iov_len - offset;
+	*plen = len;
+	return (struct reparse_data_buffer *)((__u8 *)&io->hdr.Protocol + offset);
 }
 
 static bool
