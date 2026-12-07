Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629537;
	b=q4olpLR1d0O5+YncGcorEvoURUu4gH1ICfUvcrogKAQO340n9ea9/7Vt/IWjnPWaVl25
	 ENc+f8z/01O7ACoQLOCu2E5iMvayjwK9ps/h6XIenieNq4ewxSMvg8+ucDn/K5BRE197d
	 4CkM/YIDo21aipdS/jR0v8NkvbIABKdjFLlQwDDuy8LqmwYY9p3aKzhOK+5XlyIz2VS1a
	 sCNN6aNLfjcTJwZx+lCYVpb/AJCabuYeqWku0/bs6QvHdPYy8Gg+KKS8Q+ceAV2J5ElEJ
	 LHNqpB0n2ickiceTBuefCb9TgpHag+BWVG5tOGIsAMpkbidTWGG8+yOwI8KxqEx0kFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KVvYFdgkgVqx+8qyRoE5LpdGLXOVUk/KqKFql2pocnY=;
	b=HzhuiUkbbUZ6TN32lRab4cwxRFHW5URz5RhuKNBzCqcpikAfBRf5WPey7jnKX3OsV3a+
	 UwP8pnYn3AWK1/fI18Lyhj3Y9In/zNU6mYAc+26YknTyQF4SUfYcY09GetEoqaS7STJm0
	 T06/rAd+yMdpNpELXxkZPg6X9+lfbyrUwp7PJeQy2qnxVcP9TDJf9MfDVRC3dzanU1P0d
	 W3ZACzTDuf5rYPPWNVpWq6MAqmbg4b4JW0WSn25U8sxOzUzEq9IOS8XmSA3kOaMQvSy7G
	 VNfbIW4OfePEGAKIaNlikEo27IcEvptYkF35J3VctzjGqTugjy+OmMsaEtTf7L20Rjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mQ7KOnI/";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06933606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 07:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06933606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ7KOnI/
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso28141375e9.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 23:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629535; x=1797234335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KVvYFdgkgVqx+8qyRoE5LpdGLXOVUk/KqKFql2pocnY=;
        b=mQ7KOnI/ermDxMS117u+uyMNiP5vKz202NOyLWmmpfCxv4kLLdQ3gXNxHy2h9SEN/I
         JE4g/XcHvoJEVbQlTE9ZLzrBUSCDSs8jLY8bvfynZ3o9gq9qUqc9CraY8LTdBixYesIn
         KQ/ZBT5eGELwO2r/pZYS3ccHgdeXqFBRpSsGhFJJMI53IdTNoIvLXMlGGRMtxSgyAAJ4
         2xDnoAoePf9VJ90ZqUIVsjS0aKKN3YFSKmQTphwYk2h8G+isLrz+gY+C0OQrxJ+Z8uZM
         xjNdlS1KStBoUxCqpbFKo/Wpc06QQNC4kTtDaM0zd2xlUm8K7pQBbmE9t02LYgnLngYw
         uQmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629535; x=1797234335;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVvYFdgkgVqx+8qyRoE5LpdGLXOVUk/KqKFql2pocnY=;
        b=mh5NToxewzypPdYGSQN9XGpsVoGJ56xUGjvSs9jNE+hudE7MXP/xtY8DNoyKTcQfJJ
         Yu60SOaAxz+8NtNAQKPTXwl1cb3fF659vpBgB5SZIJN2wopsh3kC7pUCPW7WBwScZ/DK
         fR95V6e0aECUEdlAYzBFcPzQaI8W+dn83b2KAI8SVJc0n764RF6GDpEQdHVLGngCihcC
         oO3iOFFhsCiuXHeh+Sq56utsU05nBtq4q+AKntXLclBAMGfD+fEMzHozDameMRabvorc
         bBT8T4OKVJQKo6fi78sUoRg1QsPDYlc9pmiaTfp/yPZwAa32Dfciw/M8zkXFBlzfMEWN
         AslA==
X-Forwarded-Encrypted: i=1; AL+hErFJmMwui6mByZqNHazy1dUvmVhwmxhYCO0lkDP3KJjiWKRcjptEM+h8x8kRzxFAYzABWED6KtU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NH2CPXK0Q0pO731mONluDpqPWyDbp0JXdWINnvGpBpelYhzLM
	V32EVARecID247C7clYTkaGQC8aAzNgx1JzEFjlFgFTe8Ybzt5MfZ/Ceb6902Q==
X-Gm-Gg: AZFdTZfy4wjT3HLBVGBdNtiorucDbCi5pafTM2i+Emqylc59V0OtX4yYrhxp7PCl4A6
	8yPAXA1XUscYZIPPn23VpIqPcmanx1tXYyLiFvVBjCXBPbeooTyUYanvp+tCuKlW/M0FM3dLIef
	w7ekQGNL56kXfiuQ/DsY4CK5tXhGzjrcLK04vDCEAQ5NIvj+xOM30NgV+X2n/g51Yt5CV877KqT
	DnkHH3M3i1Y/t0II2EKO/+zjdKBkObAzjXTLO/qS9UVPktCY+yButo452mzYhTDFNZwLrYaJSAb
	lv2HzvAiP6PCpaX7HwOmTc2Gkuwzzi69Art/ilDPeB/uZjArWlCPAs9mbNekMbiaRIsVY1JpVSn
	7e/ESSAt9K9Dl8zdhGajZ0mDNkn57HPNQPJVxNJF0uDOTeSq8hWBlLNNUxOLpJ343IcMV2B8xZg
	EFHW4RKVwCk3IcdPLHVwqE0nwzFuKUK8mj2TWR65W8hGi0+6mqpy25f/ZMfb3X2s6AAd8ZLdaNr
	3Pe7vezCF2RYLipYhij+gbYka9o6TlFRMpPZND6f3lZSYeP3jFDclyQ/hlZO7+RuIw8Y+9y0/z5
	O+PNmcsf2xlTB7dEikQehbSGhXoqf51xiWDT+U9pLq51tcY2hRoyBd46l3VUJyzHq7C4D9kjFCt
	6d6bj2g==
X-Received: by 2002:a05:600c:19d0:b0:4bb:a9f7:681 with SMTP id 5b1f17b1804b1-4bbeb6fce55mr183713585e9.3.1796629535343;
        Sun, 06 Dec 2026 23:45:35 -0800 (PST)
Received: from SurHub.localdomain ([102.213.68.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm351131995e9.1.2026.12.06.23.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:45:35 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>
Cc: Steve French <smfrench@gmail.com>, linux-cifs@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v2] smb: client: reject oversized SMB1 SET_SECURITY_DESC data
Date: Mon, 07 Dec 2026 10:24:18 +0300
Message-ID: <20261207102418.22837-2-suruurism@gmail.com>
In-Reply-To: <0123330912f899e2f60ea647d767880d@manguebit.org>
References: <20261118125249.25375-1-suruurism@gmail.com>
 <0123330912f899e2f60ea647d767880d@manguebit.org>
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

smb: client: reject oversized SMB1 SET_SECURITY_DESC data

CIFSSMBSetCIFSACL() copies acllen bytes into the single cifs_buf_get()
request buffer at data_offset without checking that the data fits.  The
request object is CIFSMaxBufSize + MAX_SMB2_HDR_SIZE bytes, while
SendReceive() only accepts frames up to CIFSMaxBufSize +
MAX_CIFS_HDR_SIZE.  Since the ACL starts at data_offset (equal to
MAX_CIFS_HDR_SIZE), at most CIFSMaxBufSize bytes can be appended.  A
malicious server can return a security descriptor whose rewritten ACL is
larger, and a chmod()/chown() on a cifsacl mount over SMB1 then either
overruns the request object or fails late in SendReceive() with -EIO.
A userspace setxattr() can also supply such a descriptor directly.

The SMB1 ByteCount field is only 16 bits and covers the 3-byte pad, the
8-byte parameter block and the ACL data, so also reject data that would
wrap it.  Keep data_count 32-bit while doing so; the descriptor length
and the on-wire DataCount are both 32-bit, and truncating it to 16 bits
would reintroduce the overflow through a different path.

Reject data that cannot fit before the memcpy().

This is the legacy SMB1 counterpart of the SMB2_set_info_init() bound
check.

Fixes: 97837582bc1e ("[CIFS] Allow setting mode via cifs acl")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
Paulo, I checked sashiko's review; v2 uses the SMB1 frame limit,
bounds the 16-bit ByteCount field, keeps data_count 32-bit, and
corrects the Fixes tag.

Changes in v2:
- Bound the ACL to CIFSMaxBufSize, matching SendReceive()'s
  CIFSMaxBufSize + MAX_CIFS_HDR_SIZE frame limit (sashiko).
- Reject acllen that would overflow the 16-bit ByteCount field
  (sashiko).
- Keep data_count 32-bit to avoid truncation (sashiko).
- Correct the Fixes tag to 97837582bc1e, which introduced
  CIFSSMBSetCIFSACL() (sashiko).

 fs/smb/client/cifssmb.c | 16 ++++++++++++++--
 1 file changed, 14 insertions, 2 deletions

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3946,7 +3946,8 @@
 CIFSSMBSetCIFSACL(const unsigned int xid, struct cifs_tcon *tcon, __u16 fid,
 			struct smb_ntsd *pntsd, __u32 acllen, int aclflag)
 {
-	__u16 byte_count, param_count, data_count, param_offset, data_offset;
+	__u16 byte_count, param_count, param_offset, data_offset;
+	__u32 data_count;
 	int rc = 0;
 	int bytes_returned = 0;
 	SET_SEC_DESC_REQ *pSMB = NULL;
@@ -3964,10 +3965,21 @@
 
 	param_count = 8;
 	param_offset = offsetof(struct smb_com_transaction_ssec_req, Fid);
-	data_count = acllen;
 	data_offset = param_offset + param_count;
 	byte_count = 3 /* pad */  + param_count;
 
+	/*
+	 * SendReceive() limits an SMB1 frame to CIFSMaxBufSize +
+	 * MAX_CIFS_HDR_SIZE bytes, and the ACL starts at data_offset,
+	 * which is MAX_CIFS_HDR_SIZE.  ByteCount is a 16-bit field, so
+	 * the data must fit in both limits.
+	 */
+	if (acllen > CIFSMaxBufSize || acllen > U16_MAX - byte_count) {
+		cifs_buf_release(pSMB);
+		return -EINVAL;
+	}
+
+	data_count = acllen;
 	pSMB->DataCount = cpu_to_le32(data_count);
 	pSMB->TotalDataCount = pSMB->DataCount;
 	pSMB->MaxParameterCount = cpu_to_le32(4);
