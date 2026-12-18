Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598394;
	b=dQw9tOzOnqqIF3vnPtgXLFp2XLN7rT0/f+nsg/70e72vqGVM3d3ZLFklqOAMhVYkjb3Z
	 Fktm/x+SCNz40ey6EL5/K5W6vm2cQasZjEmEXDSYxN0MRTrZ6sMHBJbLQISLSnPP+v7a9
	 PsBJu9z4cSIe/gGHRHupJSpOt+sogRtE343fOv4QDxoXiVSOqdmo+WbDpWfiZDuPiT9Tw
	 KHxebx6mQfy23miT6t9EXUHnrDKqiTdwx57uonMFHZeCQMXoABX6l2movh10krY6eBBM2
	 Muvih5kBYrONE/Uc0Vmp1eBEBnPqppSAUjApKGf3zf/zRX42g7a6dLC3e9WXq20GyQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598394;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=reayfvdQHT6XhwnkTTSAJPa0jlUq3JBRNOW2+e3Gz6E=;
	b=tzxgQM/pyxIymxvKy95jkNfwSP+3SqGUGjgwSSQESVvER+04faDnJt+wXvkbP1VEdNzV
	 FOJbO8viGL1bYZVeKCif6hvZHl3s+3TN0qMOgcXonryiRDXJHB49FVdqqt5/fNfH87EaC
	 7pMwp3AbS/L0t947kfcPuuznt9zgDyuGEnjRPx6T7LRK6/yAv2XdoOhF3Y0XlQMyLAE3y
	 OUpJrA+h93u+Z/ovFamlS43B+bNLf/24ZqoiRL5MSPZHQfPGYXdiJhn8eFDDfcJkUmPKc
	 6PKGmuQisx4RUoLrqBvDNSnye/+APOZqCaie7BR7pKzZ3TRN5JQAo8uxGNzbosI3Plg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqjSZ+wn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA8E606A6B8;
	Fri, 18 Dec 2026 12:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqjSZ+wn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AD6F1F000DD;
	Fri, 18 Dec 2026 12:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598393;
	bh=reayfvdQHT6XhwnkTTSAJPa0jlUq3JBRNOW2+e3Gz6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WqjSZ+wnTTIo5EJM1BEM0VKl0lJyu4mli3C2ofZ1IqtJr5j+CkCs+C93AQwOef85S
	 3dRgt1WWBaXtoTMHQfbnwE3GAYxAndIdurlCSPM2avtiu65VZDumBSQcytZ984i7O4
	 TXcXo2cs3g0IpLlx9wdavifxwMKyidif+iPfJ7+Lbtm6h5IAKDeKIn4FzSylI3YEI+
	 Vi64//S6H5y/sYnFmz/r2synOp32WR7gzFohccWTCbJKi0p/6OCqN2jowwy62UO+Y1
	 FpP7hWp/aV6K7CfgvdFBtLCvB/pIrDyaV+46S0MQtQ2/WhJOKpyZSZY+WIj4pzTHx/
	 Lz5pBb1ETf/Jw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH stable 6.18 0/2] tcp: fix __reqsk_free link failure with CONFIG_INET=n
Date: Fri, 18 Dec 2026 07:52:28 -0500
Message-ID: <2026-12-17-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
References: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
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

> [PATCH stable 6.18 0/2] tcp: fix __reqsk_free link failure with CONFIG_INET=n

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha
