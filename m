Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589492;
	b=QF+Kx5A/SAj50yscjwUSAzaOMEo0TKWZ8rGmoNLoVIsVUVlxVyIBEOqjP7O5XnS6UQqE
	 AIMYzciZ7kD3zx6XRT6hiKJ/mva3poAdgLoDMCHZ5Nd2fEtq0s8L/d+jNtSMg54T5uivO
	 JPl+jDLTtiojPCsLuOVeapDwaVkC/EVvJewYqSFXNVVoTL3VD5/+1n9tuedOaP8ks/6aZ
	 QUtvlQ+VCprAHteJQpFBacmxtjrbTWU0JmXimZ31jCeYqQfSTjBberYsWD/QTAeQI3DZO
	 L3g5R+3Wvj4B6nOuKQCSgDZGcxlgPxti5A7WH/DW3vvSt4IN7fUkud1j6GiKB/HhxrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fPZhhTQmLuOj9oYP/BhyLHOo0vJq8E7vxFY2KbHAZJQ=;
	b=KsIlKjUHl4dH1hMKLSEzRE9KlFeVBKG8A19xzzwl27rhBGSt1Z4l32LUs+B52b70jIXb
	 SP4UiTIjCUY0wRNfjNusRpMP1FBkLhvFJSidMgipmTCkY3MygvFB1LpGya7FwekbA9oGM
	 dd4SY8lOU2pAJvly+HoklHBhWElN7sM4GLCW3szLgU9UnmwrxV0tpr9nfUmj6MFNoZIuL
	 kEmXEkHwtC24z65CEK8GIOE/Ni0AtLT1XtPMdGD5CsPda5mLlonm+LuHGyr08/yaSl1gU
	 0KZL/Z0DNYeMV6H7aFHeoTc5yUWM7yP3EOT0/1VFCd9KOypcNmUSf8Zhhts/dPgywIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eQRJKB0G;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB53606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB53606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eQRJKB0G
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a32576da88so1035199f8f.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589491; x=1798194291; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fPZhhTQmLuOj9oYP/BhyLHOo0vJq8E7vxFY2KbHAZJQ=;
        b=eQRJKB0GU6I0ppupY6WLy/NpseRxRE+peik0M3P8olSDU02TOUzNcGGMcnn+1YMNze
         br5pk7BiHCnECkqgPslKWS6SE+9ccRXR3E7p2YQ3ovCu2YUBqyxk3bfWeBjAvKpkXDp+
         +pwJN+iOlLvu73wRp/GX+qrB4tOL/RaNiYXXsbx3DTyYCxeldssEoqbpE8wn1bg12URt
         DtAlbKchgPtbsEKjPc1nZwuF0VhCoyyHXsKhJtWVMAplBwhXDbsXrtODqt1UECsinmM5
         ungXpkpu99jjNaeXGN0L3iP3fpHlzjptQUmXdwbiA4JQdJm7gyCAu9DhJWGzieaYWoUt
         O73w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589491; x=1798194291;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fPZhhTQmLuOj9oYP/BhyLHOo0vJq8E7vxFY2KbHAZJQ=;
        b=UMEtAkyuCpErOCOADjtcS7cn27v3L2KC2sXIud8aAEzdeHUls/+2d0Icgk6VpVeSTR
         8Esew/t7sFWZkrjzcjviGMhQy7Z1QsugW2REfhL0PJvqkzFN/eCGwZMlzqhOXrE+17yz
         BZDY9ptiLaIpr/SjpHHk40S/qAXiYiJTjyR1wizcXpBdkEgUfMbdY6qlHpDTgNhEYJC3
         +LXFHRBKqSm4ayP1o43a63K8wy39+HGWICR2zFM3IKPYcUKLaqRaHfMuf0C1N2y1BM3J
         mB9W7qJ2cDIfC2i66a31LxtLu6dvhhMnPvwp0POYzqzTbLYSwtt46/O1CuF4UzG91FEL
         LD6w==
X-Gm-Message-State: AB4q+uHBl3gdDH++jkICIJiCdOcIUwCt5TbT6kv+G4snuF+YqHm1opcQ
	wCDtID4g6eepEUXbGbrT+VH2oxGLdLtDTcGnTa7ANSgdjMjrArzZQgFmi7TbfAJkNX0=
X-Gm-Gg: AZFdTZdvvYUdiTTwvCQCxz61YtI2xV5G450XJ4xdDrcZMLTK0jmsiYvFHJ0FGzGFjcM
	rFOfCFUoJddo3wSDqu+WJkEZZU2eY7sEswxz8AVwdTzTzHyUoagxd3FZUGf6Hq7aJP5+W+lk02Q
	ARc44UpwAB8twBRJ6+hVy/B7GaPwal0jX1g85Bra1sXbibEPEa6WFtlKUeqTZchslKu1MvOKWBN
	xeCyd8y2uwUx60x1vRhkuZ1so3WHL7CWDY2AbqWjBJyd793CdcEa5uToU3Soq9QhQj0EoovAag/
	HEQcpCKK5lh/MrgMnNtWupdLetzx0Iga04FHx17sfruQmq1M9igMJdbbHpNex1qF2D8pBz/Qo3M
	I/BQ1aEwgr1K07NKf4afZOPrc2SoTEzouboLu0sW/p3UuLScmXp3AF8FKF/EzG/L0cdir4G0tSB
	03+zDpb+6NEwkTGu7Zxq8+G5f94Q4YZEiMQ1KKI+86FpJ9PZSSK7VqnGLg5wsRz0VUDddibFAgH
	yyWKvWDDoqj8WCAXXMBKFIT0CkEaFaZoKIdyjnAZX/tC0NvBMPvdbf4D6sLzggg/7OqY1q0Xm+l
	cGHcsQTnWR2Ip6g2W+XPI4GqQbZcnuvtTnGDa2phR9VdH7mQPFvoccx5oyCND/tvMXAf5DQ=
X-Received: by 2002:a5d:5f45:0:b0:4a4:14db:233b with SMTP id ffacd0b85a97d-4ec1c92bf77mr8618771f8f.12.1797589490708;
        Fri, 18 Dec 2026 02:24:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18950828f8f.8.2026.12.18.02.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH 0/5] arm64: dts: qcom: sm8650-valve-deckard: add audio
 support
Date: Fri, 18 Dec 2026 11:24:44 +0100
Message-Id: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOwJJWsC/yXMwQrCMAwA0F8ZORtoK5bhr4iHLIkaxXU0mwhj/
 27V47u8FVyrqcOxW6Hqy9zK2BB3HfCNxquiSTOkkHJMsce5TMbozz4fAoryg6ogLWIFcwrKJPt
 ENEALpqoXe//y0/lvX4a78vwdYds+yBa2En4AAAA=
X-Change-ID: 20261218-topic-sm8650-deckard-audio-620ecad32aab
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2769;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=XIMpzClZ4FGHR/bnqhtb5rPZF9yETxsBP1RDC2P7490=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQnv8qUqHn5PZzCxuhA2KoPcg0hqrD1Tv8L/2Vbq
 nrcourSJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUJ7wAKCRB33NvayMhJ0cujD/
 9/Gemq0OcFJc91GjR0Q3oQ/1sZZKNyJ8BdhNIjNrxTobp8cJ2XJ5U/ZUXsKrehNSE8vDOvKoWqh2UD
 Yy+JY3xjOeMrnO43Bf522LvXckQihsjx/HKLizl9yetVaRZWcFMMIxerZpWUVqf/+LDf15qpivFuYD
 Vsm6gWtnvfPN1AszsL4yeJYn9bTYrlpCEBU+Wu/erExKVUW8j++NRWaOchQm8vFXdFP8lgBVmK1d1U
 akls8Kyp86CsaXBo3c3k9pzRReHwxrU18yR0rOTu5OKbiJUNh/fawACXJEF6xH4+gZeiGAVqehJZj4
 ghoxpf3nPJ9n7zqngxB7tTTdD0BSgAe8JPNjWoheJjRtJApkMjYw9xCHnPpJuAj2SGl1PB3IF2R4zr
 M5dqumyGEbbDufH5WICerzahCpcTy2oYdMaQkKfhBVyH+3roxgp1jXJ6e1k3JrbAMb5CYlZkE0arXA
 IzZX7XYL/OQeEgZERPgxH1Yt9CB94gbcan/s7N0U9rSonB/vXY+Qpi8DCs7lb8JkRRWF0YpJSzxcBU
 rYGCQHZU9bMZUfRLCZ0HY7a//72/fyVj2VPJU9Burc8wZXjgGHTgHHZnHkGEw6hLd+Rkn162sP8OLJ
 gHOifsZmGYTKwNJl7oH6gST0Dvpd6cggzTim5BeemzymeMbFzWDNXtwvTi8w==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The Valve Deckard plays audio via 2 I2C speakers and records
audio via 2 DMICS. As it boot via EL2 without Gunyah it requires
handles the audio hardware directly.

As the audio hardware is usually handled by the ADSP started
by the Gunyah hypervisor it's simpler to move all the Gunyah
related nodes to a separate dtsi which will be included by
other boards, and the bare sm8650.dtsi will then expose the
lpass disabled hardware.

Bindings dependencies:
- clock: https://lore.kernel.org/all/20261218-topic-sm8650-el2-clks-v7-0-c1dd880dabb6@linaro.org/
- lpass-cpu: https://lore.kernel.org/all/20261218-topic-sm8650-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org/

Runtime fixes for lpass-cpu:
- https://lore.kernel.org/all/20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org/

ASoC mixer commands:
amixer -c 0 cset name='Speaker Left DAI Sel Mux' Left
amixer -c 0 cset name='Speaker Right DAI Sel Mux' Right
amixer -c 0 cset name='Speaker Left Digital Volume' 120
amixer -c 0 cset name='Speaker Right Digital Volume' 120
amixer -c 0 cset name='VA DEC0 MUX' VA_DMIC
amixer -c 0 cset name='VA DMIC MUX0' DMIC0
amixer -c 0 cset name='VA_AIF1_CAP Mixer DEC0' 1
amixer -c 0 cset name='VA_DEC0 Volume' 100
amixer -c 0 cset name='VA DEC1 MUX' VA_DMIC
amixer -c 0 cset name='VA DMIC MUX1' DMIC1
amixer -c 0 cset name='VA_AIF1_CAP Mixer DEC1' 1
amixer -c 0 cset name='VA_DEC1 Volume' 100

Test commands:
speaker-test -D plughw:0,0 -c 2
arecord -D plughw:0,1 -f S16_LE -r 44100 -t wav --vumeter=stereo -c 2 out.wav

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Neil Armstrong (5):
      arm64: dts: qcom: sm8650: add the LPASS audio & clock controllers nodes
      arm64: dts: qcom: sm8650: add the I2S2 LPI pinctrl definition
      arm64: dts: qcom: sm8650: move Gunyah related nodes to sm8650-gunyah.dtsi
      arm64: dts: qcom: sm8650-valve-deckard: enable audio
      arm64: defconfig: enable the SM8650 LPASS CPU driver

 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts      |   1 +
 arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi        | 817 +++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8650-hdk.dts            |   1 +
 arch/arm64/boot/dts/qcom/sm8650-mtp.dts            |   1 +
 arch/arm64/boot/dts/qcom/sm8650-qrd.dts            |   1 +
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts  | 102 ++-
 arch/arm64/boot/dts/qcom/sm8650.dtsi               | 962 +++++----------------
 arch/arm64/configs/defconfig                       |   1 +
 8 files changed, 1127 insertions(+), 759 deletions(-)
---
base-commit: e7716406bcda18683eb3d343e282fde8a985b5bf
change-id: 20261218-topic-sm8650-deckard-audio-620ecad32aab

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

