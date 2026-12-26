Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798253071;
	b=IXT5AdY6Oqc8adbw4F0xYvH5DcKeP6P/G7tb0YE8VibadNOiWINZ1wc+GkGj6yV/qotG
	 yO33Jnk55aOSL1v2SRvYrBKS/ix/PkaooRcMhh/vlaeEz1TBRp03OOJR1YI7BI5116jfq
	 J+ZOzj7DgCGi8qgJuHSFMWwJWuySMsxnHwiSKF+poy97o7awyy9/MydmJlVQwFNAjRJ2i
	 cYaN/ljx0VYEL7KnTVyNoPvPXJUDTU+Z/v167x1K7b/uIyRb06Pi7xsRjUHoeUou48A86
	 cTG2YWYZG7J7/luHi9/l7M/EOe2IspveOuVWVr6+42mGMYmHNRvg7Tap39L2G4+ge1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
	b=0A8M5hczdGaEtM/X035EWuOWJy60DV6AN3N+Bz9l+rzFm7hWT5ecSnEIDpiiWD8PfX8Q
	 +JTmumQKPijbonm5+dVCMlL3NjOyuYopiW7kDiprx3XkqfKnn79BEa5w99sDcLCuq3Gu7
	 gt5HN50t+CwhJR+xsZ81O3Ln9AjfbeEgVeQZj6chiHUzjS/F0eDaF6WdnYOzEegr3MG63
	 F3Qf7zfnoRcNIgYmhP/47EO1BB8P0Dk/wlYw5++HLhYSXREdNwu2zT03ue0mUlx+444lz
	 lEbkSj1BGP6QWgFdXJWWdhtzYGo151cSxr1oMUK9cPzs5kO8NPGzumZAT8jhbUjYDiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5rgnBul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7DE606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 02:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5rgnBul
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3c334d36a4bso27523261fa.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 18:44:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798253069; cv=none;
        d=google.com; s=arc-20260327;
        b=KxpIb5ueiIxyfCqnhqmqZinoGmW/nR8Qjq7y4W5LpOxCGDLwz+CcESe21I5WbleRx5
         UEMVn2jobKnm/6kuU7Lhn4ISx4qGOVaJ1Gjj3Gy4KRXJ3Bcv8B5/DtoDDRx1MUt2S58J
         RPTZU/kOnkZZu25mX6kTezMHblvRdgr4EnmOe1fbs59TcInA8d2eo6SgVSa8RBbnKgKO
         +ol2xvr7uHJqnigEFz5/H8gjofMlETgds1eKZKfHMZXFvWYqki31Ri1TcByqn1tnty+l
         bSVWOk8vC3RFMreucCLQpFp3FHIu3zRupEdA0FCkD3qIFtXrzB7pAIpS2PwSUF3siuEd
         Oq3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
        fh=IOpbhgH51LKG7ZPHVBrVW/kdeAeSEvsd0zbCOcqtzqw=;
        b=DdVQXBaU+vOO8Zx8EGSCHjzu0z2eou+5cAmBvm9ZcKbPagiFrf37SEXKjwksV60LBR
         lU8lafBZIbiaeCYH5iL90M8CZn9o5Be9TDCCdIm7+Ha7r7f3kPZJmoNIa6B56oYGRG6k
         q5jftMPq58A4p/rz4snwbpBJ8Xjw9emdTjYZq+RYnhYmuPAkPu5uZrw4KTDOYEghu1Dj
         VqGUmYewtqPcxdYPMF8AO9Aq/XaQj2pivjARAPTwJ5kEUpcaLYTmo65R/mcX4q9vmew2
         oKGLgnwiD7a2sZagzezJIzuitdUrj60rEsraQN8cG7d6esk8RQ0kh0qjb2gqo2OXinJB
         LrFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253069; x=1798857869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
        b=i5rgnBul13X4gJnNMyhVZJtJhG5eG2Ne74KqrvNCk7tmQ1rKo/kPPuBMeshz3+OD8Z
         ZGueORuZywmDTC8sMP8BOTeOLYlTg3f/AbyZ/yKF+ASl0QT63k2cn1o71NqrcGuE2AHN
         9UVtFnBXKtJE6Pd72REmOO6sCH9meND2Y/z+q9tSZYQ4hokfARhyCLI7v9qYc4eb3OnN
         HwfQQAgBpwXl3UtysMqZKORSO1j+kJJZT7uNWiSRXMJcdLUjVq4AwY1/jGPKmo4pSNP8
         fMa6/4Zo9rMvCB8T2Toew6zl+9oktYDwUhoYYs1TQjDf3EzvPc5m+9XEoqvFmIHakMrF
         1lVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253069; x=1798857869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
        b=rQ/fFw63yO2G/WopQB5gO0hAZpVm8LK8p9mJe4cNGNtVwneHQTkQWnQsbUKPSFdYDE
         mFb98aochCZwG2Po7pU59h17Xbdqtu6v0CizE7WYNglmzGVx9quYm2AC4O8yGbc8KzLf
         tncB08FOjgUJslP/F/kkNAe4uFhnZVWMbLvTzqXpU8TCPCBRU2DgKWB68luX7TFXu4u5
         lLqYPGqKTIF4OD0n7JNIVTOqWki7uukcvjpEzljwK5sZ6DvL4GJ0hYKuPRvIY/d9P3tR
         e7woPWNl3YIIUB+ka7LP5HLjEf0bkXMIBC6B+xkrxs2NctAaWAglYukrQz+p2TqyE3gm
         THdw==
X-Forwarded-Encrypted: i=1; AL+hErHkxlf7EPGGN3RnT9ahbUdAJDj24sXZuqw9FiKV9kngmxFxNY+zbO6y+XrmsWBNs8yZlrQEYlrtepJwXle5@vger.kernel.org
X-Gm-Message-State: AB4q+uF70b7W3VauA4sem1ux5I94kdR+YV3Qotqdj/VlVd0FYbOfXrGJ
	6Gadx2w22rqptKC1H+phW++ZhARaCQe3mhfgyYVZG9O9FrzdHZNEenpZzyplDKKdu7DVundFz6j
	u43VEmL03Kr4OarsQpOVyYB4fWtbkBQc=
X-Gm-Gg: AZFdTZfr4WVOqQIGk10GvYfn/J9884OPtNpP4H8iGwrTLLn3CR53c7rZY3Darwtn0CB
	1Jelpeev8AiqgEsJYtko7578zKuh9tKU3xIU9J3qywF7uXg8nFaIimTAb8qAx++L6d7uO65tdOB
	eGEA9Hjhd/8d7vuVPS/mziWu+wLMn1vNtucr7OmXJKdvs97nXH2Ncp7MlhdvVFSsnhIm90Fy2/R
	/WUaWvZXYzTNs67xqWTaoRBBVHh81sSUGw8RFvFXj8eLr6ioml4Lb9gDjvq9pzO+wM8brVCIr6Y
	1lPMaR/2G4wa6jHQ2rwoJfO4Mfis6Wg0ForRYq+hyPmt0WOXhq+KRQU+p7VsmPkgewIIbLd41r0
	tVM5PLAUWfy1RI5vD0PgK6u1Jg1vG5r3eKm2OftnDEMCbI5dHcFv3bV5opJXGxALDJArmEwJzRI
	xIzyFrLbupKvm3KBiwvwhbFzwU5XKwVjT0acAQHM/zPBem
X-Received: by 2002:ac2:5687:0:b0:5c3:9af1:3558 with SMTP id
 2adb3069b0e04-5c5a3cf87c6mr2646449e87.22.1798253068828; Fri, 25 Dec 2026
 18:44:28 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <LV5PR84MB4026E59F60C5868BF643E485A724A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
In-Reply-To: <LV5PR84MB4026E59F60C5868BF643E485A724A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Fri, 25 Dec 2026 20:44:17 -0600
X-Gm-Features: Aa3M54q3TadCa5BrAmYaUx7XNcEY1S5vDKTXZm0ugh7cKCh4A59h1vyeOO_FJO0
Message-ID: <CALHNRZ_hCwY8NghvQPmmfau+jHMVbL82Hqu5Gej9jdT+qcNOXw@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: qcom: qcs8550-ayntec-odin2portal: Drop
 touchscreen pre-rotation
To: Perry Dale <techluddite@outlook.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 7:07=E2=80=AFPM Perry Dale <techluddite@outlook.com=
> wrote:
>
> The panel node describes the display in its native 1080x1920 portrait
> mode with rotation =3D <270>, so userspace rotates the output. The
> touchscreen node also sets touchscreen-swapped-x-y and
> touchscreen-inverted-y, so touch coordinates arrive already rotated
> while the display does not. A compositor that applies the output
> transform to the touch device, the usual configuration, then rotates
> touch a second time and places touches wrongly.

This device tree was developed against aosp. The rotations were set up
to align with natural without extra configuration in the aosp
userspace, and this works as expected. drm_hwcomposer reads the panel
rotation property and rotates the panel, while inputflinger has no
interface with the panel configuration and only uses what the input
uapi reports. I guess I don't know what the expected kernel standard
is. Should the kernel expect userspace touch handling to read panel
config or should it expect touch to be fully standalone?

> Other Qualcomm boards with a rotated panel report touch in panel-native
> coordinates. Drop the two properties so the Portal does the same.

If the maintainers determine a change like this needs to happen, it
needs to be consistent across all of the QCS8550 AYN and Retroid
Pocket devices I've submitted. Desyncing only this one would be
confusing.

Aaron

> Tested on an AYN Odin 2 Portal with Hyprland. Before the change, touches
> landed rotated against the display with the touch device set to the
> output's transform. After it, they land correctly with the same
> configuration.
>
> Tool use: originally drafted with Claude Opus 5.5 and revised with Claude
> Fable 5.2 (Anthropic), run in Claude Code, from a prompt asking why touch
> was misplaced on the first mainline boot of the Portal, and rebased onto
> v7.4 with DTB compilation checks using Gemini 4 Neon (Antigravity CLI).
> The tools compared the device tree with the touchscreen helper and the
> compositor transform, wrote the change and this changelog, and ran the
> DTB build and checkpatch checks.
>
> Fixes: 0398b1a6d1fa ("arm64: dts: qcom: Add AYN Odin 2 Portal")
> Cc: stable@vger.kernel.org
> Cc: Teguh Sobirin <teguh@sobir.in>
> Cc: Aaron Kling <webgeek1234@gmail.com>
> Signed-off-by: Perry Dale <techluddite@outlook.com>
> ---
>  arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts | 2 --
>  1 file changed, 2 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts b/ar=
ch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
> index 2c6e63f47cce..e628043f4e43 100644
> --- a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
> @@ -77,8 +77,6 @@ touchscreen@38 {
>
>                 touchscreen-size-x =3D <1080>;
>                 touchscreen-size-y =3D <1920>;
> -               touchscreen-swapped-x-y;
> -               touchscreen-inverted-y;
>         };
>  };
>
> --
> 2.56.1
>
