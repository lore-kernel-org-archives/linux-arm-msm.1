Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079249;
	b=b9heXHup9qt7b4hxAuUuqU/xO+V711g1DUhb4yjVnH9Z8mOG/IBg5AWVk/prUps/pbRF
	 A1Cvxe8Fzhzs/mO+joSAoiZxfacyIVwR71tYgrqKF2xOPhrdzmPqz4Hy513Rzpoq/zmfW
	 hXfTA4LUzm1FnfpJ6fx50wpnOsJIVPFR9OdX/YGO5Hi6j1orJWRCbSRqjZkRJea4DgQ7F
	 p7t5NQ2UtSyen2EJi14WG46X2YL3DILC6Zgcyb0bHPBChCaG03NvG/nI3qG2VJy8xJc2g
	 3oIAUTWO/yxtI8QYZ5xz7vVdoHsP6pF5UpsEdvxpQ12Wa/ySyoDoRJO3C9yF4aW92Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
	b=yZoKEtMmIYzXGGgNFZlXQonp5044smdBGoc9OXbyD9m5qCpckj6KEune2EICfKFq7z/o
	 J5U2/Cl97mQeAyAyA2lU2FHt0fnZ1P5upP4+ZYPHZSO/GtbtjjTUyV9Y4xWV0AvZBdJLT
	 gK7Bf2W82NKKTKIDjoYfKJHkvdeqgzMYraTJbCZ2nV/vbTjwdk7NTx0z3MQehG4KURpE6
	 4dENxwlY1t5oX4GNF/p/f9ughSK+Glwo9+UdW7eAP68OPeQ/ZKZlHN6DPOyMDxTZu8kWm
	 Dy6tmB+S8EVNB/5yp1ExwR6G57vN1hrXsuI6nVay4h6/dGOFKYgPF26iUlx4dO4Ja2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PmtWnDwo;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F869606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F869606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PmtWnDwo
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ada7d53082so123627741fa.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796079247; x=1796684047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=PmtWnDwo6Jd2PPEKiZxT3wcg2RHAshV238ZWXj6E46bHdmy6QZAIpRIOVmamur+xc2
         v13LMft67QcARq1ZMaaOWlF4inVuoaWGs+5aaD4/OPFJ7ya2g+XilwlwEH60EwFKBbyn
         FG0LCQg9lnELqws4RGLKWoyxctUIbPI6/rGDI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079247; x=1796684047;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=A6LArs42BZKyUwJ8nwYrB80GBwR+g7CzAstGMmU2TQz9qS+9DW9Y9bRA202V3socvh
         x5au6qzj6SGHcg2h7ZYtVaZHREargV+yTCta/DBMJgkqrO9efoGUCtxaVDrKzDt2+cS4
         1ZRapkHJ/2wzn/XbYBqs+f6lBY+1wm3/LpfB6HbKgeQx/dIfTaLIKw0NcqAwonKcII1V
         mjV6f6em13R7z0QWVb/srLvfvgs8hwlqp4o35awJTUyDOrP4xkBizM1/4JgGDV16zTBL
         SQV5lSUU3E2IE60Aj3GlZhal+DreNI1sQN8jQum217G4QFebhzQT4aRslmRInlZgQk2I
         v4pA==
X-Forwarded-Encrypted: i=1; AL+hErF96tTC7RhtrXVYSXjm+u2VbxGjBQmFFnyOWBFwnLRni9I2HFmWCJbvlP5rMm3PZDlB0WWXDttkXVjFBg76@vger.kernel.org
X-Gm-Message-State: APuU4Z8AyYbDofcXyrKzfFQZu0UMTGMCx7ke7e3aR7on+91XIPMRWziE
	0bUHiXJGmRz/0EaygI8HV0hWwurMZEWzvdtRu8OftkKIIc5uf8px/ukmogvJBoZUjLY+lnGOWQF
	Wu3AmVv0S
X-Gm-Gg: AZFdTZdKTvX+WCx8AnIBa5B/HE3O3f/zC1Mi+inKdRuy3oxFIYhBlsdNloa1jLHKKET
	NzKLZ9KOYmKIpxRjlm0N9gwiul4UuoE6fgn4Fen1tHogZS0Wx5P71LSgMSEAzD0gy1FATGEbmFQ
	TpYHsv3xUVysMY5xSEMLKSjbNvP+gg5qaLx14BQVK9WEWbbhET99hyPPvPiPB/kvlHcby896N/F
	TskrhvXaybpgW4G4R/7dFnvuzBoNNc6oZfdhl0KNcWb/CZ5GSF7+lF5Si9i20NZMFVjZE0D/5YP
	ME1QhjyPM2eFe1OOjv9AG2r5wf5sxYoEARXUfHpoPJTMiChosSdWzlWQCLqunlL2/NV7s3+nOXM
	PuqqOtiOebRVScf3hjpDe9Nb7AWZERIpJ5uEicFxa6u+G3Xv1FyQZGsbILreFTPfxyeikEKaaOz
	Z5T8k5RzfFWTUyBZJekjUav1DpyTuMl6pWgs9PMxFo9cxJN2fqN23S72buy05NXpwx5EPBFgAZb
	jcQwpmaiz3cTuEeyvMw8mu2Zwsod9QtcajgoiW+s3eYBMMWEJwCxeAuUfMJEPvGiFFztxVswlir
	IAIUpzs+ySbXSFd15626lFdd6nF/fgVzKO2o9vRNWLUvyMaamvL8ks/xAPVWiyrUvIPA
X-Received: by 2002:a05:651c:1593:b0:3aa:e5df:f852 with SMTP id 38308e7fff4ca-3ae7fb1b540mr87021761fa.14.1796079247083;
        Mon, 30 Nov 2026 14:54:07 -0800 (PST)
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com. [209.85.167.53])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae805575aasm87153771fa.33.2026.11.30.14.54.06
        for <linux-arm-msm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:54:06 -0800 (PST)
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be4fea434bso10379127e87.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:54:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZr21X+cz2xIC8gX+YFVrWQPlMI0M5C8Fj8KvNrTslm60/OkLYz2pCQl8WyOGPRp0HudqPl7/hfDdFBr9e@vger.kernel.org
X-Received: by 2002:a05:6000:3113:b0:499:527f:ce55 with SMTP id
 ffacd0b85a97d-4aa5ab78750mr87878471f8f.27.1796078911753; Mon, 30 Nov 2026
 14:48:31 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid> <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
In-Reply-To: <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:48:20 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
X-Gm-Features: Aa3M54oVtwFpV1BjmhnosWdZKgkOLNAKOr7D5qThX-H3WY7nrZl05pl_ud2TjQU
Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Michal Simek <michal.simek@amd.com>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Konrad,

On Fri, Nov 27, 2026 at 4:13=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/13/26 10:09 PM, Douglas Anderson wrote:
> > Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> > SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> > FIT image to be built with:
> >
> >   make \
> >     FIT_CONFIG=3Dqcom/sc7180-trogdor.fitconfig \
> >     FIT_COMPRESSION=3Dlz4 \
> >     FIT_FACTOR_DTBS=3D1 \
> >     image.fit
> >
> > Having an in-tree `.fitconfig` configuration file for Trogdor produces =
a
> > FIT image matching what downstream ChromeOS build scripts
> > programmatically generate, makes it easy to use `fdtfactor` on the
> > Trogdor kernel image, serves as a template for future Chromebooks (whic=
h
> > could encode board/SKU matching metadata in configuration match subnode=
s
> > rather than combinatorial `compatible` strings), and helps community
> > users building upstream kernels for `sc7180-trogdor` devices.
> >
> > Signed-off-by: Douglas Anderson <dianders@chromium.org>
> > ---
>
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Thanks for the Ack! One thing I just realized is that I messed up and
totally disregarded Michal's feedback from v1 [1], where he said:

> I would consider in this case to put it to any folder. There are a lot of
> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO b=
etter
> structure.

I don't have a strong opinion either way. Do you? If I put it in a
sub-folder, do you have an opinion of what you'd like it called?

Thanks!


[1] https://lore.kernel.org/r/fed9a5f3-8da5-4755-b75f-5f9ef22b4388@amd.com/
