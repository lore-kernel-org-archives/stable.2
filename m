Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194814;
	b=OZIQEthp8mWYBwf2c4wFECdShkNIssSelRo6tVlIcMvCToInkrtMONsQdPX/SHXFb8/9
	 5yk1UJ0Z6xFIlaOZwwtDmBfpuZ07QJJL5fD/G+mf8gpynkFeJWGUMDGPk1IBW/d5FHHpm
	 SQcDCHDnznvRsr5zFkusdW/LQbqyRqiOjt5acp4Zzcy2LG/TDqpqZtWUu+m9nWgYrmc3J
	 RkIYIQhNbh743aQPcfEoyGtqYTaOdC6+jOYhFO2r6oZ/pexf4ZU93atVGm6JM0xRUKp7t
	 mHr6Zoh1dI7rCIAIDcRG3COS2gfPa6msFj+jaUAJAuQJTfJwyrKrf+uuC8yRft1e23Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
	b=Sv4z8i3QF9EX7lfzvOKCk4fWccsTatxgfnyhS7NEd7EU/12z2PGlUSOnW4i+s2PFnHD9
	 3NpXCUkSJ4rSC1yPy1Nly5x6iIcgca6oYo/fOIRW40nFdKOa46xwELo7KR2xN8O9Z/5uC
	 3P/B2gSXb0xH+83xUJtUDad28/1JsBlWpLiwgH4Dsf02xuHfG/nfqQ+uiS2DwrEwLDgXX
	 PbAPwSEwITI/iuijx0lGdULFtjw9xd3OU46YImKXXq+EKqvPjdwiEFjAMb+W8kKD8voal
	 dn/uPHmK9AQ0/b1WOsf2VIxb48Ml4Czwh5HeIVzdJys3DlUhElSg61aIF91eFWRocFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hP7yLQDj;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782B5606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 07:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782B5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hP7yLQDj
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3861d608cdcso1734754eec.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 23:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796194813; x=1796799613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
        b=hP7yLQDjPiRlslOvVBaA6w8sDDOYLopmHi+6oadlgboSByDMvPRISs2BCRDJPXeh3Q
         2PaMDlnqt4mSFfK/4DNDgtKlU+wjrGrc0zmg4O00jXU6j5DC0vlYKtYZD59PC/zKs24v
         wkzE3utUY8HV4zW9k6XYKk7nKMBAT1/w3AaWT5tqrgUAhaeoa/AqM1hwwGh2GDTDGioV
         JdqPAf81Mv8TIQTOvXMGsWQqMLHRxyBWdaeWLQRPo/5j1tTW9JrTnay7Zai9mhlX/AtK
         5UplO1flDBmke5QPvNKFn/t58O1gvVouhliPdJrr8VXyiLkI8tgtvg53+NmqYFiLVngt
         KbqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194813; x=1796799613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
        b=11IICkD/qXK28qj9c5wxdz65dzjTeb7oXaWZLNq8fcknrHbgZTWwLG6Ol8QyaYHhOA
         Gci4arr72KGd9AwcotrZs+M0nH7BkMv4vpGZXMBW+UtQ5gCXCOrVW6iF7Xu0RkEiq7Ey
         PJ5yeEiWUqQ/2Kl4XYDRrF9GZBanjzdQZJ6oKP5s0ZXcq3bVIa0wrDF2bY4/mhYjJTnO
         yM86iCmumHY5KDW49GAceWqq2Df58yww+MZEpuBCITmlUxWzfl7tIsqJHP6oHQxgXhv9
         /NgOfB6nBlEmH9jSUwZRU6/6dlp8ZU1XShBo0ZdpZ6FY5sN0TOfxJ7XbdOmvIIMoMd7o
         DEfg==
X-Forwarded-Encrypted: i=1; AL+hErGoi5p/ezz4vs84lNh+v8bnxAXpe5setf5wsxLHlBhYUQJCgshmd7OVEfnKVy/YX1Ulo4aunN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qJiWp3UCdkb9Btv1TGca2p1Sv1PfKY9Ss9hxOXK53/dQwmqwy
	x0gg3IcNOYn/c/6RVW038CzatbViKKNc7SPuKDBOmQ6lhj3J3B/yZPmCz+oN22glW/U=
X-Gm-Gg: AZFdTZdwyRW4TkPgHuufkMZUgqX5PI+2C+mRFy7kOICG1+m/CVcO3XVco8Hq12qj/Il
	NoAI8jhGSgXjXFE0ycrk4IWlFcFvmBuzGoNt7iRyjsiYiY+fj7fvwW/A6gfQVpxdArak74HeRsR
	YizzMcnudbj0gu9qIyvMIesXy+1fM5aXS/GGGnMu8ooldPKiTNb8ElqvlZeu999frYbCJxZR3AM
	h7p+Ki4beAQml1kIGpdOIKUqOPecaLMu/IDT0mxIBvapwZ9vebXKynl10oaYRJTebihqFBR4R9V
	d+8O7pYQsGu7xfSMnhZKSfHY1v4kp0EZY/XlaGvDUh5dzsIiKYoG7QbtrY13onPorYpPl/CVdum
	Z7fAPwqtspIR4MqzuUrkNN5aKq2kqVynvlrAKFKhJpZMbJh4KHTjTfx15+NYVZIv22rH8pa60vO
	cUgBDqDmgNurXrjLmMYXGQ5jAZXZJrolYt4gb4lsG8iyf2f4/FfsE1H6dpb1rXm1sA8DJmxJB2f
	YbcGFoCL6yLu4AJ4LS+YKFabkl9x+PPpe7F708jCAZ+R5V9BSuaAQ5ZWNL2xuY/Vdrr6jy8HnHg
	6uy+6/ugfvfCAPgkfC7QiTX5sxYvlRQye4E1Zl4sFUf3iZNtwSPojfKOgn4h8CvPPECOjb6+LFt
	5lUlqrLm5yBRzCn61qWFGDeA8/eWgYapZUa+zwIXmTf8YAPl5aHtwQXfFo6LU/D8IZCrby6InC2
	3qcdrJibuzibW1+eKzW8PyPZ6i7pG8uvDPyc9p3mEePgPsPsLP5H1qxxlv8TC67/Qj+PcEDFMhQ
	g==
X-Received: by 2002:a05:701b:2919:b0:1b3:a881:a67b with SMTP id a92af1059eb24-1b5568a8a08mr53238350c88.1.1796194813464;
        Tue, 01 Dec 2026 23:00:13 -0800 (PST)
Received: from cachyos-aura ([106.222.179.191])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm88070090c88.3.2026.12.01.23.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:00:12 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mario Limonciello <Mario.Limonciello@amd.com>,
	=?UTF-8?q?Francisco=20Beltr=C3=A1n=20Millal=C3=A9n?= <fbeltranmillalen@gmail.com>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
Date: Wed,  2 Dec 2026 12:30:03 +0530
Message-ID: <20261202070003.1435104-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261016214123.GA1884818@bhelgaas>
References: <20261016214123.GA1884818@bhelgaas>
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

On Fri, Oct 16, 2026 at 04:41:23PM -0500, Bjorn Helgaas wrote:
> Seems ok to me, but would be good to get Rafael's ack.

Hi Rafael,

Could you take a look when you have a moment? It still applies to
v7.4-rc5 and pci/next.

Thanks,
Navon
