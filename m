Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119449;
	b=21xgYanh6IMlWdMcPw95TggAhCuS25Cm1Uu4FK/0p5tmqwjIju8/fdksvvApYYkNCc40
	 NvEedCUvv80AAEn40S7i0U+LSdKkY3UTGZ/9lZqFq6Zeoi+0794MUMhxO6Et3Fj9qrYpj
	 /MEcc0pw8PsEyYsTWmdM81K9TMB47Hz6SWRUkdad/DgE75Kuj3gOYR/XKT8PqjV4LwOj/
	 5jMLsIf9seU8TYfnBLXRVIhVrgcKCUHzinNDgj3JUF54jrWW+WYb54Gbm99EOzs55Lvl0
	 XtPvnnVWerc6sU5WWsGhgOvUTNPn3ZJyMHDLEl5hEtu6ugWWfEDJbm2kz40xxxZMINQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=;
	b=VFZ7G/DhA9v1ZO4/P2FR4LjTZr1gVdGaYbZznj9lZu4wrjoQIlhPnEAeBaKFCljTtHZ/
	 e44YGekxRhhp4bFhUffNXHq6d2zJyf1eWaI4Q0XxZAfwGTu5ElqEtQ+TAK1TxEBUXsEt2
	 8xCqGqERulNvIAH1OoMkhycrhxMXHQaL7IJOJjnc/Y4cJVW7AChCq3vOn8WOC3hpHWXgb
	 G6gBLJHfCA3vSdiAFWWNSf/fv5VwAgW24ZhRl5FHT0OeBlL2AQxTHiiW7HxQ8N+PKqXxO
	 FV8A7DxUFydkIX1mQYa2pkt2nuCIqUe1ZL3j9rlCnVhZf4y1TtZc72nb1WJIHVOwK6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jznl+SGN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BXJ7CzD4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF27606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 10:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jznl+SGN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BXJ7CzD4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nUZ31232527
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 10:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=; b=jznl+SGNRnO7k2jS
	/N1FNpSytLAg18TCmfKAx/bOWh6sMJOealvBsAwH5Cvbd8Qy0v88Dj/GkvfZdoc5
	dkkOK7fB2ARwnNaWVcXySVbogh1dTKQOzw0ffbQbPYTV5ADc8D7i9MtxO03ZBEvt
	EIYqtzoFynGXm/ELGYYdqbwKRYUYYIBHnt6Ad8EwQ15mqnWPXo5LLh+o1CkD0inK
	aPZht1OGigUUgZopG+iaHg09MsisROKANBvtQ9UJhZXHajlva40tMTlyR+LeO8AY
	OSk/6yi4ue+vL+FOb8nWDa2CT4VuLIhfMIsr6AddkPN00g7Iq2BbXLgews7f85qP
	jo6x0Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgttx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:04:08 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so71966605ad.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119447; x=1796724247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=;
        b=BXJ7CzD40JqDnx2FQ6gsnnLiHyH+U3TdZ2Ef2Krd038MjX+3Uew+YqXhCjgMmMs4qu
         oVxP/Aq31Uioi3omGed8Y5wguoVVWDbF65terKw0Z5A7GPtNR9gueUS8YuRElUQLDncW
         w0tFbQeIZOv7p3/M2mnfkwvdNqt/8yulVTyBXSpdBO0uXPVduEZrX9AvoBOXN1ES47mQ
         44O2Z3Lu+ivYiLzxJXxw4By8MWCFbvTX/bqkCJ/B+5oVotAq6a1ZHfcgM/9FuHuabFMQ
         bA0EJph+es0PW021QDeRbjZ1td/nlZnRSTmkIt8F5ebmA/bHpHXZOTRqkiVy0OA07kyK
         exLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119447; x=1796724247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=;
        b=OHFLRRzN6NsY95UjXUSKGXwaBiA//CXUXt03b4/XkhEaN9Hh+r3NuuJhtugycsU4zN
         XvZlgUkVslUWL2FH5pQI81gVxprx5dDiUWFqrciPF2sjBFbyAWV5ohZz9Q1jBPfuZl6W
         g6tTC39TnbvdXl6piGmsFiXVtioUgYUMDY9Dw76jedlB0esN1Anx1cyRDKXSeVzSEB02
         Qp2zYjb/8hRHgjjLFPs4pVU/1kYZIpo45VOZJv2OazsUd1mfjg/6Tp0L8I+b0so6q03a
         zWDjF6Jylc01c1a6fuRG+yzEd6cmAFvwCqN8dnku6I0tH4RObLBGwp4taTJxiRWvxBT1
         IJ6A==
X-Forwarded-Encrypted: i=1; AL+hErHqwFQ+08GksZBEMJE0jyTdizqlhWaYt85R7MTp1+A4E+z6R41HHktx+4Xq/mvNGP8O5lyri8SB7y+uCmjP@vger.kernel.org
X-Gm-Message-State: APuU4Z+LqH3JDEUY5DP5iNuBmwXyPVoRh+WS1syDVt5nKNkw3snF1jDA
	VXiWlOhx3lGl/aA366UISNzjbEspYpTkBgECE6w4RksGu4xVHSrTBDgrcrwAZbz1tuZskBWhfEy
	3k5B1dh3Lj2ZP0dkf/fq+TTEGkRgYJL+I0gGnijjDcbabQmxz4Oz0B/Apc2Hg7E+3LrC7
X-Gm-Gg: AZFdTZe0jpl9e+pjZJWK0Bli+M+7wvb+xESfThIsJbnP7OZ6RJUbp8lsRtp/ZmhS/J9
	mbmmkrWHwfiAnTUKWLryj1GGsLR4aqfKYgDNi7Bu2An2j5RYgAOla/NOWfptZU+DTakonzfo1py
	hdvTqfd3TyCZLnXtui1WrV/HNYOvWLuoXE13tu9o6342FAUqdhoXHNP30HWhLga9p53FiNKgSHH
	nEhJbCfScVcRrFwKyTsvOu//dtFUx/EZuLacONbErtv7SGjpfc3m/xMRrxjIvudmp8H4DCuIx8C
	ppF4WFJdDbKpWdlEdAyI2EfHwhQfHxRAHhICEcRdjXfvGz14ZQLVWpODfJX6HxzEn/gJ30QfKpY
	AD5AGRYg2cfHDVB9OJHktBzAZeVbDXP52tc89E9Cw7VxxBNoclQkDCgnfC0ki8AAlCDg+DYUXqY
	Zd
X-Received: by 2002:a17:902:d2cf:b0:2dd:b6e7:ac1b with SMTP id d9443c01a7336-2f03ef3d3b0mr407997405ad.2.1796119447357;
        Tue, 01 Dec 2026 02:04:07 -0800 (PST)
X-Received: by 2002:a17:902:d2cf:b0:2dd:b6e7:ac1b with SMTP id d9443c01a7336-2f03ef3d3b0mr407997015ad.2.1796119446867;
        Tue, 01 Dec 2026 02:04:06 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04913a77csm173833795ad.34.2026.12.01.02.04.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:04:06 -0800 (PST)
Message-ID: <e6bf5680-24cf-450c-98e4-cc37f891e41d@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:34:01 +0530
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
Subject: Re: [PATCH RFC 1/3] arm64: dts: qcom: nord: Add remoteproc for
 ADSP1/2
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
 <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 48b_N4wA2gsmhgARYfL4tHiR61mTNnzO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX1QKIvxZpj3AE
 iP8AI1BG9vNDVmutwQIMVmuOuQ7fOM+jZt0scaVALrhpmL37d/9lg7b6l1Icm7UDf+ltg1EAkYU
 HjL5BKxIdQGrJmJZa3t39J9/Tl9UPLe3R8UD14DxjxcM5nZ9U4PXL2kh49mLr2h5v0QZQA5UefX
 bp6+Kq9nBnNW7vb2swNDR7KEI0cnK2JnKrqxi1qBlmZEGS3QvVq8wgGzFfw3UfbVYtnvQF0vOF5
 5DvsVvPl0D47NACdJuzTJg51Pll9BQaYja1oDGtphAsQQWJ0B2BoZOgha8YhKrE3SCr3Lg3iZ1t
 Ne8PIsOEf5gqVTiUI7Cmh3eBIZKEVMKFfuNHhb/fk7Xz+Nvx+bGc7iuVsOkXQDMpMF2H1Hj/NeS
 hW/WZp6jRAENHAzrOXuDb/vqb9r3woGFnGi5BOPq/FzerE6k5gtsQ/67lD6g9m937NkYp6AAcd2
 REhkcO8uNdZN+6lQPzw==
X-Proofpoint-ORIG-GUID: 48b_N4wA2gsmhgARYfL4tHiR61mTNnzO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX2BEmd52S9W4R
 nfbVC8+GalaYRhk6EpLrpWi8sUJHvvpAw73aId8IuV1OzezQt/7qiqblxMCZE0Oh3WIzjdEKHgJ
 bO8yZ0+FuFxTSiduFspsMC1umnQ7bjg=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e9b98 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=jMnSl_CaGKSVjqL440gA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010039

On 01-12-2026 14:47, Shawn Guo wrote:
> +			glink-edge {
> +				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
> +							      IPCC_MPROC_SIGNAL_GLINK_QMP
> +							      IRQ_TYPE_EDGE_RISING>;
> +				mboxes = <&ipcc0 IPCC_MPROC_ADSP1
> +						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
> +				qcom,remote-pid = <66>;
> +				label = "adsp1";
> +
> +				fastrpc {
> +					compatible = "qcom,nord-fastrpc",
> +						     "qcom,kaanapali-fastrpc";
> +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> +					label = "adsp1";
> +					#address-cells = <1>;
> +					#size-cells = <0>;
> +
> +					compute-cb@11 {
compute-cb@b also keep reg as hex
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <11>;
> +						iommus = <&apps_smmu_0 0x0a0b 0x0040>,
> +							 <&apps_smmu_0 0x0a4b 0x0040>,
> +							 <&apps_smmu_0 0x0a6b 0x0000>,
> +							 <&apps_smmu_0 0x0a8b 0x0000>;
> +						dma-coherent;
> +					};
> +
> +					compute-cb@12 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <12>;
> +						iommus = <&apps_smmu_0 0x0a0c 0x0080>,
> +							 <&apps_smmu_0 0x0a4c 0x0020>,
> +							 <&apps_smmu_0 0x0a6c 0x0020>,
> +							 <&apps_smmu_0 0x0a8c 0x0080>;
> +						dma-coherent;
> +					};
> +
> +					compute-cb@13 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <13>;
> +						iommus = <&apps_smmu_0 0x0a0d 0x0080>,
> +							 <&apps_smmu_0 0x0a4d 0x0020>,
> +							 <&apps_smmu_0 0x0a6d 0x0020>,
> +							 <&apps_smmu_0 0x0a8d 0x0080>;
> +						dma-coherent;
> +					};
> +
> +					compute-cb@14 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <14>;
> +						iommus = <&apps_smmu_0 0x0a0e 0x0080>,
> +							 <&apps_smmu_0 0x0a4e 0x0020>,
> +							 <&apps_smmu_0 0x0a6e 0x0020>,
> +							 <&apps_smmu_0 0x0a8e 0x0080>;
> +						dma-coherent;
> +					};
> +				};
> +			};
> +		};

