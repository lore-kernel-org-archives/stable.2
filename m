Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182770;
	b=uV7FuHev3mwLjEm4leOgCt6nzQGsFZKNbsX346tSFuyuGkgz6jFxRc62DXTOXjL6Vtd+
	 3Zd4O+VGkXCmVPhPMCmLC+CM/moYrk15yb7JLd0y7KUZjqlXqGqJBx7mzBAcwkF4fH2Z7
	 kasw2OFnAtsX7B+4D+u0/uJVqY3Bs5RL/ojVpmbseER6/2iTjuwgptaL0WSX6j6tpR4NP
	 kT4tCrTbStktLhXbj3j2VG2Yj38tLxAqtYDEHzp/qvcLE16XlEYfoGRlddagIXDrpydv/
	 yvDhP7QjCKN0vYu4mqlVes07eShPAhzSNP/safWj9GWooVS+yFPqn+0awp+eaWmDyeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Oc1t0qHVt3m2nIW3G2viA+d0xeN2OsNLsPxDr5s0lpo=;
	b=KeRatVXqAAlT+zw0ou/TQgEG8JgG7dtxWEIK5TYcYuw4iIIndTY8Ai/Hd/KuiyqcgopI
	 46i9LDBUQvvkyShp8OKOLtjUm6qhX4MN7tZXSz95Xxa1oBF71bL/k5uGAHREptjlWKP2r
	 x+Ow69f+uQe0BYHyJbcvrtTVGrahlq7LTdlipcA+gjtN4DLiR39QLD9G1LUr/2Lrb6+k1
	 lqGCO2iy/XljPhpX46QAtoMKBp/36CaBKXU5xM6agmeN7i9dFByG/ahdBaBsOyFfFzn2c
	 OjS5K5XzLjlv1YIBZPbFrLNd5ATWAS5qoBDh06QogIU7IDz8JTllzDHn3gG9hV1WTPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VV5xC2mr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BA7606A329;
	Sun, 13 Dec 2026 17:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VV5xC2mr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E09DE1F01563;
	Sun, 13 Dec 2026 17:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182769;
	bh=Oc1t0qHVt3m2nIW3G2viA+d0xeN2OsNLsPxDr5s0lpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VV5xC2mr+dnuBq7jaQE01pNY5ZjXRwfDZYR9pGqi3OFhj5aacyow+6Sb2Cv/NfGzW
	 5BdESQX4phamMvO7EzVren9Be1G3q/d1ePRuioV0s5wDmTydcGwvQjQ8QPPqVG5kWR
	 iXXuzmhiaprwNHsRd5ZlvKKVrpbgR3GjPi+oy+o5cRN86r1utvUuXFWKm+PAmRmiAF
	 Zwa4c6ddHjExDywG7uQi2aViOWcAMOQ5alEy9jsyG00uiDt6Gexthpn0bXjiSReeO4
	 7UMzXa/SO68LiKwcPjGvqJAMPYOY9+9T7QZFs4RN6C7pLPldvYFMmOXAPOhOqa1QY9
	 Fq0dQRZ69n0fQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	doruk@0sec.ai,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] net: usb: ipheth: fix carrier_work UAF on disconnect
Date: Sun, 13 Dec 2026 12:25:47 -0500
Message-ID: <2026-12-13-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-iphwq-66-v1-1-d9736d638845@certik.com>
References: <20261212-iphwq-66-v1-1-d9736d638845@certik.com>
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

> commit fde39b8a521780391fb4e5bda2c0aa4928947f12 upstream.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
