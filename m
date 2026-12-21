Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839580;
	b=2CLQHJStL9rF5vegrozDuNyRk0S3lwLo+dCmQaPjgKhNtigVfW1rK+IlenmBAstV5CqS
	 rH1me1tlru9mezCzT3NLNtnMj2EVgCmAtEFkhUXO212ILEkm3an2kft2u0Bl1YoIO3BbQ
	 0yGNyNaFK5J8H8HdeoKq5JFsFHgKamOkYO+brWU9uNZRYSV4YAsxO07vKnTyT/MKcsDok
	 bgY9C5jri/O5Xd0Lxj/Irx0Sb05mBfAwKdcxQhqYkJOJ+y5KLSRt7NbAcurNpPB/pBWvP
	 AfYQXoI9wYoev1+b2HAP9/6leUlqo8hCURyvftdu+9wGygC8VRaCoLwubIWrOLoGX5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pOCvq6IfdpeQeAxgAXVnUXaeAE4pCilHtAyIbgNh+IQ=;
	b=rIAezSE5ZVxPqsOKqJ1bT2MNncKEtgaKPofWOORRISeejyWRfFwGhFQgS5OhEWCbH3EK
	 nCDhE1M/W9xr0baThRyhmiTjvHiHYF25QSRCYxJ2MmmgewT36CZgQb1uoJ0+3//MUEbRo
	 mvhNzKzkBKT64x8QCzUselZu40pyVr5TJCxp/ruJAg7pCtEWcbrjAArYv4UpjWoDVd7M+
	 WREJHUCc268lDY4HL3HjKiwAuEa9uwPwa6sr9bX0nbQueiGrRBuSVdKWF5jiC2f+PzSU1
	 kedOajRS46ra/UmGcFTgygvL/V7RMy4JRe11Y6SMtTs4Ru8/KMLo+fe1SGD8D/TaW0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GHPcq29h;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC956072725
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC956072725
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GHPcq29h
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efb90d8790so458325f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839579; x=1798444379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOCvq6IfdpeQeAxgAXVnUXaeAE4pCilHtAyIbgNh+IQ=;
        b=GHPcq29hl7cMfZJ/URTGzWs1m/RJRuntPij9C69CSN/3QzmfSn59LzRVg4efD2OlzP
         KQk1yIPcHoZJ6iH8rfMZf+pmrFwk1DZfNsdV692L7C6ivZg5yv4pPlaqEXja8hYdBhN3
         H6k8srgvuvzju3o05HkmjjNQwenv16ayiW6FCJdH4Gq6W36/ykz195zL0XbXjWRURpDC
         ZWD4mik83ALycRdEXqnmten+Kwc0h3py1fnUsNorcJXTil+bUwbC43Jye+DaTbKiCoXB
         YUEZcC9T4/iI9fifQ60fWher7aESk1evbX7h19Ypcns+/dDrdYbHiHnuRf7poO0flfQY
         SCsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839579; x=1798444379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOCvq6IfdpeQeAxgAXVnUXaeAE4pCilHtAyIbgNh+IQ=;
        b=cJIKPl98GNGTCUV0Veo6e26C4rkrVvAx1asc5spi3HSmL9yOY69hp9E3gsLsBhRC9I
         hPQWdsYDEzMYR7EPPVnuN1iqRrt/o5rE4Gfl5gnu+VEyPZ6uUWMAAKrayo+cCqFoTytx
         D84/ZqH8IYKC80zy/AQbjrIz31ttbxugq9Fz1vHRtRjDh7DFPmACJ554b7h5GmBqrIYT
         tgXmSEHFNbSbQH7ACUdWWkatWqWIx0IK82/jU/6CIUvcL6AYYuwMYaL8uKXo0QbffGRs
         GSP0ZnThp3BdVK0dQqKzovg50YuMKYgbjMvDOn4JYgyPFIyJm4/Ahl0+FUA7nxgX/t63
         NrvQ==
X-Forwarded-Encrypted: i=1; AL+hErFa7UkNEY6wyoDcM0UarXvxBNi3xgLpvJkASI1RZbi5u6gVgFz07HUfeQ9wdzh7S4L3/grqUDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAozk2b6TsDiUHWBB+iDq0FzfyKLmToJDPIJf1LA5BmGsaCHzQ
	wfqnaBzi9DYmx4a3neJBdHvrbQCKpr2qWoDp+s4zdjG8vApOn8ATLDvumTzPUDRRHcw=
X-Gm-Gg: AZFdTZexpyIWOvzvteoynwqgVJvZNn0XAu9kQEyiwxcKbhDnV/r1BszZl6uADuKP5U9
	y/G9BZ63Npy0UTKG54zMoHy5yPp9eatY9nZLAHuZ6OyyZumMbCLbDmoUz8pFEw/hQpDByDqbfVs
	ewGyHjutUzVAC7hodW3xYlLUOH7mBZGRFQfNSAE7h1zXDrFD09SD1METdVrHFCsbMt5rDtd4WoI
	5K/e6qceiXkpN8oUBF+swYAHJsePZ2fNnUmynqZCvobjulBXejVKwY+aGnkHubGHQ77QfGta/T6
	i66pah07a3IzR1qlxqvS/CtherCKo5+WHEmf3CWYLf9RhO8w9fDMb8IdkH44dlA+77XrurrnhhH
	ixWouaZtmvQ5UTOAsW2/xPfVOG6bIsYVygtVP2ZC5vMaUEKrquOqPYEakqLU/gbq7DHGH/bk3WU
	uTs83GX7DJf4XkLKKKt40k+dL5ogaVVjqUKYWP0j6ReP3PTDSsumHU+WFpSqHZ0ThuFxQ8O7DDZ
	mlHdbITrfJy4CqBkWVzqemtxNy19szpQ5wdEVgjtHuC34+FGML9CZ9evyLicGqZVwGb4iFSsJVH
	zenhoHlmZJdSxuBcBCUFBYUakD/ooT0KuBNiEEe+Izgy2/Vym0+jHnFFTGaXCQGNEifJirszsz+
	PyNm4UBa7vzHa9tp4mLzIGR2Kiifiz57bI/S1/J+lv+1aW3TCtg==
X-Received: by 2002:a05:6000:290b:b0:4ef:df90:e877 with SMTP id ffacd0b85a97d-4efdf90e9d2mr1919500f8f.26.1797839578889;
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 47/64] ceph: fail async unlinks that get -EJUKEBOX after the submission
Date: Mon, 21 Dec 2026 08:51:52 +0100
Message-ID: <20261221075220.308494-48-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_async_unlink_cb() skips a request that completed with -EJUKEBOX,
as ceph_unlink() resubmits it synchronously.  But __do_request() also
fails an async request with -EJUKEBOX if it is forwarded or kicked to
an MDS that is not active or whose session is not open.  Then nobody
resubmits it: ceph_unlink() has already returned success and deleted
the dentry, but the MDS may never unlink the file, and no error is
recorded.

Skip the request only if it was never sent, and fail the unlink with
-EIO otherwise.

Fixes: 2ccb45462aea ("ceph: perform asynchronous unlink if we have sufficient caps")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/dir.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index d7cf21623d8b..9b36b67fedd8 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1297,8 +1297,13 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
 
 	synchronize_rcu();
 
-	if (result == -EJUKEBOX)
-		goto out;
+	if (result == -EJUKEBOX) {
+		/* never sent: ceph_unlink() resubmits it */
+		if (!req->r_request)
+			goto out;
+		/* the MDS changed after the submission, nobody resubmits */
+		result = -EIO;
+	}
 
 	/* If op failed, mark everyone involved for errors */
 	if (result) {
-- 
2.53.0

