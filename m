Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366948;
	b=qsbX0bY2oL4EQ73A72uyv9TlniN/zIckUgk1eYuw3NHJbByuK6Wb5fi5mH4PtEW3hWNp
	 yCpDQ2DLEnqY3EvEkYVLgieY8A6xJHGPcpU/Wsf6Bp6t00c7S0Ey4Umiwxg6mSKK4BfhS
	 0rO8jyxJ1mPMSVy3t1Bg9dJiZFkT8N7AQ6A4s8MUii369cinMoCTs03FKhsUJBK1lg+z4
	 SFDOwwTxOslvCWD1THfRODy+iDv004CJTD4E2cK08yYYec9K2rLG41W0r404vNJF9Agbk
	 hTmedR0Zg5l/sfinkwWMhpN3V93l1YP2VnGKSWjz0WARvX/fwKmf2D1t781DgCdsvpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p96+kQTDZYwq/e2TPP37nLce3VblztO+Pfl0Ymo7oFI=;
	b=hBhMqIXLK5GBfHAd8JKF8B9eCHHtPhyaod6c8KzFV7jpQWIwRoP0MUhSLJ8ecv9mc63+
	 5qulXiMS3P8Y/psQdqg+C8LSador19S29IGKk1qB00r2W2qMaIp7meE1t7CpGDEsWxML9
	 oTWEfGMLlfazu4y9EwFf26yj5PMqq/9eWyXaFi9c9/+qVaNxiKa2B5j+gGqRrv4thfPUf
	 ZgPJF/JSJFErxTXRjzMCD9XERLJTibyyMDVO4Db730G5xPCd7P1vtmBmd048Tket4X/tP
	 ZmMpCzMb8qmO6d2/cP5cgpyxUbKoD5GsrZXdis5N8VHuSk05DzaNxLKqFwzzThRKqbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJMEHwcx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A59E606A684;
	Tue, 15 Dec 2026 20:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJMEHwcx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3498C1F01564;
	Tue, 15 Dec 2026 20:35:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366948;
	bh=p96+kQTDZYwq/e2TPP37nLce3VblztO+Pfl0Ymo7oFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cJMEHwcxseIw8thLdttoKxh1UsKZ/tzLda/F2rAaZeNSVY+FobUZJkWX4NsEkChdq
	 GxzqpUHuIj/fsdfB9vgRR0/ZcaXKTXCu5zQ+yKsyXxCmK4ctYUtx3veiSGo9nfV7bS
	 2KMnt38tF5fZCrURCBPBIRkkVc0rDuRQZxTRQ6M83HgX7OM1OBAVRnFFyUdz8L2hBc
	 HGPInHHJbyk0R4Oes6p+WftuLvlaNEHFuQXfGF8vkxh9jHauKfp7sfTPgjY431sNKp
	 EusXoXfapWuhE5tdjOgvZ3zY+kSRRGfQS4QJTOeutgSCVe7E9bXrIbYmHp9ivMJqAv
	 1vIVJAh/T2XHA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	inux-ide@vger.kernel.org,
	regressions@lists.linux.dev,
	Niklas Cassel <cassel@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arthur Husband <artmoty@gmail.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	David ENJOLRAS <david.enjolras@r2s-cyberdefense.fr>
Subject: Re: [REGRESSION] ahci: forced 32-bit DMA on JMB585 causes silent page cache corruption on Intel; please backport 6b28e0e7a073
Date: Tue, 15 Dec 2026 15:35:25 -0500
Message-ID: <2026-12-15-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <PATP264MB7258ECB1A600CBA7FF91DB2C995F2@PATP264MB7258.FRAP264.PROD.OUTLOOK.COM>
References: <PATP264MB7258ECB1A600CBA7FF91DB2C995F2@PATP264MB7258.FRAP264.PROD.OUTLOOK.COM>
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

> Please consider backporting upstream commit
>
>   6b28e0e7a073 ("Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"")
>
> to the stable trees that carry the original quirk (at least 6.12.y and
> 6.18.y, and 5.10.y if it still gets releases).

Queued for 7.3, 6.18, 6.12 and 6.6, thanks. On 6.18, 6.12 and 6.6 the
PCI table hunk was adjusted for the older table layout.

6.1 is not taken. On 6.1 the AMD root-cause fix 4fde44822512
("x86/PCI: Disable enhanced atomics on AMD NBIO 7.7 and 7.11") has no
effect on NBIO 7.11 parts (Strix, Krackan, Strix Halo), because the
x86/amd_nb PCI IDs it depends on are not in 6.1:

  c64016609b6f ("x86/amd_nb: Add PCI IDs for AMD Family 1Ah-based models")
  0e640f0a47d8 ("x86/amd_nb: Add new PCI IDs for AMD family 0x1a")
  59c34008d3bd ("x86/amd_nb: Add new PCI IDs for AMD family 1Ah model 60h")

Reverting the JMB582/585 quirk there would bring the AMD corruption back
on those platforms. A 6.1 backport would need those IDs first, with a
test on such a machine.

-- 
Thanks,
Sasha
