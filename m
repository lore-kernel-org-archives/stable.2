Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512297;
	b=Yyqumb0uIIXkMXG4YtjJtbZUEdESNykcjzsxdQLMIfoqkXPVO4+UFt7IzxNk7Y/QB0cM
	 iTlP5Gs6RpnQrpSr3bf66bzEh3UKzIdPo59od+gQKquMfDaVt6AXUB3nXUqsoZhKNj0tn
	 JKFjL9Ba5G3YZlwTafj3HvELrMq0dob+kxesmrtaj5PrFtkJTBAcx0Qz0q3t0BH8fvahv
	 B8qY1q/wyeryHRDH5kP/5BeqM3g8Hgv2owaYCCmdVIUVFhH/R0pQhdeqf5VsV0yw/GP9e
	 yBrN9k4M/0N9gh44iqFUA2T7d4nTSTJ25aXSwixEW38GRWG4Jr3VShKGkmWnPd+2VkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2qWQ7ufJ2qyTA9zdvoSO7LA6AR9KIcFWMoP2hxHKs1w=;
	b=ZIilZhv7an910f9+/R7vHK54KiE9gNiYMe+KjJfZVwFye4Qc+qQqPnxoucMu4zlIbpVe
	 Ad0kymKx4fTsTolINDODA6fwZbZvAJJxPDzWcWsu5nHa98mYLSZT6oeT/IKe9ugAIhI2o
	 K8v7DAYugjz665bdRFonmHls+b/2fRluyn65FfPBOY5AOtOAdqOZwMLDRG/voGH3PX0Jo
	 FYHVm/F/JC9Srbm8yc0EhCz/IyaI1qRHRe4Va6AdK/zV8s/6f/kS7s/vTyh2ZD6MxXyMW
	 72jUk2G9K2bFtADR3xraUMzrsPrsqLH7xJoRptZT7cJ/dW3Folzhcz5WONxLreZKtRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rz1RSGRz;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64847606A332
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64847606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rz1RSGRz
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c56ac34384bso62744066b.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512296; x=1798117096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qWQ7ufJ2qyTA9zdvoSO7LA6AR9KIcFWMoP2hxHKs1w=;
        b=rz1RSGRzXD5rwqSGjwrT0sE+Yukl8WUkeT3AI86z/LOevo20Ko7VP2HMILhT0bHxyg
         7a3hTG8aDtrGD9KQBi8zJFEzr+c0TiOjLaxizuXRTPXsVD6uplh83qx7CnhPxPuD2X2v
         +LhDqc2DKs1yyqXytBNcbhsZ3rkrK+oCQ9jn5Wl16m1CXQRQIwcYfLCjlZ2QsbGnpd1+
         Z1erN1HNF3DqtYGRoABBj38HnhWwAjb21nvo/T6ME4RsH2RPBJY9Mpvog3562XOZooD/
         Zsqi+e8Eo1dw6+ypn1BFxI9Vi7/7oW/MTajooQBGKLp3x1LlbH/HvlPuAhWo8XIrq7NL
         Y6tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512296; x=1798117096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qWQ7ufJ2qyTA9zdvoSO7LA6AR9KIcFWMoP2hxHKs1w=;
        b=kR5jgtxFe4ajjmCQv4WNa3oyDrO4CwPhIv1lcm7XiM13K6X4CjTAg47Lnqlj1KEZsa
         6ObyI+sNIShhmO73FA6E5NSoxHXH3j1U16P7YbSqtIOAPWmBMNljjNfXhXbPNDjbG1Jq
         9bZpGH18ek/sAh4iA/5S/nUa/c9TS64spY/XXwLFTY57R72Cc4b4VS6jDo9wc63KZ0UA
         YHXz4LRTGsD6+yM8vk5fctDze1YUBgl3GoC11frAlSWO4JyjoYRDDs3tV/Gv7Ee2zoFg
         4wa+g7gsHh89UTzsr5pExbn8OeFAUCkDIqrSvm4h23byv4C3NWa11qAT97hERr+b0Psh
         Z6cA==
X-Gm-Message-State: AB4q+uGH2YI7rSxf3tmHCDF3nlxDlmOS0ikSB4IK04c2yOxuMp2oHq06
	GmTBqxB75Sbrwe86nk9VXH1dFovehU9Jel/N11THAqAdjhzB/LCFzeWygkvPQ8nz
X-Gm-Gg: AZFdTZf3LOp6SiRybK4xBS0vXtLbOG/FH5PwAzBQ8U62HNm0AsawaOF3aR/mMIF+g0y
	sJd/Qnnz2Zfh49It0J50Gf99xRwKzbBPjrt1yYd5SQ4GE+EZ836BeBI2sqbkIS2BC86P58Adomg
	w4deRMt9A7iOEQrVg9UOiV+MEx/OvZIqkgNwTrjKdj8lgNj+DxfD9fTexoICoSXUN+WP/Uy6K3y
	4u18YbuAh58rUTajiiRIY5t8HqdiAF6xHMhtqwPmyqSPGrHhR0NMKYA1X6zmK4Ge2XemzFkJYlg
	cxNVN4hdAaR5YX1DWOWe7lz/dRtrBK0vMoEp0NyNP95JhhpVO473Q3IZRc6sCEee7GhU+kuZEZq
	YEjw/Xsd2SbNqO/gXmqDuLDAvytowwKLmXp+2uqADYRzTySqSFbnLyeOtoTHL4PsdAjpTvQkmck
	1Qz6V7Z5a5SbrfOYInBdVBgBzzwGhHUpYp3k9bXVu6AL1h8f9bnraQFMj7qMEyv1bQq1nWt+nYw
	iY91I3Z5n/5ML3q9ZjYRh5TCzOI/eyuN9njs3lJ9yM/7hmVugy2/GpCkoe20xw1MWp0NBvkNP4h
	ro1eWAj5xeiMQi5U1rP+7E+IrIx88BV/+4tJchCoeFP30Qw9y0Jzx9bUmSITElyPUg3paw4h7cN
	1qaKV
X-Received: by 2002:a17:906:7944:b0:c55:930d:ff34 with SMTP id a640c23a62f3a-c56a378b5cemr131030266b.44.1797512295664;
        Thu, 17 Dec 2026 04:58:15 -0800 (PST)
Received: from cherrypc.astra-monitoring.ru ([38.74.72.197])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm148434166b.51.2026.12.17.04.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:15 -0800 (PST)
From: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
To: stable@vger.kernel.org
Cc: brauner@kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 6.1.y 4/4] proc: block mounting on top of /proc/<pid>/fdinfo/*
Date: Thu, 17 Dec 2026 15:58:06 +0300
Message-ID: <20261217125806.194853-4-nazarkalashnikov0@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217125806.194853-1-nazarkalashnikov0@gmail.com>
References: <20261217125806.194853-1-nazarkalashnikov0@gmail.com>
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

From: Christian Brauner <brauner@kernel.org>

commit cf71eaa1ad18d6f6e130cda708300b587176f16f upstream.

Entries under /proc/<pid>/fdinfo/* are ephemeral and may go away before
the process dies. As such allowing them to be used as mount points
creates the ability to leak mounts that linger until the process dies
with no ability to unmount them until then. Don't allow using them as
mountpoints.

Link: https://lore.kernel.org/r/20240806-work-procfs-v1-6-fb04e1d09f0c@kernel.org
Reviewed-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
---
 fs/proc/fd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/proc/fd.c b/fs/proc/fd.c
index 671a45884304..623780449c48 100644
--- a/fs/proc/fd.c
+++ b/fs/proc/fd.c
@@ -397,8 +397,8 @@ static struct dentry *proc_fdinfo_instantiate(struct dentry *dentry,
 	inode->i_fop = &proc_fdinfo_file_operations;
 	tid_fd_update_inode(task, inode, 0);
 
-	d_set_d_op(dentry, &tid_fd_dentry_operations);
-	return d_splice_alias(inode, dentry);
+	return proc_splice_unmountable(inode, dentry,
+				       &tid_fd_dentry_operations);
 }
 
 static struct dentry *
-- 
2.43.0

