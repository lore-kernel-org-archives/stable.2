Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366953;
	b=mAxIogijdx7A6neBxuCXzSQ3lZoC4oRmYmyPnR61DxdOoYSZyfgw8PZT2MMH0OmjhfrY
	 vpX3sGkPS9pHw3mo2sI0aJUeeMVoLPF2im9TVaV7WLLi8HaoM7ZJzIru/YWqyi32PLb51
	 8Eiranf9LKiKFwEy9K6LQg4VLZLnkHupxE7gsCRtUKSk5tBIFl3Y/4f0wG/MgtQNFv4Vh
	 40ftfQkAVAsva9DHuK3LO0hzZum5IEGzqc+bV4D23cmwvuu42cxcwSG9QGFi5lVwxc8xB
	 LuevHbEEx3ZLkcpgFWbnEVmzrjpHmvE8wTMJ0zPqDv2EOWh51jlCGTTADCdv0UnvEaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VzLOTgBwlarVgNXCEuiK3pTG64SbOV1r/lHgGFUgZG0=;
	b=IGsBFSWDN2rScJh88+M/dgsFH5DDRVG+danPBPsWysHWd2RwTV6MDJXb7wfLqarlsJaW
	 Gn9g/eQy+oFi9fuQeL+jkVZIS/5yApsU62E7Ug6k0qealDFmR+WVAHj/TG+tWeXe2Awoj
	 iPVkueM02BYh8EDU/K/1irqeg7nfTc8Ra6XEN7NA++OZM6aHfJAcyP7oyBuOHO/GvNnSf
	 otcLe6ACmDSoDAXd4RNlmdcDH/OqSsBP5chwhzcDrPMmEFWfVYY0bYyePENVwhW2XSrKy
	 GUmVnIg2UbOLwkOOWfZ7nnGL7tnPITNinPGaYusmhRn63EvJO30RTLT0zKzNeT93CEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilpdBHjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8B4606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilpdBHjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC68E1F00936;
	Tue, 15 Dec 2026 20:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366953;
	bh=VzLOTgBwlarVgNXCEuiK3pTG64SbOV1r/lHgGFUgZG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ilpdBHjMU6v13c34LS8phzvuPwd48/uSKFhynF9rTK3ptO6L5PFkae5JeTOhngHid
	 2l1ilOzdBhaLJVAu3LjWR/6Zc9IltGr5q5+tJPo5LGrMaC2OpubaHCQfMi3Izj/0bh
	 1F0dh58bW3baScbmG65vjTQfJzz+AGPJJ/X+gUigJkGxlg+4Z0jHtoxOWsPPPdMGQn
	 N9MJcaxGAikQLyv+SEkHApeNWIDEoCzOSRGxwRwL2QyOm3gtVK3VKr5RLSd7u8b6Kn
	 IrdY6elhumWD18T8NY5XjNaGnUZu0ki/vjkm07Oq6ZPqHh3Pb6StYpJLbE0lQ5+hBc
	 Qe4kgnh6uM3Cw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	njavali@marvell.com,
	mkp@kernel.org,
	Sashiko <sashiko-dev@google.com>,
	Laurence Oberman <loberman@redhat.com>
Subject: Re: [PATCH 6.6.y] scsi: qla2xxx: Take the port from ISP control/status
Date: Tue, 15 Dec 2026 15:35:31 -0500
Message-ID: <2026-12-15-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215142915.2570544-1-loberman@redhat.com>
References: <20261215142915.2570544-1-loberman@redhat.com>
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

> [PATCH 6.6.y] scsi: qla2xxx: Take the port from ISP control/status

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
