Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308000;
	b=KLTUAqIIG6fcLIqf+7fupX2z2Ei6m1T/XiV4zdKQKV7SWTx63tK09RBG/IGyB80kp4lB
	 uWrHr+od3cM8agHSBo0aUoi1n60HktlrWSMNpBPaIK0bbYcL09EKkxj1LqSY6oLEqqPZP
	 +1BSRN9Lq7O5blH2ajC+LaEb+a0wLui27a/n+zXgc+T/cC8QQ9EuhrbvlQbQUMLCFQoAY
	 i0bqB8ldUl6FTYVd7DRQuuS/tO1BnQT72+KnjNoi/tLsn3+MFUJmHcrBYP2vs+B0iHyqH
	 dDIacsDm63pICbXm4w4lq87aPTmql5srDX0rCapWBwOaLJAgCWnkWdcnXFbxj+HIPkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308000;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qyJVvIyk4Vvd9Icgowu2tVT5t9ToKY4G5SmapyvFFt8=;
	b=Bzgm72ghXuMFL3hHXXT9aGJCsoIW2sSmssUcPX28pcxuPxlcbd2qapwDllTs5yOXzAzc
	 0P2YqTpQoxI85vZq8CYYCk8j65hBN6UzlX2J5+NMHbn6RpzkdXcBGHqPyY3L7AsO1hAHN
	 NPflH1FBoM+b+BfqwV52DQ4+Ms3UdJn1bz4qLCysZg/6fhYWYFdFzMVmSHU2JVPhjZClm
	 Yc7ZOzPo0WpAEvf3h1RvERDFeCQ8ROLWuyOB41ZGlOtYnfmLv0Vj0pnJYFOfKi3OBJet1
	 F5BCAzNPShAaGw01J9BmYsK+WjB4HQofCm0r9tFrGgZHU0yXOM7Y57e33PDLRJXMbHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsfbtXFy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B6D606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsfbtXFy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0952A1F00896
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308000;
	bh=qyJVvIyk4Vvd9Icgowu2tVT5t9ToKY4G5SmapyvFFt8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WsfbtXFyisoTz2hCHgfLNFrz/vIR57OyGNsM1TL+igQyd1CHOHK/6XNIJiEev5rdZ
	 3rmMSzVDdRokV4aZ47dqRqRYjuM9KsnYQcaxL+XWVBl0Xyu7sEhQTQY118yjPPi1Bv
	 Yz3egqjS7PRCAsfaJ/bhzuOnSmnBZbNLbVmX7/9w/Kg7tVxLDPaiF84LrLHVWM6Tb1
	 BtQ4DqNITEohfCL5+cfjF5UdviA1G1mM4hWa7VEzmoTVRJtjA8NJBjBiLuQED3zBPN
	 8ydbkBjgMcqQ6hWhqrIGN2ZNeBCyC3mrD8s0gDJUATlMFNJG5U8GrecSIuZDJ/M1T3
	 Tj8XhuCl3MwRQ==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so6335111fa.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:26:39 -0800 (PST)
X-Gm-Message-State: APuU4Z9p0I8MKgTmwxNXPypFS/dH4kAJKMac9CiHh2j1D5FQTw5tdI1Z
	+dRurqfiXH48D3hxnf1JFFNJ0R0OJha8Q9U51Gcx582kPvoLalw+VdXTJi5SEY6TitTQW7rIViS
	q7i+wxAUeeuzoTCfGmKLj/CVVZRg/R+0=
X-Received: by 2002:a05:6512:4011:b0:5c3:7e6a:2e9d with SMTP id
 2adb3069b0e04-5c37e6a318bmr581506e87.43.1796307998843; Thu, 03 Dec 2026
 06:26:38 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203142228.35144-1-bartosz.golaszewski@oss.qualcomm.com>
In-Reply-To: <20261203142228.35144-1-bartosz.golaszewski@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:26:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLmMypB_keDYO1zgvP6ejA+11J9_vgy4t=EzbQv+fEHTYg@mail.gmail.com>
X-Gm-Features: Aa3M54qYrGyw_s_7rvLIEPAXSeaZWKJA1IiTK7YzprK4n6z5Rbk9iQKtW72jbIQ
Message-ID: <CAD++jLmMypB_keDYO1zgvP6ejA+11J9_vgy4t=EzbQv+fEHTYg@mail.gmail.com>
Subject: Re: [GIT PULL] Qualcomm pin control fixes for v7.4-rc6
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, brgl@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:22=E2=80=AFPM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:

> Please pull the following set of Qualcomm pin control fixes for the next
> RC.

Pulled in, gah so much fixes, I don't even dare to think what the big
pull request for v7.5 will look like.

Thanks a LOT for offloading me the Qualcomm drivers flood!

Yours,
Linus Walleij
