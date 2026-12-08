Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770033;
	b=pqsS+KnOsmYGhm1gryBtfsFpsYTxVAFDjTqZRotDPTtYbfXCJ1hBqEQa+/IkkwRu93YZ
	 z4i/+3JBvlLFV1KBXGNjORgobBvvJnPygVE+nfjoGMfXbJ/oWldpY+Ze2rmXPZikez0oF
	 AsbVC76K1sWOL9qD7bFkUDwpwVNiFtj0bv2pOsbuCa+2GgCXGjx0swmWfC10OkgNIhtmY
	 LIO+JBTWSLiTZ1d3aan52rAAmSIdgS5OiQZZX8hkqecvbj1vFi8lf//DQtUD3R66JY23Q
	 G8zzr3NOyGRKqzWHVvg/pG3Mb/12XpTjJz2OT6J7Zg5c32xZ0kf9nsl8VF/g2bqBZzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LYryCcs5TOvbUNuFeGIGFMwFiEKB1dwVNNittKpwnbE=;
	b=uFsyU/Km6R4aJrIMWl9aRmeXsSr4Y7UwIQSnE57IAsQmJS5r41BLKcsE/Jt0vSVhK4Cy
	 NySmZ0b4LZHIagvF3bNqjzCYdYcgSnwZ0Zti3ged2oYyCJLPwgXxSKirQYvDlPnl/7CAW
	 nw3tJ3sBxoh68ejediRJ4DFFM9GckHVlZWgJjJdYGfVtz1CU6cEXUItGEvIYrWdSyxhry
	 r43pnmnWZPUKOfBtn0HShYzn/WY+7YnPKYNFBkF/PPcEq1Vv7wP4/1J4AqY0wMSf6ckeC
	 QBbfy+3dyd7ZiTVxFwwqAx67OnEtkwW90qTQCElBeFukBBgVQ0R+54nsiGk5VQm/bYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="SyD6H/6b";
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18FC606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 22:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F18FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SyD6H/6b
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so26272e87.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 14:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796770031; x=1797374831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LYryCcs5TOvbUNuFeGIGFMwFiEKB1dwVNNittKpwnbE=;
        b=SyD6H/6b3M12dkmXR+J4dIy+EdSnC78Ocq+wGshj/PaLjFc3dEpp9TpYeHhUjjs2ro
         3awoXcqrJggqqOqtcnEfngyo9bN+N+b5yUeysmkE89ltYHPSW+s3uBTxKKtzKKS5WENH
         XFCXXt7sa2ukPun8AbGMQ5X73NzfFditoVdVIQGkEijTToXrjflzc2/L3nY53CAor4ja
         VwAOrvE6mUZNBUKno/c50Aoja1vWIFsKaENMKkFjXh80PxHSBd2Yg8tI9iti+02mrLhc
         9iDnDES9ZbfN5ZRBDQx3lJea5EfuK8tBDKjBnIzE173Q70rp6fV/NNGBFjRQRGPzKHHo
         igjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770031; x=1797374831;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LYryCcs5TOvbUNuFeGIGFMwFiEKB1dwVNNittKpwnbE=;
        b=ApLgUOxL+eyqUBU3DYEikeq03J7ZXlTTk4YuZY5q9iRiqyX0bO0K0LSHlB3hGF9lnL
         qyo8vHFCq5CBPWreIqRcxQwVdo5Dv0E1bmHAL88IlNop1Jn/TDgNc9xd7+6Ugu+G9Tij
         uRVaa7g+5rM839jiE/9WwktFA6VYxFj2jCiPps4PGLX1iwApUEQSpJ5WhT5BOEiQ8n4G
         MCKEfrGMZaklbPyYYzyWsuP+vh9vLAUcnw5O3YHhr6RX5d4WlD6gClo9Sd6llIobRzdj
         NC6K86xa+e6wzqdCOiGmcmOFNVV946sio36zhFvhaQCQJx94ZcpoCE0DLkbL+XTVv/bn
         TaAA==
X-Gm-Message-State: AB4q+uG6y1tC3oPoT8skWU7HHIiF4gqq0QDzJxuot8lcpmPm+3KMslMB
	G7z1LP+buUTMBHVe/9gaf6txFSSx4zRCKmZQKD/JMtJQUAFVsPjlxNYie0tP0rnb7Xk=
X-Gm-Gg: AZFdTZd2wlQ50lW60PGsiM4Y3POIzAMX0aRkFYCaS9iXlMyaKXnpPgVkt7DSCBCRc2W
	4V0JZIf1IJzCgXzE+VSmx3XMOMCOtXbRYN7Dr4/sk/gjquDGMGBIGDBYDNT7Gko1f4nJbrAuBcI
	o+KBExddDboFd9doGJXg7eEa5p2RL50DoIx0/mWWOBEPKahn927cQoehq5WYWZGZeC6M1Vc4qB7
	3ZLafxdEy7bmN98lPBST4qUVyvrBx15MaUngQtjcj/CEwxqdAnOQNZBqce2wr92i4hAhrcuLH4B
	Svsi2uZzr6XZfeyW4yS3cUtWtGeXTEwGmF/v4A2U/a4Cg8WtQciinoE82c5HgP3/lReRzITagcZ
	y2l7JIa4yGDQQT9gv7DSBxTm2stT7pjo5L73DgrCv5103IwOK5q60FdU63G6uEespVzoMzuX/t6
	Vbaa41bDbWrepfAc+GW6nIqX7opvfQdXcdX4vNMOXq9FSjlY7eT1GudYvuMy/DDm3RFaU2d+Yk0
	nxsy3ASzS4rqqFgPo/InslASTCvWbVbB8PeqtBtuXQVepGOOgG222GSGHcetjapPsz/B5YVseM1
	Uzs7W+hJlrpeEgBEXAt5FGou4e46UQVnXedTUXkfbhXWB27lJHsKWF1BWFfsm/lpJu5SomH3BXC
	Ng4dBZw==
X-Received: by 2002:a05:651c:c08c:10b0:3b0:3c4c:4808 with SMTP id 38308e7fff4ca-3b0447ec69fmr1475181fa.2.1796770031238;
        Tue, 08 Dec 2026 14:47:11 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743736sm952631fa.2.2026.12.08.14.47.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:47:10 -0800 (PST)
Message-ID: <393df700-9db7-4d4c-9c9e-e79948becdb5@linaro.org>
Date: Wed, 9 Dec 2026 00:47:09 +0200
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 06/10] arm64: dts: qcom: hamoa-iot-evk-camera-imx577:
 Add DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Enable IMX577 via CCI0 on Hamoa IoT EVK.
> 
> The Hamoa IoT EVK board does not include a camera sensor by default.
> Add a DT overlay for the optional Arducam 12.3MP IMX577 Mini Camera
> Module, connected to CSIPHY1 over a 4-lane MIPI CSI-2 D-PHY link,
> clocked from MCLK1 and powered from the CAM1 3.3V supply.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
