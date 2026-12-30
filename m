Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668370;
	b=WIIfZF0eJf0L1koutzxldH7H5wHod69HbMvkbYIOYX59j35Dqxos4PcpRVvXk+Ujkaqv
	 2e+ponh1y9gtthek7a2nnmLcTJ3+IWwWDMfVPTYlAFUP0o0COppL/nXqNavQL/m7Qm0Ac
	 eBSCiL1QV+esHzMxgRVWSkDmNxiqKkRZWSS/+Gw/olxqyGSLIQs4xffW33az0UgH2WBPg
	 fJqJeDbmaQdMJNdG66wBKApla5GTMbvTYL1j98cvI+yq3buBxtCEUqtW8JARHi0AIhWGs
	 SxB3hc9DZfXEoRyd56e1Cg9QlpFILHHj53l/X4jruX21IlDiFPjHTWiGeIT9x5s64SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
	b=Pgoo2iZ0wzYDULqThrQKfSP7nLVUKDcsMvWAqeduJ0R4NoMB0leYou53XXxxo0Y8tbSl
	 9ZftX5qux/qvvDR642se0SHszngjAIkClIyShY/oLswkYdI63KeW8FuU+13fgVVxAhG4y
	 swWk0xksyqCsyi435Fv3j89hbSGgNQsELKUXYUMDYJ9DyncOuMaeIWUe0HKdcvvlzdvqF
	 33Bzi8c00xExbTLl1WYs3ffZLWaDqqsbOOSFklsUxR9xlbUsDhoQYh3x1eeYAV5HLWS1a
	 dUBTHYVTkCMx5WBi1Cy5BD9D1UJCz9sWhc1spZLgaNPwXsFZdJ8xTL8SyVBf2sgdzxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnlMD9rB;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DCB606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1DCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnlMD9rB
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5608e3fb864so88596771cf.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 14:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668368; x=1799273168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
        b=xnlMD9rBzolb8AvW9pdk4ojAryCuKqDINeQ91S5T5gPKfDhs/0pyXbmpLV0RZw+tnR
         gmsMVToIr3eeebgqVWw2ed8y03js13zvbdcrqZ+wZ8ONQhDJucHhYpuMeV5dUCpHRtO+
         lPI11DxO9rUSAp0u1J/VqbaWWrLxAwbYztEZErgxs7LaPhlDstIIAAl4y3yPsap7Sst9
         msp8Xyp9E2gjnN+4w9CzjkTrTMpkojgTbT3U52gSAGNL6FBLPC3c89xqIl+5HYwXFra+
         O3RFtr1PYGxDnNFiFF2rm9MwwuQiBKJejcEuqaDh1SpTcB6cyarvwAc/GuAHp5kI84Vw
         o+9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668368; x=1799273168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
        b=TW2V/P+TMJVyYN63t3ComsYhLOjb+oaTMxSTWXLlqjLEsKulor75c0s/ilAIEHxD9e
         fhP8ZgR3cfNA52+BobVXP87QRxm0UtmapGQg4Q9USh6uRxmWapjcH5u5f/vfSEL2WGhk
         bAmHMpN78MCBITJA5rObHwcwy0lG+b8740S52oTAmuU9C70Svqp7t1TsBq+DVL35m/6t
         R1FXAoEY8Ih5hQEfFRwHVnDlUcD3oMAlXAGOdRtWPAF5+O6dJAIGMsvzUc6BxhKaniO1
         A7wZAG5pbRQygu/vlzILmqfdG7b15XbM5A8G8FBaREKnYJh9T7wNxSesbJeDYykohPYI
         eU5Q==
X-Forwarded-Encrypted: i=1; AL+hErGIjLwxT9RTxYNmBZUzsUjA1C3skgll98HZYsPRlr0uxIQXaxVXd8U/2zhGFtBoVspaMQ98jcQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmFIMJiqEpz5dYjsnn5YLjDtqwzKhUwMHFpJx19D+juEnykj9J
	1zQcpPRfwRzRKsfpHdklVmikq+uA8X+ML/+AFpHKYF+DUse0wPF3+I4=
X-Gm-Gg: AZFdTZdiHFAvPLUP29rhegyAMUcc10pEEvtmJ4rGJL7wvBNC1JyM2aVwUE3zNm/i/iz
	4tEG6VolB+qT2I0ypYo9hodrX7G3PrysSzyBdDTuyRyxCJsRCxxjK66y85SGtCFUxehScLVeLUd
	ZANfCJxt/uOArK171wUaU2Pwx4ol+qKudIzR7/Y1mgKPoAMF9OC/+zGGted3bcscBMLvwo+pd+w
	OAeMukeBeSSmb8hq2ls3Pkd/7CwGksFs9h5viyhaHzO2KRA4P9rLEzyPKwT8FVEsIHMDaHV5Pud
	Zb7mykay9gk7cKWKx0PcS+VsRVPYW4ug7KqMtT3IFLexWYsP5UXWekBD3rn88vlDM3AJqYpuPwR
	pqCJhW7ZeGN2KlSGK76JtqM45uOGhXHGlOnU/T4W4XaJ4R9QcHL5r0Et6m6qAZn56OJG9oDiL9E
	HTXms5YumIggmYbKHhJjUCad5LosPIU3fR2vSVF6GJYnGGGY6OcvIzFhw7XkKLvweKG/68vDN4r
	ryTvp9D7a/g0fwiMcr7X/JZt/pmnwW7tgAbmAgTOR4VkkMrDEq9G7+ce/SWazIgMDOoYK+O5H+5
	94euiHLD+Oz/3PUsQq0pugR8IblLHSaSHCRnL452J63GZ3GnfHfDmeN8PQBzXm3zSDQ83xHVfxR
	amLv8swMadcnQrnpq418=
X-Received: by 2002:a05:6214:29c9:b0:926:a93a:86fd with SMTP id 6a1803df08f44-926a93a8716mr9270046d6.18.1798668368393;
        Wed, 30 Dec 2026 14:06:08 -0800 (PST)
Received: from earl.dab-ling.ts.net ([2601:46:900:b332:47fb:cff4:1d20:4f29])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249900e86esm250485486d6.12.2026.12.30.14.06.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:06:07 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: hekatombe@gmail.com
Cc: andersson@kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-asus-zenbook-a16: Protect the OOB QUP clocks
Date: Wed, 30 Dec 2026 17:06:04 -0500
Message-ID: <20261230220604.549158-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azVrVMEgNm1nfiE0@d846a13d4d58841d76ad46512da>
References: <20261229225524.52753-1-burke.cates@gmail.com> <azVrVMEgNm1nfiE0@d846a13d4d58841d76ad46512da>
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

On Wed, Dec 30, 2026 at 21:55:10 +0100, Troels Vognbjerg wrote:
> At the very least Asus' Zenbook A14 (ux3407na) needs the same change
> as well.
>
> I applied the same change to ux3407na's dts file.

Thanks for testing! The A14 uses glymur-cob.dtsi and the A16 uses
glymur-sip.dtsi, so this affects both packages. That smells more like
it belongs in glymur.dtsi.

Bjorn, Konrad: unless you'd prefer it per board, I'll move it there
for v2.

Troels, I'll Cc you on v2. A Tested-by there would be very welcome.

Burke
