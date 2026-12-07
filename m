Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796617451;
	b=zxNOl3tgUooJ52hMFojNme9Fy27HCalxr5cqV+Rary/OIP7lU0pdAB4SUVxIXytBDsfO
	 g6jgYQVruqtJ1l2du0CAMs9p3lKwG52Z/2p5os9DB7RO+We6Pxffz2tvqUqFSPE/YLQXf
	 L8dultSdWlzfyL5Df7MDUYxGH+4lSNBOOSS3cM4p4ojpZH/ba1h87djwbWxAaz6v/K6ue
	 abwPj7uNISkYzqUYBWcfdmo7x2eOjVt4uahu2UoIJuobwPngakn0ps3NGxZpnB3a+zjjY
	 GZpCSu5vi1moXc0gHQs4fUuibv0Q4+KZxc4rf0PvJanRunBKScRdyaU3lqkycTobdzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
	b=e0wwJ3ci+EFV/PDY4lMEOuQTNtJ5bqFL1Rha6a9re4ay8orhZt0Y22kSO+wFXt/scAbp
	 WKWJf/pORUutmxp0WlCSQC+8VcvAMWaWFNyRbPTXNayPM8yTaG6CQ6aZ/1XTFqKVru4Fg
	 EHVT8WO98UDWNdZhszAZLWHHnzC/Cyc6o5PmsqkcwxYH6DNL53wHnnuN9sX8UuiLvvSca
	 pchM9kKpchyuTvw2TvS1r4pIUkJHmRkOu1ebllKVqyj2LIzw8+N7Bndr/sytoUS70LDLH
	 oUHYlgwIka399ERy7hAvGksovUsUqbbdD7oIbVRHdEAufApBfhQGQvybBe/Ll5bXCsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kiN9aYH5;
	arc=fail smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9D7606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 04:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D9D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kiN9aYH5
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-6767d92cde6so2612323d50.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 20:24:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617450; cv=none;
        d=google.com; s=arc-20260327;
        b=U2vHdP8XRxm117keCjpJp6NfhbpqCl3akLJ9CXAvOZVcZkOtS4uKeo2eCtSDD4F0VD
         MhDjBmBLxsdetVOidwTkV0/BUeZQuziz4bll9ZGKCfZKvDgaGk53vqxrCbj0s+Objqhv
         0nbajWq1EQ6I1vhqO/I4JUuReTi2NHWbyWS80fzLheApz5PYsmMAGjo+dXrrkTFHRRYJ
         IVxQJZDTwygB/kF72v8656nFe5yVrgwxPMovHQ931A+20sd6Zr7lp5zbg3239OFMDd1W
         o63uoA3W6oq+pT3Qolglru95n2BlGPq5y+bJYmcFZhKBwZ2CRjOqnml9Y+xTPHJEInf8
         f1vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
        fh=dev8YZI4sVBrXH5u1lgobEuFpzqO4W4dAPzNyQlnILk=;
        b=T6nm/sFB9B1q5XOYwaot5DezhbjQ1Ux8m861kYBra9wpM6vMn7Spy8uKAzRWYrT+vi
         zFRndkSDVINdr90p8Dwt1pI2FJcPcFKTIb4dh52pS8VCluTZ/KGxcsTX0hJJ1r0XMFgu
         13+1QBOIo7/0x1fEvoLAPEGyUfBwIVwncPS7oHjaDgSMqNPW0Ig2R4MtS2/84BOCpNCZ
         cuPIsuxtW2zr3+vhfpYE5lvphY+Tx0RgDihhfKlI1jqcoJ37rONOLadQ34IBXiDj+Raf
         kYsOXviX2ziINTbIBkYMUtosBJXpAsQSgVmzcibRkRWn/TySjSgqiKDxrDl1LtcpGjNX
         genw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796617450; x=1797222250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
        b=kiN9aYH5TcFgwARR1cVplILPJq6PFwGF3mQDAnlAgwHt7F7B5K0QhFVyVJTIdRpwAt
         NMdty2ZwZivOcQYAbprjRk5J1ELsZb0OZmCU5eRo2PdUW5RMq5nsZ4BAVAjfu4OiVavQ
         GWLrf77hIb0KaZNtbWb4opaJcjbiGOPpjrC1U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617450; x=1797222250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
        b=RHqM3XmFvllO7mrOh9blBEFIrKrZRZoNXBes7k3KrKbsStZmrfzLe+Y4/15n+4Gg1h
         fCYYW1UMOCEmUOm+GfNEDQ/dreqXoexi4WfwWSEAI8YX+YE9BBb2odGEftLbiCwZzaov
         SHHtGP/W+8HHGAes8ORQZJIqc5NEID7//fXqLBnyzdxkOePKUZlutD06750Gi4FStjDI
         +sq/oR0m6wIGJtHFxTcsvz7Z3yhWwAc09UOz9EnRz9447YYTSuY263usCY7/8xZXWh+Z
         hwZs+TGNkozsLX4DtVngzSOlH1pvAUBp/Ah7eWyOBvgFimKaGTMg2+ptxObDWpxHmaz1
         LNdg==
X-Forwarded-Encrypted: i=1; AL+hErHtxj3ufeHvvUU6ogfLSYBVihuqMYSDrPiVfySsYITllmHFjO7x5WLC77QlWcxQRJep5wULHIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL/sFLOY1SegiGS+vMBDksV0e5PLQBbBBDiPnXOfUiiLagmhqw
	MKHBb1tPDZp6DxpZ9/CVYJmU1PA2xyUPRi6nkvUlCKeFRq104k1VDxRt/TAeqvIAZwozO6lcEth
	8PL9FWSZAB6tKg0Ix5Td4C3SXVWocA3CbxYI2ur/z
X-Gm-Gg: AZFdTZfIK+4EUQsYDqYo1F2e9ixWt0ADLBCSy66lr9s3jZdfo33l9jTTDHR+lYs/nl8
	AlN2m004kxw865VlWMPXrMZpGepgNiz2cslj8NRWO4jBCjixlG+7MjmxwMFoGGm5qzplwSfSzBA
	+cm7fzvBGaS1HIk/NFx7NihosIkC+13uVe6xKkb16jw1rXLlYE7TREbX2RWdfAfTVpMBdWAw0AF
	Resyb04tGbmu4RKcNiPvVzGjwBG9IBE8reG6exX+b0UzJVUzMY2PHl5Sugfw0s0BZH6tmJmEqr9
	JxG2lrE5JEP+xd4kuRNLw2Jocv+LeixgiBuTqFY1jsgHRCNd7ZjqtS4/oW8xxHPPiyFOPwMMVwv
	mH+LBmSojXrYMrlGcxLWtNgP1DtfgHoDTTVvK
X-Received: by 2002:a05:690e:4006:b0:67d:ab26:f8d9 with SMTP id
 956f58d0204a3-67f72411eacmr4688611d50.56.1796617450218; Sun, 06 Dec 2026
 20:24:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org>
 <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com> <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
In-Reply-To: <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Mon, 7 Dec 2026 09:53:57 +0530
X-Gm-Features: Aa3M54prCGcuXtMGXA71XnIpFmMtyJljYEnmINFIIhNtRZGSsFktP2xcJTUDegM
Message-ID: <CAMdUbCPA4uk-ZyRGaKJZwLvpBtpJEdjkYZD0qwUF7EPTci8D=Q@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
To: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>
Cc: Adrian Hunter <adrian.hunter@intel.com>, 
	=?UTF-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook <svenva@chromium.org>, 
	Tomasz Figa <tfiga@chromium.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter <seth.coulter5@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

Thanks a lot for the review and for pointing out PCIE_GLI_9763E_MB (0x888)!

On Mon, Dec 7, 2026 at 8:54 AM BenChuang[=E8=8E=8A=E6=99=BA=E9=87=8F]
<Ben.Chuang@genesyslogic.com.tw> wrote:
> One more thing: I think mailbox register 0x888
> (PCIE_GLI_9763E_MB) may also need to be restored when resuming from
> D3cold.
>
> Other than that, I have nothing else to add.

Since the driver currently only reads PCIE_GLI_9763E_MB during
gli_probe_slot_gl9763e() (to check CMDQ_OFF / ERP_ON) and does not cache
any per-slot saved register state yet, would it be okay to handle saving
and restoring 0x888 in a separate follow-up patch on top of this one?

To make sure I implement the follow-up safely, could you confirm:
1. Should the driver cache the value of 0x888 read during probe and write
   it back inside the GLI_9763E_VHS_REV_W window on resume?
2. Is writing the saved 0x888 value back on a D3hot resume (where power
   was not lost) safe, or does 0x888 contain any write-1-to-clear /
   action-trigger bits?

Also, if you're happy with v2 as-is, would you be okay with adding your
Reviewed-by or Acked-by tag?

Best regards,
Athira
