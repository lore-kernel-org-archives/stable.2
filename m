Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830199;
	b=S4wCO5UDIWp6JFXSJuGVvtLTcBgmXqH/CTbRtS86DIDbyR8WDLXxLvH4LAHSMk23EWxH
	 ncifA0grMDCZAEU2UssSCU65HABFOIurOiZReWDMgmjqtoFp9r3i67CoRk+f+ka4Y8D6S
	 otxI7lfmGq0S9S4pFEl+iZbq5AjpLBMioIuzIPX8NuAgCW+Aeng7VBC9l4UYzpK9tQojj
	 F91k9RA40dyDbrWx3Se1exNBqJ9AblDI+LAnHBReTDRr92gjdI4d7bQiHWSsIxQmhcneD
	 BTnnoyISzsjlQFdsgKhtMZT9pRlm86JPIOurwKsegqKEYIm+AN0aNeqAwAsdm6LEazg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PT0EDuGVuvMv1n+YxFMajfX3RP1vJzABCcmVkwrkinM=;
	b=OR9eLacWVZpwVWpeA8L7nIYfLo8NYA3wj7jrSxxeyisDTwyo1PuIw928R0wVC9D+J9c0
	 JjZuCVZPDqilXNLVZZPh1L1XUlcqgTwAHbiBDbEHPgVjIp/EvpNE9kppAoWp6PdoPaxGa
	 WhZ5rB425rXjfYLP+tIEPNOLVPz1BleiKNLIx0q8eGGT3Nt1b/znY6/X4/046oq19mRI5
	 xFzVry9Bj8oa/4BF1Y4NN4tyZmAsrC7kvwaKLILcz895zMkoABMjDkGEg+YlW+wc4gC1b
	 Iiv85QpY+SdI0tys8j7ga2ViOcA0kyuH2wBIebHENXTpA9Pc1eVZzWTDg6lMsz6a4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XBny/R8F";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761D3606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 05:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBny/R8F
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f59c999af7so7885225ad.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 21:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830199; x=1798434999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PT0EDuGVuvMv1n+YxFMajfX3RP1vJzABCcmVkwrkinM=;
        b=XBny/R8FRXrqAquBg0cXNakdiAHTaBblWTPKjP545FPqIyrACoKWJvl3B7DdtjTP3G
         BkGTnFydCnCeDI1XYjEZw+6t6GYK9zWVCyYYHYZ9Gn4AkpKBqxBc+EfdZdnEbH26AESq
         d+SytZ1YWY+NOkzFNvV7wrw6plGA/+PEf6ChgTworSsXktbq6sDeVu/qGi/eEGL4K58b
         iLe7MoVD1Byvwm0plE8QmnQB1crtXLzYwfkcDprvwg9+pTLfEqhU7wvVR2hyp+HVoVyT
         7CdnvzLTxrSsheu7/wGtYux3HlOdGXzaDytLSRnRZsE+nzXK/1HOI/hPf0yY4886/8ak
         Fm4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830199; x=1798434999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PT0EDuGVuvMv1n+YxFMajfX3RP1vJzABCcmVkwrkinM=;
        b=gErqMVqmfY/Ana8SSh44MWBrjfqFWzcZUwB3erg6vJBEQQYyvfJ2SPih5gPS9//4T8
         19QklA+Dp6Q7SPIbk1EODPFR5D9t7Sc81qZBXVB/nYd3jFRcJ5mU1k3FSwrx6T0i0UE5
         /9UdRrsmFkOVLpJX3xEQtR/XdGy0qT24o/J+v58VHqgO7/NiqIhJZqKXsVyp9EWKA33M
         Ri1RF0WXqv6hJX16kVVZGRydfKn5Xp4kL+5MqmpVpxb7RdIW6jStuKJ6Ky6xtrFP2msN
         7s6TvjTYXsCIK9HwuVNXx8GAdbgF3KebHb8e71FkpUszPpG6epDA+IWtKGrMbOg7BsLH
         2U5g==
X-Forwarded-Encrypted: i=1; AL+hErH1mwsOfMXZQ/05VMW+s4PUcmGXIUpBClCE0HzOgRk9nP0M9ipNo01NPkPd7QGcwefsW7zEmzk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmbqQUrkAE35PtCEn2Qey8OHKgZ8PLflk9NZEP4tjhS559hJkj
	H9WB6TLHUwdlZlW0XgdhPm2wk3BvgZcmCGVOwxeYuZ/qp2MZa+Ss3EaP
X-Gm-Gg: AZFdTZdXySwbCShp/5Rn6DVh0NR4spXTgj9AOGwcQPtHcj2li13CAdRMACvuOL+OBmY
	+us9Av8B4+iwFChsuVXx5rWmZ8k85CgOeCCr0EXCapFP+r29E+6J2xtVwonb+FhnpMaciKGk9zq
	Tlx0nv+TH+WQedCdpEBzxBvp/n2rLSGv1rjEkFVCgsF6FVfJkBZZpeU5UpufSgz8kfjoZUE55+R
	uahQZwi8GD9GuM5WjRIfFkvdEpxnB2Uml1D+xHmSlILxnsWV6Q8Ro4yH9hoO6R7/pzKMorALjWw
	EWPnenLoEcElKaxeHslKy/5CtXKzaNlJhIp/J1og5zOvKmpZFsCxIyyZ4WUJ1zYIodHtJKqr6Z8
	SrZtfVDVyehuWHey0ZCT2yN+g6Sj7gX3FaC7TZ2AfYSUDMAjzcth/BGP6hR8VI37Mi22t04cIix
	6K0y+jXptZoKZeqhpmiMLfRbX/e0CTpV7j/JGqZ+c4doyX9BPwg4MDwQfF7v5la+VvKYAh5mlV3
	l9AFrpSO/JORrTYaZLJSfOe5THXjWK3B+5pf6okOg/ce9aChzfpQzrA7cFncEkXSRvKP/SzZJb6
	Y4siFj4H3bPte5tm2cKdt9Gb27cMPicS+s+t552d2bxuKmpvNivXqTaWoLSLsFfLNspD+9YyNQM
	++6kmKBJNBJrwp60lVscwEfB75un6+UR7m/3UJDavhyFiS6UMrbnVLnY=
X-Received: by 2002:a17:902:ccce:b0:2f0:99b0:c5f1 with SMTP id d9443c01a7336-2f58cccdd51mr43604835ad.47.1797830198731;
        Sun, 20 Dec 2026 21:16:38 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dbbfsm35830755ad.3.2026.12.20.21.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:16:38 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/1] ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
Date: Mon, 21 Dec 2026 14:14:09 +0900
Message-ID: <20261221051409.1009-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221051409.1009-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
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

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), which allows any authenticated SMB2 client to set
SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
context, even without negotiating POSIX extensions.

When posix_open is true, set_info_sec() applies the full 07777 mask
(including S_ISUID/S_ISGID/S_ISVTX) from NFS mode ACEs. This should
only be allowed when POSIX extensions are genuinely active.

Plumb the actual posix_ctxt from the POSIX extensions negotiation
through smb2_create_file_acl() and smb2_create_sd_buffer() to
set_info_sec(), so the 07777 mask is used only when the client has
negotiated POSIX extensions.

Cc: stable@vger.kernel.org
Fixes: 818336c6e ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index bf1f7ff1f..5d8fd3884 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3634,7 +3634,8 @@ static int smb2_creat(struct ksmbd_work *work,
 
 static int smb2_create_sd_buffer(struct ksmbd_work *work,
 				 struct smb2_create_req *req,
-				 const struct path *path)
+				 const struct path *path,
+				 bool posix_open)
 {
 	struct create_context *context;
 	struct create_sd_buf_req *sd_buf;
@@ -3658,7 +3659,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work *work,
 		return -EINVAL;
 	return set_info_sec(work->conn, work->tcon, path, &sd_buf->ntsd,
 			    le32_to_cpu(sd_buf->ccontext.DataLength), true, false,
-			    true, true);
+			    posix_open, true);
 }
 
 static int ksmbd_acls_fattr(struct smb_fattr *fattr,
@@ -4664,7 +4665,8 @@ static int smb2_init_open_file(struct ksmbd_work *work,
 
 static int smb2_create_file_acl(struct ksmbd_work *work,
 				struct smb2_create_req *req,
-				const struct path *path)
+				const struct path *path,
+				bool posix_open)
 {
 	struct ksmbd_conn *conn = work->conn;
 	struct ksmbd_session *sess = work->sess;
@@ -4678,7 +4680,7 @@ static int smb2_create_file_acl(struct ksmbd_work *work,
 	if (posix_acl_rc)
 		ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
 
-	rc = smb2_create_sd_buffer(work, req, path);
+	rc = smb2_create_sd_buffer(work, req, path, posix_open);
 	if (rc && rc != -ENOENT)
 		return rc;
 
@@ -5598,7 +5600,7 @@ int smb2_open(struct ksmbd_work *work)
 		goto err_out;
 
 	if (created) {
-		rc = smb2_create_file_acl(work, req, &path);
+		rc = smb2_create_file_acl(work, req, &path, ctx.posix_ctxt);
 		if (rc)
 			goto err_out;
 	}
-- 
2.53.0

