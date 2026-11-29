Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795925778;
	b=cNyzSOKz7fDRAsCd3keXYgmSWzyMlftv4P45eTkXijpPFy/b5yI/oxiaZUFwzO/57OP3
	 bfxEkhCdNC6w67ZQA6sYFGp4Vfi+Ta0xGn2ZmPBIc2TAv+Zbb9/aBwGxVDxPh4FmOQ4lt
	 /4GdWdoZHD10/R1Bt2NvYkozSnZvtE3ElpZPHyvJxnKxtbVRzohHynfaNOXaNNVyn3PaH
	 rNVT7qG8FGEJA8/FVvJtcByPxzfP/hf6dkxJ2R8PYUOrgr1DL5a86O4Kg4c5WB2oHTl4y
	 vSBN92RH1fmdehi7uQvnhFmjya2EESChcXImS0kLLd1FS5GjOtxcZfcfsjLphyz3VDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795925778;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DqtUyU+vikwvf3IhJl3omjghmDpK71N85I1LwaEcJRM=;
	b=47d1Biek6Ufi1nZDTjxesWAF1uCO+GgslddHwZ1lJv+atSybOwwBMlITXpxyn5L3OpKR
	 Gyavb3km4cVIZBXPNOIHnO0PS9VHDi20AVZmoU1S9srgCppv6qXwSmiI+XohnrK61aK+p
	 TaXBXcRoRX7D25uzec5Bc/dOUrWAbm9ehE3w0zUiiXtZxIYN8oUm/jLDOneQfqdUXEd8T
	 snzOAl10KmkiyhxjyvqDAswMYUVs2Z+7D6l27Il6rcPxQZvrIqw61Qru2l1ejuDn67ti8
	 7gmFH0Pbmi6rW5lML3rNlW71oQKn/Cf6xlRuU5o4e6KOPaz+0lK2x0zQYtpCmY1Nuhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3F9+d4y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD26606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 04:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3F9+d4y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78FE81F0089B
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 04:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795925778;
	bh=DqtUyU+vikwvf3IhJl3omjghmDpK71N85I1LwaEcJRM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D3F9+d4ygPU37CtOZQ+5ZySc9HFEC46eZySzd1wCv0kYQE2U8V4ubHVLeuJ5QQhTr
	 gqBFg2ESQwtX3a1iqAlGEzmvjhh3TFPE12BTMBtIXQm/c8CqubPy4hM/L2SvA4o9s2
	 i/XkMjcXivFqM+5QK1sBGqCorTflOOLR4YebdB85GHwbo5ENXbjSki9ky5dpj4BSef
	 3mBUCHB2EK75QDegLQ3AuDfgFOFbOKUWFgYQGTzSHGUHly6Y9OxL/FaXStMM2Cev/v
	 icL1VL1XxtyyH0Efw5EfsM/nZ/h4MrkwGn7XPY+il8p0YtjJDwQM5bxdUlrr/U3Pb9
	 Omrq1fadCA3pQ==
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so14571204a12.2
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 20:16:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGbE19cU8B7rjirOwF5vvePhktA9gij2HUOSAc3g73bzy3NneAsPwlqiPi98xNi77B8pKIByZA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yKXNQB9Jd3q1JQiUsv8ggcJo39WtmEzBPC4QnEIVZitYJlJZ0
	iPITcE4oJOA42j9Wp9pInqQh/nEUs7HICdPJrPyuYabRPj2brtEDTQJBxiJTOdFVznOXPrhsUBl
	5GKMmjkFt5t+i9f5mwYwki/qZFvMaq2E=
X-Received: by 2002:a05:6402:1e8e:b0:6ba:5993:cec5 with SMTP id
 4fb4d7f45d1cf-6ba5993f458mr19038880a12.35.1795925777091; Sat, 28 Nov 2026
 20:16:17 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795794871.git.metze@samba.org>
In-Reply-To: <cover.1795794871.git.metze@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 13:16:04 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9E9Dka_=0VfzFAXr+QTFpyaZLmzv3LvcjW_PerTxhixw@mail.gmail.com>
X-Gm-Features: Aa3M54p9HJI1LppcwBVV-WnSgWFr1ciwZFzOfNHWitcZ9lrBFzA6EEUbs9K-GbA
Message-ID: <CAKYAXd9E9Dka_=0VfzFAXr+QTFpyaZLmzv3LvcjW_PerTxhixw@mail.gmail.com>
Subject: Re: [PATCH v2 00/13] smb: smbdirect: urgent fixes for teardown races,
 sends and MR invalidation
To: Stefan Metzmacher <metze@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 1:40=E2=80=AFAM Stefan Metzmacher <metze@samba.org>=
 wrote:
>
> Hi Namjae, hi Paulo,
I=E2=80=99ve been checking Sashiko=E2=80=99s review of the v2 series. Could=
 you take a
look at the findings? Are they all false alarms?
