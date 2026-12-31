Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751879;
	b=LukAzh+4T3thtisBDdTQSwzn7CcCvi53nHXaaB62wr07jGlzaK6ctarc2ncFr390GSlN
	 FsRfdk0W+eiNfo0jhqg44FQwk3a3A7e8F+ZuqXSEc7ZKpMRxgUkm8oxjIp2zaRjqrEErF
	 94n4NjgbQItpn20eocyUPWvkMkSmc0qsXMPJNC7JTcqHpjWg3HP8A1UVrj3Te32JuoPkC
	 47634yPWX9Pt3Gr7KNd4jkReMhr4DLZw7ltPtYZgR2XBQkr4gw2XmSCJYBje6Q4Os7gWV
	 NhJemQBT/i4JM8ghW0M18ORR/gz3nx68DRoDV9pGQZp0c5okfObjIc25iVKJ297qBqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2wJ1g5WyFO6Nav6RHI33jl4v/2NrL0SogK8GusZPAgc=;
	b=3fV+CiqHqeqEiK1nnneWkiIt56vgXkNwVpcSqGir3Kx0MHBlkwOB0N5ZrtzkmJqthICg
	 JWCmmmg4HWb6NteY9rA0wvjCrCJYeDBcZ2ixXR6i9O3DnCOvSviMpZZrTX83eleUE7qMN
	 AouQQlaN6caJ8mqYYGFsMjbe7cN1Tzp8Acs35/6RgYufiWyRlpnmr/ojNkXynWTqYG2hj
	 ph9tGm0JTQa2p5Nn+HqirC0cyXGIMmf5cauoMM7hehM+GOyECnfqjKiPtc/IFGZjBVV7L
	 w/IYSu284aemMPDk9B/1JGzm46oo0IdhTf/K5BjJMdKpjb6ONpfbREsI0dz60Brurwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9i0u5hQ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D211A606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 21:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D211A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9i0u5hQ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so4336083f8f.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 13:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798751877; x=1799356677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2wJ1g5WyFO6Nav6RHI33jl4v/2NrL0SogK8GusZPAgc=;
        b=B9i0u5hQVfjOrRR9Hw0a7BdvS9ePiILgu5WiZyrrWdK01jUGJlVKNYv0RVqTNHmigU
         FCBrY4OevPmwuOYpIeqFxVLLIyz/5mf8/MJnNSvxrCo3edV1ArjniBmLmDbqf3ow6EQh
         pAG8BW11z8xMS6WxaLMPezKnlRvU5ZTrGziUqBksaEhu0xZYkja9n/WrPtk7s2LI8B72
         X1SUD+6TeMbd6/ysh2qAGcoxgrz9uvhYCoBhV+lTFMb8JtZ73kYuyfyu8x4J3Wb3X3lH
         RJpHwP1qv7alFMIq5ss/zN2ECW9NChVEdl3YDqRlOnIpVXd2xgyWiWoyiKkWLm41PWrV
         chRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751877; x=1799356677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2wJ1g5WyFO6Nav6RHI33jl4v/2NrL0SogK8GusZPAgc=;
        b=Mp0F5LdtXslWW3dkr/qs9I/W4yDZJ8ZGnzOfIzf08+A//5IRYModnjvN8/SltNfThk
         180Ll2MirzOUbtid0caYBZZiVMZoiity+Rr46EgksS3I7fr2MKfEUwb67zaEAdSbsCN6
         IBfHyp2VKSUITphI7JPgOymikXcgzQ3s5XBRGlGxUsxjqMnmTqcrOZG+PqIKcERcQQqG
         5f7kvwFCt9CoERX6E7HA/mqy9k7+CDVRyQ8uWLZY7m/iwRt889D+Vj+i05iioyQWqblI
         JSZyXEv89+AG2UT9M+hKStOMN6ak2p6o1m+Df2fNYSOXSccPLsN+gpHg3SayVf5uNoVV
         ItLQ==
X-Forwarded-Encrypted: i=1; AL+hErGVoIJM/e9u611eEi0102dy6BO3Tkn5xPj4QGa37NkR/7bXylX+S+zvLeA3KcDfxl9MZ0ekIdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrHRwi265l5UoHpClnK/TWts/Q9DkSD97H7h2zHSc/Y/sStEP/
	ESIUYGIXrbK4r3nZoN+8gzg/pVmLb1t4Ur5gKU6xDAnEi9oNEwbZH83+vxWf
X-Gm-Gg: AZFdTZd1a3pdmEHKpZRsHn7YmE26eFyDDK9R42dFPtDfdKhvZJ6HrTmkiTrmpLEv7bq
	84ZPfOFlGYcStgbbZhxg8HzL2d/Ch5dROxerlZi6K7OKexBREo6mCOFy76TDsYBO5q7amvJtzwI
	INYldyxoaj9602M9RjKnklNmDo41dfNE9bhdKIQL+Y5XW/1lKTIt5Jwl17W93WTgebZ6/Oszpg6
	NYik68T7bbwD7lTa77/CgkPESgI2C5DmgCh72f257ZDPXacIZERGE+ZVXeDunZ4Jw3IuFzEKUTH
	82obqNswTUyhOaFXvgUB1+vTi0iPFxa1ResAUiFc7ZzvtBevjqaBm4sWW/z+Hc/QEuK5vWVq4Tr
	pjLcMPCHavs7OLRXXDJ+SZciYfJfyAQ72pnU4kHQ8ynSjlbpOTzS6JWCmiYXxkDtOn7yvSbNpmH
	DDDrL6Z5o3T7WU4wPVGUtkrU4ivo8VQ6kF0hieFoHCYA7CpkPDh2d6xWqpJqoRiqtKjbkjFX7oo
	RzR1pfDLZOskr6bv4owD5WdPEYVaGrpp6ripRlbZmI9vGH8ggLHlEjsjbSVZ3oUJKp5si7dKOkr
	hE/lBHL43g8+68HKqcxr7Z/E+/ZJf3ntpLSe
X-Received: by 2002:a05:6000:3104:b0:4f1:44bf:fa8e with SMTP id ffacd0b85a97d-4f144bffce3mr40924301f8f.18.1798751877096;
        Thu, 31 Dec 2026 13:17:57 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm72184570f8f.42.2026.12.31.13.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:17:56 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: Nuno Das Neves <nunodasneves@linux.microsoft.com>,
	Mukesh Rathor <mrathor@linux.microsoft.com>,
	Jinank Jain <jinankjain@microsoft.com>,
	Stanislav Kinsburskii <skinsburskii@linux.microsoft.com>,
	Muminul Islam <muislam@microsoft.com>,
	Roman Kisel <romank@linux.microsoft.com>,
	linux-hyperv@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] Drivers: hv: mshv: hold RCU read lock during port table entry copy
Date: Thu, 31 Dec 2026 21:17:48 +0000
Message-ID: <20261231211748.4133326-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

mshv_portid_lookup() drops the RCU read lock before copying
the looked-up entry. The entry can be freed via kfree_rcu()
in mshv_portid_free() after the grace period, so a racing
free and copy leads to a stale read of the port_table_info
structure. The structure contains a function pointer that
is later invoked in the doorbell interrupt handler.

Move rcu_read_unlock() after the copy to keep the entry
protected for the entire lookup-and-copy operation.

Fixes: 621191d709b1 ("Drivers: hv: Introduce mshv_root module to expose /dev/mshv to VMMs")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/hv/mshv_portid_table.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/hv/mshv_portid_table.c b/drivers/hv/mshv_portid_table.c
index 0d632507ed214..1ccbafe7aa596 100644
--- a/drivers/hv/mshv_portid_table.c
+++ b/drivers/hv/mshv_portid_table.c
@@ -73,12 +73,11 @@ mshv_portid_lookup(int port_id, struct port_table_info *info)
 
 	rcu_read_lock();
 	_info = idr_find(&port_table_idr, port_id);
-	rcu_read_unlock();
-
 	if (_info) {
 		*info = *_info;
 		ret = 0;
 	}
+	rcu_read_unlock();
 
 	return ret;
 }
-- 
2.47.3

