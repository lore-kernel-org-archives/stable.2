Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208889;
	b=C/BzL5U5ECFPAk0bsgi4G96jX7WowgHYtSWuta4KjVdcpHKNKJFkECxshIW/byYHby+b
	 MlYzONzmgoTfMRZH+ONMD9D/9OtZ2/aJ7zf/JW3uI0X4vAz4nU9m4OgBCy2VzYHRgpMfX
	 ghD5ws56TSjZwxffWqI72fHnjWvcjY29OU9CbT9DyV4VhDSTW70Wwp63R/HiNOonFXNqa
	 nP70uTjgaHVMVALyFUZWZ5UPrOqBcDpPtVeIhIKrmqLvTdNtKceBqpKzVp9rJP4pHtwEq
	 PwpUT5vRCOHEiUK9sjGu+gBvllX7jKsCB3eZpk/mCgrfMlyiSWpvgOfe/Zlz3/UFD9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
	b=ArXXd016ckuuCdVyx0WVSyUkN1wqMsQ6EHm2W/1erWRQ9TFEmMPgL8h6MFlDYgFDe6Z4
	 myKYoTArz6vf3KH0zOnqXteocrgA/8wvKLO0DpPHuwtbHVwgeO9NiLouOLYfCBHLfIsHn
	 wWtG0cSrPX5kPofDMTb3lEY/OiLD/b96zgFjoJs+HD+ymCZqrr4Pl4VQPwrqODrJB8qlP
	 TINbb1hQKaDuT0FVuDCZO2eWwc8yoBj3MJLiuqtxWs9uN/4eNpnfDWHp3GFo2Hjeq9wQR
	 P9hiiQiHWv2Llw+mvGw3dBHgjHncE1upu4UfsJsY9p+/556wWUEZg3f1/Ir/5Mt3JFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGkTnavX;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2205606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2205606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGkTnavX
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cded48a6a1fso391517a12.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796208888; x=1796813688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
        b=CGkTnavX9DPQh4fLa8pQO8/HraMJ4Q+sSfgMx1hUcfympI4vOwsDAHWJPhfWyRhFix
         foeD+lKPy3Cw9TbPXvrnKPgi19jBjxgBTq2/1WzNRgaZdb5BEc9TI+Fok5L19LFEG1hq
         xP4ALLDCGwsY/sA9S0bO4j1AJpruN16Qj5muzW1f9E5+AWWPWox/1EXoK+2Q5yFSrDTQ
         WHNw+rVKoIZq1l0ULOFqfjp3rkRhdE3Tg0TRKfjz+nMjoxWghK1eicGHV4QoicqxoYWJ
         IL2W6/ZPlbSkTJUG6Q8f9RC8IiWuDkNASNy6TIfOmVYyS0E0qMBQhZvSkoaKMv6L4pLV
         JRsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208888; x=1796813688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
        b=G2kXFz/rtTP2pF7F6MFjZ1nip+I9VNAfYHJVGNDimGc3EWZy/S3szl8rQiTH0AANIB
         RjUx5cU2I1YKTaie9UaV5eoU4ifWY/qhafQ9x72HgVF9FctpFZMIcO8FJWfyg/W6Gde+
         4elMRvqpW5PX1SPN76pJR7J4AdRm4lZqLC6+tEA/J1JePuK7trnkgDhq0+1E+NgDjHvP
         LI12wW1RNBt1MykMF7f9aJ0dfDUPWyqH1PwYSKBKQ5G9NPkBRDQ8hSoMV4e1ViEi/WWU
         5oQrJgiA6i2cu3zQUUjUxnP5ZnUHJ+WXkG6npLGFjjxikmUlAYzbXZVlM2LX1oEWv+gI
         YCTw==
X-Forwarded-Encrypted: i=1; AL+hErEE9rI6qMkzFVkOZ12myhvvXto44w+fqq6xktxDqawXCWJiyQgtUP5WqZn5CiJ2A8xfMZJoXNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LEYyv+1Qyq1iDUL2n/YOaqnHYt6WswbbqJ6HJwL70MJWYfHkd
	nY1WoBaKtGMCGMhlEo49lLHD2uhujDfpCKyLsaQLKhPwACZv4iPYdlNe
X-Gm-Gg: AZFdTZf1egeGJrWPgR/cIiV5/xdZjYuG8OjcD/sVIGeitaD5cm3Qy1TH+HjR82tjdOP
	DNzCaXdOt2Mc2z+O5At4VhGc+JKmY18JOVGz/3jT9gtQjfvwmc7zCu5aqZdEbByJfqq6PcP8GDo
	2ZMBd8Ld/wkfWfUKTaqHas8JgqrOL72+VPH0Y95CIzBm5tuQxamcCzXr/Kh2vM1LBEudRcTngAW
	/m4TXmllowqbNWua5o/hxf/VMJ1SQh21Ta6mCO+U5IECwg43ItY14Z8PgRgNx/C7ug7mOqKK8zz
	0SOlfSa2hZ7p7EQa0lJ0Ix8FgymO4TCkW6gg8b2zrojd1JN8dq98vbH/OZJK87K/ompXTRtZiL0
	3/gt4Nk8sr16HVHYFF/F50rLtwHK2FTU06MI+XpNFgS6NpNiCGUpvwd3QzglPIMzWUVPn428Q7b
	JnZrnG9g84Egv4iNl+OEiHibnkzxwyH5mKLqZptZL2MeiZrwMCUoxxDubdgI6f0vxl6Wbolhtph
	i40fZNA1FpbcWNx61oidTfIRksjbwbxMev5eMK8B6qQhny1GDYPo6uOq7bHQ2iC+RUMFnbjwiLO
	50i72JBmNnTP4IH9ekteTb18UsE8t+1e3PhMAdwdkDTeBnSdvw==
X-Received: by 2002:a05:6a00:198d:b0:8a0:8822:e6b1 with SMTP id d2e1a72fcca58-8c87b9cf815mr62425573b3a.3.1796208887887;
        Wed, 02 Dec 2026 02:54:47 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8db19a1e4d8sm1483288b3a.46.2026.12.02.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:54:47 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Wed,  2 Dec 2026 10:54:43 +0000
Message-ID: <20261202105443.403-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202091517.367-1-junzheyu1@gmail.com>
References: <20261202091517.367-1-junzheyu1@gmail.com>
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

Hello,

Adding the stable and regression tracking lists because the same reproducer also crashes on 6.6.163, 6.1.193, 5.15.226, and 5.10.275.

The reproducer does not crash on 6.12.119, 6.18.65, or 7.4-rc5. Please assess whether a fix or backport is needed for the affected stable/LTS branches.

The original report and reproducer are in the parent message.

Thanks,
Yu Junzhe
