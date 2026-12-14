Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264104;
	b=FLJh7f77REak1OgxSdSXx9K/m6ZZkxstd3YDkcmpRxJvqW3440OTjoY1eIkUynj+LVCp
	 WmX+9BOOVbti6Y0dQowwwsnbQmbqnk/nh8zIYqgY0sF1H6geDDN2AY1LzO/wj+dGE9R3d
	 RP/oB7k3JdlQnicKiDKEu6WlkuZ8Izhg3ARKDVe1rpG1GUwCrcneF02/XlW8FqAzfmADK
	 bbjnNywn7ruJvLfcivQ90i9P2ubZv3Pz8S7rNQDGQWW+8ioIpzm9LB8eVKHMe+gqrPVoW
	 fl3SDQ1m2EUWRM1uv/1LFjt5v9DUtCxbJF1nOeOy54lv3MphMvcNjbf0W7Elf4mbrvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264104;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=+cCtb3b1/tmPTq/Xm8592tJmSJjXW9X2EwUCw8DSAAg=;
	b=xZZ9IIJK0rg4Fw9AVlInsGDL2+cZC7t/AP+vUuH4dYFfE8wjKkQz01EvSkCTZUIwbH33
	 kztJ2cDvCER0mXwctNYwfMaIM7zzcNBFvx4+BEAip3oT2PpuRw7wv9t3npVsuPWrZ5nm1
	 naRclInyIjxlJxIMfgI5RkcyLENjNo3EdvJ3vNV1QrTzXTAIYED7DUc7ChPMYZUrWNAfz
	 3rF7/VRob69DCCYaZiXB1UcykwQZdOcB6nlxSS/PW+o62bsZUDzihwtpc30ppSYh1TjBm
	 FVPstav0Op6TvjBaNnmrfO52xcsXSZUN3A7sphGNbI09S1knNfsVHd2p6KjIQ4xfJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b="S2s4EMN/";
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFED606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDFED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=S2s4EMN/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797264101; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=+cCtb3b1/tmPTq/Xm8592tJmSJjXW9X2EwUCw8DSAAg=;
 b=S2s4EMN/NWMSl98QtW02kQOpBBFGczF7eSV9qZO1QNoOH7LbIygg0830Y7oxSMpQGoW/F
 2/VXzwhkTZKSesPLYQRQYvI1mysLUJo0+cp0AP4AbeeH1WNWr/QJzjSroE1anX17dDyZREU
 vYL/ZcHNOKPZmrdkw8KjS/uDGRjRIDFFT1mJ3GFGRxRYwyzcJ8sXUaaOkZINSQo9lMKULUM
 kMPRQObtTMpdu8t1gOpD1PVyP6YhtrZzBZCC7jKivoRcpMgrseDKkjHbEVbAjSgO8nJbgYh
 72ssam4pmPTsYQrYXcxe6brZptaCzy6y7Bc1fziZ20I3haipXE3e963TV9Yw==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd8Ua-4o5NDgrqvYM-nVpv;
	Mon, 14 Dec 2026 16:01:37 +0000
From: Yongjin Lee <contact@marulee.dev>
To: gregkh@linuxfoundation.org
Cc: stable@vger.kernel.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH 6.18.y 1/3] usb: usbip: fix integer overflow in usbip_recv_iso()
Date: Tue, 15 Dec 2026 01:01:11 +0900
Message-ID: <20261214160111.208-1-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <20261214141038.1276-2-contact@marulee.dev>
References: <20261214141038.1276-1-contact@marulee.dev> <20261214141038.1276-2-contact@marulee.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1321796m:1321796ahC1hyf:1321796saNH9ZsXw-
X-smtpcorp-track: g93q5_3b0Sml.8erleav8dmt1.ioTAXArOFiF

Hi Greg,

It looks like the Sashiko bot has found a problem in patch 1. The same
problem exists upstream as well, so please do not queue this series for
now, until it has been checked.

The same goes for the other three series (6.12.y, 6.6.y and 6.1.y):
patch 1 is identical in all four, and patch 2 does not apply without it.

(I wrote this in Korean and used an LLM to translate it.)

Thanks,
Yongjin Lee
