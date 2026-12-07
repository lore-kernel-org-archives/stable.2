Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629535;
	b=O+F9vS1LAgvB/GdD4urfZJr7U4vhryLcGauMfLgbUNqkAHU6E4nPLuPyNGqVnbohfUKL
	 iYkY/bSCakKxU8w614trDmEyoJx6t4NEZzvkNDv9+GCUaJvn1TePl7uIMpk4rIodhNaF2
	 +JK1fwXiBfCZcuy6lkYn7qlpHgG1xKg1wlzYtDFT/aA89C7nHLURsMA9U1tSE3cpDX+sG
	 WRzIQ2u0/yXO4ZJ0jCwqCfruPUXCDBUV4j6Y1yhErGLbVpIH6vt0PxAASl0NQumjqRaPi
	 uysC5VcFNV45TrgYJE2pV0lRUYt94Oo0rJfm2tqoWqV0hhYm5LHVY/53LL+pswvf9tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o4lAHWYTS2pf3CtRepl8xtzzJWfESx5fCRgDb5nUZVo=;
	b=RSYfQiouL9yReeBHIQO5N9ZIudFTlpPrRI6Wjv4m+1pquFgl46vnFylYT0GrdHQyZ/8U
	 2YVfd1eLRlrlugVrVK40Z953sIPVBllUihKFRHi1JhoIz/9HgtER6g/H+9utq42pVAOG/
	 2Yppq9Ium3fUnPQLGHk3SDMzsXuJdWyRaAeNiOBch9Ca+uMgXakUJwE8aMJbOrREtUWuC
	 ISEblTrJA8wkxj0mHB2FbzbkOxUwZIqCBvPtA9rMxd2XS2hXjD3R7c6AqhYGb49LbTnk9
	 uMN9/qRxtmqqclRM+I5XCJ2LLbwAY9yGHETZOx7j6UEDNxlYAt7QSTAv2AnzI4kTCoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+Ui7KQs;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22589606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 07:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22589606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+Ui7KQs
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so21979715e9.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 23:45:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629533; x=1797234333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o4lAHWYTS2pf3CtRepl8xtzzJWfESx5fCRgDb5nUZVo=;
        b=r+Ui7KQskhKGpvoRncFJByARttNSi2e7g/KRbfw1xOmpGNZuQIoI8rdtrY0c+xkeWQ
         gY4ois8VoUBCV/XwupH7zw9neut8EvjgSyhJKeQ6JR2kcUZIgPutb2mLjtSeAqGapWyI
         wg4EH3Xt/fOKYtiEzmNN56LhewWES0Q/ZmOP9UL3QL1WQYh8IiHA4rS4XFIw2v1v9jet
         36T2UHZGRgL/ka94i6cMPhFsF9g/6lO5LyPnz3XfydRjoOPQ5y1qDZaUQ5WrZ1Y+ETMY
         Evur13kdwU2lbDRrADkW7NWXjPz7ERWkuLGM9zrjY6vRlNHmRxyQKOVfT3aMxvf/me3+
         HoMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629533; x=1797234333;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o4lAHWYTS2pf3CtRepl8xtzzJWfESx5fCRgDb5nUZVo=;
        b=hTJKU9T0xIwbwgcLZF8ON1SzfFc2nvCCBlgpaiLoGPsPPX6pGyo4+4ZFWGx1w4FVNy
         LaYIqWxnHqj6dPnp6IK49Lly4K11eopFOYmU7E6MwxAE4iB7kMKDRNcV/YVWDHQsghNe
         lOvLY/DAbELWkF6cm1ug1oVA++dFETBnJYNqMY1jzfa/k13KmDbol17KFrZPoDInWyZu
         pksQYtc5OCSH+eFRQ9uwmBGt1oMlZKrKKMzB6PsRtGanddsgaGwtMJCm+2S8+lyKb8Y+
         AJng6iznaxfv/LJJIN/EZ9M2O2gf+LvdX+f9kO+qLb92uF702OIxh7ANXQSQN5xtauxC
         S7+Q==
X-Forwarded-Encrypted: i=1; AL+hErFlJhQx/akoPvlbzVRllQx5PiV5DDIUxbOCWfKbRiC5pIaY158lHHh/B9JJJFyabbicy+wYEYs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0vAVUAVO8bt7uxIxsTmLi2oy/GiR1uk6bnmciVAAZDYXNnBQk
	7P6QTaMjfbZ9I0KdBQRG6NCxg9n7sPT/UXDlEzChuQsO7CUfWVitWhIH
X-Gm-Gg: AZFdTZelZo0C2KwpadylJschJfyGcLmgCPjOYDRFKqU/u25VNZ3F7YRaLsMBbv3bQkX
	nzfVIlO7mEjKr5h6XAqjum03bpZkNmRpPlmqDtBD/eTdsNTgW5Uk2FBX0Arrn0hSL3y5Ue/zejr
	iIISAri6GTkCUclo2y2EZeHQedixnYUJXlqALtdmMpUZ5CVB0V3Q9TinOAC8yP/z1hX5fdhrCWT
	a+dRlzwnMUwwgtWLJ8O3Xs4jGiHOORqnED/HMOVepxqVESJ1ntuKzt014BMrB8JC+JBgBXJE44J
	1p2BpriYR8jddsdZmxmlYKNN66gCBgDTwntsgQp7HapbiSOwRZegYd2tUud4Jt1QvDLNdsW1IAZ
	4Xon27+2Dl6xC5VUEsNHzPUDACwyT8UFFSzdKWt9JYpT0G/5Ntl4Cv8CjT3K6sj6R7HOkyPg/8k
	+fxOX2kU6t1BFWJvy+7ZuWKPFyv3bTQ//Lt/sDXDQecHZetAAcmIadazMyyI/RSULN7l9ZlOrsX
	YWah77C/U8xKdLn5x+UE/ax0XCWR5tmr48qHegvkC6n6QHbFRzB8VMqJMcnLQSuEw1itNxds/rz
	Mnb4GWSV+A+u8fyn0hTfn8KI+5Z3uKTvWmD3O+BaxM/8Za37xUz3qAMejHSIXRwUM3KHdhwPBi9
	za+3NdlrswjznPXsyHarNiiuuNmU=
X-Received: by 2002:a05:600c:628b:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bbeb8d43f9mr187428035e9.20.1796629533376;
        Sun, 06 Dec 2026 23:45:33 -0800 (PST)
Received: from SurHub.localdomain ([102.213.68.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm351131995e9.1.2026.12.06.23.45.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:45:32 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>
Cc: Steve French <smfrench@gmail.com>, linux-cifs@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v2] smb: client: reject oversized SET_INFO data
Date: Mon, 07 Dec 2026 10:24:18 +0300
Message-ID: <20261207102418.22837-1-suruurism@gmail.com>
In-Reply-To: <f9ebe90b823ae3e92bd0baab2d0e997e@manguebit.org>
References: <20261118122718.17236-1-suruurism@gmail.com>
 <f9ebe90b823ae3e92bd0baab2d0e997e@manguebit.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

smb: client: reject oversized SET_INFO data

SMB2_set_info_init() copies the variable-length set-info data into the
SMB2 request object without checking that it fits.  The object is
CIFSMaxBufSize + MAX_SMB2_HDR_SIZE bytes and the data starts at
sizeof(struct smb2_set_info_req), leaving 16492 bytes with the default
CIFSMaxBufSize.  A malicious server can return a nearly maximum-size
security descriptor; id_mode_to_cifs_acl() retains its ACEs and adds up
to five new ones, producing a rewritten ACL around 16.8 KB.  A chmod()
or chown() on a cifsacl mount then makes the memcpy() write up to 336
bytes past the cifs_request object, and the overrun is also read back
and sent to the server.

The worst case is much larger: if the server returns a security
descriptor whose owner and group SIDs map to 15 subauths, the rewritten
ACL keeps the original ACEs and replaces both SIDs.  With 817 ACEs the
resulting SET_INFO data is 62256 bytes; KASAN reports a slab-out-of-bounds
write of 45764 bytes past the 16588-byte cifs_request object on v7.4-rc2
(where the earlier undersized-allocation issue is already fixed):

  BUG: KASAN: slab-out-of-bounds in SMB2_set_info_init+0x47c/0x6d0 [cifs]
  Write of size 62256 at addr ffff88800ee28060 by task python3/86
  The buggy address is located 96 bytes inside of
  allocated 16588-byte region

Reject data that cannot fit before the copy.  This covers SMB2_set_acl(),
SMB2_set_ea() and the other SMB2_SET_INFO callers.

The request can be compounded and smb2_set_next_command() pads the
current command to an 8-byte boundary before appending the next one, so
bound the payload to the rounded-down buffer limit.  Otherwise a payload
of 16489..16492 bytes would still leave the padding to overrun the
request object.

Fixes: 35143eb5c2e3 ("CIFS: Add SMB2 support for rename operation")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
Paulo, I checked sashiko's review; v2 accounts for the compound
alignment padding sashiko found.

Changes in v2:
- Bound the payload to round_down(CIFSMaxBufSize + MAX_SMB2_HDR_SIZE, 8)
  minus sizeof(struct smb2_set_info_req), accounting for the up to 7
  bytes of compound alignment padding added by smb2_set_next_command()
  (sashiko).

 fs/smb/client/smb2pdu.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -6003,6 +6003,18 @@
 	req->AdditionalInformation = cpu_to_le32(additional_info);
 
 	req->BufferOffset = cpu_to_le16(sizeof(struct smb2_set_info_req));
+
+	/*
+	 * The request buffer is CIFSMaxBufSize + MAX_SMB2_HDR_SIZE bytes.
+	 * smb2_set_next_command() may append up to 7 bytes of compound
+	 * alignment padding, so round the limit down to an 8-byte boundary.
+	 */
+	if (*size > round_down(CIFSMaxBufSize + MAX_SMB2_HDR_SIZE, 8) -
+		    sizeof(struct smb2_set_info_req)) {
+		cifs_buf_release(req);
+		return -EINVAL;
+	}
+
 	req->BufferLength = cpu_to_le32(*size);
 
 	memcpy(req->Buffer, *data, *size);
