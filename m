Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839566;
	b=TVcGTTGpMm/XHXU2OwVk79zLbIbRKq2Vs/iNEuoSV+InhsL1djiHjCsu76aVvzQIn/xb
	 gKDwQUADz+tNL2cRW2RQ2eUduGVY+pI12rP1KPISa1/07Xl2rDnJSZLSNZ08FNcbtfVG/
	 oQyJvrizf0c/8BK/lGwQt00f49Wf9ahxfreltxBwa0OOrtnputL1um4T03qv3W8YPegyR
	 GMXr+KfJwGceSk6iWy2zO6EGSN9MLxszU9ZYCmD1I44UHwUI7JQ0qVSTuNp04cVh70v3g
	 kCTRQWyGLs+PWCBI9PR8+NIvyri3No39lawLtXD2CWcMRUhnxcxtlL3qbEaA/F07NLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dEyUbm9il/X1X21lIb9jqj5qUcLeMs+cb7uzFJfaQi4=;
	b=U33QX4SBK6Hfr3zvi5jNH1xD5eOmtj1gusPeoUU+zO5gq6MzCk6Nmbj3qQVRFC6iHwjl
	 xZrtIlWsVv8Hxxrgc0zDVv/Z+ijS5x4kXEkqfqEIeL0HJdOboQlZprxsEgSU+FxlDk9Zt
	 m5QL3wHOcrs4sfzFTpFk2Ds4amClvFX8qI/rN2GYsRyppCoRmRYBsQrNqR0zXj5Bnczd7
	 penhDIYLi9EedzTZtOx9NONu/urz5K7qH1UluYfzk0apVFDhb1d+23g7UzmLjUdIQD3qY
	 Vrud5yAq9MweeHiqdVdNVZiSH+m5SoiLv6ycLdiNfRUbhbQl03vrFBjV+xN7xsgvd8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=egQSZVQq;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF95606D34E
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF95606D34E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=egQSZVQq
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1228853f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839564; x=1798444364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEyUbm9il/X1X21lIb9jqj5qUcLeMs+cb7uzFJfaQi4=;
        b=egQSZVQqhMM3nlSC0PvGslyS+mwtOr6NnLOVKGfhIT99qxVw/Umfqz7w4eDDQIGpow
         b4Q12qjilep410NPDR3Zv01SRJXSgC3c8HfGS4sUophF7QOGCa9pTvZJH6Fy46DqRitp
         JH5NGc9KmSJIypvUE3/yaTp/jW5L2b2v53OjFEAtoZ4MEA5cqL/OcBQSG8wdff/8uOjL
         HEP9eCsBnxy44Cxdf/p8ngDFncD5gEHvhU/ZgpZfWOzRqTmMkApY1VZCRcqxXMtZlioi
         9XeQpFPhrTHV8P50DFNidiFKcJ5VloQ3DXw5dLJNQniUlSGCSlxGNMvqG5E9xFIDj0xF
         iWdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839564; x=1798444364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEyUbm9il/X1X21lIb9jqj5qUcLeMs+cb7uzFJfaQi4=;
        b=e8WgijqxbfFslXknAW/xVUufv7HucvqktPRLHf96kOGtmNx0s+Ne42IcJNA/DxnIh8
         YTrBme+FyeIKVXIemMnEuPVl+ntKCA7TIvc6hDNYEa/q96ZTYz1dmkx0zqcLttoH0JvU
         YOYkOdN0c12rT2UPT3mc7dzHpZ0qfMxrh7p69ibj4ZC20Pw6OVYpYYGmffirp8e2ANS4
         NhTPuoKZB9esWIKSz/XmiXWDBSnPskV1h9KYlQiN2ltUiAJunxVgkqfnCa9cCsSTHDjP
         OqecDImTWAxVVhMTRDlJWjjnYek03KzqVzroHNZoW0X8lTyviyeF3cxFXP6taTkKrbka
         GQDw==
X-Forwarded-Encrypted: i=1; AL+hErE3+PI55+MLH4vDdOvk+czJOZf8wnIDNXe2Pl1WUG9ISC0ZWbjDqXVuRN2Lfj2iBim33pBX7OA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4l5P16XVP/GKSK2znP8ZhI73KqDDUOv27247Y5nTFO8ni1M02
	qEHu2Be6LcPvG2GS9T0zJyqoKaS4wePxnt+rulEN7BirVAatph1nQH6dstFoYtfBd8A=
X-Gm-Gg: AZFdTZcYK52kUf16ljiAJ8s42Nm67AhKAP75vqWptyd49xa+uwFmovrhxSW4akHLvGx
	KOi+rX1beLXEyMp54CVIgr73Pt60ZiDlB+UvBI+kuOgJby9Cn0QNwQERT3IP4akmV7jqdxXDZXX
	unSM9kuV79s+zn/P/8iiHDKX19N661BoWS8VpvvLwIU9H4MzLVEkrOUXDkt2YZVC4vrVo1xJDg4
	4pI3Si1V1QWXFYAxuoStgxjE/0LtnX62gaC8UW8a5LFbTTIly6IqiDxLqf1w6STJs6P+6KlR2TG
	MhtkEc935rFu0iWFNhdhChz0st1+fW8o9FZbY1CbYtXwXoW5hINt1knKbCy1r9BbnPBmuaNrVlY
	zuvn/4st4xAH04WTCEWEjMDJUULcjq608d501O0Au30vT8OZ1dAC/tMaI+FPpY5w4/f/hva8YC4
	cF6iXmGviACDUQQMBvyYereThAua+uK3IwWdNIrvTOxYC+KLv0TMKwLglOW5hnjIX6bk08RZ15n
	IDwaJ6CvsrB295YzLzbGELZVle/B0/kU8xJobU48Ybo6T/XxRyQalNpGfoPWcykLatp02kEUXmJ
	LyoC2bNoY7yXVEehX4Svnlt04S1ixjUYx/uRFumL000wRaIJNf4rZM+/AU2rQFbIGmOnSt71B00
	FGFTUZgyZO3diSlFRlFl7C6+lZqiFAH7D8+KTD67yRfYdKOECEvE=
X-Received: by 2002:a05:6000:2405:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4ef959564e3mr6638947f8f.32.1797839563592;
        Sun, 20 Dec 2026 23:52:43 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:43 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 25/64] ceph: use the target inode of a LOOKUPINO only if it succeeded
Date: Mon, 21 Dec 2026 08:51:30 +0100
Message-ID: <20261221075220.308494-26-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

__lookup_inode() and __snapfh_to_dentry() take req->r_target_inode
even if ceph_mdsc_do_request() failed.  If the wait was aborted, e.g.
because the task was killed, handle_reply() may still be running and
release the target inode on an error, or the inode may still be I_NEW
and unfilled.

Use the target inode only if the request succeeded.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/export.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index bc88dcd9bede..f4af7d1218ef 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -159,7 +159,8 @@ static struct inode *__lookup_inode(struct super_block *sb, u64 ino)
 		req->r_ino1 = vino;
 		req->r_num_caps = 1;
 		err = ceph_mdsc_do_request(mdsc, NULL, req);
-		inode = req->r_target_inode;
+		/* handle_reply() may still run after an aborted wait */
+		inode = err ? NULL : req->r_target_inode;
 		if (inode)
 			ihold(inode);
 		ceph_mdsc_put_request(req);
@@ -268,7 +269,8 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 	req->r_ino1 = vino;
 	req->r_num_caps = 1;
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
-	inode = req->r_target_inode;
+	/* handle_reply() may still run after an aborted wait */
+	inode = err ? NULL : req->r_target_inode;
 	if (inode) {
 		if (vino.snap == CEPH_SNAPDIR) {
 			if (inode->i_nlink == 0)
@@ -281,7 +283,7 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 			inode = ERR_PTR(-EOPNOTSUPP);
 		}
 	} else {
-		inode = ERR_PTR(-ESTALE);
+		inode = ERR_PTR(err ?: -ESTALE);
 	}
 	ceph_mdsc_put_request(req);
 
-- 
2.53.0

