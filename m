Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420016;
	b=vtS5MZgnRHFHmlQZhrv9SC8emk1Ev/3ofwMaFDYb5PlLtwRksffY4WTduCD3k6YowN9B
	 8UYTjBcTMBqPjcb4irA7aXS0/jykXIVbQwT8i1s3bbLA2F3zxMSeDd1X2JiOkG0pFhgqb
	 MuWsscmKynIRIhGNOKsJUHX+HMNVNaSyvBF/D53Tp04OmKGU0FtjXI2OprBdyi1G4hQuV
	 fFgOzKGLXmD4r6schePYx/bIs22BlwOazwMvVW/lgQCK7W7XIQ0TnrBPWiKGfjbsvLJKa
	 499QYZFTNkjtx52eAst0EUkqenHnaLep2A3voWGDBCdD0qJmF86kwstDeUw714u4LQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420016;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=WBHznRnSictzzAu91Cr6O4fsRqn8mnCK6B+zZGNFn6s=;
	b=lnByXSO3gM6uSl6V1xEu27EKOnCzYtx9UPxeL76tren8vzwOApxLZ2Mt9SbGpwGBXHnA
	 TPHLsCQZ4bY7nF7TvBzo8PCmf7QaCdtHes1EafqKT9sr1/RP9FbfFciWI90GeggVycnuO
	 7NsjLf3joxmaqijBJPGulR1O4LpTQjChv3CX4kc7qzoQY+Bw8crBtE6E3f7NiSPid6w2/
	 naStZZqqcEavbNVBM4sZMiYUuxDjS6AAJBfwdCZpqxfmcCgZikjQQQvwysgaTVyyMNT6Q
	 NS2umbJSzkCiMp8vtjqa5kquGGHMwSTKRWShrstw5jZbpArDPBk9q4cBz1g7jSSydqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hi2G7haG;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90C5606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hi2G7haG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 69A284E418A0;
	Fri,  4 Dec 2026 21:33:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3D15D603C4;
	Fri,  4 Dec 2026 21:33:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1C8DF11EA1941;
	Fri, 04 Dec 2026 22:33:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420009; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WBHznRnSictzzAu91Cr6O4fsRqn8mnCK6B+zZGNFn6s=;
	b=Hi2G7haGSdG5mnYkUTbMARJa/pIoSdF8n9KkGuwTT4DQEap/GNDWb9hkyg8Tx+pidyOtHB
	Zfkewh6RUccYqYS59LELjqRwB3EKNPgLaqqSXr7sISihkFYy30I6X3Ozn392OYgeVl0p+5
	TcI8lx1GZxKnATwGpeyixAXOgyLIO2CklQU42ZLE2oSzvvaFMoYyKcQ5Rzt+x8K+i5XNhM
	clbJ5KxxHLXNLDMEVpIkDqzMWDAXLs5rCnsa6EKE10RwMcnIAoo9nnJMSYbUui4Sq0S8ds
	DzFzNBX7cNrw1p1h+zr79N20tobbIiQy1I3J0lrI6bnXUue9Z5YtuEpL9MJrDg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Sricharan R <quic_srichara@quicinc.com>, 
 Md Sadre Alam <quic_mdalam@quicinc.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261108-submit-qcom-nand-child-probe-errors-v1-v2-0-4a8704cbf7b4@gmail.com>
References: <20261108-submit-qcom-nand-child-probe-errors-v1-v2-0-4a8704cbf7b4@gmail.com>
Subject: Re: [PATCH v2 0/4] mtd: rawnand: qcom: unwind failed child
 initialization
Message-Id: <179642000570.1379194.9641439270893335662.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:25 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Sun, 08 Nov 2026 15:42:07 -0700, James Hilliard wrote:
> Keep the shared BAM transaction usable when resizing it fails, validate
> the boot-partition layout before publishing a chip, and propagate child
> probe failures after unregistering any previously published chips.
> 
> The first three patches fix layout validation, allocation failure and
> controller-wide probe unwind. The fourth scans every chip before
> publishing any MTD devices, so initialization cannot race with I/O
> on an earlier chip using the shared controller state.
> 
> [...]

Applied to nand/next, thanks!

[1/4] mtd: rawnand: qcom: parse boot partitions before registering MTD
      commit: 484f2e4311d61012c9daab1cbe2f2eeff00078ce
[2/4] mtd: rawnand: qcom: retain the BAM transaction if replacement fails
      commit: 2b20d0bcd1905cd02490e0dc18b58e975f5c2ed5
[3/4] mtd: rawnand: qcom: unwind registered chips on child probe failure
      commit: 3baa03774a8e8a0d353646f1906646ca25f2a7f5
[4/4] mtd: rawnand: qcom: scan all chips before registering MTD devices
      commit: fca4c786a78430ee4af189e71f173925e2997f65

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

