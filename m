Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015495;
	b=J6GAiVSL+D+seJ42XHsM07Ui1kXcgC+Ff/IJpikhLD3tNrPH2YVKKk+B+Pv4kpRQcri/
	 cXiCKSlkYVuI7tiZSUt1Wq+N+s8LJxxOLDVpfcBa3F6ISj8uwtONjC/VLrHb1Xt9xkpeu
	 sI/RBlIY0OgdU+jTROVBjvy69mrMZTVvrz5io1QiUGVir1SWfEFofZS0XD+xwcQ1AwTYY
	 hRmA+0Ifn0roKlcilV8Ro+MhNpFgPkvncN1kBShoXrNZDrVVlrXDvuADPSYoPmyplj0pF
	 +hl0j1Q0byRBOf8AtWouBGGWR33ATfJHgekEBuiTPSoVETcY2tsShjoBF5Xmx4VfQug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015495;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kME6AbhJCVe+MHU2Zva250n+HZqYhJDphb9TotZZtQU=;
	b=iHSjA2WMpScT3JedRLDhhDkxfnlWsuVgU01EGnT6Vj9h/g31DuBf8AWykMhRhZnE1ayi
	 h0zyA9wZsH+/EGSgG2ShRRgQ46lm24J4mb5fnWJCymdUzfot1HCV1qVfjWTC4DA1PBcEM
	 KrHGMJtFho0CCgfiHRd+R+0V0Do0qRq12rvl/PlK/MhgxfDQDGRl6CcECKpzqSNDHirf5
	 ac0Bv93kbeybEgdqZOuNd5x9EMqbru0jXpvrpkILK0QI1V7Y0fyx1vpm0/snD1F49rFfe
	 r9pRv8tsW2woAMtfse+Fm9Q6W5VHDM9+HMnNARBQNj5wIFe6KCuvOSBZAwtMVaJNWgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=vGm8MUcQ;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E38606A31A;
	Wed, 23 Dec 2026 08:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=vGm8MUcQ
Received: from stf-laptop (unknown [IPv6:2a02:8424:8fef:6e01:f043:7ab6:32e9:2cc3])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 7340D5FFAA;
	Wed, 23 Dec 2026 09:44:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1798015493;
	bh=VOBLhiisXevMvhNWZddRrVJB5z4aqG4WhL9DpOmQHl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vGm8MUcQsoa5kJUUyMhi9vv9JBwoG/Ej3PHjAaHwZYXgMnMu+uRXjtRjdquYjLPrg
	 nynn/CrCRNOXLYEDXunoHi29hu2A6yDGGIHf6qDN7rPExy2gSUEqoUNkdHyJjwGhvt
	 YcMsyB+uIeGilFE0xd5/Of1TWNeblTdO+bR9597C/dByQww7wTD1bq7cIDEw8AgVjV
	 JmCnTiUIRG8Nb0YNYUxVWshowR9EaNABLBf6c96UgMrFI5HGkhDFR9ddXUeqOyPzJl
	 91v5w1PhYMTbYyorGyaMTNsMTcKU9QGFn9ruFfXMxMQDyNFm5zJbOF79xrAAkrU/2h
	 Oep/14ZTLxEtw==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: s.grosjean@peak-system.fr,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	wg@grandegger.com,
	error27@gmail.com,
	lukas.magel@posteo.net,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tristmd@gmail.com,
	tristan@talencesecurity.com,
	stefangun@pm.me,
	joasantonio108@gmail.com,
	stable@vger.kernel.org,
	kuba@kernel.org
Subject: Re: [PATCH v12 07/15] can: peak_usb: reject records for unset channels in PCAN-USB Pro
Date: Wed, 23 Dec 2026 09:44:11 +0100
Message-ID: <20261223084415.23738-2-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179765423042.3144.7173993787796513581@kernel.org>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr> <20261217-canfd_check_channel_idx-v12-7-adc1da3ca7b8@peak-system.fr> <179765423042.3144.7173993787796513581@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 19/12/2026 05:23, netdev-bot+sashiko@kernel.org wrote:
> Low priority / nit picks for your consideration:
>
> - [Low] The stable-backport guidance in the commit message states the
>   patch order wrongly and contradicts itself.

Right, this is the point already reported by Sashiko on v12 [1]. The
message is fixed in my tree: "harden channel handling in PCAN-USB FD"
is now said to come earlier in this series, and to stop the RX URBs of
all the channels before dev_free() on probe failure as on disconnect.
The limit of a standalone backport of this patch is explained in the
same paragraph. I'm asking Marc in reply to the cover letter whether he
wants a v13 for it or prefers to fix it when applying.

> Pre-existing issues:
> - [High] Baseline decision: false (resolved later in the series).
> - [High] Baseline decision: false (pre-existing, fixed later in the
>   series).

Both are closed by patch 8 of this series, as you note.

[1] https://lore.kernel.org/r/sashiko-outbox-275456@kernel.org

Thanks,
Stéphane
