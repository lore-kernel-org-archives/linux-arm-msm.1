Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353352;
	b=pvKowqd9JzCtg02yjFpsGU4qa3Ownsy+1tmX1HPZNbpzepq2w+Nm/3SZl8UwxYWE+GBI
	 Q3a6beY0x/n1APHdoDX3yqLbW9LThkIXdATvTqIl5OIWMGSEPVwD/HYaPx5/bzxQKGGtP
	 EoQ631kkh12dCO+8/R+gd00pO4zYjpijs/evn1HNiztHjsPVxZivGkLskxffp3p9jiYWr
	 aMJV2QmpbHJ/hWhYZtsOTGgDnsu20lpe3aoRTPhvDPbGD91SpyjgpHU5qOev+gLZMoYF2
	 YBVp3qCfOAiwUCBKlfW0E93sjorgIj6VlJVnH12wxo7KSQnjiJfKy0Q+9YhBOZpfM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bSv0vw4p9IDKHjv05ul9VsO2OElvKXZfAda6AaX29X0=;
	b=kB5LsS5v5NhOf6paGh8XwVPbj18SX766aBKH0+hc2F1VxEVhA9fmLRHalESGyDOPolb7
	 9WyP50lynzKtRpZHiDi+s9fTTOYujvs1iJXhA/OyIReUCukS71EaTThS9f73v8nmQZbEd
	 YqzDWoPYOj1Te25BUR73rvWAhjunPKt2D6X2NB2P8NcI7Grkbby9g/fyBpJ54Tuh9gaXV
	 lwisRWzVSdezXPh5b+YWJ+d+OmxGckEiXE5S8h4+CtttXTLmIY8VsxfOQ8sBXo47EKXUt
	 v7fWO9i6MVdbEDV7THCpzQztadQIpY+FCb8XwfXjXfpQtuyUHE6LoYIdgWwOCtUaL1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=byZ56WYU;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE39606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=byZ56WYU
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566eb60272so1945066b.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797353350; x=1797958150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bSv0vw4p9IDKHjv05ul9VsO2OElvKXZfAda6AaX29X0=;
        b=byZ56WYUixabfKbM7Z8YmgJho9ND1yAXh3fBkjf0LcoTC3sGPpKdUOAVNIt10w95ep
         ou5yKOagEM3AUW3u+7rqOcevSr1zwIBirqk1aeGb6OZxlb7jQgquPLyvjTscdboSE9zG
         q4j8TVKTcKLeaeYBA2UAFSXrLkPRIP0HXy9R0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353350; x=1797958150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSv0vw4p9IDKHjv05ul9VsO2OElvKXZfAda6AaX29X0=;
        b=GfCKI1WtAM1FafdO2YgFRlUFZxUkZ4tDHs7nb4gndeTnzHArXylCBrj3grbtmXcany
         avyUbtx2JODj+1eqYck7QnQuQGszoNITkFvuhPGM0ETg7CLLEwDXuANDmHcS3VwGp5ON
         1hsuHP0Q2IC9ClUIqUeKaWW9P/wEeLfbDFnZdiE9cmPpRRoNAAnwpBLG5G6BQjK708gZ
         UaoB7X5UBDufyJklp4VWKBEH1tYMNlnYDXyad4eoJfH0GjDB984fCf08K/hmCyVZnMw+
         yy4hky2y4NkS9UyvY07E13pm2rsyMsfnh4kRrEbP6qbK6Jgg6FKfxNrRcm9UeU0P0fCT
         KGkA==
X-Forwarded-Encrypted: i=1; AL+hErGVcJsZvNwIBVLf2y5vY8sOv9YgtBf/BKG2qUnGQ1fXbg6xgKs6giGv/pZZ63rm7kMsem0SBegzRkB/Sf4q@vger.kernel.org
X-Gm-Message-State: AB4q+uESZebjaCeDfAaX7GuVyeJyJQzdozG3gsvy4gQTPzyMkqpZ3Ijq
	JA2t0FOgPCX+8XqT3PPknSOMCMa7mJLncI9vC8wB/0E98xAAwuNXb+7l8m/Hs/88e5oOrO/KN6K
	hHPj8bkp6
X-Gm-Gg: AZFdTZcnyMP1uDXR5S8lhHoeoH5p/biHJv5lBCKPb1ypajqpdLjLkA0phxgF/JkNuK0
	tdKV76xLYFRVZBSMJOS3cEFuDUQXBXtHhLcvwk1zpMf2t3H+LOuL7KoDeMd9F9WtMHbWzKdUIbC
	XZ1/4zrwdCxgtZINPlOGwQFs894uDZWZ1vj1vmqwykGXwxV1AqiaX/uyK33G+YAXSsTKlZ6m4hs
	BIlXISQIBtS0bWU1aRHxUcHlRDALl48hsUPqeielDrHrqVgubnWRx9Blq7E63vjqcAgv527xUc3
	L2oo8zsuBvqCkPCzOa0fZ4I1bfVV+80iMWV4JZ4qPXWaKHYd9xYZdg6KQpSaRo7Ca0jUQl3uPAy
	lnHqZmi8/IREUDXupioxuDRPKeGpMXHCwiv/zH3oU92XnpH0gVMm62wwiSHnnyaEPchQkiz1P4V
	rBpQW39tGGeq2Ch4qRIVICBlTY4sfx04p/3XtmpRKzpaEYo0U06n81yExOQPabjCTjmMqtXh+Ia
	Ap5CMz5si1WpBDVcW75BauGdRHLk1eMq/v+/I3tMZeJToWY8PC6GljEA4GnJwhTltA2YsLbZYlV
	caSCD+LoBYDVZQ5Q1gifxUJYzfLZoIqmPu79R45D8GqjbQky16QvJzeC2C0y/iyL/wrJkCS459n
	khFNToy85R2TMZ0RomBuf1PVD9RqRfgg0Y24=
X-Received: by 2002:a17:907:9620:b0:c51:24a7:deb7 with SMTP id a640c23a62f3a-c566e425381mr14827266b.3.1797353349949;
        Tue, 15 Dec 2026 08:49:09 -0800 (PST)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com. [209.85.128.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f8989sm79312766b.14.2026.12.15.08.49.08
        for <linux-arm-msm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:49:08 -0800 (PST)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so8623805e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:49:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErELhxmbrKUFCZY54tapEvP2iX5rs30mTYyS3Tqln29qCxSCjkfYDMHRp98ce83nT1Af6uOGwEoY3LBGWBOz@vger.kernel.org
X-Received: by 2002:a05:600c:3f0b:b0:4bd:8aea:160d with SMTP id
 5b1f17b1804b1-4bd8aea1633mr56184345e9.4.1797353346910; Tue, 15 Dec 2026
 08:49:06 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <sashiko-outbox-267975@kernel.org> <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
 <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
In-Reply-To: <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 15 Dec 2026 08:48:55 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
X-Gm-Features: Aa3M54rePuDUFnveRRTQXiQ7wybvqvfrHqFB6dsyuU89CzT06m7tLDCBOZUtDq4
Message-ID: <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
To: yuanjiey <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm <linux-arm-msm@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	tingwei.zhang@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Dec 14, 2026 at 6:31=E2=80=AFPM yuanjiey <yuanjie.yang@oss.qualcomm=
.com> wrote:
>
> Sashiko is right, and I'll drop this patch in v2.
>
> I went back and checked the board schematics:
>
> On this SoM, panel VDD and backlight enable are driven by SoC GPIOs,
> not by the CH7513, so the panel-edp delays directly sequence the
> LVDS panel.
>
> The "CHR 0x408c" ID is not really tied to the chip. It is the EDID
> from Chrontel's default Boot ROM image ("CH7513A000"), so it says
> nothing about which panel is behind the bridge.
>
> So v2 will just be the DT patch, using the default conservative
> timings.

FWIW, this might be OK for a short term solution, but it means you'll
always be booting with a WARN_ON and with very conservative timings.
It sounded as if Sashiko was suggesting that you actually model the
bridge chip as a driver. I haven't looked at doing this, but maybe
it's right?

BTW: I sorta have to believe that the bridge chip has some type of
storage on it that holds the EDID. If it didn't have this, how could
the display resolution / display size / refresh rate / etc be correct?
If the EDID can be programmed, it seems like you could actually put a
proper panel ID here? Of course, then it would come down to how those
panel IDs are allocated...

-Doug
