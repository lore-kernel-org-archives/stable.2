Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535914;
	b=tDu/+G+pJgxPWAZvCfuW8aChWWqH1v7byHCYMj5wY4Wm5YFV74bPYPwlg7TGw2JjoUrj
	 z3MJosXBY9nc5TIeE1Hp/v+sb1SEI6NUbRJSHd60o1c/DX4vFsBW7nxXut8hb+CwMJaBE
	 o/RIfL2eEHWCaZPZDWwLvS1I6yd8uq1ulSmpfuPI1wA6ABBRxCkiL+PGpOIabVNDBN0Bw
	 2XUrUAgrDvu35QfivLouL4RHNIk9J9jnL2D+ie/c3nkVzkDTXJV+C3ENrcrkUkH1xtykG
	 GAAq5ptlejvR4+ARy8U7TZ+BCuKJRAkeR8d/wwuhvn0gPV7i604+cFGjKVueIenJOtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sr+X60CFFgSPCJKNPm1Et+UKJNX/ECxPjYoJHeXI3KY=;
	b=JyvAWX0bVa2NMAIQ4mJcwiwb6U8X51j2CuoZGYoRqVYh3GQypi64f7m5yo3cgzo7yTEO
	 ny2NnqCqRvImOL+s/JZ3rZMB6iWqaETnIEbtXP4jbxfKjzKLy/zShDDd3SOJ6LrX0dQac
	 w97LB1s3eI1Ug2Qhrdw7YrJ2YvuBwCNvCMbGJ5B18dm3We5q1s9rBKwQS0c+BGmRjv/a0
	 CI86fS73BdcO9CDzCVNdT9k9MUfsKVsdOZx+CrL85cVT2DaaAM+fyzM2WG5dM0t5kjFru
	 rz9i/bZvu8obuk44oQaVmQaTpN5mDGmvv7bGy/CIjRpI64zQWbcQV0byvzJEvM6iOFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXmEaO1R;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C6A606A33A
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 05:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C6A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXmEaO1R
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so3024509c88.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 21:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535913; x=1797140713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sr+X60CFFgSPCJKNPm1Et+UKJNX/ECxPjYoJHeXI3KY=;
        b=QXmEaO1R+H5+XRsy4y06Ok6/vz7RPBshHfc2KxUsUpNESZJ61bgRvYq+9+xYkRxQ5+
         6l5mEymH1vVe/KWeAw3+B5UicJlisv+adOdcqKjr3qMUs2gdH1pG1csAdP/feqJDP4Is
         x5TYg6F0FZ0lvA/TnKbL5E7vlZ0ylgSiyuNPHL3fe3YC/lx2Gf23NE1Jsd8uPH6tQBIt
         7axw3+asWXDxTfyh3fsKwQoK8PdeFCGFCsN+Yt0DeFhlWf4vg0Ng8xgnFbznKWzRvYeI
         sagWhFgGsKzUQ8qWFsJ7+wWbw2kZfuOZHUpP3Zp0aLHOQwgRhiLvX7ODBKmzBGqduxYo
         SqSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535913; x=1797140713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sr+X60CFFgSPCJKNPm1Et+UKJNX/ECxPjYoJHeXI3KY=;
        b=fYcjsuSMZro+sVTMGWTq7BFmiit7ZsahRw9b/mHWbkTn52sLtaZ282D79TX0TG1rIf
         Z6XZjC/iF0pyHGlp6OiySyXucg7CXqpNqBzquDIV87iC2idaeXXQIaw9ZoYzTwG6oQkm
         xlKV4tqXc73tpTN2UHDkLC5Nk/OIKe2uFtW8A++7jU1asjI8aq3D2ibuJsCp3PRd6Oav
         u82HgWPZaReJ36ZIb/9qfunEk4raIIxi2IW30Sjj7w61p6Tbjy6Rrxugawh1/SOAM7gh
         CUqXZ6Tcr9EwpT7Plt4siG9ah2psIDBcbix2mIx8z4JRVl7bjXBYwaaFndhz2m7aUyfm
         CSpg==
X-Forwarded-Encrypted: i=1; AL+hErH4Kn2qW/061krTTdojAvHq6xsbRKYuOoQTi5+msta5N1UPIaDPD/TPXWy+EvGbc0godKU36n0=@vger.kernel.org
X-Gm-Message-State: APuU4Z824K1nMJ0JV4hz0KcA1W4tkaW6vZ3u8fqd286Y7+DDLqhSwhuG
	BGNoYeD0x3HOxwYVfeldNhU9Ooc5hFGZTVhFwFMPzeAGzWBkuGvGGHyd
X-Gm-Gg: AZFdTZdTCxTdaxlNtmeoeTWhODWAu/HhzsttIVnimDUYwns5r9rKh1TBuVSBoqOvgp3
	5J30bofHlrZjRrkXmWzwFzQTjNcp5ay1pWIGChZcD95D9AqIP2eMCqHCbzsO1eyVlSn+cmosFCy
	GphgnhAxMjmeTEE69drrmsZHccfb0uWcmZL2aAGghFjy8rYjBHYmvX7lu+wHW+tgFu+7dKe87Ul
	V+WeXVNRpkEd9Mhv25eayvGOJhnpp9rYYDKUj1vME31a6XxnidvVz+2UL/+gnxLx8zSNYIfpXYH
	iaab/GI1Ncxe3mdYuJMdJzH6znFXtERdo4OVBeAIezmPjVWa3jVVs5c3B3HiQjtZ15K6JeRJ/2K
	iKUF2bSe17OQxu6IiCKLc9LO3ObN3hIHqPqdz+TR/dGekCX9nNKJ+EccsL37q6qNjaH25veBHJw
	b2HRpfoGRNms5HCMRNbJvx1lIkDrf0aXUtxU65wa6dw8UWE8V6lHgbYw1MAY5jPo3c60/xTdrS6
	AAk3WljBUlO7I88zsjjlMoMLbSlBsICP9qAuJITsk5Ibi5nQxKmsq0DQJgUcVpMlnBlZsD58JPT
	fIfsJoKev47xWyOp7MQo46XficDwFXuUuTLLUiWu0TR2s3bYbK59dTD0mFZnEjogVQNYkPSvjUo
	wWZDT6wVs7lpU
X-Received: by 2002:a05:701a:cc82:20b0:151:6e80:baa9 with SMTP id a92af1059eb24-1b5d70c4fc1mr6101643c88.12.1796535912972;
        Sat, 05 Dec 2026 21:45:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm23377865c88.14.2026.12.05.21.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:45:12 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konstantin Sinyuk <ksinyuk@kernel.org>,
	Koby Elbaz <elbaz.koby@gmail.com>,
	Oded Gabbay <ogabbay@kernel.org>,
	stable@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: Fix timestamp record release on reset
Date: Sat,  5 Dec 2026 21:44:54 -0800
Message-Id: <20261206054454.2995902-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <2026120513-showman-humbling-e729@gregkh>
References: <20261205063651.2523441-1-praneethb2002@gmail.com> <2026120513-showman-humbling-e729@gregkh>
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

On Sat, Dec 05, 2026 at 09:25:24PM +0900, Greg KH wrote:
> Then take the time to do this properly, i.e. do one patch, that you have
> tested on real hardware, and get accepted, before attempting to send out
> any more.

Understood. Please do not apply this patch, or the v2 I sent earlier
today.

I will not send more until one patch, tested on real hardware, is
accepted.
