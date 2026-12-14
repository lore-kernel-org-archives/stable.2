Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797220018;
	b=lqgneQhtptKphcodLHxQ482FSn6mEJGrmAvCRhJPcL17lzQKWXzjOInRjqbQmtaViyYv
	 ivoTgXzGTfv08lMkk1sIicHPJZ//jLBEguOj9dLAV9VSAERbwVBowNeOWpwUTRWRWDlY+
	 WCYgv0bNzi86p5r+DB2KqYcqdOkjP25Sc/1+xqvV0qwMGrgBsCxlxkmJ2xiPEfIWnd34I
	 kt21raTqsIN0nBeIKrkSsWbuWjvpPZQvUHEA0Q6uDaecRlUQKp6m21H4ta7yuwUwjED8U
	 RF1TDqdJKAK4ka+VtArVK7HWIVwb0F5a5pZBnfOOKjL4+4MLqRwSJi6rZkpgkYv/k9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
	b=yek9Zz9/fpWt9v/qoVLF9QbeVI1mK5jimT80ihHptfiSCZirb5T+ovJ3gtTFZ7GLG3Ij
	 WUSa24sVcLCZumJoVDrXHsYWI3yBpr85dfQtME3qRWsV2RyQ2Hl6jj97kzgKvwgIhoPUT
	 oE5bEs/okusjdG2qB3XY2uoomIf3oGFj+6cgGL5pUHLnDMi4ivYbUvBBb4tyvVKHApst9
	 RYDRdjiDjbjfUefNAJ9BeoaSuFELUvLxvQ2i2JJAoQ8qrrJHu019vyXqmYgBZouI0Biyv
	 d9YLmvOhQVhgd6vtsF2xJlx2L+O2cZugg5riviIQfuSk5ihEusX5HdUQxMT6MgE3h8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbJOoys8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B0C606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbJOoys8
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b0803169eso122187085a.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 19:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797220017; cv=none;
        d=google.com; s=arc-20260327;
        b=qju/W0QrOH0K8NTGhj8Ia/Cs3hX9HtyLBcqlV2C8pkoBpeCLuaEXy3dvhSWIPbshMo
         32MSCoPfjCTZqKW5ruCb/3KKD03smoax/W4q4uouGGhOablcZmlbZtK5Ci77cKPqXADv
         1eJBYgPj1GxpfK0v+fECIePhOQWRTihvKvqmIkD3RFKf+ywKkLxKlsvPIk2JSs2dYwD5
         QBc1MHQxF4W2utR4Nw2Y+v6QO8LP0KHPs0i7au+3PNSuG7QvKe63eIAntXJOXggvdGU+
         VCQ+1b4Z5bLts1k4NerfE7HCjiJ0lBR8cPXq78mfggR7Lfl9PdBmNerIQeQK06/xVxX0
         YRrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
        fh=tn+oIEfYUQBqA382Zf1B404BctySQx8WknJQ0UGlgsY=;
        b=otbpoaVxBL2m1S1aSuN7ataSCV3bGQ81Yc/zPmuG77WAEi2FbBDG+kyNMPUBqtuasK
         QJkNbtpzDWQ/E6+Uqbs++2uQtPYYmoOqBRvmJaJ5Vycorp3so6DZGS8bgiiX7a6Y70X2
         5reLWcvDrAbUi8n4RagcXGokA7YSacroxhlbVkcnNbz+3qiQc6NqLNjrnCxaXecN+0JF
         aMWmyDIfIMlHz4OnpA0Pl+j8rgShoBUrcpg5kmUoX/JlofhgbXqaINKLGwq2vLl6/yYo
         qC4PjDHg1+urSROckXBmjmoUMHZbuTww/hawxjf9k9JY+lBLkuOKo6QKjIOaQjuKDpTl
         KfRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797220017; x=1797824817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
        b=fbJOoys8QMKG+de6d3Bcp/H9wBNlSslW7NR5qiJ2PJPZ8elhbzdSApIlZEyBLILSpJ
         QreSh03Oq5zXGfRaRn8rIgOKZ4t/6qdXjTERRCrmSMvcg8Vk6U/8hteB/9cjV6Kjk6t1
         AiExw76QvJ3qXQDmBFz1nev0xL8QgoCc9gP8p1ShNY5tZ2wpiNS0TjhkSdY6lrr/EfhR
         6mUiV26h736urYNQ7K10w8h7YOIRk83POgptom80aICbcOlKZWtmGeMzlS6mqD7aFrPi
         bZLVqIvcw1EiumF7fXrf4B5Cc0aS7KJmgagU2IQR1q0VrSjkJMl7Qcfe/IaSzZN1NQXZ
         gNpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220017; x=1797824817;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
        b=ZlhCYsTJqHMt45haseUDZuvDM+BZAWIG2pnQBf36w+SHxpbXs2lSAMCTLBC3WMZdaM
         d4dSjSh1+WmmdZ9BlASOLBNxBJpzmN1FCsi0EIOOf++9sriNceU44CRirT9eUO+W/BgY
         KjoegcSnR7wiA6UDqMCzYR7gEcPmGaRkYpIjE9aa9dvzIgV1K1ghL7uXyJ8017Krkng+
         o6BBQxjDTioTI4Wl+6mi9vg8Nh2jAjE5c7lmJ2jahmlAcqNHTbvDdzfF7+xbQbD3IFYu
         QE5a78tjZgL+FF2yTXZ79I9ahYato2uH/no/soxAtFVoIjm0+vKMB0YaJjuyVA4D9EnK
         VHpA==
X-Forwarded-Encrypted: i=1; AL+hErE31+JklCphz098iDprFv96VGzzULfB1ZBxMJtvWAAdnfiJrXwk0bN+BHSfXBIoq40buUBb50Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bzxcUgGYXJ8JqRPNNmkzf05d3rlgTlAHgbLZRcUAw57P5yMTE
	mHm8XQdRsfEAzR3Xe7TrEQPgQOzrV9oQy1EYRwxFPno1xeaSlxCurtuXKjYXJv6jyc2//3Rl/Vk
	pnY0X3S/eMXYYivofUXT68gob6zfYN84=
X-Gm-Gg: AZFdTZfeXjORDTW0Je8ioZe4RqzCqJR/4PcnXXj5hjxWWVdyoc8r+TmvwmPoImdvvBk
	oe16EZJkqYdveT1OskunoJ9kq/WrIidr11fZMPEqxRba/8ktSkfsrjPXVtXCzzxExARVqcjqf5+
	8txaBKnyEiGgA14x1nOQF3LwYW5MurKYCMMtDW3BtsFi77RrgE2ksUBYexowEgGe37tK2mhTnho
	sSc4EULWnMTVybWkhQ+x9eXkOXzRkoC7BOQjof73XFCliUBBu3jHFP0p9I3BYTvCTuU4yxLIm1n
	2CvonC66h1vjmNmSgO0IxdSfFLGr0TeqdPKuL7BEncQdnGcl7P58PjRPBKLfl9b3mCp+1xFOQ2H
	mZ3itoPVD8/Rh9fj1cD5iVRxPOC4Vo/O+uLXlbWkRdZPj51dLxfr7yJ7S0oLZDZ6Sw226d/1Uyo
	c=
X-Received: by 2002:a05:620a:7081:b0:94c:985f:d64b with SMTP id
 af79cd13be357-94c985fe92cmr185677385a.62.1797220017351; Sun, 13 Dec 2026
 19:46:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-drm-msm-dsi-phy-s2idle-iface-clk-v1-1-b5069d3abf52@gmail.com>
 <9C524CA4-FE97-46C7-B497-52C16317A028@gmail.com>
In-Reply-To: <9C524CA4-FE97-46C7-B497-52C16317A028@gmail.com>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 04:46:46 +0100
X-Gm-Features: Aa3M54pfE8PpCQufWfq4_IPd0EhnPf3sKZjRZ0k4XstceRlGkGjtDHIYyhnu4i8
Message-ID: <CALemegGHab37HuaOQbYy20j-7KQfYt4KYx54FpNCmo-fmJa37w@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/dsi/phy: Unprepare iface clock across system suspend
To: Adam Azuddin <azuddinadam@gmail.com>
Cc: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, Adam. I tested 5d803e181196 on the OnePlus Pad 3 with my patch
removed. The DSI AHB clock and bi_tcxo were both unprepared during all
three s2idle cycles, and the display resumed normally after both
longer cycles. I=E2=80=99m withdrawing my patch.
