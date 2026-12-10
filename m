Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927138;
	b=RN9R7uVvkHdlpOPNP2Uk4tSAxm/o4jz9rKAtaEjubOjfDxAsD++pAW1agP76Cj9obaCQ
	 HNcnfafppxMGZPHaiGJ829bxamFzgKQ5fMFwFW/iaXTLrCc00qhMsHAZr2FimFy8fdwju
	 aNmgz6iL07NsfRZnqQZO5Su6ulneBSQpnAUc41TUQlIDUq8Qbrelzu8VNeuyYO4n2H6Y3
	 B8898wU/sNN4/65iep8wbaOK8Ls7e0OkU4TruLlV6iyByxLC4gYbYpg11iBQOqCWwlj+6
	 CGoRfNcmQmvDbS8OL01OgLMRf4IZCOmSmQiLsYEX1eft3cptfy7Z8sEmuko3boG5/UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927138;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iiWnrazJRPpZg2xpDprW6Tqzm7tf/B1YpiMYlMHLmNE=;
	b=KKmjsJMuWZGc2weIf2nUljIqDY3AQE/5r+IHMot2GfllWyKNtOIBW9xxIPjkb/5CBlvO
	 lN4Dv+ssEqbfLP83dF3YCoINQ/OKJCPysdJl2j1ThyInj5h42A2gAiv3a+QnDwNHxcJ2h
	 B0Qre3ANsbwIHVY4FsiDqgRkuUFwx2Wj+VO6+ISczkTf17Z9mCkVCnfKVNB83MdoGZpPZ
	 t8HbuIV4SLsPlpln6bZvdl+/huYTg1yp0gUyv58zWkPVnB8ICLXZqqibnkiJhRoNL5/26
	 5/aaC11QHRPCzk7xo6xoiQf8U1/vfKJ9GSeUtgipAcIZGFkb748nSTPhbxEwbilJlYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cdc7X6ZS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D85606A32D;
	Thu, 10 Dec 2026 18:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cdc7X6ZS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9551F00936;
	Thu, 10 Dec 2026 18:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927138;
	bh=iiWnrazJRPpZg2xpDprW6Tqzm7tf/B1YpiMYlMHLmNE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Cdc7X6ZSu4dOB/LEAt0zgiccxtb2yX/QgiAx8nx0XS5OZsBNDcTZ7th3BnE4GqTU6
	 /t7PF4dJJ/YS/MbKne8YI2y2MtUMRx6z3mybfNy+m9MEkfEhJkRntH3CBnBrs4oEqy
	 +87jOThqU2JTquS9TAqlVOwNhzQzdpuLTObPiuaHJxqtZUwstQaZTnbC0UvWJqnCsV
	 o+h7muQEC1bpfMkTeuHd4974/jraZNjYg3bjOcgv7I+jVIdxrRNUA7MOsx9tdEr6hx
	 7YP6+0GuWfq64U4G+JfQ24istNZj+zDH3J6cGrY3tEEF+1sm2Afbp1xVUMSUOjtEHc
	 ulyh4TaEnMUnQ==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/9] regulator: tps6594-regulator: Use dedicated
 handler for external regulator IRQs
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jerome Neanne <jneanne@baylibre.com>, Mal Nadar <m.nirmaladevi@ltts.com>, 
 Esteban Blanc <eblanc@baylibre.com>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261210145513.2606807-5-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
 <20261210145513.2606807-5-lee@kernel.org>
Date: Thu, 10 Dec 2026 18:25:25 +0000
Message-Id: <179692712518.176092.6214873535822460898.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=842; i=broonie@kernel.org;
 h=from:subject:message-id; bh=FLIgJkb4d1qYzwUTj46R1mP/KJOIrhg4+sA7zHebTwg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl3k0zeq98Mp/F9+lH2ZzCdPWZrVIrrjV9vufx9JiO2
 oxVfIcWdZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAi6lmMDJc2bJmZfu54qoRU
 BPuZlzlTarMTjx6d7Wz3/kG+tcDV4FRGhlf5sdO0L3gcP7nTwrKOn010YcRHvlj7M5m3T9uFS8r
 xMwEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> External regulator and VMON interrupts are registered with a pointer to
> struct tps6594_ext_regulator_irq_data, which has no rdev member, yet
> they reuse tps6594_regulator_irq_handler().  That handler casts the
> pointer to struct tps6594_regulator_irq_data and reads irq_data->rdev
> out of bounds before passing it to regulator_notifier_call_chain().

> Add a dedicated tps6594_ext_regulator_irq_handler() that operates on
> struct tps6594_ext_regulator_irq_data and logs the trap without calling
> regulator_notifier_call_chain().

> +static irqreturn_t tps6594_ext_regulator_irq_handler(int irq, void *data)
> +{
> +	struct tps6594_ext_regulator_irq_data *irq_data = data;
> +
> +	if (irq_data->type->event_name[0] == '\0') {

Is this check ever actually going to do anything?

-- 
Mark Brown <broonie@kernel.org>
