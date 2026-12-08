Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764496;
	b=xLUEPxXys1IMRdwps9BteldmDZ0FcKYJy4XplD5ol3yAVy9d/rBigF5fFbgQWyGfru4U
	 GFXctfL58Z4MjIqejy155kW5j3A7xR0eOBrwYJy97IsfMlKFxLPAfHCR7eCJQKBvqf5C/
	 aEg//0V9mfEcxadiP2r9/2hE0GaA2n/vfJXm2JW48X570ACnGgGwDA/K2onv+nd4oig5G
	 ZPKOI4f19llfJMig+xoqO8x+KERe8XI8rIbiT4UXZL/PSl2ZAshUYLnI6PPwPn2ASXQ7H
	 qC2/IA6uuLAwrl/2O60XlnHySd44WL/J2xeLJp23rVY0xqGY5Z7x0S7DQsOWDBqEbpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764496;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F9MVv7gP+NRUMU2/DnjDtRLIUj+kfUh/P/YUYln6IpI=;
	b=5TxoE0ztE1D5s6tssSnO9hclB/+SHhdANNgkc1x0H1O3Q0yQwO/IqfCpTf655NcoxobN
	 8+F7e3pKv5o9gbiBeQ1xEXFi+yF6Z+IBdF588umr7kBSk84i+4lLogzWr5rpOGpfeyWkD
	 mTKKsSBKgwXwerXntaquw6wxlFW5fqqhAqCK+Hajw47O5LUgkgqfFBUOKI8kO8wsCiSpL
	 pvITfTfzgO0vJq5jf6jwRjGicwe7XIuMPchzRWvVxC7Rveg6UvofwTrUQq5dlP4iSnrzf
	 mOBdLEwWxKBK9a9ACrXjaEpM3hPlIIukP6SDbn1vg4h7u5FAYY4tIF6m8ToaXFxcDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBrsHjxe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5C4606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBrsHjxe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC2BC1F0092B;
	Tue,  8 Dec 2026 21:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764495;
	bh=F9MVv7gP+NRUMU2/DnjDtRLIUj+kfUh/P/YUYln6IpI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZBrsHjxegd5kRdwmtMc0KJv8pRBfxlQ5V95IvnXUPeB1bqh62EQMwrnTJ3MVzoa07
	 uBDi0K3/uTkryfbNRFS66chRy682iZJ8giDrpuGKau8esPZC3a66vOapgPOtJDoQth
	 B+7Sli1mlvrWdIFgKP07lZKyqnM9WSy0XO32dYOMtbagEjn2yJT5qwHDsA/NWVLZkh
	 yETlhHEkNE7ZLETWdXhCaZc16dUz9if7JzdhULXaA7IPM89UWYKt2tT7sXSxJu4wyK
	 M8MuMqm6H+GJd0rVAjlVPvuaRZOHrqmNHx91FEz4IojZFqeCO3ZhT9Opo+1Agq99ej
	 ZTV0kCSy5cVzw==
Date: Tue, 8 Dec 2026 14:14:51 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Vineet Gupta <vineet.gupta@linux.dev>,
	Borislav Petkov <bp@alien8.de>,
	Nick Desaulniers <ndesaulniers@google.com>
Subject: Re: [PATCH 6.6.y] kbuild: move gcc's -Wconstant-logical-operand to
 W=2
Message-ID: <20261208211451.GC3637963@ax162>
References: <2026120836-proofs-spinout-08e9@gregkh>
 <20261208193333.3545375-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="b+1AAN65xF3GiZjS"
Content-Disposition: inline
In-Reply-To: <20261208193333.3545375-1-sashal@kernel.org>

--b+1AAN65xF3GiZjS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Sasha,

On Tue, Dec 08, 2026 at 02:34:00PM -0500, Sasha Levin wrote:
> diff --git a/scripts/Makefile.extrawarn b/scripts/Makefile.extrawarn
> index 570f64e2ddf10..32cc196356349 100644
> --- a/scripts/Makefile.extrawarn
> +++ b/scripts/Makefile.extrawarn
> @@ -194,6 +194,7 @@ ifdef CONFIG_CC_IS_CLANG
>  KBUILD_CFLAGS += -Wno-initializer-overrides
>  else
>  KBUILD_CFLAGS += -Wno-maybe-uninitialized
> +KBUILD_CFLAGS += $(call cc-option, -Wno-constant-logical-operand)

I think this needs to be cc-disable-warning like the 6.1 backport or
commit 550ccb178de2 ("Make 'cc-option' work correctly for the -Wno-xyzzy
pattern") needs to come along. The latter is probably the better option
longerm because this will be a subtle issue for backports for some time.
I only see 550ccb178de2 in 6.12 (it first appeared in 6.16). I've
attached a backport of 550ccb178de2 for 6.6 and 6.1 that works for me.

-- 
Cheers,
Nathan

--b+1AAN65xF3GiZjS
Content-Type: application/mbox
Content-Disposition: attachment; filename=550ccb178de2.mbox
Content-Transfer-Encoding: quoted-printable

=46rom b813733faf1aa092b42314baf08479ae797def58 Mon Sep 17 00:00:00 2001=0A=
=46rom: Masahiro Yamada <masahiroy@kernel.org>=0ADate: Wed, 9 Oct 2024 19:2=
7:37 +0900=0ASubject: [PATCH 6.6 and older 1/2] kbuild: refactor cc-option-=
yn,=0A cc-disable-warning, rust-option-yn macros=0A=0Acommit b55da84759c8c2=
1ec0c7441c519fc1d07dc4c65c upstream.=0A=0Acc-option-yn and cc-disable-warni=
ng duplicate the compile command seen=0Aa few lines above. These can be def=
ined based on cc-option.=0A=0AI also refactored rustc-option-yn in the same=
 way, although there are=0Acurrently no users of it.=0A=0ASigned-off-by: Ma=
sahiro Yamada <masahiroy@kernel.org>=0AReviewed-by: Alice Ryhl <aliceryhl@g=
oogle.com>=0AReviewed-by: Nathan Chancellor <nathan@kernel.org>=0ALink: htt=
ps://lore.kernel.org/r/20241009102821.2675718-1-masahiroy@kernel.org=0ASign=
ed-off-by: Miguel Ojeda <ojeda@kernel.org>=0A[nathan: Drop rust-option-yn h=
unk, it does not exist in this tree]=0ASigned-off-by: Nathan Chancellor <na=
than@kernel.org>=0A---=0A scripts/Makefile.compiler | 6 ++----=0A 1 file ch=
anged, 2 insertions(+), 4 deletions(-)=0A=0Adiff --git a/scripts/Makefile.c=
ompiler b/scripts/Makefile.compiler=0Aindex 92be0c9a13ee..2d40a7b3cf10 1006=
44=0A--- a/scripts/Makefile.compiler=0A+++ b/scripts/Makefile.compiler=0A@@=
 -53,13 +53,11 @@ cc-option =3D $(call __cc-option, $(CC),\=0A =0A # cc-opt=
ion-yn=0A # Usage: flag :=3D $(call cc-option-yn,-march=3Dwinchip-c6)=0A-cc=
-option-yn =3D $(call try-run,\=0A-	$(CC) -Werror $(KBUILD_CPPFLAGS) $(KBUI=
LD_CFLAGS) $(1) -c -x c /dev/null -o "$$TMP",y,n)=0A+cc-option-yn =3D $(if =
$(call cc-option,$1),y,n)=0A =0A # cc-disable-warning=0A # Usage: cflags-y =
+=3D $(call cc-disable-warning,unused-but-set-variable)=0A-cc-disable-warni=
ng =3D $(call try-run,\=0A-	$(CC) -Werror $(KBUILD_CPPFLAGS) $(KBUILD_CFLAG=
S) -W$(strip $(1)) -c -x c /dev/null -o "$$TMP",-Wno-$(strip $(1)))=0A+cc-d=
isable-warning =3D $(if $(call cc-option,-W$(strip $1)),-Wno-$(strip $1))=
=0A =0A # gcc-min-version=0A # Usage: cflags-$(call gcc-min-version, 70100)=
 +=3D -foo=0A=0Abase-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c=0A-- =
=0A2.56.1=0A=0A=0AFrom 9f1ced77b9a55ff941770843aff06b0fd96cc48c Mon Sep 17 =
00:00:00 2001=0AFrom: Linus Torvalds <torvalds@linux-foundation.org>=0ADate=
: Tue, 27 May 2025 14:35:51 -0700=0ASubject: [PATCH 6.6 and older 2/2] Make=
 'cc-option' work correctly for the=0A -Wno-xyzzy pattern=0AMIME-Version: 1=
=2E0=0AContent-Type: text/plain; charset=3DUTF-8=0AContent-Transfer-Encodin=
g: 8bit=0A=0Acommit 550ccb178de2f379f5e1a1833dd6f4bdafef4b68 upstream.=0A=
=0AThis is the follow-up to commit a79be02bba5c ("Fix mis-uses of=0A'cc-opt=
ion' for warning disablement") where I mentioned that the best=0Afix would =
be to just make 'cc-option' a bit smarter, and work for all=0Acompiler opti=
ons, including the '-Wno-xyzzy' pattern that it used to=0Aaccept unknown op=
tions for.=0A=0AIt turns out that fixing cc-option is pretty straightforwar=
d: just=0Arewrite any '-Wno-xyzzy' option pattern to use '-Wxyzzy' instead =
for=0Atesting.=0A=0AThat makes the whole artificial distinction between 'cc=
-option' and=0A'cc-disable-warning' go away, and we can happily forget abou=
t the odd=0Abuild rule that you have to treat compiler options that disable=
 warnings=0Aspecially.=0A=0AThe 'cc-disable-warning' helper remains as a ba=
ckwards compatibility=0Asyntax for now, but is implemented in terms of the =
new and improved=0Acc-option.=0A=0AAcked-by: Masahiro Yamada <masahiroy@ker=
nel.org>=0ACc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>=0ACc: Arnd B=
ergmann <arnd@arndb.de>=0ACc: Stephen Rothwell <sfr@canb.auug.org.au>=0ACc:=
 Thomas Wei=C3=9Fschuh <linux@weissschuh.net>=0ACc: Nathan Chancellor <nath=
an@kernel.org>=0ASigned-off-by: Linus Torvalds <torvalds@linux-foundation.o=
rg>=0ASigned-off-by: Nathan Chancellor <nathan@kernel.org>=0A---=0A scripts=
/Makefile.compiler | 4 ++--=0A 1 file changed, 2 insertions(+), 2 deletions=
(-)=0A=0Adiff --git a/scripts/Makefile.compiler b/scripts/Makefile.compiler=
=0Aindex 2d40a7b3cf10..e0685c025b75 100644=0A--- a/scripts/Makefile.compile=
r=0A+++ b/scripts/Makefile.compiler=0A@@ -43,7 +43,7 @@ as-instr =3D $(call=
 try-run,\=0A # __cc-option=0A # Usage: MY_CFLAGS +=3D $(call __cc-option,$=
(CC),$(MY_CFLAGS),-march=3Dwinchip-c6,-march=3Di586)=0A __cc-option =3D $(c=
all try-run,\=0A-	$(1) -Werror $(2) $(3) -c -x c /dev/null -o "$$TMP",$(3),=
$(4))=0A+	$(1) -Werror $(2) $(3:-Wno-%=3D-W%) -c -x c /dev/null -o "$$TMP",=
$(3),$(4))=0A =0A # cc-option=0A # Usage: cflags-y +=3D $(call cc-option,-m=
arch=3Dwinchip-c6,-march=3Di586)=0A@@ -57,7 +57,7 @@ cc-option-yn =3D $(if =
$(call cc-option,$1),y,n)=0A =0A # cc-disable-warning=0A # Usage: cflags-y =
+=3D $(call cc-disable-warning,unused-but-set-variable)=0A-cc-disable-warni=
ng =3D $(if $(call cc-option,-W$(strip $1)),-Wno-$(strip $1))=0A+cc-disable=
-warning =3D $(call cc-option,-Wno-$(strip $1))=0A =0A # gcc-min-version=0A=
 # Usage: cflags-$(call gcc-min-version, 70100) +=3D -foo=0A-- =0A2.56.1=0A=
=0A
--b+1AAN65xF3GiZjS--
