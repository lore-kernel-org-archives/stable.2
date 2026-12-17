Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526838;
	b=H4dC2ehTgMfJeLvTHXESsCUP4iaUixuCprP59mY2wZMp3uBqSvVoqCpTq0hnw5FsSOEE
	 C425wixaamJDbbRIcfbI15jnE5WqieCR+G+9ZbAVXhliAYC1rSim2O6MGd7IdelNy1HMz
	 gNkqlOJTSM4ZDsYWrMytfEtCpzwFcUpl4t7An8Ot2PWwgYX2+3zF+/wXt6GfcUpZUIiNZ
	 8XkixIJr5x+I4LcQ6g1EpuInR7HSsLfTuyiBj6NHE/0gboz8Vqn1lzRNwnJbKNFFMC/aA
	 5R1kVyiNm0YPoyK2ZDfffJ0cmv6a70ri8MWNCrjecvdqtn03NC47AFgHr6SfrZnMVHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
	b=b96NoUn2WFgsyBfs+RT0XVdMiQz3GKwX+S8dO+1Tz4f0trTRjx0kLrB+yWlwdq78tFos
	 /Pls3gETMgirczhfMyIkEEssyHOXVfKhBwQ4mivC0Y/s+tjKvm8qo7baRTFacVaFybZJd
	 Ir8boiyY+qvYNeJ9DZQSeGB8sxdPlUen4RtIxk+ILhYONzUKA62EZ3GQPOIubvWUZbkZP
	 ukeHWrZxRT2gcj0jhLA/cyWectvtVR1pIaAZIUZIiVNL2+j/mAG/2WHmk2DEg4Ih/PzEO
	 ZBmjfwA6wCCzE/Ft45/jzx4JWE3s+TF2aKKJ3eKz+BcSycna5Jh9sRinWa5XkUXEf+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CJajoLMf;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D9760A381D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D9760A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CJajoLMf
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a42b34e930so820377f8f.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526837; x=1798131637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=CJajoLMf0k1NVQFbPMuUt1kl6rE5sX0bNb7jPw57JU1hlxzBSgJLd3WPdVpuggMz1C
         cNLW2YLfwJuaZixyhZqWMXymFEvnZ0yD+F3oL965RpKLMDX/Lq0pLP+C6fM8JlPQ4wZ7
         HRKwbz9J3ELqkuCJBqiBN7N/PMjJBwuqTzrhvLly1twuaIqfZFkku+JwGbGqjyzp8d8L
         fDoUn8yob4y2GlxdNGBKC2CEH2ZRJDbCuCu1osUaAheb4Y7tVU0+8jOWIBZESTvyajZO
         xFM2QmhijhtnmiahPXLagLslki/BoTOTckCZBXNyY+2xc3OWqt2kElrpNO/WOIuLf7fJ
         sWVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526837; x=1798131637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=g7g/S6KJi8b307pLZmDRpDsjp04PCMF4XGvIaeOXX4mic2oGBUKWeCUB1aNlwunRg1
         icMttc3BmawJqGvU/R9mm7Xr8Xm2GpF6pPQu8IyxHDjx91QTWk7ALS/EVd/CQ6rpj+Ak
         tLOPaAPiO9LNaO9CrM1RqRPPJqQNbtyuJtCoPyqKzH3kf+t16RoCyyoU4yrdIWDZ0a2x
         M+4t4HvDmqSkyXYUAmbl1XbSg4+D3GNKYE4NNPfea/YKEKI8OWQn1N1vDM2WNQS/r7ub
         H7aa7Hd2H2Mkrkj0ABf8SUuDORYoduLdCz07wxprx7rD3mxnwkWWPQhmvgExvwo6reP4
         gj9g==
X-Forwarded-Encrypted: i=1; AL+hErFyidY7BweqW91xrxXYEWka/+26A6GEaAtcKkzWCqrkQ69U6T87Hs4pW6OFDOfku5fUG0cIuoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2GYqfKszjtud+y6nyg4xhDMrN5G2VAkqzQjjqadUoaLTUoLND
	gTW7ke5G87TMWUeivoR5km9kI82Nzvt3rtlNRdqCMPQdJTg7a5rsT57kM90eAAsd4xs=
X-Gm-Gg: AZFdTZfBPGrZmCmUperG3LomjOcdRiXIwEjBtQygY33BUPgNL4ORJGoUsrhqPCbI6AP
	Uz3jxebU19eXsJFn8mwlrsmP1MMcKbJT4MNq3sNVabYf+Rm5870HRgw6w3rjxgM+S/dAz+qLBJt
	G+qtIbAWxkk71jNZTXiFbvOUHND76CjANl+FjTPp/VuRW5Pz+SdAEPOMaE27qeyJyRUSA8zxlqx
	cEHo2XpmYq0y3SBFk2qoaUQ/ahX2X70OrXUAYIe25ZQj5uxrtuvKfHWU+QiI8f40xDjg1nn4Crr
	qpDCL1/htlmUemlgiWs3I1gZnOVQV+MYJ0fk5MoWlMcEHXrnazT9q6zZatnIgLHbGxbc5ZH26z3
	6hyC2CX/FuHmWSVqI9ZTs/E6YnUPUL2+/bDXmVhdl25xSaoQ6UXN/PTPX6w2SHOct6vdPy6pCvn
	GBshN9VQ0VItu+PlNVEDLfd4VlxEULKPY6X004YJYU2CjS3SeIqM7nej+LWo2iFxvYZsvq91cmx
	QH+fxL2effJhzWRrKlFCJgi+VFvSSNJaJ4lVEQPxxUG/Lf9Ps3utRy7ayzPFQO1kWyOU5mGQFy2
	LCmTYVskRsNL9/pYI/VlA5iHU0o+0UPFy0UD0BDSPKBYMDdkOaaGueMkXy44ljnDehiTFUKtCQ+
	JMNAJ3cnXCRc5aCJjWRPdiWgZB4OV+NrVbHaS
X-Received: by 2002:a5d:5f92:0:b0:4e1:fecf:e00a with SMTP id ffacd0b85a97d-4ec1e422145mr4710880f8f.39.1797526836862;
        Thu, 17 Dec 2026 09:00:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 42/43] ceph: put the split realm if the snap trace is bad
Date: Thu, 17 Dec 2026 17:59:54 +0100
Message-ID: <20261217165956.2732454-43-max.kellermann@ionos.com>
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

For a SPLIT, ceph_handle_snap() holds a reference on the new realm
until the snap trace has been applied.  If ceph_update_snap_trace()
fails, it jumps to "bad" and leaks that reference.

Put it on that path, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index ce9e6597a47d..0eb5cfe7f50c 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1181,6 +1181,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (ceph_update_snap_trace(mdsc, p, e,
 				   op == CEPH_SNAP_OP_DESTROY,
 				   NULL)) {
+		if (op == CEPH_SNAP_OP_SPLIT)
+			ceph_put_snap_realm(mdsc, realm);
 		close_sessions = true;
 		goto bad;
 	}
-- 
2.53.0

