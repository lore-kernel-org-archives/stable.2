Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416455;
	b=BE8Yrya6fL3Rqz6v3phoamaCFWHr8/RqK1VMFsCWeA2ZrlW0+Xb0jALukdnV0Vq0/2rA
	 TWGVqh530OlGXcGMoQcf4JPZndliN81OQY0DK5t3LihOk3fC3yoEVX6tH2ObXM7sVwxfG
	 0653Qs09oT6I8GA7egTIwIsMx9/d72GcumsBlbzjtBuspDbxw03JmAppjr/MAO4dd3AIO
	 e5YopwVBxJp6Tnb2MHo3aLvJHAlv7VfjtPPce56FLvG3qhdMTl+eQTTBk99GWLY11XwP+
	 hG15Hc8VBo6UZqSEQZucw/9PvCyIUImh0AvZ7n5Guqq2iHYytpT0N9PA2FpaaFwwL6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416455;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X843sz6rJqFQJ8SVst8ZKbswVnUAU2mF7LnqGsAEQNk=;
	b=lzoPi+FGlDbJjCsXrwOS1aXqcWg0uwrm86P/W5siCFOIDsJkvsIIPJK6aKM7dd5+Fwk+
	 WGtJ8z9CaQwE47FXvmvPPcKaET7+UW1W3gr5Poh8HuCd2piwYgpZ34GTHit7pOao6+DgR
	 1PR/yhHlIU+uE8QeWJeqMthmIfPkdnhz1zdNz8wTX50zN9FLVhO2Rwdm+1HKbCQyl00IZ
	 MXwnGqeK5sCDCEZMprSS7kM8Y9nq5NhgAO3doHJtrv4U3N0YQQAw6GS5/c16u5Er2vmU+
	 H3xj+CRt76kyQQ/q1zfmn2LtxqHn9DIJbB+inL4bEm/F9U1Q/lksrnt2eFMhTATSExg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsszatWU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BD7606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 20:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsszatWU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 206351F00A11
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 20:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416455;
	bh=X843sz6rJqFQJ8SVst8ZKbswVnUAU2mF7LnqGsAEQNk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UsszatWU00q46qPazA2UYWEosDInMPov3e96JziDE8TIeUu1dX4E7mx0wq5jm+kae
	 G2fScj4iP5vBu0zLtT3uUElub/KIHu8fzdEZ82ej9keimGZ8hNSqpP6Thbqr6UzM1l
	 sNuxdlZRgodp23CRpSkX9yooBCBuLYOXBwcRhEOUR9UufGtKNkI41G/LYkBGJ+R9TW
	 ifaO5qMspcCR/olYeeFK/gsGXRSqgoOLWbLh0UpRXQMkAHf5JBN8DYQ8a3MBZEgSA5
	 cboaqS7qB1oTyM6qlaLaVPraSa+9m0SXIpOrCfz4JXtLk2lWXyGazXcvAuWJLPWPEG
	 pxRfHcyMJfyfA==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso1360397e87.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 12:34:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG+gRAbiILENGlmwDUKtDnYNtT+8fP32bfWb4MrtQGFKBkEY2BE5TwBISIJeTLc8CvUSZwzPa0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FQDpIlNCxpootajXNqZuJs7gWX4VX87SpaQafz2VrfDOChZHr
	EwXy4V7mpBXJ/EcEsy0QbEySlfQoxrwKcGUtAMTGgBETdLN5ZTQRXtDJ1p/rfR0pXn1svXj5VJV
	efdUI+KlmgCXlfex/KkW91hQKd+1Wx5I=
X-Received: by 2002:a05:6512:1589:b0:5bf:f40e:b54 with SMTP id
 2adb3069b0e04-5c3861994d8mr765434e87.56.1796416453628; Fri, 04 Dec 2026
 12:34:13 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-9-lee@kernel.org>
In-Reply-To: <20261203195529.3063246-9-lee@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:34:01 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jz9ZehW9n6=x+7bY5bMuYU6iKa4uk5AwjBcqL0Q-odPg@mail.gmail.com>
X-Gm-Features: Aa3M54pcG3iBmgjDV1MDryF1v6UuuY-QurgnTJhddsv0fud8vsmcTApyNkbJizk
Message-ID: <CAJZ5v0jz9ZehW9n6=x+7bY5bMuYU6iKa4uk5AwjBcqL0Q-odPg@mail.gmail.com>
Subject: Re: [PATCH 08/10] tools/thermal/tmon: Open log file with O_NOFOLLOW
 before validating and truncating
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jacob Pan <jacob.jun.pan@linux.intel.com>, Neil Horman <nhorman@tuxdriver.com>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:56=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> prepare_logging() opens /var/tmp/tmon.log with fopen(..., "w+") before
> checking lstat() for symlinks or ownership.  Because tmon runs as root
> and fopen("w+") follows symlinks and immediately truncates the target,
> a local attacker can clobber arbitrary files via a symlink in /var/tmp.
>
> Open the log file with open(..., O_RDWR | O_CREAT | O_NOFOLLOW |
> O_CLOEXEC, 0600) without O_TRUNC, validate that the opened descriptor
> refers to a regular file owned by the current user via fstat(), and
> only then call ftruncate() and fdopen().
>
> Fixes: 951fda3d8c64 ("tmon: Check log file for common secuirty issues")
> Closes: https://sashiko.dev/#/bug/linux-d4578ca3-42ad-4e17-b59d-fc6d213bd=
412
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  tools/thermal/tmon/tmon.c | 36 ++++++++++++++++++++++++------------
>  1 file changed, 24 insertions(+), 12 deletions(-)
>
> diff --git a/tools/thermal/tmon/tmon.c b/tools/thermal/tmon/tmon.c
> index 70a2ec50a461..701163b4a08a 100644
> --- a/tools/thermal/tmon/tmon.c
> +++ b/tools/thermal/tmon/tmon.c
> @@ -8,6 +8,7 @@
>   */
>
>  #include <getopt.h>
> +#include <fcntl.h>
>  #include <unistd.h>
>  #include <stdio.h>
>  #include <stdlib.h>
> @@ -130,37 +131,48 @@ static void start_syslog(void)
>
>  static void prepare_logging(void)
>  {
> -       int i;
> +       int i, fd;
>         struct stat logstat;
>
>         if (!logging)
>                 return;
>         /* open local data log file */
> -       tmon_log =3D fopen(TMON_LOG_FILE, "w+");
> -       if (!tmon_log) {
> +       fd =3D open(TMON_LOG_FILE, O_RDWR | O_CREAT | O_NOFOLLOW | O_CLOE=
XEC,
> +                 0600);
> +       if (fd < 0) {
>                 syslog(LOG_ERR, "failed to open log file %s\n", TMON_LOG_=
FILE);
>                 return;
>         }
>
> -       if (lstat(TMON_LOG_FILE, &logstat) < 0) {
> +       if (fstat(fd, &logstat) < 0) {
>                 syslog(LOG_ERR, "Unable to stat log file %s\n", TMON_LOG_=
FILE);
> -               fclose(tmon_log);
> -               tmon_log =3D NULL;
> +               close(fd);
>                 return;
>         }
>
>         /* The log file must be a regular file owned by us */
> -       if (S_ISLNK(logstat.st_mode)) {
> -               syslog(LOG_ERR, "Log file is a symlink.  Will not log\n")=
;
> -               fclose(tmon_log);
> -               tmon_log =3D NULL;
> +       if (!S_ISREG(logstat.st_mode)) {
> +               syslog(LOG_ERR, "Log file is not a regular file.  Will no=
t log\n");
> +               close(fd);
>                 return;
>         }
>
>         if (logstat.st_uid !=3D getuid()) {
>                 syslog(LOG_ERR, "We don't own the log file.  Not logging\=
n");
> -               fclose(tmon_log);
> -               tmon_log =3D NULL;
> +               close(fd);
> +               return;
> +       }
> +
> +       if (ftruncate(fd, 0) < 0) {
> +               syslog(LOG_ERR, "Unable to truncate log file %s\n", TMON_=
LOG_FILE);
> +               close(fd);
> +               return;
> +       }
> +
> +       tmon_log =3D fdopen(fd, "w+");
> +       if (!tmon_log) {
> +               syslog(LOG_ERR, "failed to open log file %s\n", TMON_LOG_=
FILE);
> +               close(fd);
>                 return;
>         }
>
> --

Applied as 7.4-rc material, thanks!
