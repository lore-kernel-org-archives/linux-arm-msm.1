Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135872;
	b=k+d4Cp0k3ZZeXbofq83k2kK7uBiA1u3goh0xSkm8vCfCuE+MnOK8WK5eswZ1P+ujXzuC
	 RzGxUZ772RY2cjcWPk91i8J6xXGye9wN/GQKvoQoNh5gtsgsSxxmiPGXeNqtxvwKZavWI
	 pg51U1FN2WSqibDIoWD5qsxcU6TL8byj6C6h6jloXrRYHzN6lBVLoIJRsFXYOeAheLGUD
	 YI4hRhjY8SwSonwlfY9+2+w0kpaxPlKgFjK2QqU4pN6E5MrinTVJQPEavu1xwKW8VlP4g
	 X+TytTFcovQLZ6Bbc4Ertu3yV+ULHByK5999WvMJnDXEW9RViqw3q7vxUjmhMEvFqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=SPRyGQhJDioqT3fJDNnmiUausCoPUutFhyAp41afscM=;
	b=PlRlGClS+hkPWpy6amMgKlkEAqh1Id2HHUZrVdqp/pMyOhUvYTf4Jv1LrFMtXM3KEI1w
	 cLkPLMgJzwAovNzKDl3+aYZVC4dxBYNGgZj4cXbJzudGJuNLfDB7F3f6Tbsit+KibUBMT
	 j5vpcG8Or37BtpFugZhv8kwVPISnOIMQrTyff2cEdeHrsDqVHbVn+hL4OQG44j+9uQZ05
	 COAkhqsWZEIsdpElbpw93IUL1jIh5mdBbvrdUdnnhTIu/ZrDuI2Gwhae1LmUNWAQL0oQa
	 W+xs6nxDjUn111K8GoQnVoIFV+QO1BwGZ1wKb54A3LMHIJfKDlGfp6+LsdKVtbliciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="W9F2fw/Y";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD13E606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD13E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=W9F2fw/Y
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5126505cb3so1598602566b.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796135869; x=1796740669; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SPRyGQhJDioqT3fJDNnmiUausCoPUutFhyAp41afscM=;
        b=W9F2fw/YUpAytyKCRFChl3JqdfhJHleiGTwIutl+YiDMtgpE3jKUQHR2EkiTkIRJCS
         E7UAkZQ1x8TxNCoJ/1FlaOJgsiFE1RXUne1XYdyf088zgHwZbpL9CAGdxEX5gZuqxcOT
         HIlXq9ILViGig5Eiamqiumt9ftb0+0hKS1qFUYeQiarH9A29/Uh6KCM7fUxLek38I4GD
         vmaD50L2dr+F3q2202XGk2Ro8QM4FYO7/aS4ydwv0dgnDZyI4ZbExvoAyF9oUsDek6jV
         ZRJZUIQO9mnZTpraLsvsCc44X+E07WqOyKTVa6jGOjCucFgiYFp8S6oJtxm/PwMOIFfq
         01JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135869; x=1796740669;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPRyGQhJDioqT3fJDNnmiUausCoPUutFhyAp41afscM=;
        b=x32j4CLfG5gEhfFeICcs5qXo/gpX+uXUlOTJchLr+1vUmYZDRxiRdWVmy3zOQDjjuo
         K2p2vTpr/l+7OPeVKsgcg075aLl8w54wgsWoeMLmHjiaqgLu6/muQPBgUj6NZFnwuGn+
         iFFxzxLd0uqBI28ux4IK1is/HdGmaoKhmreCG0mhF/MWSe4nwJK5R/PG4/TPrdxEFkbb
         kNw+5UCjXshuRPpfBi0uDatHJS3VXyyCawIoJHjaY9afinNuRSd0MvXsnnJ2GSxzaF30
         sE89mWQClcsKRgru5aBTZqARtYXT7ZbWEdeczgQFIJ8h5YeOvm8ooE0OjDDwGYr49U57
         vpTw==
X-Forwarded-Encrypted: i=1; AL+hErFJwBN3PdG598U6T58vy1X0vzFCvkUuYx7+KyB2QkOMwW5s0vtBvxoST2EaFkN53whStoRnhwMRR6GZHvZj@vger.kernel.org
X-Gm-Message-State: APuU4Z+AB3zMswB443dscO9DxIKnYHom5zAPDflYjNz5UoGXcuhlf+88
	iSoC7gAp+b7RcfKAGjyRj07rgxOvP5ZJg35H72KKO+EVynI9SYrgoabGfHimMyEWhrY=
X-Gm-Gg: AZFdTZePhObJa2ClFecI1L84vxH4mvOSmNhLo/mjzejgQcIJ7pJd/TvJWzIYRywuXRM
	rEHHk+WC/GEnWwzyBCyIZuP46RbYajLuqVfdt/4Cb7EA7eHkHRjT7jOYlYrLSPnXUlNmE4AFd0l
	W0uYMiT09154nduCJW275tXUWQR0nSGnm+JrjklO9Gsjqx6cJ0cBq6tK5228Ax4q3UwtBK76ttq
	tnCyBgHv48azjcc6im5hq419nh+Y+J5/Ko6ysGmvdi4qKCnLqiTW/eHvLxLiK7ZAnNnDZRec5ta
	0MBbLtuiy2SyWCNKLgFC8RLTcUQDKli4fccGus8bHnmHW3w1NA2OcNM1SzzicKLssCMuLt+n0Dp
	c+mHITKZehfnVxzKVCfIv3bugD8CYgXUk6vjIsgZEbFxPXTayvozAfgYRY65bNZZIgLIFEWecVP
	OjiY/hj7tm9TlbXXl9SDN5+hPcMfPlPggs0cV4inmCc9kdPKBXDABiD7cE4pVmKqVRK0nRONGMQ
	PK6dHxdg5LC/Vi4BCILEuDz9gFVnyAZBTGVuq8n6+6eD8Whmu1qFsya/oakJRSqmvHwlgZNYHTF
	333VDHBvfreQNym1+0JmtZbYNl7pcV94BnGy+TDAESsVNdKYufdVzDY3E14K79O5Ui+kbjfLHQ=
	=
X-Received: by 2002:a17:907:1c81:b0:c3f:7e8:235d with SMTP id a640c23a62f3a-c513a4b0ca4mr2943642166b.5.1796135869139;
        Tue, 01 Dec 2026 06:37:49 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1262657666b.11.2026.12.01.06.37.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:37:48 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:37:48 +0100
Message-Id: <DN9H0YWRWU0L.2838IJMQAII3J@fairphone.com>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Vladimir Zapolskiy" <vladimir.zapolskiy@linaro.org>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Bjorn Andersson" <andersson@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Abel Vesa"
 <abelvesa@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
 <76e8da6b-5df1-4464-b831-eee5b7e13068@linaro.org>
In-Reply-To: <76e8da6b-5df1-4464-b831-eee5b7e13068@linaro.org>

On Tue Dec 1, 2026 at 3:11 PM CET, Vladimir Zapolskiy wrote:
> Hi Luca.
>
> On 12/1/26 13:09, Luca Weiss wrote:
>> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
>> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
>>=20
>> Fix this situation by swapping the clocks around to match.
>>=20
>> Found by manual code review. Since in the current camss driver both
>> clocks get the same rate set, I don't expect any changes in behavior.
>>=20
>> Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree no=
de")
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>> Not tested on a device.
>> ---
>>   arch/arm64/boot/dts/qcom/sm8650.dtsi | 10 +++++-----
>>   1 file changed, 5 insertions(+), 5 deletions(-)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/=
qcom/sm8650.dtsi
>> index 86fbb0fd6472..bb771c95c3bc 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
>> @@ -5492,16 +5492,16 @@ camss: isp@acb6000 {
>>   				 <&camcc CAM_CC_CSID_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY0_CLK>,
>>   				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
>> -				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY1_CLK>,
>> -				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY2_CLK>,
>> -				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY3_CLK>,
>> -				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY4_CLK>,
>> -				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>> +				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSIPHY5_CLK>,
>> +				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>>   				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
>>   				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
>>   				 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,
>>=20
>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>
> Thank you for finding and fixing it. Fortunately both clocks are
> enabled/disabled together, and the issue has no impact in runtime,
> anyway it has to be fixed, and also the example in the dt binding
> docs: Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml

Sure, I will also update the binding example!

Regards
Luca
