Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927137;
	b=CT8A8amAyZvgmFmolMdvogNEDwpsJIiqEAFDIvhZfjoma9sHxtEEfX7SUETIMMAOOSt1
	 oicPkCU3/tK9oyowIIraydnn2InWFNwtdt2Vz3vVjGWeQKQ42dh8Zl0WlTmsYNsbpHVu8
	 0Ia/nS3ddYLEOaQyoEXyGwEeegaMFaEdRpT7ZjvJKMH5X0XwCZ/k+QSk2+BLxYDOFaDro
	 J4tVDG+1Cp2o9orvoML/Yez/HSNCwDVlE67AGbs7g7vc46Vh+7Wf5e4Gx1PRUtaCjAa7N
	 o4HWYHTJeunOkXc7tmJumRvG7ffrIH8TOwsGh6Z8tBQJfpfrcW9GjF3zfjco5c0s1lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927137;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AMVluooewwWGhsaaIbz9pGthxCZRcxacjn+8DXplMFk=;
	b=fhqvAOXFMNi+iE0S5oB1U3iWA65yitZQHBOJA5rHAgjroqcQ1Hjkujt3tt6gUyIQSAel
	 TpIhn+bK49waoRsynR5s0SA7McfnXRT/YE9qk4V9Uq3eWyl7wme1rwt6hB6fvdjLvULxE
	 H8FFDJ/saMc+s1Bg+pTev5u3mTJudLKzeJsFtaOzf+P35iXxompi+zfzdC+rqF4D9PEys
	 w8lL+bPWC7lziTbD0AffxO1SMXgrjb/1W9mwY3Yv7EguDdIbPoiw/KbpVB74ATfOK5t4Y
	 lHlGP33FAzn78eFmVznLDzrVGRGnaabNkYum/XysrouuBgmJpyTs5sL5L8Sp+sYohdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/rC430x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1489D606A31D;
	Thu, 10 Dec 2026 18:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/rC430x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5451F1F00A06;
	Thu, 10 Dec 2026 18:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927136;
	bh=AMVluooewwWGhsaaIbz9pGthxCZRcxacjn+8DXplMFk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=a/rC430xRw4xJbv3Gs7ABiXqxaR0RP5nFHF910nPnHyO0omBqTtIEuBfhhBIEyxQ6
	 bCjSZkVkhA7SAV0J8h92v/acCXojvRA514fNvN/tVW5ZYt8yo3vBq7r4uYKBv78vqo
	 wJTBPW1B0FBkRCGU0m2exoBzFo115Hl5sMEZsASAFk5tCMVfLjD0UuSzF+j8pmGIwT
	 /VZw8kJC8rfj1sbRomI3/xHe6BJkr4Nyd5ihATbBOzpc+5kU/D+kaTuP5IlGKjkfmx
	 g8v/fU+kvkXt9D/isi2517rMUuP+OgzZGpzB4KDdRoXL05TJWO990IO1BVnBzsQxFn
	 KaZHl4tVmJn8g==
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
Subject: Re: [PATCH v2 2/9] regulator: core: Defer supply cleanup on
 set_machine_constraints() error
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Douglas Anderson <dianders@chromium.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261210145513.2606807-3-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
 <20261210145513.2606807-3-lee@kernel.org>
Date: Thu, 10 Dec 2026 18:25:25 +0000
Message-Id: <179692712518.176092.5941886640614438166.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=824; i=broonie@kernel.org;
 h=from:subject:message-id; bh=jwdW3Ghd+PH1L11PEPCALS80nCScY0t9NLsnMPIUvsg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl3k2z0OXbaXf3iMPzpNDDsw232/a46O7YeM7m4fwt6
 n2TfimHdJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiF3gZGW6yPS5aymWhEqWQ
 3rTjSjRD30JLzR97ZPZwh5rtS1vspc/wP1B5vdg/iaZP/vLL4p4atot1LZmaFto917vGzWWDwap
 iJgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> When enabling rdev->supply fails in set_machine_constraints(), the error
> path calls _regulator_put(rdev->supply) without holding
> regulator_list_mutex and clears rdev->supply to NULL.  Neither
> regulator_register() nor regulator_resolve_supply() holds
> regulator_list_mutex here, and when called from
> regulator_resolve_supply() under regulator_lock_dependent(), clearing
> rdev->supply prevents regulator_unlock_dependent() from unlocking the
> supply chain and skips unregister_regulator_event_forwarding().

> Leave rdev->supply intact on failure so the callers tear down event
> forwarding and release the supply under the proper locking, and remove
> the now-unused forward declaration of _regulator_put().

Sashiko flags an issue here with probe deferral.

-- 
Mark Brown <broonie@kernel.org>
