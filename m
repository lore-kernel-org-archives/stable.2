Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793981;
	b=ISDGPRWOttTen3epx/au7Zzg0SDEG6uzygJjhAH9lJG42IsEgJ+InwNbX4HIrWPsD6fY
	 S7Z/gBUuFbjAkvgdznzY0cf/f9YTLF2aHOoO/FiXAsDqBjTqmvn6HzDfha/Hnv693kVeC
	 LZGQlX0kjdaMt9AhLC2hAehKJp6f55mO7CXyJ1e0J57E+hZRIksw1/1wVKaC3dXUTofjv
	 tlrcutOZI07vOaoxKBcw+i6ys3G8/egd7tj0eoQ5gSVaQU5ddrCWierCqYu7hPuhhvmwS
	 3cr+Fh2aBFo8LuopDYGP6uJEcSJDVR93Mo/gezIdlGwawORsAjLr6huf9m41eBheXNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=be6JUjFl4a9/9laHy6Ny75T/sQZkf65XGF0pPdAUIpE=;
	b=ze5IC8NPUkf2lGZjlf3j0Kjka5FE8t0IXg6t5Ck2Up3Azmlr0vVlpnaE3P+WJnTRHoJo
	 TGHfG4BeAu+eMiSSiHxb5XMgWc4l6xROsfcGk9o/r30kR8EjfHJ2FecaxSYJqZBhwRFET
	 25EYMp1DFqFy6bJYgDqHoWt0WNA4F5UDs7viKVf+4xRVKAMUCCs1ILlnOfnlnXVxQ3/gQ
	 +IWIsPJKiObr3XG9qcg5DaVmfvhz34kEEHs8xZw+4XEDoT8EtJJhXD1nqPW05i2F5UZa9
	 pftvsrWCZuZWjUclrgkbsSAb9FG9xQ5urmdTRKfEyc/ROpyfTGN+NlrILDr0Cx9PbDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJPQS0g5;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65151606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65151606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJPQS0g5
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38adbe81e8dso10225225eec.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793979; x=1799398779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=be6JUjFl4a9/9laHy6Ny75T/sQZkf65XGF0pPdAUIpE=;
        b=TJPQS0g53LKw1T9gHWrylV3reyaDUvIaux4tcd6LXg7KrAOZM2VD7YkHlg85Fai8ky
         Oc66mLILpRlHdA27Z2PKo5wWMN1zvZy7jVUPzdXFCttPBG/wZFGYhT9Mmn9eWDJtrvcM
         lT6fENqWaArIvZ+uON74p28rkzMsNkl3OSIXTY+27C17Rq23ZiAVZoBqTlSx9GoLbK2v
         GWelOdt18Nq8EUVT14s8FH5o8UxwyB/Zbvm179ook/LMpdIdyC6OFwIPRG2j2M4cxvgz
         h2PLNlC0qOzHfX+9i5ZG0DXd8ak7gRy9GMOQBx1wG4/LWmeEBFUN81H7J9OAqiPxZjod
         mE/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793979; x=1799398779;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=be6JUjFl4a9/9laHy6Ny75T/sQZkf65XGF0pPdAUIpE=;
        b=LtUpsBllt5zCSulaCossBRf1LwAEdkLVw5B7nqRvcvbx9ywQTgmzLneE2t/VUrLk/T
         14AABQnSv+SwkUV0wuV21s3ISkhlB073TTPm7DvVhT4nKD93/VtIf81s3pKwyc4k4cKV
         osyqXAW1DV6ZV/Uw+fHLAlM/bH/luwtqfWAzrbTIe9Gds42S2g8MizibHVU749z6NSBk
         YE1DAQ/p/vaRhEmb7t3QajWJ/Z9CuPZGIl5iA2cuAPJBr5rwf5tcfg1SdsfY8DEzjJF/
         A2eFrHPMWxCDtrPhi759XJYsCQrWwwYbpCgJmw2jdDlu78R1sYtLQqkGJw7Z20DczOhN
         1+Qw==
X-Gm-Message-State: AB4q+uHmQ1vtbf4VMVV7adudSDqmWiT//8LYHbtYZOjDHUBHQ8X8Dkug
	AfJpXfrn9bhR4N2AUImCbyJkEWHKJ5y+dv2g4s18e8/5z012t/6i35ckJPqVPCEQ4OU=
X-Gm-Gg: AZFdTZewdvSR7u7MAYP1xoenmZ1Ue6l0IPjwTL3ZfwSmu93IdSmNc+bLtzMr5bXxby+
	Y7kZy7v9qV1X2+nJqwOpnTR5B7avhvSZ8GjjqGT2+pAm+bcQUBrZjnDspiGR31KHlDL984GbauB
	vr2rPcS8mrZtSsQB3JOicmIkZkRTntGNfX4kr66XI8mIiQn3Gqo4rsoZXw6ErgzoI3u67x4lsF2
	gcNnHUGs1OB8XieUXQgNhBsLZtHm+AzU48lxF3bOx0Er/+s48gysqGLKeXGzIOQ497JbX96Ig7x
	JrRaLaAcZ4etDdWXew8/fN5f6El85WCv5rm5FYdB3FUUIOXlhg20IGJomWTqRochwjtWgzVWXJ4
	+XBXDbR/0Pp7WwC+pfExJe2v7UcYDJi3zuZEWFjvkDHS4GgbpO/U4GLQNo3I5YlR1uQqqyHlhFl
	wJO/OetAhv6tjhO4HIHHfOhSGZDDDQ9Je0Jf+tnxPG3RqVIzFtcdRkZdmKW0bW460o64m9SNu3K
	ryxeZMJLmoqF24rRcFARcwEL1E48+tS6bRuzNzkHAb6BKWCrPPTVOsFkAwfRO8BlVoi6TuFFdpz
	uC9zIOXbBXw0EsHSSsSUZYY4a0fqIUta9ZKW2gHgMmGU7K8Dnqp+z3qXTidgIHHrQK/wzJTj3Ew
	0+WsCxLu84gLz3YB0RkY9LdL4Kg1GoRpNaYpRToTqW24=
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id 5a478bee46e88-38b18345ef5mr51613242eec.5.1798793979356;
        Fri, 01 Jan 2027 00:59:39 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm4074623eec.24.2027.01.01.00.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:59:39 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.18.y] ksmbd: refuse encrypted messages that are not SMB2 requests
Date: Fri,  1 Jan 2027 00:59:14 -0800
Message-ID: <20270101085917.24795-1-macncheesetay@gmail.com>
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
Tested on 6.18.71 with KASAN: requests that caused reports before are now
refused, and file sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index ba625b5..6a66654 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		}
 		work->encrypted = true;
 
+		/* the decrypted payload must now be a complete SMB2 request */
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
