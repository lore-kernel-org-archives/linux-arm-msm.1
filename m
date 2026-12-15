Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332260;
	b=YPDwbvmKIF1LvOYTQVzZQZ0nW92YG/QxRrtEKZK02luPmkc9l+JfZa1nnVfk6X2qafRk
	 ZgyYV//q2TkuSpPCVi7EsrrQpVQyoVm8jYnfJLj0R9zYcnILFkff0SQds1ejJiv+VSxtf
	 D/RMvmYeLreqO2BjOm7M3KNdHm7yjRhSyLAQW1wL4yBm64vX3BCTK6M12DhrNA2Q7FHqK
	 MeVPPLb2RuqSO+wkDG0furRNkWLEt89LcDdregGs1yzpe3SRaDX6m/QQ8vsTpWB6pfEWA
	 L+Fy3qvHGbwZx8JENYNdQM5dsMeTNTYZCetvEUYjVsFN02o5tNwKHjGYEuNYu39Sz+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
	b=QDKJhbYm15D8eyIv89nSWYeVSguQ32a5ouYnpAnS5NAsNxHRpJT1yaXYIm4cDhvVhyGa
	 GL+KlChxpVrdbvDfoXEjy4LuKI8POoGTRvMZub8pzT7U7I58EUbhvMuE8IXYFA21w7mV2
	 dycGdyudwrL7TUfNl1cKc8JepCo0+rgaVe6A2i9L/BK3K0vpQLdFTrKwcvdUp14zjVKPe
	 xXCuS679zUWiud5ro2PMwYm7cUIh2P1d4Q5wH2NnodrpqjY/7V703uwPEz4qhX9neGpnc
	 gneXJblVXUYe7QIpHzSUT0qATQC+t/Del6jYu3PXNLlJ6VkWHTmslceoStfYfEwbRDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyLmAZYb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D4/LhP7y";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA79606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyLmAZYb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4/LhP7y
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7ckra3917482
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:57:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=; b=nyLmAZYbNYoTcD1K
	xWvj4taTXFfHBLDxBMhqCOBBLnvhyOhBqXx6deOxXCx49VyR4GpEnVa3OMzSXFA9
	PU7ogFotAHdpdqoBcgAs1sNq3JjoJVA5JgHeJmLJ7QYCvnDfkHtUlWQKG9qKgiAO
	PDY898ymrqFyrVJfEX31RDk4rTb7Kme5LS0zG+xBsZ+lS1oK/D9RxElUr7EUpoUa
	T91m3qx3HDyahrouc8p/IZxLyrqootoloAGr0Aqcy/RWVY+koNaq2etmrIfNC6q2
	NSZSkmL7bnFKe1XIbrsSBgDUQVJwXfq2LgJEP0Dwayz+zMlbY7makxHx7oY0ttbi
	DFEZhA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrxeq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:57:38 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eafd730b4so839971cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332258; x=1797937058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
        b=D4/LhP7yH1HncD18QVLZX4ZtEEIwKfLkNMO8p/XpYQc1zE7jMiy6FCajDWCi0bSEzq
         iG/VZ1Ge14fLVROW/ZJEp0D28orJ7fZOvaioEDbPKknQ242ceFRDgQm5e5z7qKmE7FjJ
         41pCo8VK10HUAjDbHcrEJay4q8A0qIb5i3wvbGoHMoC7R5G7nuYQgZsk1lrD5wwn7XHb
         7+7pYw9FuMDH4QkTvLf9mlkuIo6V82n+n1FVhgjY++H6rP53PmMYrLxDXp+trysJeJog
         5Z6ZrdDRg/pwxL3xpWsL6ukJ34I5e2Dj7Xs0PDOddvW1aiE6o9piJa0iObodEnChJHnz
         ZPcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332258; x=1797937058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
        b=i9AOkIJMCF0okv4EslHpwAe/9Kyk288gKRJ4bd32OibCOMQBF2GqawbJGk1CCFAzXk
         38+4nDTiGeJzVwxG3PWAWcmYUpX5eyYHubd/TOpFZGWPgsSr5zavRzSb9CqoQhRJGFZW
         Pwe/qrPC0Ca9bVAr+etmnvv+bNaLGa8DqLNrCMYeCE2QJ4rJz6A5gYAOomhVFfOIu+D8
         Eia/DLS3UJ5HSFW+QEihp+QZDcvTBw0OFdIRjpFsjtBQ3Y/OVUcHSiB+Kft43XIYDxfM
         yNfOVXnFQxxELIibAt4m6P882g01WPT2gIbpUM9pWqHj6NKADf3RuBYfgv5EbDwdZsxW
         VY6g==
X-Gm-Message-State: AB4q+uHnE/U6gh1TS59d6bP55xJad/s4DhBlCNs8weNaCiHBWkZbEU6g
	UGWtrvyI3q2IDWpIbFEncY5QxOLeJA3i/8i6yWAZqcei0kQt8VrUcZqIimnnsBbPUIXuWnvcEjM
	E4jt8dJcn5wBcOmJCaHzUKCWw8UvgOi96FKqQtnxhhJuUvmpLZ5/Ej3UKisOEbalHHBAK
X-Gm-Gg: AZFdTZfmD3adfJ/YFQH/CYpXh81lLQu/bp6gxwMo8og/phJHxO1yEPVj7LVHwLVeJMU
	nfDhDs7wtLSgaNt6H4TbnztxGz/HplLmqzfQeqfy213dJJEri2LaFXfVqDfLdZT2D9I3ya5TFNx
	lbLNb6VPg6/P4YzrR3E9YNWBJSNEzSwVth7+t/l93Y+8dPh1/XhgwVeS+tVQk/KJf4EESfA9zQg
	r54ckoGlRTUu3n2Q1i7qtelgN8sLxzggNz0V2NsqK6pxkdZ2cSo63wol8ZEdgXS2SkjQj4JoR7F
	hmrYgVu9uCtaaW3dHWKMT6Q0bNa26rlNaUF8VhwFh/VecG7FlVtaWaeyzLf9OvPuCQGzEZhfzmP
	IQszgopCpgN0Ed4+erGHpMWZP8shbJEiZIIMfoPxB2x/kW9lmwL9LvnX0gImNHC8q/0JeWZc=
X-Received: by 2002:a05:622a:e48c:10b0:560:25fb:d98a with SMTP id d75a77b69052e-5603014eb19mr31108471cf.2.1797332258072;
        Tue, 15 Dec 2026 02:57:38 -0800 (PST)
X-Received: by 2002:a05:622a:e48c:10b0:560:25fb:d98a with SMTP id d75a77b69052e-5603014eb19mr31108151cf.2.1797332257554;
        Tue, 15 Dec 2026 02:57:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363ecesm45424866b.2.2026.12.15.02.57.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:57:36 -0800 (PST)
Message-ID: <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:57:34 +0100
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
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pLZU75pKmkxWHVXKtkKDfnGnr4XkjQQE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX/mO2Psb8U6mV
 lcdS3TmEnTEoyVO2S5KuqODoWBo7kAOGjPjvlo7ZLERjlxzsTauQ6DPKKu67J3/RQJXCeda87Ut
 u59j7p8PE5wGN7zc631bCVtyb0RydKU=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b211d22 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=MR-o3SfDeBAtyNWsad4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX/Gla4GRqcAC8
 Cz5a7/xMluLLNPtdB7FCUORKHycFicFvdUsmOK7ta1HYg0VD0+z2wxsHfqqM/7WfmjWS3rKj9GL
 NQp/v/SloT9OMLh12fyc4wSuwnaEJuQxqIJxW0s+OqwDpZgpsOiARXfEFlQZrhzb1Bskg4v5jzv
 G7tC8N5wjjMXycvZV+Ov8CcTqehl1V2Np8hnxt3XMaM7aUB2VSWwSYoihgYFdbiFGYJp9To2Nos
 I74zpdCaetAhtQ3JIeiUSV/mgms60c7YS8IVrO8kINKLyS0hNsKO3UTImngMsrcMimkwCM0cOfI
 DpBUteoh5YnsYa933/nySg8HPDaVZDEMGBxsCNSKB57ZzQJB7Y+Ls9cNtrcrB4tYTsnYoxbfWvQ
 SsFHZo+TuyitUHloC2fSQsAsEjrN5A==
X-Proofpoint-ORIG-GUID: pLZU75pKmkxWHVXKtkKDfnGnr4XkjQQE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150043

On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Enable the Ethernet node on the QCS615 Ride board.
> Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> pins.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v4:
>  - Use level-low PHY interrupt rather than edge-falling.
>  - Removed MTL config and pinctrl states already defined by talos.dtsi.
> ---
>  arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 ++++++++++++++++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> index 142dafb04324..56a226906b6d 100644
> --- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> @@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
>  	};
>  };
>  
> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
> +		    <&ethernet_phy_reset>, <&ethernet_pps>;

Wouldn't it make more sense to bind the PHY pin states to the
PHY node below?

[...]

> +	ethernet_phy_intr: ethernet-phy-intr-state {
> +		pins = "gpio121";

Please keep this roughly sorted by pin index

Konrad
