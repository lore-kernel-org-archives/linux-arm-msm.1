Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589496;
	b=3mOB7DrKjxYnZVM+DAa/PtXCYqC2G9ILe8HKymr6+da+9gN57QHoXtOrko1SNb6335eb
	 zvZmz11pbz49M+8geWqgjJaqlsvKkjH4hG9QTYMsS793+rmak905RkUYKdAyKYVU8+n1X
	 9SStwFXcg1WIFwOTRCB+CW8lifU2BayZ/x8YJ1skJVkaES4C7dM5GY4CN6/qVdL0JDRer
	 L+xCB6Jf3wgSWBMNKWNrk+SGbC/BXBBj+jxVceg+SyB9YIV7Mnl1l2t7T4/r6Gr7Du9Gk
	 zbFNNbmCCtHHBe67530Y1JQvyj6QkXIlfTKBWGbn7ytOHtV/9hPmjBRxgGYcN9bxRFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=4oYL4pJpth4b6q61sdfkkxsesfcYsa4G0K7or17InWs=;
	b=I6MDueKRjaV5FHKl8FuhfI98DTzS/pMEXamjoN7V2noRy9OK6gmZ+K96KE+Bn0ZRcdPt
	 d+2DeuLHfP1+Kqe4jeyK50WtGKadDSr4Mvj3ZZxUVl9bxO+jWCrxrCPkcFFGGLiQYTGv4
	 Nos/ydJNS1OEr1tGO4K8BM9w7KhuVktjiwdApUhhfGCRpokWzuyPy5HsEQvSUVu2Qzm1E
	 js33s/xmCxiT2PCgfffnZOxJaChO7k53hmpfY48oXSmT+d10KOLJLwpsTRFM9RJFg0M2A
	 oKxisaZ2qqdgxZGTuSImsm+Q3aZ5LK87UzYeNljbDNA8f6kw2SImd0w7bFN90agvplQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BgfrLx8W;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CB8606A6A8
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21CB8606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BgfrLx8W
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so16670665e9.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589494; x=1798194294; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oYL4pJpth4b6q61sdfkkxsesfcYsa4G0K7or17InWs=;
        b=BgfrLx8WP8dRimthjDp06NyEJgkHdCy4/Yy+T37fqKCdThD8k5f2m4KZXXlImOwEvc
         HMykdhIfTH3FWyv8fB0N32lIHmLviiNJRwpXNAdg83TTwKGUDVqqcMhbpHzjCNAX5Dao
         g9WZZEYVHLbiEo5QSQZZWhFXPf1F0+XnhQ+cZS29+UlX7DYy7g2puGWyLQj5Ln1xbc14
         Pjt96pzq9ty0h26ybiKG0SS4n5I8/MuAboS0BrQfNZO7YNjGni3xkjJtyV6dbynxkjtq
         6xmAtmDKtd0wWZaEUGCVCSA00s/XQr7TZzgwJsdqoa1IrdlzKcquiiKSRQaaD+wy0Qmi
         sBzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589494; x=1798194294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4oYL4pJpth4b6q61sdfkkxsesfcYsa4G0K7or17InWs=;
        b=z8I36GfQ6MPQ9YQ4fDIt5Ie253xOY2KPsa5CMJSBBqDc0WKJd2a0ODrS+9m7qSBlpf
         9NjQIJjo+y7pLlFpGKgNm7rfyKpShBP0+DlW1ACrNlHNuC2g2wBzuqxtNMpYW4eL4XAL
         PSmwliTCI07VvvwPXtzNq9Ifw+LWLKNsatCb3uoCOM6+dxA7L6Cd2mWO1KjU3bYPKeUo
         HrNXbH9K8XQAjaXBrYuB70gq8hkUf+3/ee16QQWD2U1x64IM5XqrcdxuI0RDiAyLhhja
         6iYqKf9D4Qt8I9pv8tFBaGk6XY1lQmQncWRNz+C0jZjqlr0swYCFKNM8rsy5rGu10ApV
         K52Q==
X-Gm-Message-State: AB4q+uENhLF0nX8R2scpedP3ttT8uOSxMWXlzyn7WpHqvyoy+u0dy5RU
	i01XeShn5Z2eJIcVOGebmmD+Ou1gewKVTfQoCkRcJVMFIoHXRpBwZr4mgn6amtaMxeo=
X-Gm-Gg: AZFdTZdwOAFnwCwytmBEFxUY4PnW+O66ZcRsiEoMUKxDiMWz0nSxwRLJHrADt3uo/Qi
	aNOVMMgcsQCTvRFvcWwhASuFDlZ2EQhvzo9/WX3jZRGmEsURMwNvXQwzm4s6eXFCas3HzWUEze9
	0Hu+EBTElOltLguhgV1FSHyNEI3bXXkrw7tvbXHyoFlv9rs54WgZjq5R6A7HiTRvRcuGe4ir8ih
	3Qe490Lf6DuobDp8ZIml3+rdYUEwslU9SCjOU6sYSOUj9JGzEHT8AwEhebz94M48StzujHte5eC
	cRQ485w32eAHqHgzEjEiwlx1zaIFxNkxAns24NCqKnZbHDrJyXWF2AIM4vUPHMWduoMjSCTK1HW
	kEws9XDXqHiW5azUkIOyJzd03PmuD6Ub87kp3B61L6/zjuzIhtHmfIZy1mB7JwT/fbOXou5NNWU
	TYwr19p027Wzo9cu4uhbANC0+2tFlJexoD0I0vOL8nXya5T36AeQYEpne8+ID/RleggbJjqgsDP
	sAtcojTfY9S2jRcr55wUJlGedFrchcKdcbwXIYRuATofw/Q6jlB4EUCVQpFwcrD0o4SHZtmcoFd
	c5aHLNWnF2JSB8YFdV9fUTGPLqd9f1D1PORCVrM/6dqAv8ujxwd7DBlb+uIdQraJRDbJW6+zNsT
	Q4oTQwtxYipKJVD9R
X-Received: by 2002:a05:600c:4e86:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bd9df44f36mr90377535e9.4.1797589494374;
        Fri, 18 Dec 2026 02:24:54 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18950828f8f.8.2026.12.18.02.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:54 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:24:49 +0100
Subject: [PATCH 5/5] arm64: defconfig: enable the SM8650 LPASS CPU driver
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
Message-Id: <20261218-topic-sm8650-deckard-audio-v1-5-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=730;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=S+4t0d1B9wjXVkRmR5mwv1sHFFPKEgvLt9SDFl67BQQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQnxWgq79wxK1DAFkHS4Fjl2IjNiBdGehPnUlnxe
 bvLEYAaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUJ8QAKCRB33NvayMhJ0T9pD/
 9+tdaWeDa+gcc/TV7PP4WU1y5wei0vbHw9IdjmGPSLzcVKhQtgLU/oDj+J2nNjmjJOUJBkboMLT4FZ
 xKGp1P/d/ENMYvtSSweOysEVdD6er4kswm7tPvvZzkoy7niUVSarAa7/Ec7skBKBv4VpcRVKJgbzLC
 jS/QomYP0+Ah4hDvN1YXtWSeuF32R0IvZ7yI5EtyWHogpssmQaPnIhXxIXYX1xLDEBFY6j6Na7Phs1
 BU9CIloM1z7XeZVrvcGNrIsle5SxWvNvswIe+pZDDvf6jsxk0VofjCwIYvEHCPvPrjz5SsgUJIdTku
 Iw4ypmhJB9JAl5fqthGoir9JKhl47GtoxGuat6r7TFCJQoHiKkZcCHmbKM+1AwbMjJAhSwnGn3crbf
 ss1DbbwNPYTJ2rUvZ8H6h4w8q0hg+Da3gJW2ZxmvsqOdIo53atsHjSlZYxwcL4rpe/v4qeNegPBcYT
 7bn0A1PJcI7ZuyP1ROiekrOps7nU8tSOOZC33z1oGkkVi+JnW7ag0rfBNmm9hC9+srsbd8VgUDM+57
 UKvq+9jGPW0Kk68d63dvyBvGXTf+krtSudjuouQ8ElNduw7gZ8lv4LMec+dU+WV7rwinCI/mNarx4g
 DaVs8bh/4GvA2e/t6EURmi3BxJzySV2V/RCYqfMD5Obbn7yWaFsmCs6c0f5Q==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Boards like the Valve Deckard drive the SM8650 audio interfaces from Linux.

Enable the SM8650 LPASS CPU driver as a module.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..e91bb895bdd5 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1130,6 +1130,7 @@ CONFIG_SND_SOC_PCM1681=m
 CONFIG_SND_MESON_AXG_SOUND_CARD=m
 CONFIG_SND_MESON_GX_SOUND_CARD=m
 CONFIG_SND_SOC_QCOM=m
+CONFIG_SND_SOC_LPASS_SM8650=m
 CONFIG_SND_SOC_APQ8016_SBC=m
 CONFIG_SND_SOC_QDSP6_USB=m
 CONFIG_SND_SOC_MSM8996=m

-- 
2.34.1

