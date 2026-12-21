Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861008;
	b=cWN9mhEHzkRhnFJdCIH1MlnZM0OKlcqMYUNDZOTZCohgbhPOsvi9MLJtqGDh/GdUdG26
	 krZqjOXV8Lkz1IAZMKcnaeoonF/DemMqHALdTTstW3dqM21hlRCtCULW3mE7L2eLebErr
	 uXD/tf/KG+L8HRzvki6UjM17RaifGU1DZGcHmb76qSimbiPdQs9OogG6IkxCkUwzThQ5C
	 sTaerMrYhzMf4e6knefB5VhI0Xsa+6HYlalOlpHJst+Qgla8ZrX6EoMiOaPdJgdSHXQF7
	 HgSa39zjn6YDCV/HWpXpDm9aCKk9sDjYJ9OmtctdvNSmHTf2Txf7YeKXFyhQppyzKbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N5DloLg/HFrqQbZP6SOdAoKgrWCTf//cKZUbsXYcRsU=;
	b=HzzjjCGiPVBLUU0Wr9ShPPSxqO4U04y+rhxqAyZNBMcVwVb9ShDN/YCw5gPNPj5kxk9D
	 TLR0GInvTKA++UVEyfHz9Bygi+nU7WZUgDEyBklpMIDm3b0e4pun/gWnOpRLsjOYF83n6
	 nRMFRkHxVnZGyGcIYK0OOX88Nz+kLJXPCm7IHyo0iJBbXm1WEPxJBcQTA15L4i3WEUwZ+
	 iwtPGQMsl7oB/yPULrbBd+AhduQ+j2JV8R3JQ/otWm9TyHmccigaUIj8OPCUU4DG8E38m
	 f6Yao7PZIAOxL2ySZfDA33i2EBtdC02g1DrIK/E7KEc9wcd7oG2rbUTJ04zU6EZOUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Hn/lpw7l";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF068606A68F
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF068606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Hn/lpw7l
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so30582015e9.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 05:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797861006; x=1798465806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5DloLg/HFrqQbZP6SOdAoKgrWCTf//cKZUbsXYcRsU=;
        b=Hn/lpw7l/yTx6H25O8j1uX4V3ukrnsQFrvJq/cvCtM0oeWkydhJBpiRiqRatbNVGy5
         kClhILVz6zrQfwu9J2+ZUa3EdRNDUTzDMa56GqeSSe0fKwEPzJeAhZ5HDrDC0kap3LN8
         sZv9SdZuY1sJckPOLIUUzPsyxbkeDIIQh2PMMR4ZzaOThYPpylh4beUFKvrBNybInwc5
         O+cg92BM6O5dLzPTNiy/+yL/CTutOaadSOehi4ilcP8jIXiF6XpAOZMPE1hQriUBpfim
         cjpVpT8j7eMpyGn9K7wfEs5Iz91TvUD6a3/AAQv/QDnuH+8tfB0rqM1IG1hDDMMfz7TJ
         fFFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861006; x=1798465806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5DloLg/HFrqQbZP6SOdAoKgrWCTf//cKZUbsXYcRsU=;
        b=z7Vq23egOYzpgXtrAj3+l5+KHvlSCQDbaXTUjmTNdfjqtZubqP3bSs2Y8TXlnq8fKz
         qu2noK5Cvg79cDOJTLFVqSdqiYCBGqKXAb6ir1erYZWxbBhTVhxThrvH2+f4wDw4CFwa
         mn9EJIE+I4/hp6GdMoIEb/0TpdvghPBAc8A6fBH6NPXStdBem/7eeNZarlIiGDV3Ypgh
         h2VJ7OH8HsH/MNSRvbcEEqg9xviG9WY6Nqz/72hOXrk+R+VlBUjtFUG1gkKNDhZI0ViH
         knJ/E7627E/kLb/9IvM/lN4GPGPeD6VxTkc+jweKOHgTBwH7X/KICVPuPOaROu7oV0I6
         TY9w==
X-Forwarded-Encrypted: i=1; AL+hErE7HFez1w/TJUqGP0ACgZ7AX1iNQSOOeyIEFuSEaZjbhkMyxUYBeNQ1CaaTPrQuyIpe6pMXyos=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0zu6Fi05OM/hfHl8ZhXMHcmI0e+yvrLBj00NjDru5qYfDqekp
	JMq1bntCNPKV5yHQBxItitdnBTXj2GOyy5sWKs8F9CxA8XRrBa+o3KruntD1KwHsVdR0SCAak17
	P3YzN+A8=
X-Gm-Gg: AZFdTZfKNo0bI8f0laLEzYHEvfc0H6KgSHnhvBMBODo6qfkgsHniRnJVqFZ9cNsLmGn
	RqHrlXfs7on2/iMne6PO16RpBD+f8R4XLIBaAHIJ4OxKwYBMv9i1nhXjSn21tutx/CYNbCzguhK
	x4rvcGnEYqa5TJ80y+rG2a6tKyFLihXuAFof5wFBW7kkUA6x+gacI+0RvIgA2y4HaDlRi2GpWOJ
	F7KolobOFrHeM5s9tLLHU6HCZ5XbC5Ayvf3wvDdBytn8di6qXHK3YJ51B3O/+zeDHdoJr6tLVGp
	dV+XprEcL5Mhtmd8h8Fz0HRcjxTBPlZnguN7yxfV6vNCBsWdTxcldHz1kwDYG6dtbSp3B75r6vU
	D+AxQ9uns0HNv1JcaTGo73839eD1FXH7zVer4/tE3A0chYZotPtI9rjANuHTVOgGCwiWy5Xpgy3
	3owOmpgq7en/3kogjl+4/SeYZo4BqlqpGHLq8SR271KW6rDHSReJJ7WSXeE1FwgVcmAQb1wUAZH
	UlvYJUyVAukX7/rE38qPpeCjh5XzgvBnlcJK885GwtVxh6TCl3C1yhx1MrcHw8kLPUTS/we+FYg
	wgefSbXNGCGDyJ0QKi+WbAqwcQt9P6tiQQIpRc87sXxYvL9B8eRDH+p8PfoWTioCbxLrOzQWEgr
	BEeX60DVnu3fi2mhqbj7EaXLc7epJRk2Sd8w5vt0vFGZ57vzDJZA=
X-Received: by 2002:a05:600c:198a:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdbca20643mr78365545e9.30.1797861006034;
        Mon, 21 Dec 2026 05:50:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm117271755e9.2.2026.12.21.05.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] ceph: clamp the MDS result in ceph_async_unlink_cb()
Date: Mon, 21 Dec 2026 14:49:57 +0100
Message-ID: <20261221134958.810317-3-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221134958.810317-1-max.kellermann@ionos.com>
References: <20261221134958.810317-1-max.kellermann@ionos.com>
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

ceph_async_unlink_cb() passes the server-controlled head->result to
mapping_set_error() without a range check; values outside the errno
range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
like ceph_mdsc_wait_request() does.

Fixes: 2ccb45462aea ("ceph: perform asynchronous unlink if we have sufficient caps")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/dir.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 232e9089543a..860c98e46bc7 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1268,8 +1268,7 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
 	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(dentry->d_sb);
 	struct ceph_client *cl = fsc->client;
 	struct ceph_dentry_info *di = ceph_dentry(dentry);
-	int result = req->r_err ? req->r_err :
-			le32_to_cpu(req->r_reply_info.head->result);
+	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
 
 	if (!test_bit(CEPH_DENTRY_ASYNC_UNLINK_BIT, &di->flags))
 		pr_warn_client(cl,
-- 
2.53.0

