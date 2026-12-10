Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916785;
	b=wNbsHnBrhW4HRvi3lQ4ht8K2RG86FxXHrXhygJUS6LBiLDMa21lcZhMvIZq3ykTgar3j
	 D6vScIiBPDFICEyRwrK6FSEAr/3645oE+w5yNjivzRWDGSNCek3E/p5zjnQbKnzxSCUEp
	 FI7jeFtIH9e8E15H53zI91F3Pt5oGygvxyvoHs1QugQ3mK+OKuqiwN0uC067XM1FQODCX
	 z4jHx3tIr4JsjA0HdaKOY9O4NvMQ/iQ7Tas5NLeChL4WOgbVNlgo77SNu0Qnnz9C3eRc1
	 8/lJK3peFQnKJL0GbpMOfk7ZUJFzN9+h1eLT19Kgs2/T8DYQTpyNPWFoJEBb9fdpWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
	b=qOIHu2azZ1d1Cg3vz3MtlUSI6eVSUoLu2YjTiZN9uVdC1SACKra3aBvAPGK53aELXskI
	 bgE/SeoY1z+ZSrUybXBYyr1Xci55+4nfakEAgQSKkR0yVmTEsj3Acf75bwyOo8MI+op+K
	 D7s/kHwuamEBiMA3Qu9IHAHKtoD6yZJQ4TKOhU9XFDx7Q/wstw6pfjmUFBql3H1nmRVY1
	 wBZDyCi8PRewlHs+Ym8nQUr36JJP0WMN+Dsw+/6hWVhczsdJo24bStbtoLKllgrVlstoo
	 HW8OfLXudtZpxzRHqe4Nx1QEikcXQp5sLdswi74HhNNO1UQj5FT4kTugxoFVwN1vDjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YvxRi8xx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kfPbgsVW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E58C606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E58C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YvxRi8xx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kfPbgsVW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD3Iw8098037
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=; b=YvxRi8xxKJOpLDD6
	NAAwhQXVUQzhmL5xi4i4LXrMYtr+S4fg686BaFwYyZV+3XamjA5/xaftWSjtk2ta
	v/XD8e09+PJLgnqDsHNzyeq6OgMwTtVeXrthbPyeHTN2Cvx4T0qwCX6CmZUPuNsL
	uSoldv0sD7cm3Wspzxum42B682/pGvbzYdq3Ditz858sBf0M4MQ8gmPcI0XwyvAT
	LaWUVsjQg16k3k5OsHsqLOXzW5qPgKqvrpnRJ0sKe/YU3FZY2qQIU1QK7/bFcDMt
	7zOf27DZE53r0n5880V3Vnlulc3mArSdBV7Fj04nQQA8VBwcW341syIiI88VCDSv
	IC3A0w==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghx1h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:04 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ca26a454so55865137.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916784; x=1797521584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
        b=kfPbgsVWVEhnPzQsscQ6/hUD6fQosIEK0hmKh3Nz5/n/NZx4KDXz0noEgNCcajcJh6
         kkfUxL/jTROpKWgPKNCrj8eRmgeHp0CMc1VhEjQFG7HDnAbp5U40i7Kws6hdqLbWDtfI
         +fi/SMxsY18Bzvkgg1sTeGFfayZhWjlUUbjQzc00OsSnwX3lVnmjvVyVnKWQ53u5Bpfg
         iGmW3TylhRXCfbqOuAxXwmiHfDLESbW/dMSJ/SY6Q1iyaUK9W+ZEafH+5ZSDdz+5ucGD
         awqwFakCbKildscV/AduG71VlzhLdUYigtoTCJ9OimZIcayNDn/i/kJ4/o/NOT4VhOUb
         sSxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916784; x=1797521584;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
        b=k7X2VcAxPYx6sfJkRktBD5ZM1WwEBsqCdlBZ0cudcjzqNoIQ326uMpSUYuSvQO+gdD
         aWUWCks+g7I9ws/52Ob+3Rw4/9zE1bPcJmQSUZp0Hn33PznT/xX9QFWVZ1hJ15H4to81
         f4R7zFfeUXM0Fl5i999evWrJM2eQWNtUU7aPyfelEFF/KYIWwR0gU5eGp//4mi6QpLBV
         kwt/obpQsUaigkPJIX3/nzY8EnGDulgRdqI1Og6PWRwAkRG8lBoHWTH8F10Zu0mXOkfM
         RDzylHy1xRnS+On69DLFL+q8/nKM2iCzq2vUp5yuRdv86vfico2US893ZWxhwqld0053
         nZIQ==
X-Gm-Message-State: AB4q+uHlp0GDpvB7FDYABi5x89Tx+I3QqioZ1FuMoF0Dx2RBdul0aB7X
	tyTRZ3uUV4B3NLCdx90y16w0a7UpnsDNN0uQEV3fUVKPv1cgh3qVuAcQE4z9FOYJK/tMEYfYX+y
	YgiVu5AsF94toXAZ3/FpZur6EpBk/ICZMAKYBQOSInv+UYwjX9MGLXCfmVO8afjPg8MxU
X-Gm-Gg: AZFdTZeajVvyywe9Ha0iWEDLaTp/FIr9Jkoi6ChaBLzQ937iEG9ZPPD4AvQc7cwJ148
	obgRUl+C1xNkwcnVuWkn/NT6+53AWGz4NfmG41yuBubWZUsu40bIfyOu2poR2Vspces0R6A/oNb
	SgtSlVYY2bwqZUtlZmWHVUfa6eX5f2IdfQz94jVF22UJesMfIlkWukwABdjh17yQvYdiRsMSMl7
	324BSMKAJH/b+zmmPaq2qfNmy1b2yzuWlxXsZWn4WP9LTb3AtxsGBsLKIeIx6EA030infke2xRF
	KpUY2B269XiEbhXWM1zUGZd38pR2hCyUx4kNXzWvMEp/21H3ehgtUpudu/s4wP7GthhrbJd72Vz
	yO7aL3uY8vCo5P0ym1OQG6lGISUpQOSY6P0I3qwijFSoLjoHDr6acsHQY8uZyvAaSIL+6ThQ=
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3252778e0c.5.1796916783575;
        Thu, 10 Dec 2026 07:33:03 -0800 (PST)
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3252722e0c.5.1796916783053;
        Thu, 10 Dec 2026 07:33:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8153sm200942766b.35.2026.12.10.07.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:02 -0800 (PST)
Message-ID: <d5b71208-4636-4d10-9c43-8876d1bc183d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:32:59 +0100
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
Subject: Re: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jK5Xk1bRI98sSy11FrjBqYCXgH6NKrIn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX/fQDHyH92MUA
 9e1rZ71M/WVpNKclqA5bkZPGIQg+gsyduK69pL/Mwy+d2/h6wJUm6ciOxa8ZS8U1SbSHO2ouUyl
 zkYzAZUDvFEJfypQ7+eK59tJlE4GPooP48aHCUNoVSy66BKPeHD4P13nxdvZ+5ulCpZDXs5gV7h
 ko6ba4kYdsI04U80UoKlais/dzJ1nNK/0KQtxvfZvATkcFsawJlyGeb3WghZvAaegtxlA8MKa9T
 n8Cj/jKeqCABJNT+RqT8cLtJLLqbMy2iJ5UK0dDn1/qgP/yKEe6lPuMAwwVX66vZ8BG3IJL1N94
 QR+bEuJV++lGIR2+LqqxvbNUK4804hyjWBox8tpIg+BkT57hG7q9llvDx0D8ikCijzWuaDCs8lt
 8z0Xn8L5kLAoE5Dtx3jQYNwAPIb9RPTf2BBn5H7mx/CKwetazSQB5+7+4bYvVzBUOyb+0tbZ55h
 P4aY42sXewuYygtsVkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXyqkw0aP8rjjJ
 4dEOEnItX7dsEn77XBOc2lgFCLNxfpVnMbSm6aTJwf4RfoMCqeQ/UUHTLAI+W9pQ1b1nQ6EOKBM
 keS88B1ucY47rJXfxWlUxrwmCU8iS+I=
X-Proofpoint-GUID: jK5Xk1bRI98sSy11FrjBqYCXgH6NKrIn
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ac630 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=tD3WB8m0ovaZYqkO0MgA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> @@ -13,6 +13,7 @@
>  #include "pm6150.dtsi"
>  #include "pm6150l.dtsi"
>  
> +/delete-node/ &cdsp_mem;

That doesn't look right given you're enabling it..

>  /delete-node/ &rmtfs_mem;
>  /delete-node/ &ipa_fw_mem;
>  /delete-node/ &tz_mem;
> @@ -585,6 +586,10 @@ &qfprom {
>  	vcc-supply = <&vreg_l11a_1p8>;
>  };
>  
> +&remoteproc_adsp {
> +	memory-region = <&adsp_mem>;
> +};
> +
>  &sdhc_2 {
>  	vmmc-supply = <&vreg_l9c_2p95>;
>  	vqmmc-supply = <&vreg_l6c_3p0>;
> diff --git a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> index b9cff60efe6f..8703dcd0021a 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> @@ -13,6 +13,7 @@
>  #include "pm6150.dtsi"
>  #include "pm6150l.dtsi"
>  
> +/delete-node/ &cdsp_mem;

And don't worry about this, presumably this device will have CDSP
enabled soon too

Konrad
