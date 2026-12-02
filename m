Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219341;
	b=PbUVgFdFcEZi3neOF/umC3KEdAiLkjpEPgQKsFmjLCzb2budXKnApbmiU2K9kJcgNWcr
	 9b8OKYBCyRCVqESPcO1BJ5f5NTbyv7isKWD1N6JXXWPDVEiw4CBBdrYghMZSqnUtcejll
	 41bKmBohsf9QFkQ32sNBekIw9Dmqm5aF5FWAlZgnvwA5g59M872cbxERMQm2ZAO8/KO/I
	 OcXix/TFiJodKJDsBtefeoVk7fQjOyPk/+Gt2TwwAmjFLxFpDJG3t/me/S45vz7JBzzE9
	 ArBQGJY0s+p6BXxAMiy74D74hWZ4h969s1q2UAA7B+hV0eOusJzLpdbt4jsW8Q7WSCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2Cyp72EqaArE9c6rfHp3RIssFAxlw8UcuVnwxSbcjkE=;
	b=iGmqBvgVBeV83+9tGU+bao0DJoS5Jwj12w6PX7/aIWF/XSGoxNEWm4t3DWWikHNMRWAX
	 mwit7kFOFVYYpYDZ1SvJ+KVpIn5ZBIAkXsgvngoafQafCMI0M3Dvtd4w2Goq5aat4inmU
	 CY1AV7RAdKXFblzLZk7cnwAwtINf280CcSOc702jUVVggZIp/855aZFVHuEYsmhlddeWg
	 hZOpb/3a60ZnESRB0tWGX7u/4MeJpoDbs3Va8C8Ze3++30MV3LmBHJ79K9v4alCCQ/ObK
	 3ePSY7akijoa5WAxIUpvrczWRI6pbCNiOm//vtgVgoMYJksZyu0xNgPLSqAlnW0MStg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inW2P8I0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6DC606A322;
	Wed,  2 Dec 2026 13:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inW2P8I0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37B01F000C1;
	Wed,  2 Dec 2026 13:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219341;
	bh=2Cyp72EqaArE9c6rfHp3RIssFAxlw8UcuVnwxSbcjkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=inW2P8I0GopxZxkZTPwh/uOC9BH4Uj2JUplm21BIHuavaxo84KGPSHH6ORWNL5+7k
	 ZalMR5RuPMkHE8R5xfUlIfB6v+6wX9b/7hNGqMwzH9JFfdO/zJrLv37kIAYgQqV/kQ
	 VSCJGsQIYOa6Qddyb9J+YRexWIKPWnX15L2qdL3G5/SVx+lxdYOG2gxSM/TKnf2014
	 03WB5uVe/71Dp14VMM4dQ3pKbxt7s83YA/LDTNcD9uXAsNG7ShEHv1ZcXKPWo12ZNo
	 K+AHFyim4v6+JWnEfi9iktSkRMluPhO7IfpMUPcKsaaQ7i7paXGV9nD66WFijoGxt2
	 yyx75YUIZ7DBw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Andy Yan <andy.yan@rock-chips.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	Sandy Huang <hjc@rock-chips.com>,
	Maxime Ripard <mripard@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.18] Revert "drm/rockchip: dw_hdmi_qp: remove now-redundant call to drm_connector_attach_encoder()"
Date: Wed,  2 Dec 2026 08:48:21 -0500
Message-ID: <2026-12-01-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129232003.1013697-1-samuel@sholland.org>
References: <20261129232003.1013697-1-samuel@sholland.org>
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

> As a result, in v6.18.65, the connector is never
> attached and HDMI output on RK3588 is broken.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
