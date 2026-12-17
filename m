Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500223;
	b=MHSCbX0EkxyEuFeJ5LnF5S2ZWit7LcJWdhj3NEGKVm1zKfM3ZlVNMx+dwn03OieqUrM5
	 iWu6GL8nqwzZ71Tjix8cHFWsuzAT/8Mp3SchRQ313hi2QZ+jmKuVfPZAvRG3W8Y6WI6nG
	 5CCJRqeb4siAJVVpdYkGtpg4XdYqH8ZM53iIAxNPyisvGwFpJd4x/BgxfMnAcXGs4aP+k
	 /EiM7Kyr89zYuPld/o1LdDQEueeydWHuPsAuijNEHjRbja405J8loHH2XZnmPi4G4X9fM
	 MSewxY0zn0kVmJzkQ5KyuyPma9u6gbc6oc6qc7sXcNNZGJ8/9nZ/gMYSusfMcmjy6UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MWHEk2a801/E133IVXPenGK7/wbF6xOZ5US1oVcL2b0=;
	b=QGPR5xtJw7b3nWiHq8arOMCZWi7nHOgWJ2qlA9KtnUvc5nng34s24LdjfBlysc89RNNW
	 FS8oMsFIzm9CEJu2MpSDEkz6KptMgXpYMF9lqkVARmD2iLsIXPyTbLeH1P0BEybIxOR4X
	 OyfvVBSRfCKoG/pa2vtvhohkxshZV1rOAl5H4Ao9z1VvCWFYc1T/SNapGQ/N3Aj/hiBbS
	 mFZQib7jLIy/UONWur80EEe6jzJoja+DuAzhTFSDLLyzWku+nesOvHyeCUmPtpAu16bSH
	 ui0u50TCzCPnqx2s3HthbI7sNq4AiYagU8SxUPIg7QmIjf492xwWlUkMGhgte73haTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HekRiDS4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHsC5iHs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD27B606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD27B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HekRiDS4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHsC5iHs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c5x21418414
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:37:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MWHEk2a801/E133IVXPenGK7/wbF6xOZ5US1oVcL2b0=; b=HekRiDS4qHg0QS0s
	ss0h9kYnm4Xbc2IlI1Ma8F3aa2U/pl9bcggzCy03CGo+kMzqMdnUBUOUsPNSgRgf
	la1PIucMnVqlwjN+noZC+D9DRqq1Fm0V7EMmkVuQwhx462Yw11dIoeaXPJ8BbjFi
	owBHp6f6jtxMWoIHsJFA866OtJGF0DmyIzRjYb9mEpMz3rAlkzgep7K5fY94MStC
	0sxF8pkVnaxRZ4YVIxscCRj9Y8NjXybkCWgr+sn25QjIz9P5d5GpYNb9kLK1SINP
	Diy3ddG2cNdNIR/rbbvxHZ28rLfY0JaNx61GiSRZqbA5M6wSJqnN1pmE5NXLZLq3
	FdTV8g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxrx0u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:37:01 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b04f29e19so7061285a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500221; x=1798105021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MWHEk2a801/E133IVXPenGK7/wbF6xOZ5US1oVcL2b0=;
        b=iHsC5iHs9MDaRDODWddU9eLW5P1ejdNUFLpiR0I0iRrpC/34pDnZzMeSe1CqD6Fuua
         Xz2C3DW7ibMUECece48Kx7QhkC8DnDGl8kT86NFONtTEvG4BpetfCdfoQ8Hn07ilsT2H
         ZZhoV2u/ci0A0CRlIFwHzfKZ4PfGSPNNJ2IWpVg/tuDKxNEyOZbYo1HUomCkj2iaywdm
         sMO6dRwJ4LvOqnJnPjxdvxiFZD7iJCdMe764eQiH07wUbfx4FCV0XXzAqLp6FS4aQ7jq
         J9ePz5p5THNJ9j6/q0N0757+bdlvrqelZrwnTQ+4M4XgGfuyxX0/ApkH84BIhkdSgUfp
         QXFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500221; x=1798105021;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MWHEk2a801/E133IVXPenGK7/wbF6xOZ5US1oVcL2b0=;
        b=E4tIqYLHMQzsE5hVuZQF5MMrTfoPsDSc4AruN8WpyjLz7oZEhNuC0i7bhz5zY3aLSw
         vVz95SHGCmMyuRNIvr04U2wBWOYF+FwdkGarHK8Me7gOjZBqqhBmYTOAEVMN1E7rTxRm
         QulzrjAVrKMavLhe/EsvTKVb0g2t/OtZiVNFYNc2RVGLr1zb6M15ovGxTESOrG3A+NEy
         b9S74ehwf/ASrqgPcjYLjH3NsY9C2LMLOvghJ2ntmFTlSz3YV+7iZAfUsvHDdMRJxzkG
         wSDgvhXMdfX5hdppEHSYNRH+CKFslc102wQKvUwR6chSWAXaemuuASGPlGA6L000t3si
         nh+Q==
X-Gm-Message-State: AB4q+uHSQBB60UsriSo+z/2NohiAzunOv7HLQZPJDHhNTXRham5D9js/
	wiTSEzjzwXVdJf3OlOktSeyPHtQvZ6I1HX5nWxEkT5K6YUWYbWz6DygdHaMs21Gx2tdtpaWDs9n
	rA06fr2D0BPp+fHmuvN45JusoH0xlodkCcvJfMGDzEcait9hhbsJCzfz9LeRSrmUZ25jq
X-Gm-Gg: AZFdTZf7bH4rJvbrQ3GZwkZZqm1YXV10Jcnq/rU093sPtHSLMhS0OxYOvcjlWXvtJAi
	YyKy2cuuBnH28FiK2SLOvv4wo5Ih0+xVJmqluMkXtbmognFhFH6K8jwPStFXPLJWLSEniZaNqiv
	7o4uCGMYNKCmbJNCWVUZlkXkyBBhw2BpMkx6XscjmQGpZTWv4e5X0IA44FYLA3beBvFXyj0AcJx
	GiWevim8xMTo3P5sGtALH0ya1wuWT5xF2fIh/t1geftgN4BSX2VjpvKNQ4aX+rEul/tlOPDULWm
	Nx7yEof9Ew9WMjino4jdVw1j+fn30XGQ4P7LCC6aJWxlDOOvvqCILviHQeXlW7UpYLfM8xy28RU
	x81KMXkYDajizbJbU/LkTq3frMGVU9TssDs66CaVVbyLq+YWh0I7yN6KMfRJPejWpZCw7haGNGz
	DoF4v/Ew==
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr261125385a.4.1797500220880;
        Thu, 17 Dec 2026 01:37:00 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr261122985a.4.1797500220360;
        Thu, 17 Dec 2026 01:37:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm2745150a12.0.2026.12.17.01.36.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:36:59 -0800 (PST)
Message-ID: <5c178c15-7750-4eb3-ab85-03ce64f336b5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:36:57 +0100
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
Subject: Re: [PATCH RESEND v3 1/6] arm64: dts: qcom: sm8250-hdk: Enable the
 sdhc_2 port
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>,
        KancyJoe <kancy2333@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-2-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-2-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23ad3d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=RNzfAUJFcb-kQggf_VkA:9 a=QEXdDO2ut3YA:10
 a=zgiPjhLxNE0A:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 2lJcCUUQ2C5EfML219xPVK9vCWgQcple
X-Proofpoint-GUID: 2lJcCUUQ2C5EfML219xPVK9vCWgQcple
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX+i0R6Koprpmd
 qMXptRDJxnj48aNuVDqgFjO51RK64zixhHdX3+tH2SnCEyoYSuokqVM6cYgNpiW8qLzsdVhnLvo
 b69yfpDlzUE7P7OCBCKWJcjNFUBLbLCXly3bKWILeEjt2cTTcXF6Ehibn3JRv1TOw2UBMkxs7lA
 kb8um2TpjGTRRoG6bNbP5evhQJeUICfaJI41YNVPdE/AauYko8tYJfXsisRLEbMUaR07y/J7YFC
 sP5CTqbVx1GErAnuu/dwbMFhh1XiAgHhQGix6oTNYCbMpKNmk/l7w8NIxzecUJqDrAYDxnUJV7r
 1hkYE/4YfGtFD/xC72LMAdUGRt2yBTuQmuUx0/ZHg7gezcbWPZgKImy5U6mhPU39N/VMdaG3BRQ
 Z344ucfZmguaPyrtv1q+eQVqTC3BOC56iIbDiYEdZ+uBjgFPLJDRAYJffuDAEZiOteSoY+/lY4o
 cHSFQJc+xDyjAKXnYqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX4aOHfERIcRHR
 L5U8AVoyy52/tCf0LjyTJBG1Jkycc03mYx5dGSNA8mO4d8H1Y1LpkKrbSdxGvc+a1G9IpZq3rqZ
 7W+/1LCNTthAh9fYNTMMGgwq+Kbch5g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> The sm8250-hdk has an on-board SD/UFS card slot,
> but the SDHCI port hasn't been enabled in the dts,
> so we can't use it after booting.
> 
> Enable the dts node of SDHCI for the on-board SD card slot.
> Add the pinctrl node of the SD card pins.
> 
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
