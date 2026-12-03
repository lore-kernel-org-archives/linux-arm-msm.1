Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273904;
	b=VwE+8WVGxUeYxzY63jz8UYNRqXrh/EY+gCLNBmJN02LI1dT7Cz8BgXc5AHdgy8vtjZhS
	 h2axhfZ7+T5dzyETCQm83VhvBDvCa3kO2D0XQHVM7jgcbAdZ4vMihkGlLfIMOQYxsTIqh
	 gBETpIY2RmkK8RaAqUeULOTLbsL/6xTDh1UWqHjqzWtIZ7sMoLrQwR8XaEDC8VUuu5FWV
	 OyuYMfdzWRU0fFLrjJ2YWCiaF3VY4F4p0o+M15HJU1aXh3eF4Iy0EmVWX0vufIKJV7uOH
	 aHVahZCNbxc+CezevDnNWsu/DKtAtBKTGBi6uzO3tagGunj0oILibeQVISIoL4X+bcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fE/G37pYMqP2gu0GOt7icbe15nDdrkPC5wJQsFOpci4=;
	b=FFOOmEti/8ixpjXB0LxFNaiEK8hbkTdaPrUPaaI7M1bJGhAD/htM3Z6hB4IJjQlv12cu
	 r3VMCe+wtAfaBxh7LbMKnqY0dnqYNTPb81iDmI/Y8Tgm55xHMxHJI72LzWBGQWmMJL+p3
	 +lOdUTcQDD0/j/e1CWNdduJ/u/t12J96Flh7yFtQGRXxH3PVd5nnlhsOFbOaJ7a0OakqX
	 saal0WSZpzs05pJGA9kkpDSpf7NcfAukUebnEqHO9pSxoHYzpiMYfsgTa/iD99XAO+gQ0
	 nSOquvynp/1sf9y42q/pjWMw0lvMZCeg0+RR2Ya2h/gpjSWLyoM1fUVkxZ1p1cFVoFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHeV8Yk5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnZptE5b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E9F606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 04:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E9F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHeV8Yk5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnZptE5b
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336Bs03563326
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 04:58:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fE/G37pYMqP2gu0GOt7icbe1
	5nDdrkPC5wJQsFOpci4=; b=FHeV8Yk5ex/Kmr7L0EsFaT294ai9azhKtZrPvJz/
	0rfnX3EF0hPOFC5dexws2igt6yhg6oLPaH34S4wHnfy2dhRtBsNM2xxokb/PXPxP
	+JF2ssllr/nMlnb4GKxt/46aZJ931YhcC4SNk2aZQ+lSNgeS3wUd9b8pnpuBZtZy
	WGficQVQp+Qpr5lXh5U4CmRpSGA08iM9IQ3s/duUYkPNLujOZUsk2wePcSVMU2JU
	WE+3mgr4E9sNIyBJjvz8ayMCfN3AN6UfyEDbLKUhhe/Elfm4x2pn6d0KVLPTDD58
	7zilKrrqjTLlfLt/vF/9VI+yZoYq2A4l97PTkBooQj9JWg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq3utn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:58:23 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5bbedcdafso8620842c88.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 20:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796273903; x=1796878703; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fE/G37pYMqP2gu0GOt7icbe15nDdrkPC5wJQsFOpci4=;
        b=FnZptE5b3QFlsgtpcqB4DqyCGYL+LzVMBMSxwNCYtokLhepAO9u6ko1Iqf/Z0YWIgr
         8bAyMYGx7j1aqLKdBFo4b7UmbpitQm7CcyNh2k21Kb3J2mxm2EgshClfhTfh5zhoUalt
         nkdrW7PtANgYRjFTqcaPuy7qfjSPawtdeQo2BlT7du+5m5UvCA7Z95XjPEjsS/14CSUd
         h4TfjgYB7PxR/oc9sSPAn6K1MhVXghTJjypOyWqxDahJvukxyCYzwT2fP3oApW3CXZxl
         pn1GdHLB/e7nWQ5gEQWVSg+3RkFvr8eFUr6MAYMJ0Wq50YSMqEy2K8KAoQfTJ2jjWRKd
         u8yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273903; x=1796878703;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fE/G37pYMqP2gu0GOt7icbe15nDdrkPC5wJQsFOpci4=;
        b=x8wUuKNub5hOUnWtr0s0ADM90CP7/MssWC9vzpPqOXWWPhc6Av+xY+3alcUi4+dj8K
         9WGUFGRw1H2fu5/RgZVLgf8N4aluV9TX9gUT8kiPy/xXUNXvnxBQCd/rLATfEtBiuNXf
         gZeKq9d0+CnQCzHZz0/KNBioTDi5iKWTlMRBA6X/kE0ZRSahavNNW9AKbt7/GwxCI97q
         lcrJ9364JrvVoBmUOaO+NK/kl3yh7z7Z+Ta2MOPUvpUAhQnevTFhAArdqJ3yuIgKZ+AP
         /3bZxs4Tdwm1fff9P0HVUogLm6bQOqJ8oEkPmdIyxZ6d8kptdspS3TPU/Cd84y69IDkd
         pCCQ==
X-Forwarded-Encrypted: i=1; AL+hErHXFPLnhw/7UsqQ/CGbupeyRteaz4BwgXaa74Y1N9KNMsKYqynLkw1m5U5M08qVbLu2cKvPamMNWSxKX7uN@vger.kernel.org
X-Gm-Message-State: APuU4Z+7yrhINib1G6GZWTfNvAnw4xSUaZqVQnC+wRjvCYEqbt2DQvtf
	LQJjFe0Q3XkP0U265WyDij2LLMFgSZyY6tsteGbFR+gZ0GkaNaQBxNtWSWZWqiidv/+lTOjsjH7
	jiLZ80YD7ghey+4FKP5XuAhu5dicmPO7b85WC+FzKY4tDfAsDUw8MIF63s4AI3EtLmD+S
X-Gm-Gg: AZFdTZflapuZ0OTLuj9nfpKjtToXki+4ZmmwA6qRCbppmu0uRv2RV44AMU9BDk12Xrg
	TZ+4ZwKqTpvZWTKU49m/PEEpjResWQpaS2mG/12/Cx379Ff96EDmPWea8AzxlMPglxCl23D6SlS
	QcAjvDFO3bVTm5jGCkjvmk0szZglHOOwDC6xg6ZfzGAZ5stU0OkZ3cCK7/veVkx6GzvLeHaVFeR
	0OMZekKOFWKPQ/oOlf1LBq+vWaATeRxcrRz4C5cHMFjwBLGMAWW9/OL6EzKLRS7ZC4iiWfHWdEE
	U6LtO5sbS/zIsRzXBpXx8S4tDKmpY2VM4zCXQtG10O7YgVkBk0L4bi/asyRpf+LmDLEvey5Q1wq
	5W6TvpAGAJHr8ml/oegXS2PWkA1500V+QOHE0SrG9ieAMdnwqGxsHGLjmnrTiJUTHH5fD77j9D7
	QHXYPcyDwRb8Hi/HaVeYrYD9lbklGQijtIK8VtOeNtMwSN1IJ9noN9ow+lqL6JFu98hkYpKC90K
	7g05g==
X-Received: by 2002:a05:7022:b051:20b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b556912ca9mr46427145c88.40.1796273902737;
        Wed, 02 Dec 2026 20:58:22 -0800 (PST)
X-Received: by 2002:a05:7022:b051:20b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b556912ca9mr46427132c88.40.1796273902319;
        Wed, 02 Dec 2026 20:58:22 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm160602211c88.9.2026.12.02.20.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:58:21 -0800 (PST)
Date: Thu, 3 Dec 2026 10:28:14 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: ipq9650: Set PCIe RCHNG clock to 100
 MHz
Message-ID: <axD25nO2XhD8iBxv@hu-varada-blr.qualcomm.com>
References: <20261203-ipq9650_pcie_rchng_rate-v1-1-c60642f2af98@oss.qualcomm.com>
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
In-Reply-To: <20261203-ipq9650_pcie_rchng_rate-v1-1-c60642f2af98@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10f6ef cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=6FQ--iJK7xekZ_wa2bwA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfXzkqLNksE2Fch
 jxlmpZGSCdJ0G0g1HhMP/gnsfHNMG0awszPAcaEHqBLYRUPPdnX7samT9N01REEPODJjZjtelTU
 EuT3+SK0DV7BggcnRsvWAJK+v19Vpq8=
X-Proofpoint-ORIG-GUID: ajmYgllAXZ0A7KEoLqsNCitmvpUpPvel
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfX+gYwVzPaS454
 YEx972IdcByPV9SV2RR7/+m8CWTRWUHhrsJnNsKKGqPgABI2/WhLvSg28Jap+vAJBtsV2+Z/AdW
 fu2WqNqL1eJ9f4v5+shCHzXvBB7Sr7ir5qZ+ZfJB2Mlf7Qk8oPXwTUR2yz74nz9HtjbPAahEb7E
 rJl4PpHn98fMMmO+39zR05rS4zrMaKCIS3CNr3AwNLM+OwIxU92ApeOw6AtJLyOHZGy+yZ+jEw0
 hmTjTJ31hCbfjecka1A6XgFUbggJ91odUAsA73WQn8sJrBukE9QR5HsSKouuF0opMMvXoFOI//Y
 ZR349Ag/4AMvsObWtwPobEOekxUobNbZ9ataD+V3apJqQKZtM/tMfOlsk5cNrhQh29iQFPJuxH7
 NtasPFy35/d0+rrcDjL9NEUBKIqRabNsosjqzvA3OsrTplc0jd2Wlxhzhyjls211+eZNwxb1EAR
 L9TN8S3lMNtDwzN/e6w==
X-Proofpoint-GUID: ajmYgllAXZ0A7KEoLqsNCitmvpUpPvel
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030019

On Thu, Dec 03, 2026 at 10:23:39AM +0530, Kathiravan Thirumoorthy wrote:
> PCIe RCHNG clock runs at 24 MHz instead of the expected 100 MHz.
> Sometimes the PCIe link becomes unstable due to this mismatch.
> Fix it by setting the rate to 100 MHz to align with the frequency plan.
>
> Fixes: d6aeb78f093f ("arm64: dts: qcom: ipq9650: add the PCIe support")
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

Reviewed-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
