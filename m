Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727583;
	b=EMOdiEyIn8QcmfcRwfbTh6yxeKuEJ6veqF/M6uEGmUfgWumtezAHn4fd1SbXVshqaFAo
	 UF98pt1UI7ETWIt/3LH+zr04Nezlu6C0axsvkl1Pcwu1TGSTB6kI+HeSaj2SmYtvjbE1H
	 AtzG5Vj0FAP3e7mVk+VeQgRdJxcNwrtgr6k3CZrKjjcWjwwrO+799NsUlmLejkdHZyq4v
	 32nI5n2oqPnrRUnGW5OIvVBIKKcKZxwGSmX/5xAqPuqUCGyFs3V9wF+MlUlQG5/UDrn45
	 hQfiJzEOiGn7xNP6/pi0nqWXNRsmQiSnaom4hqZ0lEQ8SkuTNHb1oNKB9yUL8Qegi/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FCezb/QsTkqU4zTUTXqa5Td/rPGNtz1PCschrt+hcXI=;
	b=Gwr8ZzvTVuOi3g2GNYsa7pBEuE5+kP3fGbHBRhocW00358CaZuoTj7MZrukvDHuc/5bv
	 f+bQbctEUaTj2956C2Sk/v7Zt1Fq6rp1+7jHktrSQbi3aC+muwnEX2N0GVTZ12GLapz1v
	 b8XsNfhDnQaBoKAc1RUW9t7Dh+eQSww9P3BBzDAGa1dim2YqsN85bMnf90ksQuXGdbrIu
	 anolKH2qzknfw/bN7GG5qtr7hG3fpTyM+CJqk+f9lHxu/tSIidMWAM/1he//Pr5lIegoU
	 29bYj3GUjIJT4mKAeTfQoZXYjG6lfPMf9+PA+qVNzpilYlFdYnpwCE6U9ngp+47ZP9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jepzEvRG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7TRFUKb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F1A606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jepzEvRG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7TRFUKb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87oqGJ2448567
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:59:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FCezb/QsTkqU4zTUTXqa5Td/
	rPGNtz1PCschrt+hcXI=; b=jepzEvRGzSWZjht9YPySEt/wr7sOj/pXnOhiyOGu
	XWRqee9Wax85/UpPTBXyHn9z8O1ebpF6oyY706fcHADf0/xKpIMg4XWMtxDIC4T6
	MYpogN7SkiGB0ooiMAHEu5zPMADXAHfAA/oKXL5y3bI3W0A+OkdLBfdaUcazXGs5
	e27oIvqOEFmzDFlPIH4QEFmuv0XVU6ELQzOTTa1oFB968LEZm+d3Gx+Qegn8ZH9F
	+3TFTwRHW9zkVnNJV3itBFWhah5BYk/df46qJVZyBLRM2aAqmAIZJkxnrvmXFtMO
	CInKn0mh/hg4XOckZNGMuPO2obvp32Bdr5PSyW2RE41shQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68p0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:59:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so493763285a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727581; x=1797332381; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FCezb/QsTkqU4zTUTXqa5Td/rPGNtz1PCschrt+hcXI=;
        b=W7TRFUKbbe/XhLUhSmXl0uYBD3eaIZjrACBiKHDYm5UCzO63wwBgTtxmsNWBPwsEpa
         NyWMBmriYQfANavoRt7wqXz+97WPC39ZOqs773LyOtLAWVehAk/gYyarJLb3TlxZ/i6t
         KsdtlB3TMurnH6cD2TrFT/WE6hSjltqF3cyoNshAjQchEzf/msOAh/qgKbqEka3dAtOU
         48eMhqs8ckWpyyRvnjOkfVA0gkIHiyKLdRnAva7w3+RHA3i6REMZQ2PhFdZhQVfWn0NQ
         X8FTWIonVHN+WC+FDmrCyRC7ZIG1F5NfAhe3agzKGhD8SdhbjT4EwGEzzV7AxIXFRMIF
         nm4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727581; x=1797332381;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FCezb/QsTkqU4zTUTXqa5Td/rPGNtz1PCschrt+hcXI=;
        b=ZtPIUereb8k4xDF07AYFWiooLzm99Jv4LbxP1bX0hanH7/GRwVODYGb/lSjIH9p9UQ
         DV+FETL5/4EbmxjWEZsUvG9p7AcGZOZRX2cBrGBeeqQUgvC0Z+RG4eMgjkyurSChcrO3
         tmOrnxM8GHeSSClnxjAtCkdxrRAozzABpLzMISZwzWJ5Fe1YAqEIbU/aITT+DjPuA4wr
         0infmWwXtk7OPVjRMBCGBon2h0bdjTBzq1F1MQZjubJFynatZceIr2nCVNZNYJK3qjiQ
         CNY7wq/q/Dnq+mAIO6pPbIduuSezsfL2575IFostzGQHvFVb0mVLSnBbCBW2K8iS894h
         VUfw==
X-Forwarded-Encrypted: i=1; AL+hErFgGEM0HLsUWJ8bPc/6saToJd4MsPHIL2v3yH8Ocq7dwYRlE/rvN/JHVN+SoptFWUFq72qc5FM7fOXyzokE@vger.kernel.org
X-Gm-Message-State: APuU4Z9982MQXMA30KRqKgVLlSdmymO5oyt4yk8m3YpPXyPezCzKstbQ
	vTZEEywgpEUaoIM6c13G8swVbNaP9AaOVa5l79Y4bdrHgU3GncV7qkPvu2Ebk3tSaKnCE9uwLJP
	uQZGDEhXeOJdkNS3nFU8QG+jGRTYn7IEZlK7jwot5M6Tm7ABSeVZgtg8Fy7r8vol73AD5
X-Gm-Gg: AZFdTZcOx6AKY1rz/w7p/dlh5F2IT2JVjV38y120T8Fk+b49z13s/WKj0oProRY6OPc
	8i4zAPzGBbv0ukeCcH/9PulU4vPMOPEggq4DksZJzME7zh6llLXpvDtl6NQisPwdkx0faa/QSsL
	yUa0NxcStLw3gZ+awEV6lDZXwPvHdJgn3BCzsSSDjFPk7VR+DpL2O8NfYmUEuLroSJbmcRxtCBD
	JCCahSpBTdJ+F3A1SY4MH9WlI9vgQpl0foDgaC95DJTfgra/hYbarbyCs3hK36Qa42PTrQ44jgs
	MIXx7SBcWNgtXgCkc2X5916etYbfKtPROpAPR0IwW2v4feHbwWE2gNwr1Si/mrVreAVwcv2uvL2
	xp1Y4IK09tLMsBJbVw6wazFZOlU7JKlX1vx72a6bw1nWw0lryV2bhDHiHOYWSew==
X-Received: by 2002:a05:620a:370f:b0:93f:228c:52fc with SMTP id af79cd13be357-94a82ddabadmr1958242585a.58.1796727580760;
        Tue, 08 Dec 2026 02:59:40 -0800 (PST)
X-Received: by 2002:a05:620a:370f:b0:93f:228c:52fc with SMTP id af79cd13be357-94a82ddabadmr1958239185a.58.1796727580131;
        Tue, 08 Dec 2026 02:59:40 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5ba8bsm81540565e9.14.2026.12.08.02.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:59:39 -0800 (PST)
Date: Tue, 8 Dec 2026 12:59:37 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>
Subject: Re: [PATCH 1/2] arm64: dts: qcom: hawi: Reserve hypervisor-owned
 memory
Message-ID: <5j2korzkerae5x6enc2xcw7rcngnqs3fy2yye4rw3c5hmxys7m@iczy5ruvttjv>
References: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
 <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-1-c8c894a2ef68@oss.qualcomm.com>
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
In-Reply-To: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-1-c8c894a2ef68@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: vzBSjrfm049YadYMJ-u6dGOjEFoCgQ9s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfXyfL0k2ZSDGuE
 fZGYDIjSwqdICy4f2FCwkT73b0mpmMraij04dBRtlgMZA2HWgTiGKROCRgXdRrleMd5NJIHRaXk
 RZfrlLLq5zaw+3tInxYXXlx9UMnrD2U=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17e31d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Q-TofZExOYShtN_RV3oA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX53T3Cfp1FyW5
 Bu/2eIY2C7L0lNuTxSLt9pDCfVoJ2/iWVmyI9hNBvpxmygb3z28CzUoFkMd8iHXTdAlHab2wuuP
 pw4W222+5bmC/5JzvU5OL6d/VnZXc0S+GpcHPI948fU4g6UEGQ/KL0BG/voqF2lCTagZTyI/Gsy
 OWn6Bqrr3Mxe9dI50t4Cn1Bqzn67TAdNGs/hkJ9vIOEexyofGXHlMvvPm+KMHFTosZkVbJeV0N7
 azvMJSZTdl/rRCtW+5jdMy5Ny+SZDSXuohncCMHM4T7uC7TLTVXdg2kLOlkpzz2k3JO9PUPGWZT
 /pA4ngBytvj+/oZ0Dpmami4HNXYfDkEybugNLfk/mvLRG0a+B05vOvey6GnAHmK+obzuQYkCaA4
 9TWNZ5w9nNmAjPmwlxMtMaPgVr9SvIPtcsSXa/r9UqPbvUE3es+SjrZjetycrNlrMYhWxCzlArc
 +Au7Bjr9EatExZAUbfA==
X-Proofpoint-GUID: vzBSjrfm049YadYMJ-u6dGOjEFoCgQ9s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080036

On 26-12-02 21:25:39, Nihal Kumar Gupta wrote:
> Qualcomm Hawi MTP is susceptible to a synchronous external abort
> (ESR=0x96000010) during early boot while fdt_scan_reserved_mem() is
> zeroing its reserved memory metadata. This fault is caused by the kernel
> inadvertently accessing hypervisor-owned memory that is not properly
> marked as reserved.
> 
> Add the missing no-map reserved-memory regions.
> 
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
