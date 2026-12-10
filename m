Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872844;
	b=xdaPiOXJTb5t27G1v8kaO5AVhvf3l/GYuWCwv2YcvLHwLFNaaMfAfDE6As38/+XyZoeN
	 JnD+aOnWEheXxIONt4H4Vut6Gc0a4ZeQWK21SjXQD9cWu6AxASlS3qgK1cDk4ynwMvt6S
	 WCZM3LmbWosJOuNV7UNI5+Y2uuHwpKPX/Z6vZz1A+lJaaQ3GxKTSgXL+HykrVAsk0M0Nj
	 Wu7Q1uchKn3dV4Cz3ybx5M7RwD6ydRldt7GZkD/35EJgDVHABSDPezzWuWofbEQAj6c6C
	 rKcVzujmWzsmanq9GCSBejpREBF909+Jt7kz5gJczNZ3ysp7LlxPiYmVoXXQi9RYYSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
	b=VmkM6qCVQV6D+ln19/5H5aZKX9ragGDO2ck15rcI8v8BCASXV4ozal3poyRaElyZWSjS
	 C3uycWrt0CE0ShF1XAuEZ5nT1PhmOBV5okFjZMMSICHfMxiSKe5HEZ74jLm5zHtSRbFmB
	 KizYC8LsjK/hP5agpEUy5ZUKlnS6Etn+Yqk4XPbQZRAd4FFcDLnjbx3Xnmzc5Bq00QrXg
	 YNaywC8RVv8RhJ7tLB0GlD1aah55S8LuPVYexyGzG+wYIem5KBJDsExAb3uQs/WBEFTZO
	 Em2KmXR44SqvF7RHTYZZcC+qr8sI3+119oKFmsZfiAsHcz/EhUY5OCOXDAjgr7Vrpfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WlvgUWNo;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98D7606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C98D7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WlvgUWNo
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0481b35c9so12109385ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796872843; x=1797477643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
        b=WlvgUWNoVtiPWJ93+PVD/JrBsYqZx8v+wZGX07eYfUyJUdXuazR02h2pmuPx17HjwU
         seazJU9EfWbE27Y3XC1Rx0UYD3cln9QR8f+ShetCg4UsxGesimvPV7xygf6OL0C+Ojr2
         kaOXDI25U9R5sEEBgSvUCNDCMRgDPUgJ7Jwkc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872843; x=1797477643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
        b=h1WJxv8YEg5tVsJSJCyxz5hXlHsVnqTv5toHZuk/sjKCZY36Zaoq/qYZXjM9Th4Dgq
         TfpAIbxpcg3kLKMT5ASTr4DKyW2hcXXsge9pqn6AqOYrs/3b/3Kp90wZR/FRaGZnD4/N
         TnL7CzTjGLCkqIh5fH6B7IQAQNLDUV1B0qk6ST3iwvhaFCoEt9gcOEHfKhzBR5QfdYaL
         jIUk6vwgcKToXi/F0LpAlKpv+ursQpKfKjda6FX2oPR0As16gc2F0l8weoG1ROr9Rip0
         cXdOgOEFfG4gjbrCXDUNlMkclnHtNunlKf/JaJHRl2fVp7KxVnPmOHQm0tupMHLoLZun
         l/hw==
X-Forwarded-Encrypted: i=1; AL+hErEqzXBhRFjcg/QBQiBbhop4EgajjXAD3bV0cRjf0MpvGVLjCWFhfY3hRuZ2og97BO7WMvJw/d7VkB4EE2G/@vger.kernel.org
X-Gm-Message-State: AB4q+uGU4dZvLhMRLsOBeYX2CaOW9BRBzNsILHrLIIEDnGYI8uOMjYVZ
	bs6Z4xoUUaB95xRWrp77oNoTckOIK9lW5TtTUnHMSqGz7q3u3446uzf55xL3KYGBPqZN4uxCpH7
	IMMQ=
X-Gm-Gg: AZFdTZdPVFblMvl+KJZ+WtE8tMwV2ugJoB/XAU+qiFOunBvAUfIe+SZfw6B0NBOTnHN
	qDDne6zX8lpPhnSZ2/U4nK2ZirC+Rndd7V3606vQXktKY1iQ6M1r7dufMSzzDgDYqiovoEGtoHI
	Gt+FDvHvBewHUVeXWWGxpgsBTKhlMn0aAfyKkX5q7d4U7Kk1dCr47CTxo1kDobGe5dbhzcqos75
	ixU4FmYf0FdabUfLuQrimIy9Y4CH8iGrI28Adtv9o8HhbLUtKFrbRMfQ6D7xYNA2FaberKSmgZY
	b/j0jMwglX/67IAGCnEwQ6eOgIYSUEtvgRad/kyOrWrehwMnWZF7ohHivaMOpgXXcstne2lzGMT
	0ferY0lGvXn/E1xiBb6ijk1HI4kKV2UQf26TgovWDF4Xz/pI3aitqW01557GY7iaT6frJWZRKH+
	BHPJuU7/WsCczGoUSho+Xz0YRPNBbLAz02GISxp8II6KtS+3dyaJHIPXIidhZh/OW6GPeM92UzH
	ouq1iNnpgbzYQrzIk071myDif8gcIo/Cb6rJ4IAMyEP6J17Lwi5iJXiO49kJlbQfY2Iut5a7zy5
	78KSCTOer5tWEmZVuI0wAsP2dcFn8xGLSqDukL//hbabDx6lW+QeuhDQM07xaSTRehQ=
X-Received: by 2002:a17:902:db0c:b0:2ed:4b23:c417 with SMTP id d9443c01a7336-2f42c427244mr46955655ad.11.1796872843108;
        Wed, 09 Dec 2026 19:20:43 -0800 (PST)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com. [74.125.82.174])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5819sm28115375ad.31.2026.12.09.19.20.41
        for <linux-arm-msm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 19:20:42 -0800 (PST)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389abda70cbso2223280eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:20:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEexJtsY/R4OR/nV8hGkcDxTINTG0XCDGkf48+xWTHY7E8kGHm7k1lWuAM4QHrs9RmyYHciCkiqM/hA+50E@vger.kernel.org
X-Received: by 2002:a05:7300:4718:b0:36a:15cb:30bf with SMTP id
 5a478bee46e88-389bc5aba63mr4807573eec.13.1796872840301; Wed, 09 Dec 2026
 19:20:40 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com> <20261210025628.3190701-3-liujianfeng1994@gmail.com>
In-Reply-To: <20261210025628.3190701-3-liujianfeng1994@gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Thu, 10 Dec 2026 11:20:02 +0800
X-Gmail-Original-Message-ID: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
X-Gm-Features: Aa3M54oEGl7hwe1ZXcprhQMso7n3-aW7Uw9CpgfgYJMFv3VE7Ch0j2HblhXSB9U
Message-ID: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard
 MCU support
To: Jianfeng Liu <liujianfeng1994@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	lujianhua000@gmail.com, Alexey Charkov <alchark@flipper.net>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Matthias Kaehlcke <mka@chromium.org>, 
	Rudi Heitbaum <rudi@heitbaum.com>, Svyatoslav Ryhel <clamor95@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:57=E2=80=AFAM Jianfeng Liu <liujianfeng1994@gmai=
l.com> wrote:
>
> The Elish keyboard MCU (3206:3ffc) is hard-wired to the application
> processor and needs two supplies before it enumerates: the 3.3 V rail
> and the switched 1.8 V rail. It is not a hub.
>
> Register the device with onboard_usb_dev so both supplies are enabled
> at probe. The supply names are vddh for the 3.3 V rail and dvddh for
> the switched 1.8 V rail. Non-hub devices already remain powered across
> system sleep, which is the policy this MCU needs.
>
> Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
> ---
>
>  drivers/usb/misc/onboard_usb_dev.c | 2 ++
>  drivers/usb/misc/onboard_usb_dev.h | 6 ++++++
>  2 files changed, 8 insertions(+)
>
> diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboar=
d_usb_dev.c
> index c39b9c7de78d9..f8a993c058b68 100644
> --- a/drivers/usb/misc/onboard_usb_dev.c
> +++ b/drivers/usb/misc/onboard_usb_dev.c
> @@ -591,6 +591,7 @@ static struct platform_driver onboard_dev_driver =3D =
{
>  #define VENDOR_ID_TI           0x0451
>  #define VENDOR_ID_USBEST       0x0457
>  #define VENDOR_ID_VIA          0x2109
> +#define VENDOR_ID_XIAOMI_PAD   0x3206

Use VENDOR_ID_XIAOMI instead.

Regards,
Fei
