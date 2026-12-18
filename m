Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596770;
	b=jIDvx3aXJGploiynzV3/8jWgqrcWVezpbeFqC5nIDnS6M2AU4XhFRbfUwjoMxkUN92Ab
	 fvi602kURWd2Z9HxazE75xeyzrKPGitlyD18d5lwZG4tDEh9obBLGdPaRjzauHT8oLcnT
	 YD04bxC6bCcyla8wZkYWhiPfydNqSM1LptUFsN7JQqbjELufOKBpUAkKn3W0aAiIP0ow5
	 Qale/mJu2Fy4J6MGPXqb3wgfGQ8v0tZz/9buLYXXBohG1UsV8ApHkPvJIwDMbjul/pYzJ
	 b8O7Af+Zqp5zakI3Dsi0Y65v02jAG5IyRgix7v51zircW10ncCeYYhsLLPgRc9sw3yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
	b=SedW7wnUrvAugBZdxMf2KmbD8felvVUirSjaIjfbXZ1peg8SLbVjwhRN6/QFjtOm8rV8
	 oVdKmqkGKG1VVvCyVToDxPqZgnwYBeJhVl446BQIovIUIlATDBA3fP8DZttrIsGwhuUW3
	 5FTTBz8AJDRQam0YXaPKek1OUx2Nx2YihCoG8Nfy1+e2GkzU8ua4A6ABI7QmtHNE77hSl
	 K5vikn40a5optYwAmRsYmMbtKjvJDUEzU4vdkusPV8T3OPRXGnbuTnRYk1sxMXXm3Ji5Q
	 facXC6eOOuLynF8SJCZGeOOn5OENHHssgMaOFaiu/dNb/bInKU0IPtCtd5RGSotjeOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UmX+Fo1V;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2452F6073376
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2452F6073376
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UmX+Fo1V
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so16513855e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596769; x=1798201569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=UmX+Fo1VBGN7njYd0rYqy26Ey9R0WWDnF30fDmWryjAtlhz5sD5MtnYKsR84l+/GMS
         BFWvhNvTqrLuYJh8nPixkfLJUvg1Jj8a61hG+mdFg7YnMPLLxDB8FjU/xlgV1k97RHS3
         vI9cyfpEVduPwhRMqv9ODjG96695KwqQRqTiUq7yQjLwfwt/Oj8KkSzWwudTMHb4zUWq
         qpnhk2RaJMI9LQ/z/cYTDOPCEb2lwaFvgi1v2wY8ZAj/nzS835XqqwiPe/9u+e9NZW0V
         /LXGarQR06SUPWenzMZZhJj3ifl30UEQLVQHL/Kxtq7xFlujB8RQ8UF11lQrQz2sbnu4
         EqSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596769; x=1798201569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3m3856Y1VB30xSENyIOmBXGHpj5DTzhWk1ZgPmQG18=;
        b=j1cIvF75fGEcbd4ku9mosEE6kWGys81YS2YWadiuEUN8x3pETa64YA8/EQBbWGFCtY
         Oh3LVhPxqw8logRVUB/t14INGSx+3t4jyyB9tR7SWKiWykwoUEmH4ZaTP4sqFu6lcpr+
         +TNVvUdGVwS9KQSS7WuyFiZXAsGCVuUsV7m1BDfyXz82BZPE/vnL2ytVBE85fw4aX11s
         WpvKXLg40VOcfGgPz5NLA9wTQvcUR1a+RIQLs00y/vTCHn5tiTYYouwoeN+55o9x6kiU
         8AbXC4Z6vtcxHOrtUAQETa2Eb45bxt+PrEJiIQGC2LYNrvvPVYnDfRSGLY8xR8X/uHrU
         vVOA==
X-Forwarded-Encrypted: i=1; AL+hErGkyGMdfzoCblyUv+BeqPKE5a95hg/EJxyztooxo830qALOMQR1wLA3d0OQKPPOgjhCjtVxM8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDfBhTKJA2X37HzsUKUTdk76079t8dapnt0quqtQwn5+7A27zp
	9taI0gXQSs4pqajPqcL1p4DFug30N/0+DTn2zBCDBh3+XJcy+PSk+GWxqM9noH4agx5aR08lBdg
	NkpJHQ5U=
X-Gm-Gg: AZFdTZfJ0/WD054xhhMzpv9otbkGZxAjyaCQSPSQpbDW9YcKDXLNo/fFPUr7umAHVcV
	42x0CVoyUQTHkR4HdR+kk6+ZpwLTrqwBds0vDGCKrw5ib/Pm1dtp5Ltzcu5EFTYl9gm8p9g62fj
	KRvkxOw/YWQjw1AZsCZSMyzvLJYe1nE5aDfcnwbjkZ4PlQsx1g1cSysXKN3f+ThvIKNZyphDn/u
	isHixyNWThG5lapj8Nr5Af4NLaI3wz8Bf+vYE+HWQyy+2yJnA1JV2PZutXcxbFms4HgNlE2raaa
	VT38z0Xk9dSSedhHxmpbssePiBTqO2msCYR++B8ILncA+H5do1S2pRGrslD6uLcwtQm2xvm2J0z
	dckgEWFUnxjph+h4HUeo22k9Ut6XFvNhy7FPS2pbkiN1t7G31nUHKG/J0lKqg2DuhQmU6Yi5YC5
	wlV6A022AZSuikPjLFI5ev2XBqV1ImBgqJXLMeqxhnYLOZWhMiGEtL51bQ31VbfOpswRwGkxA3D
	Ok74nC5Ytqm7BBZG3og05tsN5SxkgqbU2pXpFaY1BEyxbdYmfI/RM7lA48AGosa9F/vlaM3lb73
	gFJ8WbcYipiEI46YkKm402UfNh7a4OHPjBnEs70x6bWyRZVdumw0cf8Qcrct9/GfPhfrytG3grX
	SEyUwkyBj9cCUPldTUNb6XADzSOqpAtDlNIlMXgkR66nbF7YnMn4=
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr90862135e9.9.1797596768570;
        Fri, 18 Dec 2026 04:26:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:08 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 50/51] ceph: put the split realm if the snap trace is bad
Date: Fri, 18 Dec 2026 13:25:24 +0100
Message-ID: <20261218122526.3429257-51-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

