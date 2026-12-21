Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839581;
	b=yDQljYiIxM5Yye1xgpA/gjHuV+Fy0XC9xTyGbKcfAg/aQ1LioovgYSXcEY8bK75jDd1g
	 rJohqN/dT3da4agSrY1MpSoJ0Vk2oVq7gYV9zuRgJoq9REELIDUVUDeszj/Y/GP7IZyo8
	 8IKHboXpG96lbbK2R1aaTokOElNufbPFVgNX14x36+LCWp3w46tHHrl75f9oVvIgGQbd9
	 ngtujZHctjVeX4cfqRXOuGHuUV9a3PfPAn6DmJ6h4wx6P811T20nTniqmWWc3wLKGxZ/P
	 xt35ySnbkWLLRrqlywb4W/Re1KJdlXLfZtF/bcJ//LDUsal48UG9tS0zDaLNgxWENhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VB8KuEgvHpllbm1GF415KfaaJ6IED3p+gOTNH5IYAp4=;
	b=PyEGr1+Lb0bIKL+tJaMPqgOgRjXHNraUzrqioVdlqu3/0KDJG0LEn1hSzy1jWk1Vo29C
	 XwajkTVS7m0p8FIuK6sW4pLTG0TCywhAmAJUh6TjdPlQag3AP//PCD7CCcIbgMSCWoJ9o
	 7nzXIBcyEsEREZpmxgF17FB+RdLVQ83j8wX8kUPQEDaF/MB/TUDsxWqLDLBpANS+x7khP
	 VRExaxce7CRYyqe4WzpUweEYxJi8ryL3tkMhY++AzBPN7YsdIAKTaIsUBeFPh7YmAtWzz
	 Tl31Pgk/keZKv4+PISaYE5PJeI5eb2i1oNpW9LK2IDKAaCWxHcuaEohZbrSBh4E7XsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QNsGWelG;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A6E60A6F77
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A6E60A6F77
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QNsGWelG
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so417974f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839580; x=1798444380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VB8KuEgvHpllbm1GF415KfaaJ6IED3p+gOTNH5IYAp4=;
        b=QNsGWelGZ2wSOHDZABNKE9YdzqPFe0eVe/WTI1SNVjjt/xHrKvN3KiO1GWNqreWemq
         Dfqwscnm3SJES+HN0Fkm6Qzo4fLTOYHGypvIj/JLf9irnpWogoHLy7d1mhxcE6KjCDhc
         guOqVvGaaMGxw4pLcqIFF/4MVM/2cQoVBp5/cbzuJwvDz3ZHRtRp/LScqyDPWtIawnPt
         o43C8c02AaJ+flv7KiMusXkFEeM8VDuMLj9kRI0AJgKNY/FyRpNpNW9j50VQIDVvpFTD
         i8dwR8VEKuF6r/mSXxqCChajUbW68B0WmNENZx58p28imP8c/UW80igsW0H0kzovkxYZ
         sN9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839580; x=1798444380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VB8KuEgvHpllbm1GF415KfaaJ6IED3p+gOTNH5IYAp4=;
        b=YdJZxmYDC9mY1G3V+ocwpF5AbvaXlWDLEx4mqJPbjy0rDH9/gEt0KBZHuZUKgea8Yx
         +bBBJ5Ez4vVSs0BHuIITjjL1/dU8vuTeZl/xQ4awS/Uxj2Ms4Pv/MEZ0wPpWuIgUR89F
         pSyHfS+wj4mkpjjSI35qihSuJ3T00Nft+yeenQwGtZyMVoEUfviEww6dHsyOZn3xCnL7
         9xrgeG/lF683pud8+cTPewRgFd5NdKdQ2vz1qx32Tk+iAt9Gqc6Qwivt4aK0j1Lkgnp1
         BRNnXOPG4IScLzD7kcJ/dXPdR+2dq/MLk43WJX1qKHOupaX0O1cLx/Au/IOE6vgwU8ge
         Ix6Q==
X-Forwarded-Encrypted: i=1; AL+hErH42UNL3CXFE6GIcfl1lp/XpnNtE01QCTGCWihHwn/rRn4RhVWP9Y0SZpq3fMmJqul8NGTp6CI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5YnCyRZoM+62dJABJGElchRQV6DP/pjymFonVzEzaO0zK823c
	KUrHQywIjTBzts9e5youaT9X1fMmme5dMhTBqXan+rD/QOPTg7C8KYXbTF4eBf19Rfg=
X-Gm-Gg: AZFdTZdAQSamWJD0591PgYjaG90QebDpdmYbvSMBSm6KYEqMswUHRyMU8JzXTavyeGg
	rs+spC0lKFyh8In8OZY8c5/y4z19pECj8uLGGNuhjZNKUCDYJ3/21/M13BH/FddGKBdh4GPG3gd
	4TfshoYfRCwqeBIczLoWSFrTHh9L5XQDkZ8OKwf/5adag51hYm7wZg/CwRdP3MObNLI+MnevlrF
	myDg/Y3p+4BClY5kzCkU2XWcZIJBh5rptFDQbWlOOV9DiXKKu+YAUhGFXVCQ/uN9dXcBShFSVm4
	PLnIRqBnRaQvARalP4QGOLZSPWjlXMdHvZS0z6+hSYoNNtIjcirnO5fNF+GTlRSPrSvUlv7JMYz
	E5ZeetZP/p1H+DLYWXuMMUwWSu0jxOfKhoALseFeDqYPmVZHp6pygKhL77L4XjRcQPhfqRhQwIK
	c8KqFHdhp1R2HMaqgd/HbY5Mpdc52F143Sl7DCK+e83uJGYlOdCDIRuB9vleKNuxzs5KC4TZoyE
	c3yneEGLkQ4XS1i7dHshhigTSK6sSmXJK9bH572wxFhjLZ8qenBm5L1p3tqk1s5k6/W8cjhzm8i
	+gU6hZRd4OI9J0JdfukIjdxkNjBT3UE75FxpKGSPAg278+F3+Au3w5ZGcYptZ0DFvftOl2Q8brl
	g/BiltuK3eTslaSi2iUKXgXoobT65hT/l6ewdnGKvNaW6zw+NRg==
X-Received: by 2002:a05:6000:22ca:b0:4ed:5611:6f99 with SMTP id ffacd0b85a97d-4eef68e7adamr9143717f8f.19.1797839579710;
        Sun, 20 Dec 2026 23:52:59 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:59 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 48/64] ceph: reject delegated inode ranges that wrap around
Date: Mon, 21 Dec 2026 08:51:53 +0100
Message-ID: <20261221075220.308494-49-max.kellermann@ionos.com>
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

ceph_parse_deleg_inos() rejects a delegated range that starts below
CEPH_INO_SYSTEM_BASE, but not one that wraps past U64_MAX.  A range
starting just below U64_MAX then delegates 0, 1 and the other reserved
inode numbers, and async creates with them fail.

Reject such a range, too.

Fixes: d48464878708 ("ceph: decode interval_sets for delegated inos")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c9ebdeba0595..4ea5982ccb2b 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -705,7 +705,7 @@ static int ceph_parse_deleg_inos(void **p, void *end,
 		ceph_decode_64_safe(p, end, len, bad);
 
 		/* Don't accept a delegation of system inodes */
-		if (start < CEPH_INO_SYSTEM_BASE) {
+		if (start < CEPH_INO_SYSTEM_BASE || len > U64_MAX - start) {
 			pr_warn_ratelimited_client(cl,
 				"ignoring reserved inode range delegation (start=0x%llx len=0x%llx)\n",
 				start, len);
-- 
2.53.0

