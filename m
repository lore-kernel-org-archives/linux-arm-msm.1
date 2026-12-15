Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326564;
	b=ls/6DpgYBCowzI+/cTI3qXHltocEZhaGEH/jlCEENgl5n2eQlr3MXP1+67wBLWisb4DT
	 Nys/eYsfptb7UXWIhkT0X/LSTgrGPZvpLFQk41GiUAmdupa+9XuWDxcW2Qpo9tY9Txk4d
	 FoquFWPlVbNAcRrEmEHxpagdXgaBA/oAA68RxhO7+CUNN4cFl57yZGQBoC0edwGol0A3X
	 rm1pnuvfto6vyELD1CyVlrz/2Xz+/UTCTpr7TKx8E+Bm8FsBPTMoMkxTHZmVEFyG14PO5
	 A2WRYPEKPrKZv3rQ7c2pf+zQVY83lE3J+XABUxdL2c70wpYFp4i2A2qdx21fp/v1PgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
	b=h+WGV0Y09alvjs/BXf1W7LPGP9tX/mEpORFTqNM/optHN00BgPf0RI60Ik9LpGusTXFt
	 i/N5ZbT8Km5aZHQe0j3doXbA+0LDOaRll/StBEZW+JN8lI4auHXZfKj3Gp9yidVj9u8dO
	 G7gW5lGnLBeuAVGPaf6PGuMOTEqdoo40NCgO9YgJ0ZaoMJ/wtnf9+F+xgSJt76G8LJr/x
	 rbmBaIZpomua/cGlWq60DKoOUOKbeRq7ey256ja4HiCq57yfCe0UlHC8Gz0sbH1r4pYfr
	 hJcihSkCR1t7rSJqktyBbxwJeekGH757axsDnLxDzY2KZusvo1nhwJJoFkmLymMI2vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCEh1Llu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A24606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCEh1Llu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GHXk2763032
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:22:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=; b=m5ZavCdseQiIYqJh
	nFCea/S1Fgo+ZfYl6PvjwQBAP+O+i8d5eChIcP3sNc9pDIIZiznSBfiYbr/JFkbc
	Jz/9BpWGMcXhzv8ES1fO1WIi/2pXq5QOceZlGL66Qz+j1Wqmnn2tSBh+s27BucNf
	XHEkOk3dHKQWe3Y9oBTdK/ehWOPuwWNH+pezDTKpSi4++WzlMNs46qRpfN8ZoALq
	/G9Loj9ISpQYJfyzOrK4HPydeLBIvnjeHPyDtmsi4f2zBzdgJJsdCLxobiLDOwC2
	N193fviIzbAazXgiDN5MCronhrMGdsYgMCY7zXnrr3xjdWxZw3cdg+H5fjDsCldl
	Mndy/Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5saf03-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:22:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495e11a684so9877785a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326563; x=1797931363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=PCEh1LluY0z8OfwYpxdoJW9p6xfbWHzW7f+M4DP4rJkQ4mGrEmFe4WZVziT5BqN4Y9
         x4ppSB23VfXh1P6tJ2aBaRhah0XrnPdPxsdl2xbIP5l2JuNQpqGXecCFhEKPIOy7DL48
         vVrh7i/ZFKzeYktVGHT8VIUBHDhgTGVboreYpHKXOnsoEC9KDQAUeW4f3nuXW5feKORH
         FU8Yzx03yq9Fvytwpi4OVhOr3z/yhBZk2JpH5kkXYcxjnPcfoDgL28jOKvhSjqqqtZIa
         0QoToE8ye5bsuPZSePRWTTT6lYH3OQVzAYVxSs5PReJGDmQH62LywFI2gnuvCzRJmLTo
         LxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326563; x=1797931363;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=Om8qYgske9Gj8YQLrcwiVIybTnuVe3beMstmQeDN9yk+yJ4DhBDPeqKyVGQDN9eeMZ
         imBL0kB9Wqtm1Qp9oG4JUUh/q5QOi+Kw97KUqAR8G967TJLZ+lD1QkXxa8QIOPECO553
         fK0vwavyHm2An6b1Cl7qF4A5jLT0XiHK5w73c0lnbfOFvjJlM0lBkmVDmwcmr3Ruru/k
         Nh1nAYbSbTFEIYQHZsXJBxIJWgIIOIiRJ3gCs8JcYmbu60d6XbXcqiNWcidJ3PGkrvwr
         h8fkc4Ek3WqslTHgsS0suS2IGoIzdCQK9BwK3zh4KDORrWG+GFdR+7TdnZt1CNGSil73
         toHQ==
X-Forwarded-Encrypted: i=1; AL+hErFLblKapacjz+JXmEXQkuU7E2x/AtjQU44hRr7tS6ybH0day+Rnar0EQOLWXw0f0F+Kxq9uiAeAEeupWZRk@vger.kernel.org
X-Gm-Message-State: APuU4Z/3CDBctJ5FEDsMH1j8t7dTMsDIdo3BIXm1Ejtn5hVYs5bfjoyv
	VfuQurKYzN21t0HLuGtl7xEkCjPkMkmbM9fbSJw8HwFdkyzqhAUBtwwYc6QWJnmOKOJWg4WOKC2
	1aBe8RjtqEwn2zGHwSbX4BR/TO/0k3QCOOxjLS6QvGrGBSIdZlCkKILUJ0JLiPdDZozDk
X-Gm-Gg: AZFdTZfS5sauyjy+d2mSULBF7S9pT3Edoax6NU+pa0MSs61Q3SBB0V8kj6xuINAS5u/
	X8y/lNnESLdni3b5ou+u5DV0Fitt+iyGb26mOPANEAhhNofZESNU+VoJAUeWwmxH972G0C949AX
	CJh3eGEN/bAX/EgV0TJDwtCwBM7jyhUErMcz0IbjGMidYOuYtXY8LyVnNdOh+ChgCwcpcD15JPA
	SDvL0p7t+5WJFtrQXVx9nFcwUZk2Ule5LFo/Zt0vjud3uFZgMvR9veQLHjLI6w7ijsZWPnfswDH
	b4/xewrZbwhZjxJxtzOFEetdjh4v12XzlmRGe5gsJLN84FaBoMA4nCZjyLIUhPYlKgvwp3rG2bG
	bvobdQgWTalonbTKPMksCOEuCHIwWconEiDSlDcu81FCEVpEcPrH95f4Up9qk/BBNOQ9SFqs=
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256142385a.0.1797326562625;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256139185a.0.1797326562050;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm515430a12.5.2026.12.15.01.22.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:22:40 -0800 (PST)
Message-ID: <49bab2fe-c887-4df2-9449-4ebb1f7018b6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:22:37 +0100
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
Subject: Re: [PATCH 04/10] arm64: dts: qcom: pmi8998: Add fuel gauge node
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX5yDrbd5/MecI
 afZ56/GrYUYDRK6zlehM2ALMgqRv9IDT28Sxj2O5yhiauYHdv8gZWrhA/UB/UTK//QJe38Jr3Ks
 2mdKRZ71PrtV874e9sHlRKjCkAbcHaM=
X-Proofpoint-GUID: gdnwNn0qn_tkPIRF43N1T7pYurqp6FRV
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2106e3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=6EoV70mRT6BXGxSURMQA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: gdnwNn0qn_tkPIRF43N1T7pYurqp6FRV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX1rxSWzUQ3CeB
 /dvTJIsi+ROJ6WlBSXNX2FY/Kr/FYhuJp4kqkrQE9BZLvn9WfdeFipipWz6IN696S3aijbxq2N5
 FqgThIgLOYWT9z/RRI2PI81l61MACsfXM6TaE/z4tVVOaf7lRJoqAQcQ/de3hUjgmFyJ1fMhG5Q
 7/lpx9BotHgtxYGhFPOqIXNUEzl8LahacS/g2Z17ujifL5Znf36gc1kS0kYYE3AeA12Ytj/2tHy
 1/+hZ0OxQTqj0xZa2hbuWyTLT4pjb61mF5qVFCoHR4+77vupMyhfhTZu5iMlQS30seoVWsWXckn
 n5pwaSImGl6E/Q6ahvTL/Y2I0i74wm8uDwjuJaHg2zfuDkD0lT1M1xxjiSZ0eJI6FxBYzpeWH/V
 ZIL68X2Qm/BhVI/A2Quk9RDlzc9uxmeuuVeFhoYQUNWrC8lGmW8a70T4SIVmrCquq7Fe4SmmWbe
 5cpWe2zV22TkWmCnwDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add the full Gen3 fuel gauge node (fuel-gauge@4000) to PMI8998 including
> BATT_SOC, BATT_INFO, MEM_IF, and DMA0-DMA2 register regions, all 16
> hardware interrupts, and the RRADC batt-id IIO channel.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  arch/arm64/boot/dts/qcom/pmi8998.dtsi | 38 +++++++++++++++++++++++++++++++++++
>  1 file changed, 38 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmi8998.dtsi b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> index c2e09179b1770..08002e18e4685 100644
> --- a/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> @@ -33,16 +33,54 @@ pmi8998_charger: charger@1000 {
>  
>  		pmi8998_vbus: usb-vbus-regulator@1100 {
>  			compatible = "qcom,pmi8998-vbus-reg";
>  			reg = <0x1100>;
>  
>  			status = "disabled";
>  		};
>  
> +		pmi8998_fg: fuel-gauge@4000 {
> +			compatible = "qcom,pmi8998-fg";
> +			reg = <0x4000>, <0x4100>, <0x4400>,
> +			      <0x4800>, <0x4900>, <0x4a00>;
> +			reg-names = "batt-soc", "batt-info", "mem-if",
> +				    "dma0", "dma1", "dma2";

1 a line please, also below

Konrad
