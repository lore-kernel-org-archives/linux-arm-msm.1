Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994640;
	b=eJoYsHiNsYvfxlFiNGYeKswBg0Qmm6rIL2B6NqAyAt7lbMuvHsCsmS8PXEfBerOkukcE
	 LHC/MkRvooP0sKezxUAYqsVjye43H0q/ba0v9pU/5vhkR+7zRx25E6KnwuYCTobjfEmRX
	 lzK9NjFIwgpcxtILotKCJAdb9cvnOkSjARXBmMTXfmCO1hH0QwlCaYE6HWNyN4m4HssvL
	 JCj1sX88PA/NHulO4Cw1884GBUIsr/XGokzHHPBvw+VEa5tYF498VFwSXz5DpQaIZzLV0
	 pXcd2p6N5rIY01rAw9HXBL9JR1oVnWL8aIKwMHeFgOFPw/nYCGE9QI0nQt2tc6Nirgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994640;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=25J6j5xCPTmGWU3G6y/X/t6Evc7jaFRA2NsTwLrMcQg=;
	b=XwmHqdxvuNy7QrC7/fqHHUFyRsk0QYySiap05DDAFQgIvZZZdWcQPWmDaqWx1ND9eqmB
	 OUWLov32T52qaR+olwd1GSLTYxv01PBFAv/H9Ap2lM3fTHTx2tbldIlYiJqRgvgPt9jZD
	 Kx6+qFOUU/DpQ4JSMlDTiTq3IAI+46uH8GhLJltbHNSlBHOQxaglPw/+iTh+cLsUkK3HB
	 FPZCwmXgXg8RzsDQHTV+XTAzgM+8ccw8S0Yt86tEAkjyJkNGoJ53bMpZjynswLoytnyNq
	 rhms6hZLH5XErFdGFHHc4ML0ClZ8qNnexMWOgRhRedtgv8esr3CA/Q+5jYWEk1FD9Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9HgDsmt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967B0606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9HgDsmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7481F0093B
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994640;
	bh=25J6j5xCPTmGWU3G6y/X/t6Evc7jaFRA2NsTwLrMcQg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d9HgDsmtHcGOOA88OUSxuZIrzCs2qqhdC7fHV4wRHIzROTE6+Nxpe3scaEk0dIPmS
	 dFeCX2/f+VRhJZVVGM6cE68Nfosmh7rtaFfupAUB1vH9xZXEorJfoN4T4oDv+P7Uah
	 a6mdZlKwjttckkOeuol4QaWZ/mSvQ6ilmZzPyKQq3AZ5tUvBJcUNmeUk6hjg/YLjEw
	 Rk4/cn8V9blrpddTmc7rYdorDlEBSJwStd+b8RMsgAsfqCChThaoxgticjPlFqq1tA
	 KSpCSH8O4jhdQTFCwYYYFHkNjGIkBJbLwk4p/ujTFgOZrtm2qotYM3W9Aij5SmF3i9
	 2NjXkc300bE1A==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so576482e87.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:10:40 -0800 (PST)
X-Gm-Message-State: AB4q+uEI1F15/5u+17iGKEMyAMWorMiR1Wdn3pz0JQwS/PlPex5WA1fB
	ajOJtMr91quSgzlg1AaNhgzLVJSkUkWzzNMYWxKgkx0AEPnG492u/XHN+8jxQwEKc83U13gQRYq
	IvFQidh4sC4/2gu20GNGHbmRn7DAsrdQ=
X-Received: by 2002:ac2:4bc4:0:b0:5c1:c036:642a with SMTP id
 2adb3069b0e04-5c505553683mr714918e87.33.1796994638968; Fri, 11 Dec 2026
 05:10:38 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211104002.40420-1-bartosz.golaszewski@oss.qualcomm.com>
In-Reply-To: <20261211104002.40420-1-bartosz.golaszewski@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:10:24 +0100
X-Gmail-Original-Message-ID: <CAD++jL=8jxfNgs4TXWJsW9Sm8LDEJUA3Oi_iQRAfGQzOagePJA@mail.gmail.com>
X-Gm-Features: Aa3M54oEnrVuxGUETXERMdtH5lY6z4QRDL2HMc8DEk9TV5HkuMhUGaaMgWLdu68
Message-ID: <CAD++jL=8jxfNgs4TXWJsW9Sm8LDEJUA3Oi_iQRAfGQzOagePJA@mail.gmail.com>
Subject: Re: [GIT PULL] Qualcomm pin control fixes for v7.4-rc7
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, brgl@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:40=E2=80=AFAM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:

> Please pull the following small set of fixes for Qualcomm pin control
> drivers for the next RC.
>
> Thanks,
> Bartosz
>
> The following changes since commit 83ce5ad7e1115b39f71fdd961da6b1b05bf259=
2b:
>
>   dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO =
count (2026-12-02 09:34:00 +0100)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pinctrl-qc=
om-fixes-for-v7.4-rc7
>
> for you to fetch changes up to c871c47ef4a324764275fe36e05b5cc92e73588d:
>
>   pinctrl: qcom: lpass-lpi: Don't touch reserved pins (2026-12-09 15:50:3=
8 +0100)

Pulled in for fixes!

Yours,
Linus Walleij
