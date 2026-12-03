Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316569;
	b=C7EXFbxr120uYYFM3GJYes2vlrhvY9JdvcinPIQ/5p/AF2AqlNHm3NqhD1xjUWkqul0k
	 H4h3obNFKZHNiktsr67hNScZdDvLOBOicU+0PYlf3Lnr1wIE/3Y3lRXJxROiFtfa6LOqG
	 1L1N89/6V+xs1ivy8g0iZh+cc03Jxl6+4iy6+wCp4v/TuN6HhwePK0oTdsTdR+AxHoQWt
	 q+nrjFxebUIyaRsma0ywa87NfecXO2oGgDcDlK4xABIz7M/OsA6izW9MHskGoeq9nj2o5
	 wtGqbvCYjVnjgAYrWDvHp1h/cBLCb7xxyjzmyxnN1ue5wyXKppc9YXpdLfDrizbHg9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
	b=k6dfSWx8Nr2hNzdeVN59x/hJBDCzhwxsZteq+qMiCbgXEy+iNUIqB8pdIl1WUZV/PKjc
	 NVJfyu5hmTWJCHnONmY05sEVaUf7AFKacGMYY1wXZO+M/qWjLimGp5FdJVj9cC8UoO/cy
	 YGo1e93yUoSQoSju+IxMQbfRbBG92E9dJGZAtCUpniyHFe5l5YA3Wz5gcXs8pILNxXpVF
	 JpF0XurIS4I7+4vZII4CVuxbKDtNfQ9LXEIP9tpajU9lmiEPN426fvcmoJMFdrpRmOdxW
	 QJsJQbTawIehhZ8I1aFbCf7ItDxxP/QTTDPBo160bCL0XqJW7dSKlUps9IZ5n0/C+/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ILWSQgv9;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6BE606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6BE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ILWSQgv9
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so54239f8f.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796316567; x=1796921367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
        b=ILWSQgv9W9At1CfVyB8p4UsiSqCHWbxn77UUYQZttYr6UcggakgsTJQbCVZGVTRLNe
         Hbum4wJYcSC2WWjy8c8Iv8c0ye2puCNckpxlq4t2lLvX8n6eQ+bSSKr8VV0DIheV7AYm
         StbfTlgzdS6w3I2PSlNzmEB8c24NZLk3XLpT5AFkdsTL/Dx0PwSUNjvNtpc8UvLGdBSe
         JJpdg2C2QcfaGW8DWoC4V2GHHp7n3rFlMZhJcah4C+QIPtGEOQBGE2Ir9kV+inAanuXv
         1HHx/ayAwhRMQn0hPFowutXPVhOlUXw8KKJDQH7DHgUdPk4AtfmGHjcSdsQLiqFR/YLG
         3WRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316567; x=1796921367;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
        b=XxgCIWcaauYmKCNBa80LW+IE70z4mpJuP+qSLVb9LuP9SKLDcSoNDmcJ0iixcODN3j
         g4R5WlgANa2EKn1/yilY/joeTPihA4dKVHPPFalRIUsBHOZBM3iyNUSleGRKBYow7Ois
         zDGh2oUWwIvTlGyMdU+QPOhZgu0iitqFVCZkFxSMvMUc0yl4u9q8aj9hs8sSbd/DMVjk
         uNCue1fqh5//HcIRHtoK8qRvkr71hmKBeOsWagvbM1CQHoA5rylik+R5X+fhBkvsUBfz
         c/uR7jV9OYUH4gdapRc9JdU7il5kcEj5iW683MMMjI4Y4oylg5jgKJ7UB9nWUebWFZCn
         Q4qg==
X-Gm-Message-State: APuU4Z87lslNy4DFu+dGHho0OQesNqGaxm/HuSOlBM5QxQW6wh0HdS/T
	wjt+A6qmbEwO3zfKDs5hw6E93YJ4u7jfEUBqS9ENEmzAYxWp0W7BDsP5CZZH+dF+EbQ=
X-Gm-Gg: AZFdTZfmj8e4uOJDwPLEaDXB9wdzJv5noUW/RDVU0nWEarDcRRHrn/9ntntJc5iOekA
	IjpiJ0rYQ4V4vMbE6+kvOGLd1iXZTVBxst1fG5/OxooTCjQEFCNm+BDzzsR/hap+GEO6zpCaESn
	Dy0r3ZRcfLuwBNwmqfcHLF+E29C3msV/Xc4anGexUy/TUt9yCHr6aHnQ65vpN9q3/sXeShrvre8
	TMwkW8CwVBvc976zGOiNzVrjtPrWVmpNE8ihGVBWK3/8lQZLA7Ye+OEyYHQl3BcT+/BGuKNCbON
	EGE/jm+BnOPEtDR4CRRy5Dd3kv3Aib/2nRbqfK10gUB2l6rODrfRINWo9kJuDMG0i3jBXBpFWdK
	ZAKT28fjIyNrPSngR306UvkqgefKu8zr6CHeSmxtPYrG2bgk1ANGoC4fvNGxNNZKanMyXwNoCpK
	w1iwnJivrR07S26E9fbwfTFFahMjTbNr0qGLejHWImU2337YLWh5zlkz3dxnPUW49+5KSNCIb1Q
	Oau74XUZKte413Ycz873CFY7YO1C67lM2L6GY2ktknXTZisHo4GOLbs8KhQxFfNn40FWszgevVE
	Ape3JLS0/yhOgVrTqDbZ6BKfHIdrPNR6aA8pKvg6
X-Received: by 2002:a5d:5f08:0:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4abf5b0a8fcmr77712220f8f.4.1796316567557;
        Thu, 03 Dec 2026 08:49:27 -0800 (PST)
Received: from [192.168.0.167] ([109.76.79.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm152956f8f.53.2026.12.03.08.49.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:49:26 -0800 (PST)
Message-ID: <05a5ab30-ea60-4bcc-a8db-0a2b2b380a96@linaro.org>
Date: Thu, 3 Dec 2026 16:49:25 +0000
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
Subject: Re: [PATCH v5 2/2] media: qcom: camss: Add Glymur-specific resources
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Jesse Casco <jesse.casco@gmail.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
 <20261203-glymur_camss-v5-2-960a6030ca6b@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-glymur_camss-v5-2-960a6030ca6b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:21, Nihal Kumar Gupta wrote:
> Glymur has three CSIPHY instances while X1E80100 has four. Reusing the
> X1E80100 CSIPHY resources also exposes CSIPHY2, which is not present on
> Glymur.
> 
> Add Glymur-specific CSIPHY resources for the three available PHYs while
> continuing to reuse the common X1E80100 CAMSS resources.
> 
> Fixes: 09d6c30d3fae ("media: qcom: camss: Add Glymur compatible")
> Tested-by: Jesse Casco <jesse.casco@gmail.com> # Asus Zenbook A16
> Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
