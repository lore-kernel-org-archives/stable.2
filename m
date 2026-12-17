Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526829;
	b=P8WyKmxD1IbnzLJjfsN9k25BaSP+wSoOQwMkZkJO7/eyPXykIwSQJ17pDUxXK9rXsQwd
	 5z/jXYe3QXp6A/AEPAHT9niGgNgKEVhQEMTpXbz+/LCt8vvmcnpVGjAjPxHaaErI4oPcR
	 g/YSeZyfxk/pdM2vPUta7vpZlEywVWNBz3vB3zdDL0xfBwNy2sjPaLbwzN5zqRLpiWP6n
	 mRA908BOGJzFiOlh8o4qpgdyvqDF0intTqG2vv/m+vIndgkinnuNLfCCSLuLi7A1t5UdY
	 7D55F0wT8cCLAJp9DkBiVOUiED52yfl2pgwoWExsbHQ/eCwVUlZ/ZdJ/22LJ4TfwQHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xlMnxr26fa85k+QVcqiRmS0Bcv7GVFvssYaKz2Kb30k=;
	b=YXfbCeRvvxaGjzxN1nz666Ckog/KV0RMyjGZJvTzEU2VhGBPCSBMXBdFMuRYJlWZEhOL
	 N2pgijSxXGf82IQ+XKgAGDe5JkPj2MzbNAWvKU4cGV5qmOSZ4vCePFMPtK2Al7bFTyT61
	 o8j43PeIzZKW04F+QhFyYIyKpwWDP0gOS03PRaMSFAmJH6clbTtuEoPdfH/9MbJSxeHIf
	 BG0Huq5kDgP1G9md28u/h1dB8f1IeWtYJOfw0QQE7Xxu1sl5ls9v0TY4oq4dyr0WaIuM/
	 QKsNr+a1eqxgeTkwOFoJMy/XoRIaMR2mi+y+6+qmNf1WDqZeTeaQg+hBTr3wWXXfebw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="f/SbaBnH";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35ADE606A862
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35ADE606A862
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=f/SbaBnH
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa5103so573041f8f.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526826; x=1798131626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xlMnxr26fa85k+QVcqiRmS0Bcv7GVFvssYaKz2Kb30k=;
        b=f/SbaBnHzZvrUWL3MRg2QIZ0Y0I/hqW+2FaqqrhxpE4ZfXhaXUDPm2hUb/llbcqdHF
         swVwQdTCqWN3w2lH+MyuRFiVw/Ezhkvc/S8kAisj/D44qQFnn5Eqr+8YA8sHd4zi/UT8
         U8nc6uP4n3v/kIJNRWze6GL9BPWwUW9U3ZIP9//zg5o8lUFlZDM52/AHWQiymoqJU5yM
         HCdGrSPUwWfR1edwWiN1qqqS1/QELlaG3w2iKxT3BAuwOWktCtoK46wAdMWU/tcT9K1A
         0G994gK6BvVFgC1zxm5CukyqQJstuY4tQ45OG0VHVRzF/6SjUCnqjdSh63wj/OZOHIem
         PCsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526826; x=1798131626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xlMnxr26fa85k+QVcqiRmS0Bcv7GVFvssYaKz2Kb30k=;
        b=1KhBbn67oYXP2xRfx1pCE/FDFIMEUTyg1cEkwT8JAfVv3RSHvM/znRKlHd3epDutW6
         2n5IUa0PnyqDG7mpXG0OcoyzNu8C+6F+lJrMkjHz4qULE9rq+Z59m0gKUkmB/DtL5QEK
         bsK7HH/TIzRWRvS+5qqqHAXBhDtDW7sgZWoYDr3PLbMJk47wRIQmit2hNTptFJG0Vhdn
         qI0ihRtjKzQUtAiWj1L1UcCYx3J7veXSn0hYhKYU//1kZrYawW3FnOtNCX7To6ngrGRi
         2zllefJBLPCQKboZa4u48MTjtYTj7CDBfVVSSrLkD5ceVfejHoQUehFLGIWdsdfn5mGV
         rCIg==
X-Forwarded-Encrypted: i=1; AL+hErFldXthR35C0zNK+21aF4rafGqp0kVsbuDOnBrqSr5njCQI9sESAQKvLAvEpEtpIaWFGkP0a9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfzBkrPIYInWuIEDVnDf1OVme7TUue8E6/Bhjfxrh7ZZ8qNYhO
	aW9fDnUYKseJKFkYftR22cWnO8axu822Tf/tGEBPnBFcAl37AV+EStQbwjZ0syEg2yI=
X-Gm-Gg: AZFdTZf6w1JBOM5Z6Gc6IzkwFasOVVeb5jpFemUlVbywVr095GEejVmtcTnNrI3Uudj
	V2CR6N9mmd0dd4p3ylwuiZ9smdg9TQtaCgu+n2JWQqPTl0wFZBF5e1JSdI1JWPV6DUu0P5hTOtI
	1Rpn30fM7GMiBL+1JdQzBBzp/7bH517D5R8/A02RlG8DwhzbdwquzqBis38ow1i0+iUyhn23dXe
	IzaMcQygFc30ZAgO7TDBcyLpxbiFa+DLRfuyMNv6cenni90ScSoBE/smLe7w23IMrtnA/8uS116
	l9E6L3t16GA9vfQhon02vC8cDBl7zUwu1OiOC1T8ny6koWWNMIeL1X3oSkfUax9W51O1A04rz69
	dAyAMr0ayeybQA+NEKn/KVMq3yuZHI6XIVeTGxKXx+CAI85gw7VPvNvzStQXWXO1dBRDzCoDmL9
	H4gdUYvJsMxSqUDk29BAuwFay/uPmslKdIiUFkhk3H9IWTbSrYj7imZGPv0P62x+SO9MH6cZHYU
	4i5DuMBuLkMtghzukgCFrK6xpHP9atnoZqD6Zm0pk3J5alnE8ifGm1sxyL1ShK/tmOZkmluMM8u
	bF2wOwALQT0XMuHcDU++q/+QSHBf+aWlherfmddSoHFwAsnLF7t4+Yr1x20xP//lddgJGPAYfOG
	iSJOic5C4yhVvr3EvgQgPUyy6alAK836Anu01K+0fy4oP73eSXhk=
X-Received: by 2002:a05:6000:24ca:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4ec1cfe5296mr4449953f8f.31.1797526826601;
        Thu, 17 Dec 2026 09:00:26 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:26 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 27/43] ceph: fail async creates whose session was torn down
Date: Thu, 17 Dec 2026 17:59:39 +0100
Message-ID: <20261217165956.2732454-28-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

If the session of an async create is torn down while
ceph_finish_async_create() fills the new inode, the inode is left
without its cap: ceph_add_cap() adds none, or the teardown removes it.
The inode cannot be used without the cap, so fail the creation then,
like when filling the inode fails.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6d0a563b107f..d5fadd0077b2 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -765,6 +765,13 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
 				      req->r_fmode, NULL);
 		up_read(&mdsc->snap_rwsem);
+		/* the session was torn down meanwhile? */
+		if (!ret) {
+			spin_lock(&ceph_inode(inode)->i_ceph_lock);
+			if (!ceph_inode(inode)->i_auth_cap)
+				ret = -EIO;
+			spin_unlock(&ceph_inode(inode)->i_ceph_lock);
+		}
 	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
-- 
2.53.0

