Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291085;
	b=sacfSdchjGYRxFpmZy2BFBpNUu8QdiHxpcyxFOIw+b71vRr/FOf1hNOlbDHYGrsaDkX7
	 XcvZXgdv54uWHsFCXXUxtfwWitkrqdKAaz84+qG//lCLiSW9h+NtCjPzjOgRUIoLpu+CY
	 GZCcP3wgO2Z7tmVaUr0uHEk28xirX6CQqXe1uewVbaHExjMZtaU091j9ueyDMvcqThheg
	 hphnnNAVFrSnB6qB0lE1lvKoE13GhwMt1IMELrEmZo1++JTA+hiwxU4gurBXMTloId+Yy
	 GX8pPbxWV5qDvLNDCdN7CaM0hmm6DrmtK16DVaPmi8Fy16UoQLkP25rR3OaWf9lh1mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291085;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gT9H2qy/O2tOG0tMB1WyWWUgis7FBMC8d+XD76U8MHg=;
	b=ZyN313eDIkMRKnoRO+mgl1a4/JdZHZHMst/IA1D4e4VyAkiCALtTFlLBwbF4Hl2zBHZR
	 2ssvpPBEewiudkQ0SB+qPS33NwlLG7O933AviFF7WaV6xUlV1PgdSNP9N7bVxUUi6b559
	 0JMYlUwrppBr+4sKQefY1WFldsAAx296wOzbDiUs4RudiJ9+2r/efcASkWHXMZBRDDCkY
	 IyI4Kk4zxRRElC0ULCTIyagOiXZvUfwBuEHbWHvEpBcek8VbQer+aw0czFiRLIn9d5PLr
	 IMwjeDduaxVATgf7bTclQevFCyKIv5Zpm7IaHDwAGgSrTNpb/CNmH0wrJD5rmV51OrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxsw.ie;
	spf=pass smtp.mailfrom=nxsw.ie;
	dkim=pass header.d=nxsw.ie header.i=@nxsw.ie header.a=rsa-sha256 header.s=protonmail2 header.b=G70tUgfJ;
	arc=none smtp.remote-ip=109.224.244.117
Received: from mail-244117.protonmail.ch (mail-244117.protonmail.ch [109.224.244.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220C6606A32D;
	Thu,  3 Dec 2026 09:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 220C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nxsw.ie
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxsw.ie
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxsw.ie header.i=@nxsw.ie header.a=rsa-sha256 header.s=protonmail2 header.b=G70tUgfJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxsw.ie;
	s=protonmail2; t=1796291081; x=1796550281;
	bh=gT9H2qy/O2tOG0tMB1WyWWUgis7FBMC8d+XD76U8MHg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=G70tUgfJYypUkOz0mhNYvX6saXL5R5mmeUn2Kju864fvMlY7JmJYYbu0cKQZsOSYD
	 XCTWHVzqkoaWcCluH1sewm6urrkLQ2h1DOmjl7AtrpNvu57s21r4zWGw6i43bkSDpJ
	 JX/t+Vpn5UGN/JmHQyOwM2nZpyLkWzdspIO8rlLmzCvFj79UpaUqtUt36AmIBhKNeF
	 6i9lsKKPR/dn9MTCrw7gKJ1mmIpi7rVAvQgGLemqgs9fcq9y9c6qXk2fQD9Vly8Kss
	 BkfMDV4z+n7E2gsSRPGJhF73Hm72Salm7G3ihRZjidNhl8HqTdShgh7FjksJ8rPFkG
	 XKLM6vZmpqBJg==
Date: Thu, 03 Dec 2026 09:44:35 +0000
To: Bryan O'Donoghue <bod@kernel.org>, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, Vikash Garodia <vikash.garodia@oss.qualcomm.com>, Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Hungyu Lin <dennylin0707@gmail.com>, Stefan Schmidt <stefan.schmidt@linaro.org>, Hans Verkuil <hverkuil@kernel.org>
From: Bryan O'Donoghue <bod@nxsw.ie>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Wangao Wang <wangao.wang@oss.qualcomm.com>
Subject: Re: [PATCH v4 3/3] media: qcom: iris: Skip register access in IRQ handler after power-off
Message-ID: <1d5afffe-a39b-4dcc-92ba-9fa2e37f4d58@nxsw.ie>
In-Reply-To: <20261203-fix-disable-irq-safely-v4-3-2774a9e036b2@oss.qualcomm.com>
References: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com> <20261203-fix-disable-irq-safely-v4-3-2774a9e036b2@oss.qualcomm.com>
Feedback-ID: 54899767:user:proton
X-Pm-Message-ID: ab9380d6c66e71e7f625c9d68c8ebdab63760482
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 03/12/2026 09:37, Bryan O'Donoghue wrote:
> Just do disable_irq_sync() in your power-off routine before taking a=20
> critical section ... ?

*disable_irq();

---
bod

