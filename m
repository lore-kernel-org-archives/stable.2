Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751572;
	b=D8CFgfBroFVIGePQUzdzVymAe7eIiLx9xmFOqCPX1i1BMPmVMYDx+HgNgGhB8tfgHbmN
	 zkCrR3Zd62ZHOZWqTKHh5GgYYlXKkIHaKh0yz/HVv36apf4M1hxxOBNT9M/2zDkH2gqwK
	 6IIw/CnfItlxQcm5PkWmZRGDmYNceibG0rBOdKR9Wrq9ZfnWqasMO2SSElG8PROW0CQo7
	 bRBbs+8M+dfMn8V98HUhMqOlN2F8yye0H9BFBURiieQpzyi5xzs4uTrXs0YjWRI3P+e7i
	 C5/m/Bu24wvgze/OtlHnVp7Rega2359ttbQB+bGeq1Fu8Rt6NPxxcJJb2OTLm2lqYjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
	b=vqwreq62K8NVaXP59xnu0W8jDF7Sdo6k9glv0Jd2rU+hm8jWnhcOScM4F5OrGnIVo9jB
	 eZAnSyD63fhVdKHS7PZkjh66Jux/n9reyMC99DTbRmtIWIuUDWSdHuMq72GDfqr/9uoix
	 LVrgP8oKC4OudAOwaL4E3r+GgpillmvaQbvXuyUNpe55dlO3rm3w1jyqMRmuEWcMd38Si
	 JKlh2UWhI7rFsRE0GSCcsUoGhdDkRgcsYzBOKq47Sr+65BrmqrPdtzhlNDcBzJ8f1fG9h
	 IHZhRV7Il+fY9Efp80Nkkjinbg3i1W70qjkUJcZyg9eBeaTpcl4juGeLn1/c7gZeoiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTK0tTta;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB13606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTK0tTta
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-679a0b1c35eso1388537d50.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:26:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751572; cv=none;
        d=google.com; s=arc-20260327;
        b=qB3b98uZPNqh9yad4LhIIAPPwtxTdMEPE/MIFQwPHZ7UDjhDy7V3rJyIEsU+ud8XoR
         14MPcDv8Pu+e/Y9nqBRn7Ag+So15+Bx9abfyQU6MwSDb5VbZP8U7SJKO1B5HK1iP6SEi
         dqqUlWcIzhhs5Fq8rjnCmqPQ3c8VraQZTYY/axa97BXMyubPLlukwXHXe6Q7kdFSoq4Q
         qyu3FITQM+uWnuKe3yhfBF5l8KhI+l0agXV+0zNSUe+9fKyPFvCANYjRM6zr/zQaoYC2
         k+4eweH69jClfNLRNDa0hmY2FrvqYIBq3ntiuiE5thEVhy00J0Sr6VYyySsf4SxY1rWR
         1Mbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
        fh=7cu4RzUPOF9QN3unO9AJlvUIWnG2VFZ3pq2ca5WffNE=;
        b=iiewsI+6CJlv1kX5+M483yIAOddgPFIPrMpafqJi+hNvbhO6vFfD9zA0nc86GOuzQx
         PSraveLkbBAkYtbPa0aWUpLuafwIUd0LOo0xBciszpkbng7+KQ+qzYtSatbMAPFtuhO0
         TiR8Qhh3pjSvZe94zAlK5YKEJPVMnS6qcLGAWptJ3DgTkanYlquzpEaugB2HqO7dr+qe
         uDlluYgXEMawaYxMUHRc7jYBEtZpDLHBrFuz2UULiSZlMwXhD/Nm0UNC4Wg8W25RlDG/
         c0TBuXU9lNgxYGYa6aw4fqqYgMA789fmLFLxRfcUnJfLTQM69RRl3z/tjCKevOlDbW41
         GbTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751572; x=1798356372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
        b=CTK0tTtaHJwDNnj+vc+9pcJNrUi+LrElfrRxVHF1/JTd4yxsiY9+GOhjUxtnKPZ46C
         K7Zu+BOZ+UDn+Tc7pPp21hyprWxwTpfh71f0D348PYGnV4qSYZW4HMho/S7ASCjPXcgB
         qxfDzkwhx4QEsQwMk8TGFkLDRGzDW+LkVeBifAu/NG1pUmFDhjniSeH3au0rxCKuDHhk
         p3OaKWOJ3OiTw7niEWRxE4l817e/x5zUf1JjXm4kMPeIFD5lTd+i5+QPnVOuVHmZ9ONB
         Ys62rG1txsjKEasBJWWh31GxQOy3lvxlWg/Y6C0V1dF4UGhj8Hw1pCz1UEeOrUvL5/yK
         JwYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751572; x=1798356372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntgwbxUFxMpbdT9V3PyE0JLeHlj6NtVC/7iOg832QuY=;
        b=IOdqSDGoPd/d6v73oXiwwsLJHywyv6v1gO3RIHy1VkPQ8u7xRxEkmIOIZGw0Z237UZ
         DYT+/xX2kSBq/orCv/RzFsluzAyalVZyjdb39y+TfAvYv6tdBwMusfINsBen07moXABq
         ApiO27HFcc/mq/HFAY8MEm31z9RbJQLChbFakRTS9O6OmIwADcTE+8UF5xJju4qAqkh3
         4pVp5y+RGMqfQSKG1MM/WmDswXCXtMLgxV78eL7ov+gPP0p1YprvdbCDB5s4C1PbTRoo
         xf9hkDp6LR3MPgn4DBuk7HX9w+ZO1AnLpWgwbLiTD9wnvBI09sKsiwvUA4QOryck3W4o
         9COg==
X-Forwarded-Encrypted: i=1; AL+hErFXBiKfGvT0L71s7p56GAwC3sAnot0/9GgiAwPuYeVx8UNgrd5Td3AV0BeD27PbNogXGPWX62E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLfXEwUcS6gyqkFKB8RXUgrpqeiLtzrVQS7zgzfkcj0Ab+2gDF
	BbzRS4RaD2e4qSHWCUEmnw+7ftgM4jqusjlj8kaYL0qyPncT6SyL9qnnUdFgFjEh5y2q65tZnVU
	vBxbNYg7uHX2xZF2h77dljsSzoKmf53c=
X-Gm-Gg: AZFdTZcTw3zSTqJoMrBBakcrYy5UHlW/NHhnmgtjk2eIurDrf3ooj3njZG9Vaj98X02
	d984RZJu0nGeCh1LlKNwjyyJds5RGSg850EFNlmkov16RW5wEIeq1GTLgXZFVNo8Rby3Kjq+dft
	9NdbOsxo3SaErSZD/KwaAn+jkoP6CxkuY15TiHvrod4qkNCr9ED3d5PZWp7n/QFErFUxo9C7uxv
	pu7N76QAOBoObzwfX8LgQVhzqLAouHKP/GiaEuzEonVXJL47PVfn5q3egvYkvgvS/Ad94XWtU28
	8dkvtoSaypDN+xF3MixidC+6OgNyrGu4uPYaSw96S/6YEkQNg9f2ciwX55OZhupiP1dn3MJ18V1
	cd78s9g+nW2e4Sd2R9HK5E90Vomg6W61RVyxYPdizeCSubRw1SZ5fGQBX3ys=
X-Received: by 2002:a05:690c:c95:b0:8b4:da4e:ef2f with SMTP id
 00721157ae682-8b8e3396335mr9962847b3.30.1797751571670; Sat, 19 Dec 2026
 23:26:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219043310.3857143-1-l1za0.sec@gmail.com> <179765524472.382735.10746955999223823198@kernel.org>
 <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
In-Reply-To: <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:26:00 +0800
X-Gm-Features: Aa3M54pqeQyFqSUAH5wu6ldDfTvyvdNDctEm0daVxwQ9cIqBHphhYjsO0VsvuB8
Message-ID: <CAAwbnpds-iL92051dNibgr_DXpobiumbQ78yR7Qr+w3h2tqzNw@mail.gmail.com>
Subject: Re: [PATCH] net: openvswitch: only export ND data for zero ICMPv6 code
To: netdev-bot+sinfo@kernel.org
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:40=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wr=
ote:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
