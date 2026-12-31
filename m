Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742729;
	b=dwL7LXCZN5NlVxbMfjW+06wwEnuulbMwV1B3q6mrCrAqlux9AzjTKg7rJEMfFJzbSwhQ
	 eY3lmRChQV6n+R6el/JiuuNIHvU09l446EQ9spychAWaEeIrQXUVcaG105GfZcpLBEpBL
	 PSacuwTpiDK1qVoMzMpZazBN6dK95TRM3tZ59zd91IPNs+ydGOfsPdS4YIiGAxbA0r6kn
	 sMD6XmZWF4Ll8zri+8Kg3r2HCbIAQ0ndMNicl6OyuQa0PB9Q0zEeOnqWwXUte4Nyd/DxV
	 8uf/IND6bPuecp7I5oVNZ2Gts1F9IFH0To8u7gamIL2N7tl1Vowo4v1cmC5RC24hCqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qC4bRKJhJ61aCRdJ2DqTAPn/bOJRnUXGvbhrnGaPPGY=;
	b=CxWvgtkCQrzTWo8vB1Tm2WssMNNvFlyfnQoxP6nQu3oenNRLFVlo9dsG97aiflbFfeI2
	 R3jbDcHp3R41Rrfan9Lokzm20+Ey7END2t10b5ZUxz9MJdSAl4ZqRkFmBoKyaQUBtBLbY
	 l553UigutGpBYaQbdDKfarwwf/8rT+tnGtAjTo0hJf0oh5d1twebQOZaEFks8Vz2kY30O
	 nRLJuUftj6GM+nvly26OdWq10c/31xwYuW6eJHL1axONsB/y+Myt+onLxHgIgLtVfoh5P
	 /1C2Av+xeduHWiNPlvDqLdyuwvGqz5YLXV+PT9lplrOPjJdwQi15eA7HjpT+T2Cd3Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lU8PHjli;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B5F606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 18:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lU8PHjli
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so54641985e9.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 10:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742727; x=1799347527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qC4bRKJhJ61aCRdJ2DqTAPn/bOJRnUXGvbhrnGaPPGY=;
        b=lU8PHjliquXAfrDtPT+3fq1pnuhG1rWkiZKCryNwNPFXLKflInNixCg7E27uREn9VQ
         DLNd4a0i5dZb/1189PY/PTVef0xPmVSrRM9rljhOZGFWx+XahghuUMDuCF0DdQW7SnKu
         yO3DT3TBWyhTjplepkiaFJz8A/eBIfvSDDS3W/ksCyU7iuKzrrSGzVNsgmZ1G7TcJ83u
         1o4T0MCQaCNxgpkQCgpN6TRduN01wboRo7gwEm+D+oGlltSEb2IPs0fMAMOmFVf6QjHx
         Y1bS962mqMDI9bUuU36lKYDZDXtPSBTnmYcv/XvuU84gIFgQFOAPb4kouffbqlDTUMe0
         gjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742727; x=1799347527;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qC4bRKJhJ61aCRdJ2DqTAPn/bOJRnUXGvbhrnGaPPGY=;
        b=187/UG3HyGx+F7aM7xpu3zQC1zXJk5LJ8xnCpVAfRsBnOsDgEGlqr0dzEr9N8ZcZsF
         q0qQYU6rfcd0fCdtteHmfkvN/tt8QHxTKzlhsu9cj7pKYbXP5O4h3DsWNIh4BSsWXuEG
         AqMofuHjC+ajjd9YPpS+slrOpG0cpit+DEyVPM1jTgwKT6sNHWlYHWT0Xy1P7j8+2X99
         ee/OZR3wGgpE/oHAEnZcTqvV3sBut7wpDZc5ypsHg3N/rzXAaTuQonS+0sH0uWPl5ZLB
         xWYLS2ii1DNFR4lTcCproDUa9ct+/l+4eTAMeGkCoODB4/pTdk35H5I1NJsCQHd8qfBs
         TTyA==
X-Forwarded-Encrypted: i=1; AL+hErHBPF6CB9NuNkDaST1dLKP8a8YTveLkVt2xOSYnkH6d2cfk5uPEg3G4fvNuFLzCQr62yVKWgFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uECt4ajk3nhfIjEhV+H7FcneYVU/dMFKhGNwB0QhGBhN9x4u94I
	uafiXgealxXcxMDmg+WaaNcdyGyVT5l7zOJ8WuNko6kfAILJEd/zuAY=
X-Gm-Gg: AZFdTZfD9Ka3tDVywrep61/JDIYhUbFNH5ZRE/JmIOvvRinMLBOBsICkXkw2a1maG4r
	IaStDIXLo92WOo68zvLBX+X8OEcTS4ey1+q5Z2FX64TDwitCDUwnivmYCWF3jmBs8cQ8PlVfvrU
	B/eXWyKzGVbxd3dGGl/B/82sPJ6hL/4Yyv8I9tDSHW9K4BCKVwv4mPYLupsISUEAAAL8QrY044H
	rUuG+mpRy5+n9DZ/tXl2aprQh7nSEzHYk/QnzF+s34WMY/Ll+dWSmZFLq1Sl4rbKijo6g5qADip
	KuYra3AooaIDzIHrVWNZ7QavH95D2LDrq3Wu57wWDWDsEXE5njBlJy2DEX8EO4BCxdWh3+1w0eT
	r1DCFDqnPlv71JUzNfrIzhDLH7CE2lUqV8IMGoV7N8oMc1SWRc21Nv10pECWgxIA1EvQNZvmt3Y
	Cvhc0glenZi5eeOhC7s3WGitWX3xB51jQDTpQ2AjNgYjIUrooNs4OJy9EaW/6+tDo7gDGYoyBUP
	wpbg/LBjJQy/KqIU7ihbl8SLKKRLfok27aRPDJoZCtD3JH8FqLl5PvJ9rdWeDooplGcPA6+WT4D
	C/d4fU7myCwTbrOjc1bCv1FmD7YIyGVsM7Xu
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr474580395e9.3.1798742726997;
        Thu, 31 Dec 2026 10:45:26 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm608721515e9.4.2026.12.31.10.45.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:45:26 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: "K . Y . Srinivasan" <kys@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH net] hv_netvsc: clamp pkt_alignment_factor to prevent shift overflow
Date: Thu, 31 Dec 2026 18:45:18 +0000
Message-ID: <20261231184518.4045250-1-tristmd@gmail.com>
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

rndis_filter_init_device() computes nvdev->pkt_align as
1 << init_complete->pkt_alignment_factor, where the factor
comes from the RNDIS INITIALIZE_COMPLETE message. When the
factor exceeds 31, the shift produces undefined behavior.
Values above PAGE_SIZE alignment are nonsensical for packet
padding.

Clamp the factor to ilog2(PAGE_SIZE) so that the shift
result stays within a valid and useful range.

Fixes: 7c3877f275ee ("hv_netvsc: Implement batching in send buffer")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/net/hyperv/rndis_filter.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9622513275069..7ecb721ce694d 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1118,7 +1118,9 @@ static int rndis_filter_init_device(struct rndis_device *dev,
 	if (status == RNDIS_STATUS_SUCCESS) {
 		dev->state = RNDIS_DEV_INITIALIZED;
 		nvdev->max_pkt = init_complete->max_pkt_per_msg;
-		nvdev->pkt_align = 1 << init_complete->pkt_alignment_factor;
+		nvdev->pkt_align = 1 << min_t(u32,
+					      init_complete->pkt_alignment_factor,
+					      ilog2(PAGE_SIZE));
 		ret = 0;
 	} else {
 		dev->state = RNDIS_DEV_UNINITIALIZED;
-- 
2.47.3

