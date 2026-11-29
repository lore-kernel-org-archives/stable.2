Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970291;
	b=3dWr1tK+oc3o3KwVE9CfvRNlUOUKWFQWpYOdf3Nl47dh5Le+N/7byBdEzyQm5QDV8Sw1
	 O6BGu+c4RFwNLfVKN4gN0cZdXLMfdRcRhlmca6lobJqRrymfvzCUMJWAUGafEwlS33Lvn
	 BAuqOYmLUdrmZXbJbL0lh9y5zy9MvkeRUCrvrpFBTMryjOot4yJBM6IeYTtxxDnnIj8O0
	 gFWweD5PXz6kGhAsZ1cb7FmfTcjQpTpM1cwxKIFltkqG79tA9I+YWkmlwnWv3cmNPyu48
	 vTnt1sUciNS00GCingQTzGuyjoI20rE64X13g/q+tbWKNSlLFtzyCRyjG88kv3AUW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=;
	b=wdfeRjswOttw6i7VkjxVPpYxSb0BSSemixqP0Wrhr+XEFX0nHyp/gPUlj4qak0dWgQte
	 Z3qXBIURnIvxRz6h/1NyMypdnvaVeQ4PcUob4yp6sKzTyY1so4kPy4EMyKTPE+YmAMa4G
	 ZOrpXjgagz8KkeLLMj0fz5eQFKZ8YvnsPAYa+JVFUvbtLJz/CJ2jSoXt2o9U7QlHYfp0v
	 7+2vd0wtEYDBUeiy3zqvypBFi0VmcWO6qmOuB6iCwly/PAE2KHVjzuo8Bt2ZuJEegfoj2
	 38L8K0ctPM31TDWqXm9e6rp5CsuR03uFITW9HYr6djXFl0lbPrKmFZIVC8Jc/H240UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhMXdH2z;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003F1606A32A
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 16:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003F1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhMXdH2z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so78898225e9.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 08:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970289; x=1796575089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=;
        b=IhMXdH2zmgDCASadZpBtwJnYyhuG8X2dPU/oxhX2YwZTjIaWEc7ORzWv4G5inZ6s5x
         y2wmqWCUH04EKxNVl5L12n/AAh39J5bvUpiivjhfgdEOAdhuAz3iwnc1MKwRBTgVEy7Z
         O+JPpsziiPPMGZu+tg9nIvqss7aC5lki+wO0ZuVrjo5PwHlFJ7JOhA+2lasgHzZrL9Ac
         Sncm7383squ1b+Y2r0JDNxinZasdK8rKY24asjQ/E7fAvD890tlz49Co90H9yakSMK9h
         us2a+/vrxmRpH+MCFUrrAc9cVUpU0kn56QuPvKs/vGBx9939ARG5/rBV9ZaPZrfhpxk7
         euig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970289; x=1796575089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=;
        b=RryDOGo1I4RS+f4b4GjzrJp3aQ1hyWVX/hIy4tMFcjB/mK3ivbzteIsNe3dZfx9Gcb
         TAtB0vvkp9/PNCJ2Tt3oHIVt4pYSEt6l5qWfjx6X65U8YP+HITTw+5ocfzAy1sT1eDzL
         1MlloFqJrVGSqcAdDUrIF/10yHaiW0L+W+GJdiJ8TE23qeQFhoOsuEW1+E3sxx71D+LZ
         tXZmC7nAXhsdOSIhpuyaqXUgAmMJ8myMVrbhCl0RWUzvOF22Y9FXZg8IX+wfBsQTplYG
         ZaJ14eav8UGobOAOHCv0UN4nsRSvj1WCfe1R+HMDNFEUgQzb/mu36pWjsk0zvvCpmhdw
         tu9Q==
X-Forwarded-Encrypted: i=1; AL+hErHvZ79I4zfBfuQwjAClUBNKn2kg+MFhSqxneGOr2F15dL8umTG4anQv7VXHMDYzH2qLmBkta38=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/aIbbN/INPKHmr4rjI+gxQhYIVCaK+5coPTLjugsWS4gSezc2
	dYYINVlro7YE8ju2gcXbMKzJbTARzanuq/1MyWz9yfVrk9fA9zlio/d8
X-Gm-Gg: AZFdTZcmjxJjvzDfcSta3n9kVLKjU3/jGXxV4fkU/f4VqYmrME5LZNeR29zsRIcz1um
	OdDfVNyK5gkEfIKQo1RUvhAIO1FDa5Fm4D2Mv9aQUJxxN2QDnXT0rBQ/siG5Ir2htAnMCGqcnln
	8G1rS/6dA/oID+LqC3QWs6rPbQgyH1SJ3qa4QTIeV6xbTZBnRO/T18Qc7ubk+Es/NgcUiLIwVti
	nw0buXH8WuEwKoiPKwf3Byo6M4pcga8APRHu15t/UdTm4vKxggMiItzBWkzDniv+qNtkQaOBSUH
	R128IWCVxkcByJgL7PSEe5eGU6m9oS5KooSSQKDzuExAcom86v/jZRFScw8m/BH/kAi6LzMZpQx
	P2QEvxNTjorRDdiM59Tqemtwwx1aAa+aNWA9c0qR9kbjzkorPfd2VwMZKJkO0DHT7iCQi4T1bpD
	3xU5Y+W5hyWh99YJzPa4+tiu9ZfFcT8IK2tL48gDwFWTKInr1Y7MLtxQZ4NDClwpMtUFRdiKLaP
	Bgn8YNSsPiWHofZfe0y24lfdKWVH9I/2VgJMKrNh3vK4DV/ck4t3MPTBF5JWlt0Vo+TDxOY6M28
	97YNLVgPNpet3VZhr5SdNYAKj3DwqTGid2n7BoKHEQ==
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr599783345e9.27.1795970289183;
        Sun, 29 Nov 2026 08:38:09 -0800 (PST)
Received: from localhost.localdomain ([104.28.179.233])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm900861855e9.3.2026.11.29.08.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:38:08 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Niko Mauno <niko.mauno@vaisala.com>
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	michal.simek@amd.com,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	jakub.turek@elsta.tech,
	andriy.shevchenko@linux.intel.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] serial: xilinx_uartps: fix oops when disabling RS-485
Date: Sun, 29 Nov 2026 18:37:58 +0200
Message-ID: <20261129163758.146604-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261113145000.17691-1-niko.mauno@vaisala.com>
References: <20261113145000.17691-1-niko.mauno@vaisala.com>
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

Hit the same oops on a Zynq UltraScale+ RFSoC (XCZU47DR, arm64) when
minicom opened a uartps port. With this patch on 6.18, disabling,
enabling and disabling RS-485 again with TIOCSRS485 on ttyPS1 runs
without an oops.

Tested-by: Eli Gavril <eli.gavril@gmail.com>
