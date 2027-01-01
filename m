Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793983;
	b=3egdz64kQwj9ONGLP2J7VqBiO+ZDNbqDVLOM+rpSgfah6+QwXBwXoOHU5DbAzw1RrroZ
	 JsPibONsDm+L6K5Lnv6V3W4TEW5+q6WOCXk9tk0XgZosVs2kZQ2SVcHK+AEheMyp0w/+S
	 xhBouCmM8BcpmHeNTqtc0yTwezqj0e3A2v0h14Wbh5kfL5yQaMa9rTm9jpLf1ds2TukEj
	 ENmx0mcwAqElaiNwOR8iZPNHTXWRqwBlHOizsytdgR0GIRwLi/XKq7KRO8gcD/X8MHfB4
	 Dh1LVxtFmdjE3syMKZU6HzvNe2iN80qlL851OQDJd/r2NIdUWUTHzOc21YS2ZAFjRDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tNL/vzfktSicrIckMFN3UJaG8i4J2L1J1TsB4aLqmjs=;
	b=enui5yYluDnRLZwuJQ6OJXdTKPVhCMI8aAAMlkeOMZ5oZBh2P9z5twFZU+ZIZMd3pzhY
	 Kv96oCxzyj0k4W/8Ymka2qumCbVjH0rz4vCddkVNk56ArCMrQ0EoDjPDKeG8nxc/xbZlq
	 u7scEHyEjYQhgsarE174raiIGX4HSylbQhgb+I2d2K3aTnPv2a4dU0EuzCIOts1p0FAqo
	 bX+dGnsxhflKj1bz1xBgcqlEwFqd3wtC78jqg+D4713HL2DPrvca7OH/IiGc6EdnF5mS7
	 /jKV/SSg7agi4dW9GWDpA4nYKIS9vhAOtyF1Oh1LzD6gAZYhWWCEJFNv8NE1tccdgqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTCMMOP4;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F37606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F37606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTCMMOP4
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38d387cb0a3so4460514eec.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793981; x=1799398781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tNL/vzfktSicrIckMFN3UJaG8i4J2L1J1TsB4aLqmjs=;
        b=kTCMMOP4Oq+LO0+HI4VKEA7oetIAa3nxkjG2gaydCEPCRX80AFA1gt4ta5yxK1RUNw
         KT3QBS6Qd3iC6KDhNfnGPmacJbFOtTZf7FWTM6WGtazIvCjVEE/n01Cd5VcD/rOsjIkS
         d0T9Zs4oHMCn+S4D08qjSAZyUFvUQy4iyPPu/FI4o81Xq89N/xm+dDJt+DEQP8Uo4y8C
         JrFF+odisPQve7EnzpNvNt8Nw9pVv81rb8g/r+DXrm1RwqJU/BCw0L5y6pRmGILrT7kE
         lVlOoRszckY7WEX7XJXMbgUN034pAQo0X8PfS4iIDSM/pnaosSRivj89/SWNjcRpXr6Q
         n2+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793981; x=1799398781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tNL/vzfktSicrIckMFN3UJaG8i4J2L1J1TsB4aLqmjs=;
        b=HN09iL1dlOCzawgLh8UcRH7DC+jf1F2kEfHjZKdhEPUpfzkyweTU8GHkIujwX3fsCB
         m/NieSQaJZ1Q8UyMLgufrmzlb3X0ePRMODA0Pisz7M7C/un+DEdFRj7FDw9DElLfppfx
         ChLKxyU6mQZVCFWsbkNibbjBTXaMZdySbVdtp4EpN/M6AL+7mzE4NgEYR3KuvcQP/Jf+
         2pkG9D0xKjaDoWAr5nKQF+rbJFUCyCApwyj/S2ab1tMCQ7sDfcByHYKRX0iVWDDUWbN4
         WOXVtp65WbWf/a8ZFkyD0Zoqvc+Snj92Fkc+Vw97bdbDyQtjOEmuPRLvTfBNRSCQYx7g
         +6Dg==
X-Gm-Message-State: AB4q+uGxAknzcFWbW95ztV5ooDNVakJz9ha7Kj8LZ6p6Rt5baHrfGZch
	Daex3agZlU0wTvLbPpbF4ZFuc3aE535exMVt+VVlZmOtgn40dECPg6/T5IJlTXAkczw=
X-Gm-Gg: AZFdTZdU1mvjvlyWOfsJBMi1SzDPEzKdsiomdvHDLqSTlwf+x2BBDNW6TwYRbKfRx8w
	tOZejMQuuJEs+57vj1Y5NHquaMdINjWE17pXVDfTTbbiPcJMQlHZw/CT3fJp7kaVQQCSyjwsrsl
	+Rog/mRODIMsDCERiie2Pa518H9acLMFaDIhM1NZCxkm15TGekcVwhEAgIoB2IdTAnowi3YX0mb
	FYZN7hFMUyvhSAYDq1oDylunwzruxON2fgPRPMeAARxMClAtoE3Zr6YZZwZ6srkaFhCoBG3HuTg
	DKhnFJrqHOVHZojn8g1kc/duxhmwxRGqPljpLJhxwiELFqLPVcdYfjsCBymfQscubLYGRwDFeZH
	lD2ejHLQcMkSKLkrRSyBnFJONfTaxptbeHcDclyHP4CmLCTtxMz0JDF0JEtDiAx5tUyNrzRPHYK
	bmjQ+scRtKSZoSKoRXZLT3pjFZkNHBH6cK/SoxP2zpBD5AXMhVu34+/Oke+T8mVxK5VL2cphtmA
	SKaw2+trBSupDMy7x2a+xAFy96rX+6ISzdldKvRPx0Ennc8RXLUzKXNaCuUPruESbdRx7G7YpHC
	9OEs7f4f+3XpmiyoXerM3R6GtGZT2r6v3O7NXq0BXc+96YIQ7UiQ7H8ldiY7NzPlOLeJU8TGnV1
	DdaeLQTWNIa568F9XVIRC6kEqjvfJDFwoi2Q0kqQIAos=
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr38573925eec.6.1798793981345;
        Fri, 01 Jan 2027 00:59:41 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm4074623eec.24.2027.01.01.00.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:59:41 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.12.y] ksmbd: refuse encrypted messages that are not SMB2 requests
Date: Fri,  1 Jan 2027 00:59:15 -0800
Message-ID: <20270101085917.24795-2-macncheesetay@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

ksmbd_verify_smb_message() accepts a message that starts with an SMB1
NEGOTIATE header without calling ksmbd_smb2_check_message(). On a
connection that is already negotiated, ksmbd_init_smb_server() refuses
such a message, but it only sees the outer header. If the SMB1 header is
inside an encrypted message, nothing refuses it after decryption. The
request is then dispatched as an SMB2 request, although its offsets and
lengths were never checked against the size of the message. The command
handlers rely on that check and read past the request buffer.

Close the connection unless the decrypted payload is a complete SMB2
request.

This is a partial backport. Upstream got the check in
commit 6639b6928ba2 ("ksmbd: handle encrypted compressed requests"),
whose changelog does not mention this problem. The rest of that commit
extends SMB2 compression, which this tree does not support.

The follow-up commit d00f935ad0f1 ("ksmbd: fix smb2_cancel()
use-after-free during request decompression") is not needed for this
backport. It fixes the part that replaces the request buffer, which is not
taken here.

An AI tool was used to help test and make this patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Tested on 6.12.124 with KASAN: requests that caused reports before are now
refused, and file sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 11d5c33..25a2f3b 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		}
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_abort(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_abort(conn);
