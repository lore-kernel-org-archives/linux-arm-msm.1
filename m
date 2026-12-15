Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338088;
	b=KPm/C8lpGs8z0bWR+5gn6AZ9+dUGLuu1g8WXTzj881N4nL/bVqCRfWedVcUtv99qk5du
	 GWemlQLS4SuKxe4jjw1Wxg5cZyNj9tsnSq4y6LCkNyUhPsmYGUzmcDYpV9eiDmRUPU62W
	 vz35MQ+oW4wLqgeNLSYOvXlUKNjofphc8H1LYgY2VQXlQQ+HkGAu1EATgN6wkSURK+f28
	 ka0t3SJffcHXAw1v7LvSMMUiRBWycvYpAbYJS84pQ2ai4uJgjeGkSUJ+SSyWP5dcUU3N+
	 EQEGEQXCDwYJxRJgo+JMEZYNJswybGuP41bPivk27Fsh38zDQRQrwABl1NWOx/y9bVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
	b=b3YgTohtgVlnUjHKpqXr2nb/8s74+ki2uKcF5LpRlbHG6KJDbhr2JXuCI/w9rDzEwelK
	 4y1uh3appAX0+2EXw6+33WvEfmTPh098JO+xxPwPApcx+mQ6OgJw7m5aHpzlUv+abBwPw
	 l2rZK6W2NsFiQM1mQr+aUK4IbUWV6o1/zYye4/7FTBScWPcT+NIhjKXYWjOs5atPjCG67
	 hlKubfBKkEZ4SixEc+CY9fhsVmBt7Ad65OE/3kjKj6XEo6s1J9qWb4fbv7CRCVB/ui3+F
	 AF79j/EcD1WG9zqnxFR7cNW+9w4MLo3yjHc1hngx5vhO71pVL0NzoOw80r+CjQP4WWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXWt0IjF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6C2606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXWt0IjF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8t0LH2763027
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=T1L42+60CxLy2+dXjz5TriTK
	MXs7H2WRi2rd2Dz69Hs=; b=Y+BaP+Qu0U9wOQEA3FCB06+hrx2TEMDpE0EZ0L3n
	AJylomz/bisp7RMJl47sQBoUUVNaOOJRviiwysdFWQiShoYORTW2RGeXIyKQTYmt
	WSDJn221ZufMnTa70vjXk4Stu2DZ+TsMJp18x6F0dZo83nU1BebYgNlXoy/VflV1
	W/ikzNFFbmROtGxVJEH7Nr1sLYfPgjvmfRNn3wq12T9bZTkTwFHzpKP81FVkevK2
	p+ex6mfoyKvRdWA6Zmu1MDGrJimRQh4VAk8Rm6FvUw/05E6t6fzTZfcJr4Gm22ud
	nM4HJDMXRKcqgYjzu/JO4KWkxj9rKObtwDiSdPEIBlxvcA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbcx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:34:46 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602169ed7bso13583761cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338086; x=1797942886; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=aXWt0IjF+1CTOcsLnqAxcfW1smrcwC3/cP5y/CKHiBg99r4I4jFYMkAo6fxVVemooO
         sni1sCs8bor7M8g21kC2j8dTnbApxwplsWttEYZpSWVSw0ZyQonW1GuYipOyCrpT2p4G
         xlpeAlg4/xXcX9d6Ud7q7xA5UpdbNGtqf36WJOCrUSDW6+6a0aCu9aP0trzVW4G/aLwY
         JVtQh/CZxQj8s5jliBO/eDhFoOYTie3uFVUCPCZ3nfjqJkimY6Cxg2vDZ639SAdhnZZz
         XIQuNoY1kKUSv9YmRW01YJvVblg1CJtr7V1zSPMhiD7xgcq7EnaVAbJqxPeNpjBbwX55
         dStg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338086; x=1797942886;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=t6GXQBi0ddcOHvHB4sg93RV20y5AMjscuPGHwkrTwtCCpXv6N10oegLaWOX+PQf9wH
         FHzmXXzw7VQWsGXaT6Dh8U9BlXhYsgX6Mr3z/ZoB+XhgbbgpiqCIQkmCPa/ZSXgBnWia
         iCTPKnSrF9rsFEGJqz+MwmJiAGVQ5rLuDvFe303OJ/uaw+blWwpLcI8t9LRxWTBSEi39
         lAzKQf7xEvO9JRhxKVsVaYatwdcjaoUpl5HHAQ3mhLiDwiT0g4fyUWMvr1ks9Oi33XyC
         yy4uxchaB2GwiQGBsBDGWUPO6QMvJECNAsGlfv35OFaYy/8nINetp3BHHiKzYyPuI6Gm
         OeTA==
X-Forwarded-Encrypted: i=1; AL+hErFmOF3KpkZEZmLU5jI3ve412N8J6eoey5sakhaCzrgQF/osnQ3s4huI2Duy3xEGwhcFD50/Me1P0Q9zNzk9@vger.kernel.org
X-Gm-Message-State: AB4q+uEXjj1xwdCu6WKn+rpw4Rl0Ou24lAHLRSKA9FzPyvGI3/5L7VBf
	IknnAOv2jQ5Jzm7B/SpU7F2UyhCLXzwrueyjWyLdPAcSmWaYn/RYB99XRZbZRUvwA85N14qjtrp
	P2jDP05duQmg3PLaLlArSzKyt3GzYCCGkuv9QtZVfUR49Lh2Xl6bHp5bZz2asiWqSmOWYJcDLCZ
	KI
X-Gm-Gg: AZFdTZfKK/Zg8kRI89Vu5qRC97LugBCl8OOj93OOMfKSihpJLLSaBTSu+BqycosUmB0
	nSqXmpITakWd6R0x0ZM0oF/tYMh10cc04Pi67I0hW3hlWaf1brsnmPPy1hC2R2N0U9DFkeInE3N
	ymA4x3EIuC3cqOfsqEEJoEeGdu4jmB1ruoJLsbZD4HgpH6aifNHAP6Cz7kpo1KBFV2j0/T4gRYY
	G9WOJ2lemg2DS1MMMW6UqYcKBlseROprBE3JVE6M4L6UmqPnKw1gVvdGmbChBZQhD/Di/mobPcU
	tB9jjjBLUb4VdlYeTNDPDd0W8YYGdNu57jEhUTudcJl9wI0Uw46TTFdzahNFcaQw06qxqV3iSDl
	gc7Zfi+NLZ8zEmvbzzuHM1gl0vrPBlNaTWGfvCsn581igMnEgAaLxtIQBIdFuiPPZUAxO52qgpg
	==
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37627291cf.54.1797338086034;
        Tue, 15 Dec 2026 04:34:46 -0800 (PST)
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37626581cf.54.1797338085400;
        Tue, 15 Dec 2026 04:34:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm72987875e9.3.2026.12.15.04.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:34:44 -0800 (PST)
Date: Tue, 15 Dec 2026 14:34:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Message-ID: <wo4scdztuqmsdrfuiwjkosyxo7jz3pzzg3bkpbt2nqf7f3gemb@kvf7mstd2gkc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXwND59y8UPC8O
 TzcKowPk/5gt8DJ0Ywk9jykbVivGPJsFGNTyeOgBsvuWHZvbaXsz9gp2cKywIV9geq98sV+k90y
 GicKUMu2mpoNbBiCpS/tHowlQYE07YQ=
X-Proofpoint-GUID: 4Q78AxjJyouo1ktflgSALycBdhbVaN0A
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2133e6 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 4Q78AxjJyouo1ktflgSALycBdhbVaN0A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX3E3yUaB15ZzJ
 +SW3UevoRoJfckFoLW3Q2frGO83ORFqpQZoKQoRLCMfyinTptbXCD+9nWfKO4WEG34D50XonKDG
 wriPVCREC9GS3142jG9mUFcwAQWDLqXMprzqD0sSeGbg8nNPjpg3QUmYMPsrFwf2hXqcH5KJb99
 Z34GvDGx5FTBGnhY96xD5/nDjGJsLIf2wKIuOwgSjbapYGcJStlIqlSa0Ty+ZYMNVl7/7bOOgM5
 0pmUBbzG/t0l57bdHV5NR3tt63WoBhm13wQk4jjVOuBcztSjXDH3yvbX/t3mJ1r/koK83PRg26N
 V4fpOTRSxzsX1exbKFKNfEEB7CC3KInJk8WFeJaWVLtj7UF6IOHVFG51ORW42yhg4kI2bMVsOHG
 HRMVVmvzkWx8vjbgLxLHL7NilBOHfGTq1IvOL1wlzAGT5dns+HrIa6d0oz54D2er8LVCOUUqGFx
 le0PnOVrDln3DVWKR+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-10 14:20:49, Stanislav Aleksandrov wrote:
> Add the device tree for the Qualcomm Halliday SoC
> (SXR2250P / Snapdragon XR2+ Gen 2).
> 
> It describes the CPUs with their idle states, cpufreq and OPP tables,
> the GIC and the PDC, the timers, SCM, SMEM, RPMh with its clocks, power
> domains and interconnects, TLMM, GCC, SPMI, the apps SMMU, USB, UFS
> with ICE, TSENS with the thermal zones and the PMU.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
