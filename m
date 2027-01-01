Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762992;
	b=XmULjV9C84ei5ZE9TKfFWwTLCWRQOyDdy9GyV5dFjx2u11cb4XT/0itv3K0jnDpfeGjP
	 P848vBLS+lhgYGidTc97PUkej4P5zLqF/EgXCt/ZlQ9aiIaPh8NLd+D5y7fcjtunmRrUA
	 Ghg3wUBazGF7Xd+gYe7rrTNEQjpF2SWfUJ0zbA6y0M8ykx+lGBCnCbafxEK4zgdCF2pgi
	 Vt+SkE3OB0I5XLOSuKY3WqE5Fdc1RCBEkXviHY1uRquqmaZgGNkNb+vg67/Z12YiP2PEL
	 j+ec9mTh1FEXlLhvSdo5+RxkgzolT5mimg9q1yIBsmtCrpqThTWXpKnsM2KjdrORHtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tBlhoVyvsOjenrpbNV0L1Ckr4POeah/jL0UvegdhCmc=;
	b=CvXZAkXi5RBjxXq4pk8P+i6vqlBHJ+qfxgDccxvdRuqLOB+hqQ8Fkh9OXjPdIFnB0hQo
	 4V5aB3+V/J7AAVpeVCcTM0n4nx5LyoFH9wnJda5Tzddhtqgr8vVj1gtYVJFPqCdl/Tufv
	 HzsSiy0eJ9Ku08s42THJp36xl0/DidXvNc/SDoDePJp6/eR6DNVKn+g9HuSoeKs972Mrp
	 bhH6h4RbIWBGDJNtzJgQ0rrs6s4tFYkeNMdggpxDRXsq5XKo0L1+Yns5S0zR4NA7y6+lj
	 V0XAvI4YedFbL7LLK4mFhM4HlhlYpC/EG9l1nCacO+hXbeZLpL/dwt9UGY+MbMgYgpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFfij3zC;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EAA606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EAA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFfij3zC
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f16819c856so3229591f8f.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762990; x=1799367790; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tBlhoVyvsOjenrpbNV0L1Ckr4POeah/jL0UvegdhCmc=;
        b=AFfij3zCzYDKcjxbFySmUnSIYCcUScuKiObhcx96nMyjLY8XUNz0BLAVGgsCK/R5qV
         Q7fWHQLzlsRqYhG2Y9LWbJuOedBc9FVuwgWyQsTC351ddxObyEvafA83RVOoUE63Swb8
         0Qtea50TN/lpX97wseq/Dib2QKD1yjzn+wZwlKrV0U+IwElsIO7Q+ohFvd+hbrGiscig
         aNulqjUz8vRbA95K+vOB0IlTEEvb1c2/ooDl84R6gYBKARBrkwoIRtGdLzjVevM5kuRK
         wleSwyQw4cKTY5ufVmU98aGH6MRkOKDI8QtNOUNtnIgbc821/mZNzhSshhmAPXdbJ4en
         Lqpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762990; x=1799367790;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tBlhoVyvsOjenrpbNV0L1Ckr4POeah/jL0UvegdhCmc=;
        b=BrSAnP3CnVUcFeKLRPaAI1A2eYgA0IplM4W8eyVqT0up8oaFLb3EglcM791gSxSxnV
         KPQVQmw1INf8zZ8sqmg4fVnYwYYePejeE6iw2tDiwNfL7diWbhbcU4LXww29/dWfLYtp
         kCdUk49pPTlVlyMSfmMH2iL0HhSB/Ohv8HHeFreb7jX3cu02NgkGF561SrR8YB3w+z0C
         fo4TcFZcvy6meLtVSugCfvQg4mNeSLLuprfwJVUislJNasopax9YWDL2fzVYFzSZ8OL4
         g+V9Sy4EBJDEKFZw2obeX1dPZPI2DwPrjfKdhW9JtLUliNvOEa3eKZ7PXcaa+hSP/UE2
         uLmQ==
X-Forwarded-Encrypted: i=1; AL+hErFJ7egXYpjnS7j92AMedV7n3yvh6YgnClThS5UkDB1rdMRtRelgIjB4J92bKv0sYtDk1dJ7Uhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzqNeNUPpTsQL3WLj2G3Tp556Hz+HeMcer8irVEnQ0gwm1IepS
	O12AjcN8nNs/+EJrUCBwgtn6JSKELMdebgw4sLcZUFOm+I4QUk/HYBaE
X-Gm-Gg: AZFdTZc2smfiGx3/cfNLV4K8eT/p7FtMSTHluNq6X3z1njOyDl9kpvF6Dxx6/FNpNN+
	a7aIIIEKPIP/98aEiVoHA1Y3xytzg6bLuuNzAp07g5Kks3B84xBljjs3e6i44SD29rqw4x5rbkz
	8dAkmVf4RJhsQ/BkJcUOdSg9heAhEozXGYiqtpXjupMQPfFlBEmQZrSGKYD04HqUFA7riL+8Oyn
	6fJoAI5dfwD67wWSsrB+howVYXGzNQhSBSig7QKC9syGCqvXPs0E/Mz+2yEz8HevLkxM/K/1pb5
	hk/RZmAdlRHkSNGrum/mRUcWNdo5X8FHyNqDaaQjP6JbsU+8lWLkeMtfH/wWnNEpe7TGmi7YELr
	kxFH5QgdUw8QqBQImyBUIhpH09wpeGKER4otgJ/CTmczFV1g+zqvi+IHOITknAjSwVkrsHxu+bd
	OtMZEl4mrcd01jhgQLaP9bXrUOBA8UcYrRb9eA+Vgbx1QkBrG2CMaFSMECdN1a0q5gNSr1Bzy2k
	TbSEvQPK1OS8/jeLP4f6cJZoYkNM56Umd+kJtOLX2MMv2yiOJqXO7FErWG0WyegWYSwMOEQvy7/
	7a0bg96aNvKYuXdNl+vQUum35c0G+cDri3hWoIP9IPQVtRBQBPy+Pqm0QQ==
X-Received: by 2002:a05:6000:471b:b0:48c:585b:8825 with SMTP id ffacd0b85a97d-4f00dc0af06mr54282326f8f.18.1798762990483;
        Thu, 31 Dec 2026 16:23:10 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm58007021f8f.32.2026.12.31.16.23.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:23:10 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:23:03 +0300
Subject: [PATCH] smb: client: use the PDU length for READs in encrypted
 compounds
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-smb-encrypted-compound-read-v1-1-f72997454d5c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAwA0F8ZORtoi3Xgr4iHrck0wtqSbKKM/
 btVj+/yNjBWYYNzt4HyU0xKbvCHDtJ9yDdGoWYILvTOO482j8g56bsuTJjKXMuaCZUHwlMMFI/
 cuxgmaENVnuT12y/Xv20dH5yWbwn7/gFjuj04fwAAAA==
X-Change-ID: 20270101-smb-encrypted-compound-read-652d54e7052f
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
 Bharath SM <bharathsm@microsoft.com>, Frank Sorenson <sorenson@redhat.com>, 
 David Howells <dhowells@redhat.com>, linux-cifs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762988; l=3453;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=XHMgYLx154zbIkGWP3Xjc6z3YN5LBgnM/i3pmpJL/84=;
 b=2woJ1Syip0dd/w3Gn5e26tU+ECg7Pj0KJ0WGzZy3DIue6DVFAIW/kwGmYT+67ehh2HTahls4Q
 BDOMTRnQh5YBGg9RnHk/kfJ0zGr4lT4/glWBcV1M5IoHDbbD3xxBb8K
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

receive_encrypted_standard() walks the PDUs of a decrypted compound
frame.  For every PDU after the first, it copies the rest of the frame
into a new buffer from cifs_buf_get() or cifs_small_buf_get(), which
only clear the header or nothing at all, and sets server->total_read to
the length of the current PDU.  server->pdu_size is left at the length
of the whole transform frame.

smb3_handle_read_data() still passes server->pdu_size to
handle_read_data() as the buffer length.  handle_read_data() only checks
that DataOffset + DataLength fits in that length and then copies the
data to the read iterator, so a READ response later in a compound can
point past its own PDU, into the part of the buffer that was never
written.  That memory holds whatever an earlier response on any cifs
connection left there, and it ends up in the page cache or in the user
buffer of the read.  A malicious server with an encrypted session can
do this by answering two outstanding async reads in one compound.  The
signature check does not apply, as the message was decrypted.

Commit f73726b83e47 ("smb: client: fix server->total_read for compound
encrypted PDUs") made total_read the length of the current PDU for
smb2_check_message().  Use it for the READ handler as well.

Fixes: b24df3e30cbf ("cifs: update receive_encrypted_standard to handle compounded responses")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Found by reading the code; I have not reproduced it. The leak is of
stale cifs_req mempool contents into file data on the client. I did not
check whether the data can get back to the server through writeback.

With the shorter length, a READ PDU whose data does not fit now takes
the existing "payload in pages" or WARN_ONCE branches of
handle_read_data(). Both were already reachable with a malformed
response. They fail the read with -EIO, or copy nothing if DataLength
is 0.

mid->resp_buf_size is still the frame length for compound PDUs (it is
set from pdu_size in cifs_demultiplex_thread()). This patch doesn't
change that, and I haven't traced whether any caller relies on iov_len
past the PDU.

Stable trees need f73726b83e47 for this to have any effect, as before
it total_read was the length of the whole frame.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64 only.
---
 fs/smb/client/smb2ops.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54336..7ac8516b41 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5693,7 +5693,12 @@ smb3_handle_read_data(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 {
 	char *buf = server->large_buf ? server->bigbuf : server->smallbuf;
 
-	return handle_read_data(server, mid, buf, server->pdu_size,
+	/*
+	 * Only called from receive_encrypted_standard(), where total_read is
+	 * the length of the current PDU.  pdu_size covers the whole transform
+	 * frame, and in a compound the buffer only holds this PDU onwards.
+	 */
+	return handle_read_data(server, mid, buf, server->total_read,
 				NULL, 0, false);
 }
 

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20270101-smb-encrypted-compound-read-652d54e7052f

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

