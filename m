Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794563;
	b=woC7QVlRZ9u7IBCnYSkm/ue32gf/DRMBYlRJoYWQ5W2ypjcHHqjEV1m4EGcC67NtpoS/
	 8n6x8m06BNf30TIu0DgQr2VSVmT2/ta1VpLMR5e6GMWtTAo5WKrKfd6hnbf9n5bJXbUKc
	 qrbvb5I/PNaiH05Yxx/ADDDXP7YJJ2E+cQ48lBCiGn9g731vo6F7Zit4b2VzIBBwGuePK
	 tSpU/6EW9flu1CTzV2e7Cz25aeOzhIO+Q5zrrPTVZkCu8lqDUdefoE9cr2CbmhMwB9a/C
	 aDYkqAQRUHw8fVegZ2avG69Hg9+czin4YCKsYQ5uqamABrVNgPU9v1kEXgGPHuCyzig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g59WAc3Ok7okCdzDzvTQDZHuTobeL39QSp5IPgpwMJQ=;
	b=Lb8iBvBv2cXZQnmr1skleTR9gQ34d2W7gRNEVPyqSttfPB9wP0hU0q0H/N8iDxz3sjqs
	 zWYwMuhsf6qoq6zuMZ17wcAz5cWjFAxl4Kj0YaP67TMSz/FPc21WKh3/uK29kBswze6Ve
	 3rV/wavGrjpF4+4YiaTelQ9SFlLV+7z4q/BJrjvwfvbW++lS0zmcGlmypCemhG4g8c74O
	 EuZzBPhCADo5d8k/xXvTfxM7GGR0GpkTVffdD/jkmgh8ytiv6ukHUxiXDy4THBtBlHZx3
	 A76aSydTVzsHN8Ku433GACryEhr56+4L1dBKJw8wBY3yC7p/qNmgR5I4rBi8UqkbD4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o52CiBXB;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF508606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 05:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF508606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o52CiBXB
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so430040a91.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 21:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794562; x=1797399362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g59WAc3Ok7okCdzDzvTQDZHuTobeL39QSp5IPgpwMJQ=;
        b=o52CiBXBSzg669PrfWKffS+KuHPx2yesy07JJiCr3k+7j2FUssCmXJQNCSW32VcFZe
         RRytX8Xgi42WZyEYkwv5HyXUnl3vS8ygpb0lofB00duaMUNhtZGgi9ozlOWxbpB0hYFv
         W+Qa+d7OLioFe7l449moM0DhSyl+UyJGOVo+d0pIsQBJeMa40c4cP56tKZvBvPmbapBR
         +xr7nRnIfAIzerziH7xkOQbaLAtdjytzuqnLNC2lh0yBg04pXxEUx9/1FFgE2+KZaqch
         afJGebWf4wMlEQJgwA5hZbOwLcdmgJbZpYQddXL2W98+HFMTP4OxyCAI5Mcxj5r7or7j
         cjXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794562; x=1797399362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g59WAc3Ok7okCdzDzvTQDZHuTobeL39QSp5IPgpwMJQ=;
        b=nApx38dw2VcQ2DozLbFN1gziY6UmMrMZZ3jUazce9SjM9hUgjK0kl0h4BW1ZJP6d4v
         y0m6+CK7JW9XwztfZBqgH3n1M/Tf9nRwAE/+Av8Btw9RIrdWZ0HFOkgbT10fBWKuXXVe
         PELCU3D7MJtSGQRjJ67EppmFAgGfYIooJKH82/voYefTr/xKQo7TlHO+PzIjRYgMOhZ/
         t35WWeQ60dKz5fdbLPV+XtrlM3SG0ufGOr5PbayIBqv7kJNBiIFKwM3Nb2tcoKiexXuD
         r96g3q1HWnGUbOIQKiNZYGzeNwYOPiBAj1N7jhORYNodm8PSkL0RCbTu7mjtl9an5QYS
         sW6w==
X-Forwarded-Encrypted: i=1; AL+hErFVQJNTpkOpOi1/QrVTcmxqOBxEhcC3l/C9KHgqXeaIbSh0+zzPMPQv8+3tTOmUKF8HbQYl5L0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE43nug87SerOOCAT55k+guE1mrsh/m6DCBSUZ0PTa+o37tNQKG
	4e21tMTPWYmlwQb8sMTV6pIb1zcy862R3VfLgbbD0cqro1d1Cgwnvw4M
X-Gm-Gg: AZFdTZciwir9H6rMtQku/m7Rvx1JMg9Z9OLBrWZ0TulAHiOIVIb1VqnRftWFydgdkuj
	pfbtlOd33kLIDb8LCEuNT63EXY98MjDJqtlRttS8llTfPE3bJyfIsmaNTN/ibXSFstKGkcukETZ
	rV6Q3fHUJFrnf/t/ntX/ihNVOHlntQOFgukVgSfeeW/xvkzIUqLiVDzolYJzOsvi+vmsuh5FYIM
	N5b7p3qpPzxte8ktih+nO8DwIp0xqR/3eCidtWxpbNeuMX33jRt9hHmdKZUYZ+rfm/oesrOJHsO
	uAeW44csrrF+Dr5q7l0UwCSUaj/ILarAaDuN34z48mn7gJco32N9lO8hIxzIUYxvtdoQz0f2MHj
	A9C1Q3Vzm4xHPo8M/EzA9cbOBuRikREopNcaunW6rW9Sg1SxYUfhNIIQQhR9j001jC9a7y2pKbO
	RGFdyg24OKhLly471Ux2ZLl0NkmUDDPwmiYZ0pK88CVK7qeoqCrajdfJ3hCGGBJ3omtZ6jSFKFd
	OUKKkoLlcRAZTQfT5P9vzg9GBpIoqb4ujRMmyzJYtO1OnPFFI9lxKGDmnkC7ADJNi29bDkp3xr2
	T0CHUT3pdHuIPmQT8Gir8jivu41vnQ==
X-Received: by 2002:a17:90b:2f50:b0:3b4:c66d:2633 with SMTP id 98e67ed59e1d1-3b86f518107mr2079436a91.62.1796794562247;
        Tue, 08 Dec 2026 21:36:02 -0800 (PST)
Received: from Mac ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884693d2csm428045a91.16.2026.12.08.21.35.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 21:36:01 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com,
	Jiwoong Wi <dwdnlzj@gmail.com>
Subject: [PATCH] nfsd: commit XDR scratch data in NFSv4.0 replay replies
Date: Wed,  9 Dec 2026 14:35:55 +0900
Message-ID: <20261209053555.91329-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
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

NFSv4.0 stateowner replay calls nfsd4_encode_replay() directly, bypassing
the xdr_commit_encode() in nfsd4_encode_operation(). When a cached result
crosses the response head/page boundary, the XDR stream uses scratch
space for the head fragment. Without a commit, the wire reply can
contain stale data from an earlier response.

A targeted test on an unpatched kernel disclosed a 1,052-byte fragment
of a previous reply through an NFSv4.0 LOCK replay. In a separate
two-boot, matched-build QEMU test, a leaked kernel-image pointer
revealed the KASLR base.

Commit the replay result before the response is sent. On nfsd-testing
bed1fe55298316db40f7c1fa94fd638a398427e7, 64 targeted replays and
512 parallel replays returned the cached result byte for byte. NFSv4.0
and NFSv4.1 mount, write, read, and unmount tests passed on the patched
x86-64 QEMU kernel.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: 2825a7f90753 ("nfsd4: allow encoding across page boundaries")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 fs/nfsd/nfs4xdr.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfsd/nfs4xdr.c b/fs/nfsd/nfs4xdr.c
index 0e69588d75..2a852a3264 100644
--- a/fs/nfsd/nfs4xdr.c
+++ b/fs/nfsd/nfs4xdr.c
@@ -6945,6 +6945,7 @@ void nfsd4_encode_replay(struct xdr_stream *xdr, struct nfsd4_op *op)
 	if (xdr_stream_encode_be32(xdr, rp->rp_status) != XDR_UNIT)
 		return;
 	xdr_stream_encode_opaque_fixed(xdr, rp->rp_buf, rp->rp_buflen);
+	xdr_commit_encode(xdr);
 }
 
 void nfsd4_release_compoundargs(struct svc_rqst *rqstp)

base-commit: bed1fe55298316db40f7c1fa94fd638a398427e7
-- 
2.50.1 (Apple Git-155)

