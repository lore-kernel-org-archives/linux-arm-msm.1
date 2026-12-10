Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911250;
	b=A2qBAoVOXlBEePcIF1d9k6fikRodj33+4mqzzPvBbRUQyF76VvBy8NTd3fEelqp3N/CW
	 GJXZOgaUCxG+9yj9OkKvjRZaugVkMtbgHzYoCoaH8Ceo+68NlIgkRPV3L+iM8eFoekM3E
	 VDjoQuv/ahF++n4IEGaKohSLmHHgEm+qcSCzrdtk1jdw7ueUvJ0jKl4uV4cyFEb15ngtB
	 Nm8b8Qjp9u8h0V1bbz0AA9MBqgdDHBSpGv0kX7yXAO0U1G6WnDuqzbxtnLbmPj916Ay2k
	 2Low8PBwS5UI6dtqw35k8uIn4i/xwDYawDgPOxyhN2ikRSnUs7ERQYLKc+3zQpRbq7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911250;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ed3LX5nqMHrlAgRV0iR98uX23tOovJpqWPrVqPf9Z30=;
	b=ldkd2LFtLEPP9MjUXT/3MjN0YtYcGsN9lcm4WudbMR0V3x9036LYFVf/xzolex8PSu+T
	 qx9v/eUJU0qZkQYwu+tshqcEJJ/U4wO6lRxDbF5vYM3tk3KznLrWGCMQc16BHGBYWq678
	 Wgfg5kUTrePXKRn9gjB0wTdqCkO7H9u/cHT0aDHYctbVEZG1oyj2lEimSe0STgcnysRCE
	 E7jyO3+tCyBPHYB/QoLWU7mvrFpU9uY3Wphpn5LzXFWCUmoYSg+7Y84d6SDj1DYRlpCa8
	 e9FABiywD6rnyuhqMiyvy7BKFPfZnsvJQuB0FOH7Hv2iocXQoFHY7LI6jkuIW6b8jcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHEwBMXX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VW6Xr1zO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C053A606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C053A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHEwBMXX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VW6Xr1zO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADWISn3177979
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ed3LX5nqMHrlAgRV0iR98uX23tOovJpqWPrVqPf9Z30=; b=YHEwBMXXL9/ZWSnR
	4PuOzsl2HFewlF8rhd7E2KjmyB7kC0tqFnynjutHzbBCnEEp2DfBOPWBQmIoJ/Ul
	xCFSK08fNy0XdkbBPDxxe0QNIqqCDlPTga/5IYzqMIaFwY556nlOho/1Rv9UUFEW
	3w2IdXWmZAxXZ4Qaa15W0b5J+pR1FAy6tQXwSq0KWzTrgsS8vXYSz8H7JPE4DNJq
	LYF/Jdi1hp5QC8YHnIw8zh6P4+aBrur5oV7Am51hTDZ7Zq7phMDQyLm5deHa+gdN
	1DRSUFLEpnWqgrXFNzewZmijMISL9mTTn580irprOt5skPI1MjYJVa9PzB1qM/WR
	6v6ICA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8he89-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:00:47 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso4880181cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911247; x=1797516047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ed3LX5nqMHrlAgRV0iR98uX23tOovJpqWPrVqPf9Z30=;
        b=VW6Xr1zOjxdecTnb00ieZHVrcBpd2TzJ5ZxYuCaOSFII+RwbpmcWTF54bcHdh7eDcy
         oHjENTJEA+BV6oYPAmUL25Y0wL+asAo8qle4U7Qp/EnUfVcSv3F1zCHygvCERyozINLX
         /MexufTuwPMJCIH80obu8V0WkCTc2vHAaVCeD6fk8wdHUuBIxv5T4AkPNEtX5+LeRLw6
         eCcm9UoCxlM3r2edzEA7ZsXwCRf1YPimYoh0FocLQ39LSZfMqd93LDmuvN59gEBXmN2Q
         jG6YHYesXnivqlQsKNPZ+262DOIBIBdnEhDL32O/lRFSjW7sDi/Q0e6U1xUThdrt/kYy
         pM1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911247; x=1797516047;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ed3LX5nqMHrlAgRV0iR98uX23tOovJpqWPrVqPf9Z30=;
        b=rqwnk+Ce10kusOnSlWejfrfVztANzKTeQCCYsnHtUS8YnLAvoNL6ZssCN2gmEG0cwt
         k2aAl45+UvD08H5S6REaPylfdT0Syt/ppEJ264NyOvK+fL4wmoafnM+AI+qc5BkVdNJS
         iHzQy4p1ySMWxuTqLaTE1w8QFBf3/8KoNhFBBIkGIum/Ro8eGl2Zdsw59jTzVnvqB5AC
         1PMbByZwuZPsetOGSifK1HHRNRNEVjRGT09hBHeKM4hdjsgoqX57ZZNVs2U2e61BkMM9
         3pf+jr3DINi7h35gOiM4q1qGqQPHa9lMdlYMPrj9npiKT4ibprehSyGrmLJBgjIwe0dO
         e5CA==
X-Gm-Message-State: APuU4Z8mTrXP++tYQhhpV8Panmv6civkwo3DvNpNmj/eU608rJqI2rAA
	vijuwhsdA0ODD9pFYF/SEwF+hnR/oPTmDyJ0I9BpOUmjOn+MlOBrimhQjP2AGRf8xnzIZGrgG3K
	1gybJ5b7Q64T4IgQjt7vkulYlD/6EmEMN48D2OWxH0mpBzTJJHs6RjhAUz6zvYPsgUfnY
X-Gm-Gg: AZFdTZfaTuQ+7iTbGA8U2MM3TOoiXoL1cbx+WtsoNV/1pZfsxzOGSsZVJ8CJawUa2dl
	QD98MrnAj/59sZHDW0fkyCP15+AfvZnzqUl0aqUV9WErhggeY5vM9fDDPKNB+pUNx7s+wAm1Rg2
	bIH/hdzH0JyW0nw2nVi9TAiK2ie97s+UvdalovU8c8EJ/GneBWfzishH3s+uyiB3/T5ps/0eW8g
	sIhjI6e/9fk8w+dMkCV3VT+S+tT/cGWpoFrtFE95npX0doIqL4ej0VW7jQFVxwjRV4AiIB3yPoa
	a226DFjytJF0YnDDHa1cSXNE8kL8qawDTUOWVNgSkTdAf/Xj7k/R1RegzX3jOwr8P3xilHx8DdM
	dAvzSTiiuoK00oeNwwWG4cKdlPBjZaIhYpgRRJSDkTDuXEFqMsEEgru0PBbJ0lmqb2QuVITU=
X-Received: by 2002:a05:622b:298:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e84fa7380mr65813711cf.1.1796911245281;
        Thu, 10 Dec 2026 06:00:45 -0800 (PST)
X-Received: by 2002:a05:622b:298:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e84fa7380mr65808511cf.1.1796911242120;
        Thu, 10 Dec 2026 06:00:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm193523666b.39.2026.12.10.06.00.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:00:41 -0800 (PST)
Message-ID: <904d5a6e-4426-4046-8062-fef9d50a613e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:00:39 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
 <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1ab08f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=dwSrJAkDpYlKAi3w9eMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: d-RuvybdsGz-Py9VHFHbklBoauBJ_8Cm
X-Proofpoint-ORIG-GUID: d-RuvybdsGz-Py9VHFHbklBoauBJ_8Cm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX5WncpcEcdrNA
 igAUbuIsK6c7P3b2MmOANc6MhOWOPapRO48pcq7ip6x41wrZ0fW866TPMhBgTMwLZIRIx+QhIMK
 p2xPjmEjqauw0IK4v3bWoyfpmz9sOioJhkJOBCEuLsPUfIZkyK8sPOjgQQ0JqK9RAUI5rB5p2Ho
 atNJ2GNvFW+CibQbrqg8s/kjF1A84ybNoDqo3kxoD6arss5Fot5H0ema13Clxvz+Q5VRy4vSo4m
 sGqIDTqUXIPCfACw2ayMuMu2lISq1Ws3oml5Am97wIj1pzDKFroNP7bWYZgllmjswVAobd1WJuc
 /JhnyltJ/r6kmazQCJ25PnKFdzBlLRplHlkQvykkFDFyPjdUa5B8wc8CHeVgonoVZfG+L+8cXyi
 uUMHSltEirbS4lkP32OabkJnVD82hU8TforCUGcc5D9RraSdjDiEHLDxi9O7yZUzFr0chRs2a4t
 Lmqn9FqkBMJeUT7uRew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfXzlgbRTnwQMI7
 mjTre/hhAwrJpdRiOa63R9wQB6kmlxDkyqyG8DTMLy52nTm5yaljSq7GabQoK6TPSVrAXjbEm4U
 lZPmNL1fS83sqekRirxfBjVvKBMUxBo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

On 12/10/26 2:21 PM, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> This depends on the fastrpc driver placing SDM845 SLPI session buffers
> in their session ID window.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
> Depends on patch 1 ("misc: fastrpc: Place SDM845 SLPI session buffers in
> their SID window"). Please merge this only after it has landed.
> ---
>  arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> index 97897dd1ecf8..f08ec998da3f 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> @@ -3525,9 +3525,22 @@ fastrpc {
>  					#address-cells = <1>;
>  					#size-cells = <0>;
>  
> -					compute-cb@0 {
> +					compute-cb@1 {
>  						compatible = "qcom,fastrpc-compute-cb";
> -						reg = <0>;
> +						reg = <1>;
> +						iommus = <&apps_smmu 0x7a1 0x0>;

no dma-coherent?

Konrad
