Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548055;
	b=xLKKwS2m5mMt5NKMKS7GlpPvjxpI4VfKTD3by2hjo62BPvDSzfGXNKzNOouZL37pCwtx
	 9dC0uE166K8U+SkSNN3TZOT/hH3XPi8et0JpOUwoEszrLTfMJaeXDtQAyVvZJXFxDM0ct
	 /QmHrGmmNS4pd1ndCMSY7awV+GsTd6YOTnleJft7RV/gpc2Gl2yVKXzPGH2zadO6oVME/
	 uSW38CaYqiPFHAANDRJOVFnNemSukcr80YhSvd/E4+arzQJpzdVoY6gZNlQdzUaR0Tb0w
	 bUkzl0xv3ByLyBhnfFoxrETPEqZx30xIk4mtQr2va44HWrc6nqU9gXIQnfKyC7B7pCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
	b=gEBRsLGJ5G/C4BVNED+GGAo2532M54XkBmF3SpXSsuPgbnDV98oTuzF1XYKdqn8Y+9KO
	 SlawQr/3Ub7SWxi3ehQ45eKbUdbGEO1a6OxuIDGOdHvxnTZgeO10arAYqjRE6m00OE9tO
	 B1+VlRxNoOkDmz7mpm8oX3wfIrj1mAIb/Z3mvTMXGCzaH7s+oPNXXIqh/hqmz0sINADMx
	 QdQ1phgOLDW1dE8Uti9Xv1qRFq6S9XfuVpXX8tFeHV/913qX1b+l6ThlW/VR2DvV6MgYH
	 +JqSrrY8tRgK4Dg52xRFxg+1JwpFtIbLrGXpOe3oGKAsd8xumuD73TThhWx65Nz0U5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81F9606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81F9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so1879368a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548053; cv=none;
        d=google.com; s=arc-20260327;
        b=PtpFTrAC6WIiyQPUAyIM/FNLX3UZcPLtkNtYTcQQ+y/LbZ5VjPXkvLGXc7FLllvrIH
         Mp1tmdKwuV0gsohD1RVR0Geko4NBVmg7oaQsmqHupe63tj40UTcwvqiClkTEAc4/8Mfm
         UnUgvpfoRrL24Uh6BwbDxyJBjIAcTNXnwsY9EjSiYPhcujwE9KVK9Dv8Qt0+3x8TLBKn
         IksPS0u3m/ilfkRjn/MZ2KJNv+oy+8YCHcuvn700repK0zGzj6XlmSWYopC1z9+t2bQs
         OaEg6C/adHzbDdIs1Yh7BnVBClYpAcWtunCa80qZT9oWxMUPpNnp2yqLdNxU5/eu5/Qh
         XOBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        fh=wHmiM9Nldi0OJj9YcGkMZzp39qTV9qHJONdatCoC0C8=;
        b=HJbEL3NQ/SMLmUf0Tw/2OYZpgeFh3wF/VvmUrOiKOali9jbzVsYHgAzHPG12oJsfQL
         dvAM2VZN65QH9Z5qY9vs4A0T7w8ERyZqg4QgxvcsYgFa/WhB3btFILtnuaeQWc7ix65m
         O1ow/4tyDpBGw1A0XO/TrjjFvCbTI00shWnG6SLaafhtIJaL69RS1VRk/XQKhx0FehgF
         u/ESZJLqn1xM86IwcnoEo6cvfYS7BDpwXT63GZ+mvd8BYsk3Qmn2Gdd8kozRlh6uIw1g
         gnF52cgV7mc8cLq1NqH17Gb/kHFFzxdkb3dOyIGFpZZgi6Ay3XDa5PtUK7nVKlSKu599
         v/8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548053; x=1798152853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=kzALZpwwX2igAdhmegk95uU/kbEZK4jB+c+aHgu6eBW/EgD5CHFZ82oZQK1yEeSiBw
         /k+WLySBsVXw+EUCWzm1wUWMqehXlGEQKL2OwbgzkQf5UF65EKldg561mWi41ozitFJj
         WW76zoAbUjR44NECFYB03nK2y96bwsn/L/nQ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548053; x=1798152853;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=LjbDp/gngqyWiGfi2aiZUcrvSWX0arQUY4VNitjlv+p2pscfe3CZhO9aUDNL+lhGz8
         1Hg4b+atf4TnC5aGgsUO7BjCG4l2mEOKiNfXkNeByCOBqTbN/P2tnlZBYYVZDDGY9Ikz
         pZdRQP6j82wVlGH7Ny7mecUVGDDm2fbtp49YSP19797BMXfk3P+YDAs+ul17HZDutogY
         oN1uIdeP0HXAM4VChw3yhjdOEy7hQV6COjpyPc7VEqXn8+lGZiAKbig+KaMFTw7SO7BA
         O83h0EcI75ftlKiNO5bp/LbJc2GLG6iMOh6BcMQO07EH1rRU7B7xadVNwPbz0n0a65qz
         YQhA==
X-Forwarded-Encrypted: i=1; AL+hErEhsDdFhvrX7BkYjttYTbu95MsESKUQ32cdD3D0wckFWG35sMqQoAKcKPTtoVuU2vOQc6apjVvSL4h+zQ+r@vger.kernel.org
X-Gm-Message-State: AB4q+uHVD9yh2k8SPvoUq0T+agPx2zdEkaibk6iDXY2iVxyTWBEDxp+b
	itPVX+I2ckCWswqXxGXyzEHrlLyMuHt7vOvidOQWeT53GwBTQHctkkR1vCBbpAW2Yn2qAex3QKX
	YDOiGdjtlda875vN3NYs+fIxV/e1KyxmvqGs4OV/h
X-Gm-Gg: AZFdTZcHsDiuroRSvy1g+eBv858AwpMPOopeLGQaFEirkCl9ZGoqEFT0TVuGzzrdtdz
	AK4IKbpq9CpfQwKs7+LJW071HuqYM69CIavHiV7NJZueQmQ0cB5rTRtrPKFTtOvGwz/takfU+7b
	7e44FSXpDwX+b1PZlBcvaRWQ2sosb1iqqWTUKdmkJujPqFhVKMmIQXatC6VcDU79UuwwRQHmygs
	CcJtpciRhj42ZdgYN1SEkx2/TiBWTTAanwh5IY/8jx8EStNiP6N0Q8V+ky7gWXOKq0ekDpCC7DG
	NKG5ctIx9REkeJxy+eXqtxKePXJa+lbwI/Ynyv7A17CXv8cw8v6+FhcT9w6b97dJg2aCKl+j4te
	+/XmuFsqSG/uRV38EUQ9L1SUa5PyKqtkQ8hMqYLaZZRKWZM/B4lk4ItBfcwxyc0nb1wimpeehr1
	NV4ePESZeqGd4p49ISoA==
X-Received: by 2002:a05:6402:cd8d:20b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6cb35389f83mr1511266a12.22.1797548053191; Thu, 17 Dec 2026
 14:54:13 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:54:12 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:21 -0600
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 14:54:11 -0800
X-Gm-Features: Aa3M54pJZCC0ag0hyH4iy9iVosEW507lPr8ue9MK0YEuFj0Kc-FnAlynzA6OmNU
Message-ID: <CAFLszThFiowUkcT+oxF_jjMVYcEhjBWqqea1YspBaGAQi42Pjw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/5] kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	David Sterba <dsterba@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	Nick Terrell <terrelln@fb.com>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
>
> `FIT_COMPRESSION` and `FIT_DECOMPOSE_DTBS` can be passed on the `make`
> command line when building `image.fit` (see `cmd_fit` in
> `scripts/Makefile.lib`), but neither variable was documented in
> `Documentation/kbuild/kbuild.rst` or mentioned in
> `arch/arm64/Makefile`'s `make help` output.
>
> Document both variables before adding new FIT Kbuild variables.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst | 12 ++++++++++++
>  arch/arm64/Makefile             |  1 +
>  2 files changed, 13 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>
